-- ===========================================================
-- ======= 本页面为AI编写，我只负责检查与使用，不建议参考 ========
-- ===========================================================


-- 把 topology id 拆成三段。官方 id 形如：
--   "Badlands:BG_31:BGBadlands"（task : 序号/背景序号 : room）
--   "Badlands:COVE_1:Blank"     （COVE 是海湾/空白节点，通常不是真正的陆地片区）
--   "Forest hunters:2:MoonbaseOne"
local function ParseTopologyId(id)
	if id == nil then
		return nil
	end
	local task, index, room = string.match(id, "^([^:]+):([^:]*):(.*)$")
	if task == nil then
		-- 极老存档里可能出现没有分段的 id（例如 "START"），整体当作 task 名处理
		return id, "", ""
	end
	return task, index, room
end

-- 字符串是否命中任意一个 Lua 模式；patterns 为 nil 时返回 false
local function MatchAny(str, patterns)
	if patterns == nil or str == nil then
		return false
	end
	for i = 1, #patterns do
		if string.find(str, patterns[i]) ~= nil then
			return true
		end
	end
	return false
end

local OreManager = Class(function(self, inst)
	self.inst = inst
	self.cfg = TUNING.MOD_MUKURO.STARDUST
	self.groups = {}        -- 存档数据：groups[分组名] = { next_day = 第几天, ores = { {g=GUID, x=, z=}, ... } }
	self.region_nodes = {}  -- 运行期缓存：分组名 -> topology node 索引列表（不存档，可随时重建）
	self.started = false
	self.retry_count = 0

	-- 世界数据（topology / state）要等加载完才可靠，所以延后一帧启动。
	-- 读档时 OnLoad 一定发生在这之前，因此 Start 里能拿到正确的存档数据。
	inst:DoTaskInTime(0, function()
		self:Start()
	end)
end)

---------------------------------------------------------------------------
-- 区域 → topology 节点
---------------------------------------------------------------------------

-- 取得某个分组对应的所有 node 索引（结果缓存，避免每块矿都扫一遍全图）
function OreManager:GetRegionNodes(region)
	local cached = self.region_nodes[region.name]
	if cached ~= nil then
		return cached
	end

	local nodes = {}
	local topology = TheWorld ~= nil and TheWorld.topology or nil
	if topology ~= nil and topology.ids ~= nil and topology.nodes ~= nil then
		for i, id in ipairs(topology.ids) do
			local task, index, room = ParseTopologyId(id)
			local ok = MatchAny(task, region.task_patterns)
				and (region.room_patterns == nil or MatchAny(room, region.room_patterns))

			-- 排除海湾/空白节点
			if ok and MatchAny(index, region.exclude_index_patterns) then
				ok = false
			end
			if ok and MatchAny(room, region.exclude_room_patterns) then
				ok = false
			end

			if ok and topology.nodes[i] ~= nil then
				table.insert(nodes, i)
			end
		end
	end

	self.region_nodes[region.name] = nodes
	return nodes
end

---------------------------------------------------------------------------
-- 落点合法性
---------------------------------------------------------------------------

-- 读取某个配置项：分区内可以覆盖全局默认值
-- （例如月台森林房间很小、树很密，就可以单独把 clear_radius 调小）
function OreManager:GetCfg(region, key)
	if region ~= nil and region[key] ~= nil then
		return region[key]
	end
	return self.cfg[key]
end

-- 判断 (x,z) 能不能放一块矿；node_index 是期望所在的片区索引
function OreManager:IsValidSpot(x, z, node_index, region)
	local map = TheWorld.Map
	local prefab = "mukuro_stardust_ore"

	-- 必须是地面（排除海面 / 虚空）
	if not map:IsAboveGroundAtPoint(x, 0, z, false) then
		return false
	end

	-- 不能在洞口附近（否则矿会掉进洞里）
	if map:IsPointNearHole(Vector3(x, 0, z)) then
		return false
	end

	-- 该地块允许放这个 prefab（官方的地形过滤表，比如某些地皮不能长东西）
	if not map:CanPlacePrefabFilteredAtPoint(x, 0, z, prefab) then
		return false
	end

	-- 落点必须「视觉上」属于这个片区。
	--   背景房间(BG_xxx)的多边形可能已经被前排房间覆盖，
	--   只靠 poly 判断会把矿刷到别的地形上。
	local _, visual_index = map:FindVisualNodeAtPoint(x, 0, z)
	if visual_index ~= node_index then
		return false
	end

	-- 不要刷在卵石路上
	if RoadManager ~= nil and RoadManager:IsOnRoad(x, 0, z) then
		return false
	end

	-- 给矿周围留出空间
	local clear_radius = self:GetCfg(region, "clear_radius") or 0
	if clear_radius > 0 and #TheSim:FindEntities(x, 0, z, clear_radius) > 0 then
		return false
	end

	-- 附近不能有建筑
	local structure_radius = self:GetCfg(region, "structure_radius") or 0
	if structure_radius > 0
		and #TheSim:FindEntities(x, 0, z, structure_radius, { "structure", "wall" }) > 0 then
		return false
	end

	-- 周围有玩家时不刷新，等下一个16天
	local player_radius = self:GetCfg(region, "player_radius") or 0
	if player_radius > 0 and IsAnyPlayerInRange(x, 0, z, player_radius) then
		return false
	end

	return true
end

-- 在指定分组里随机找点并生成一块矿，成功返回记录，失败返回 nil
function OreManager:SpawnOre(region, nodes)
	local topology = TheWorld.topology
	local prefab = "mukuro_stardust_ore"
	local points_per_node = self.cfg.points_per_node
	local max_attempts = self.cfg.max_attempts

	for _ = 1, max_attempts do
		-- 每次随机挑一个片区，再在它的多边形里随机取点
		local node_index = nodes[math.random(#nodes)]
		local node = topology.nodes[node_index]
		local xs, zs = TheWorld.Map:GetRandomPointsForSite(node.x, node.y, node.poly, points_per_node)
		if xs ~= nil then
			for k = 1, #xs do
				local x, z = xs[k], zs[k]
				if self:IsValidSpot(x, z, node_index, region) then
					local ore = SpawnPrefab(prefab)
					if ore ~= nil then
						ore.Transform:SetPosition(x, 0, z)
						-- 只记录 guid 与坐标：guid 用来判断这块矿是否还活着，坐标方便调试
						return { g = ore.GUID, x = x, z = z }
					end
				end
			end
		end
	end

	return nil
end

---------------------------------------------------------------------------
-- 刷新（只补缺）
---------------------------------------------------------------------------

-- 判断某条记录对应的矿是否还活着
-- 优先按 guid 查（正常情况下最准），再按坐标兜底：
-- 万一 guid 没能在 Ents 表里查到（比如记录来自外部修改的存档），
-- 只要那个坐标上还站着一块同种矿，就认为它没被挖走。
function OreManager:IsOreAlive(rec)
	local ent = (Ents ~= nil) and Ents[rec.g] or nil
	if ent ~= nil and ent:IsValid() and ent.prefab == "mukuro_stardust_ore" then
		return true
	end
	if rec.x ~= nil and rec.z ~= nil then
		return #TheSim:FindEntities(rec.x, 0, rec.z, 0.5, { "mukuro_stardust_ore" }) > 0
	end
	return false
end

-- 清点分组里还活着的矿，顺手清掉已经失效的记录（被挖走 / 被删除 / 回档丢了实体）
function OreManager:CountAlive(g)
	local alive = 0
	for i = #g.ores, 1, -1 do
		if self:IsOreAlive(g.ores[i]) then
			alive = alive + 1
		else
			table.remove(g.ores, i)
		end
	end
	return alive
end

-- 刷新一个分组：掷出目标数量，只补差额，并记录下一次刷新日
function OreManager:RefreshGroup(region, g, cycles)
	local nodes = self:GetRegionNodes(region)
	if #nodes == 0 then
		return false     -- 这个世界没有该地形（例如洞穴分片），什么都不做
	end

	local alive = self:CountAlive(g)

	-- 掷骰子只发生在这里：目标数量 count_min ~ count_max（分区可以单独覆盖）
	local count_min = self:GetCfg(region, "count_min")
	local count_max = self:GetCfg(region, "count_max")
	local want = math.random(count_min, count_max)	--判断随机生成几块

	-- 只补缺：存活数量已经达标（甚至更多）时不再生成，更不会删玩家的矿
	local need = math.max(0, want - alive)

	local spawned = 0
	for _ = 1, need do
		local rec = self:SpawnOre(region, nodes)
		if rec == nil then
			break        -- 连续找不到合法落点就放弃这一轮，等下次刷新再补
		end
		table.insert(g.ores, rec)
		spawned = spawned + 1
	end

	-- 下一次刷新日 = 当前天数 + 周期
	g.next_day = (cycles or (TheWorld.state ~= nil and TheWorld.state.cycles) or 0) + self.cfg.refresh_days

	if self.cfg.debug then
		print(string.format(
			"[mukuro_stardust_ore] %s：目标 %d 块，原有 %d 块，补了 %d 块，下次刷新第 %s 天",
			region.name, want, alive, spawned, tostring(g.next_day)))
	end

	return true
end

-- 取（或创建）分组存档数据
function OreManager:GetGroup(name)
	if self.groups[name] == nil then
		self.groups[name] = { ores = {} }
	end
	return self.groups[name]
end

---------------------------------------------------------------------------
-- 生命周期
---------------------------------------------------------------------------

-- 首次进入：没有 next_day 就补种；已经越过刷新日就补一次
function OreManager:Bootstrap()
	local cycles = (TheWorld.state ~= nil and TheWorld.state.cycles) or 0
	local regions = self.cfg.regions or {}

	for _, region in ipairs(regions) do
		if #self:GetRegionNodes(region) > 0 then
			if self.cfg.debug then
				print(string.format("[mukuro_stardust_ore] 区域 %s：匹配到 %d 个片区", region.name, #self:GetRegionNodes(region)))
			end
			local g = self:GetGroup(region.name)
			-- next_day == nil ⇒ 首次进入（新世界 / 老存档后来才加本 mod）
			-- cycles >= next_day ⇒ 服务器关了很久或跳过天数，已经越过刷新日
			if g.next_day == nil or cycles >= g.next_day then
				self:RefreshGroup(region, g, cycles)
			end
		elseif self.cfg.debug then
			-- 洞穴这类没有该地形的分片会走到这里，属于正常情况
			print(string.format("[mukuro_stardust_ore] 区域 %s：当前世界没有匹配到片区，跳过", region.name))
		end

	end
end

-- 天数变化：只处理「到期的分组」
function OreManager:OnCyclesChanged(cycles)
	if self.cfg == nil then
		return
	end

	cycles = cycles or (TheWorld.state ~= nil and TheWorld.state.cycles) or 0
	local regions = self.cfg.regions or {}

	for _, region in ipairs(regions) do
		local g = self.groups[region.name]
		-- 注意：这里不会给「还没建立的分组」掷骰子，那是 Bootstrap 的职责
		if g ~= nil and g.next_day ~= nil and cycles >= g.next_day then
			self:RefreshGroup(region, g, cycles)
		end
	end
end

-- 真正启动：等 topology / worldstate 就绪
function OreManager:Start()
	if self.started or not TheWorld.ismastersim then
		return
	end
	if self.cfg == nil then
		return
	end

	-- 新世界和读档的时序略有差别，数据没就绪就等一帧再试（最多等 30 帧）
	if TheWorld.topology == nil or TheWorld.state == nil then
		self.retry_count = self.retry_count + 1
		if self.retry_count <= 30 then
			self.inst:DoTaskInTime(1, function()
				self:Start()
			end)
		else
			print("[mukuro_stardust_ore] 世界拓扑数据长时间未就绪，放弃本次区域生成")
		end
		return
	end

	self.started = true
	self:Bootstrap()

	-- 之后每次天数变化都检查一次是否到期
	self.inst:ListenForEvent("cycleschanged", function(inst, cycles)
		self:OnCyclesChanged(cycles)
	end)
end

---------------------------------------------------------------------------
-- 存档
---------------------------------------------------------------------------

function OreManager:OnSave()
	return {
		v = 1,	--存档版本号，
		groups = self.groups,
	}
end

function OreManager:OnLoad(data)
	if data == nil then
		return
	end

	-- 以后结构升级时在这里按 data.v 做迁移
	self.groups = data.groups or {}
end

---------------------------------------------------------------------------
-- 调试
---------------------------------------------------------------------------

function OreManager:GetDebugString()
	local out = {}
	for name, g in pairs(self.groups) do
		local alive = 0
		for _, rec in ipairs(g.ores) do
			if self:IsOreAlive(rec) then
				alive = alive + 1
			end
		end
		table.insert(out, string.format("%s 存活 %d / 记录 %d / 下次刷新第 %s 天",
			name, alive, #g.ores, tostring(g.next_day)))
	end
	return table.concat(out, " | ")
end

-- 调试用：立刻按「刷新」规则补一轮（不改动天数计数），方便测试
function OreManager:ForceRefresh()
	if self.cfg == nil then
		return
	end
	local cycles = (TheWorld.state ~= nil and TheWorld.state.cycles) or 0
	for _, region in ipairs(self.cfg.regions or {}) do
		local g = self.groups[region.name]
		if g ~= nil then
			self:RefreshGroup(region, g, cycles)
		end
	end
end

return OreManager
