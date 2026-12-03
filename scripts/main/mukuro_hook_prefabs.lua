--这个文件专门用于hook原版生物
local ModLanguage = TUNING.MUKUROCONFIG.modlanguage	--获取模组使用的语言

----蚁狮陷坑----------
local function ontimeoutbymukuro(inst, data)
    if data ~= nil and data.name == "sinkhole_bymukuro" and inst.components.timer then
        inst.components.timer:StopTimer("sinkhole_bymukuro")
        inst:Remove()
        --TheNet:Say("空间震影响消失")
    end
end
AddPrefabPostInit("antlion_sinkhole", function(inst)
    if not TheWorld.ismastersim then
        return inst
    end
    inst:ListenForEvent("spawnbymukuro", function(inst, data)
        inst.components.timer:StartTimer("sinkhole_bymukuro", math.random(6, TUNING.TOTAL_DAY_TIME * 0.5))
        --TheNet:Say("空间震生成")
    end)
    inst:ListenForEvent("timerdone", ontimeoutbymukuro)
end)
----------------------

-------部分暗影阵营生物----------
local shadowtags = { "ruins_shadeling", "bishop_nightmare", "shadow_bishop", "rook_nightmare", "shadow_rook",
    "knight_nightmare", "shadow_knight", "shadowthrall_hands", "shadowthrall_wings", "shadowthrall_horns", "stalker",
    "stalker_forest", "stalker_atrium", "shadow_leech", "eyeofterror", "twinofterror1", "twinofterror2", "oceanhorror",
    "terrorbeak", "nightmarebeak", "crawlinghorror", "crawlingnightmare", "gelblob", "itemmimic_revealed", "merm_shadow",
    "mermguard_shadow", "chest_mimic_revealed", "daywalker", "shadowthrall_centipede_controller", "ruinsnightmare",
    "fused_shadeling", "shadowthrall_mouth", "minotaur" }
for _, v in pairs(shadowtags) do
    AddPrefabPostInit(v, function(inst)
        if not TheWorld.ismastersim then return inst end    --主客机判断
        if inst.components.lootdropper then
        	local old_loot = inst.components.lootdropper.lootsetupfn
        	inst.components.lootdropper.lootsetupfn = function(self)
        	    if old_loot then
        	        old_loot(self)
        	    end
        	    --考虑到游戏崩溃重载时，可能存在已经添加在其中的情况，因此需要去除重复
        	    if self.chanceloot then
        	        for i = #self.chanceloot, 1, -1 do
        	            if self.chanceloot[i].prefab == "mukuro_kaitul" then
        	                table.remove(self.chanceloot, i)
        	            end
        	        end
        	    end
        	    self:AddChanceLoot("mukuro_kaitul", TUNING.MOD_MUKURO.ANTICRYSTAL_DROP)       --15% 概率掉落反灵结晶
        	end
		else
			inst:ListenForEvent("death", function ()
				if math.random() < TUNING.MOD_MUKURO.ANTICRYSTAL_DROP then
					local loot = SpawnPrefab("mukuro_kaitul")
					if loot == nil then return end
					loot.Transform:SetPosition(inst:GetPosition():Get())
    				if loot.Physics == nil then return end
    				loot.Physics:SetVel(2 * math.cos(math.random() * TWOPI), 10, 2 * math.sin(math.random() * TWOPI))
				end
			end)
		end
    end)
end
----------------------

-------------hook部分生物，使其能掉落对应星石的配方蓝图-------------------
local KILL_DROPS = {
    moose = {{ prefab = "mukuro_zodiac_aries_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.aries.drop_chance }},	--麋鹿鹅
    --crabking = {{ prefab = "mukuro_zodiac_cancer_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.cancer.drop_chance }},	--帝王蟹
	warg = {{ prefab = "mukuro_zodiac_leo_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.leo.drop_chance }},			--座狼
	mutatedwarg = {{ prefab = "mukuro_zodiac_leo_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.leo.drop_chance }},	--附身座狼
	worm = {{ prefab = "mukuro_zodiac_virgo_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.virgo.drop_chance }},		--洞穴蠕虫
	beequeen = {{ prefab = "mukuro_zodiac_scorpio_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.scorpio.drop_chance }},		--蜂王
	bearger = {{ prefab = "mukuro_book_sagittarius_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.sagittarius.drop_chance }},	--熊灌
	deerclops = {{ prefab = "mukuro_zodiac_capricorn_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.capricorn.drop_chance }},	--独眼巨鹿
	spat = {{prefab = "turf_fire_aries_blueprint", chance = TUNING.MOD_MUKURO.ZODIAC.aries.drop_chance_turf}},		--钢羊
}

for prefabname, drops in pairs(KILL_DROPS) do
    AddPrefabPostInit(prefabname, function(inst)
		if not TheWorld.ismastersim then return inst end    --主客机判断

        if inst.components.lootdropper == nil then
			inst:ListenForEvent("death", function ()
				for j = 1, #drops do
					if math.random() < drops[j].chance then
						local loot = SpawnPrefab(drops[j].prefab)
						if loot == nil then return end
						loot.Transform:SetPosition(inst:GetPosition():Get())
    					if loot.Physics ~= nil then
    					    loot.Physics:SetVel(2 * math.cos(math.random() * TWOPI), 10, 2 * math.sin(math.random() * TWOPI))
    					end
					end
				end
			end)
            return
        end

        local Old_GenerateLoot = inst.components.lootdropper.GenerateLoot
        inst.components.lootdropper.GenerateLoot = function(self, ...)
            local loots = Old_GenerateLoot(self, ...)

            for i = 1, #drops do
                local d = drops[i]
                if d.chance >= 1.0 or math.random() < d.chance then
                    table.insert(loots, d.prefab)
                end
            end

            return loots
        end
    end)
end
---------------------------------------------------------------



----可升级封解主的物品------------
local objitem = { mukuro_stardust = "rataibu", waxpaper = "seguva", gears = "heresu", dragon_scales = "shifururu" }   --依次对应：星尘结晶-开、蜡纸-闭、齿轮-解、鳞片-放
local itemvalue = { rataibu = 1, seguva = 2, heresu = 1, shifururu = 4} --每种物品对应的权重，比如蜡纸权重2，满级20，初始0，则需要00份蜡纸才能拥有“闭”技能
for k, v in pairs(objitem) do
    AddPrefabPostInit(k, function(inst)
        inst:AddTag("consumes_for_mukuro")      --添加一个用于绑定动作的标签
        if not TheWorld.ismastersim then return inst end

        if inst.components.mukuro_upgradeable == nil then
            inst:AddComponent("mukuro_upgradeable")
        end
        inst.components.mukuro_upgradeable:Addtype(objitem[k], itemvalue[v])
    end)
end
----------------------

--当玩家装备狮子座星石时，可与之交易的生物-------
local traderprefabs = {"babybeefalo", "koalefant_summer", "koalefant_winter", "butterfly", "moonbutterfly", "carrat", "rabbit", --这一行是：小皮弗娄牛、冬夏两种考拉象、蝴蝶、月娥、胡萝卜鼠、兔子
                     "lightninggoat", "spat", "penguin", "lightcrab", "deer", "crow", "robin", "canary", "robin_winter", "puffin", --这一行是：福伏特羊、钢羊、企鸥、发光蟹、普通无眼鹿、乌鸦、红雀、金丝雀、雪雀、海鹦鹉
                     "fruitdragon", "grassgekko", "grassgator", "slurtle", "snurtle"           --这一行是：沙拉蝾螈、草壁虎、草鳄鱼、蛞蝓龟、蜗牛龟
                    }
local function ontradertest(inst, item, giver, count)   --交易前检查玩家是否装备狮子座星石
    if giver == nil or not giver:IsValid() or item == nil then
        return false
    end
    --交易物为星尘结晶
    if item.prefab == "mukuro_stardust" and giver:HasTag("has_zodiac_leo") then
        return true
    end
    return false
end
local function acceptpostitem(inst, giver, item, count) --接受物品后做出的反应
    if giver == nil or not giver:IsValid() then
        return
    end

    -- 读取自身掉落器组件所有可掉落物
    if not inst.components.lootdropper then inst:AddComponent("lootdropper") end --确保有掉落器组件
    local droplist = inst.components.lootdropper:GetAllPossibleLoot()  --此列表格式为{prefab = true}
    local drops = {}
    for k, v in pairs(droplist) do
        table.insert(drops, tostring(k))
    end
    --保底物品的列表
    local temp_baodi_list = {"cutgrass","twigs","flint","berries","petals"}

    --返还随机掉落物
    local tempitem = #drops >0 and drops[math.random(#drops)] or nil
    local reward = tempitem ~= nil and SpawnPrefab(tempitem) or nil

    if reward ~= nil then
        if giver.components.inventory ~= nil then
            giver.components.inventory:GiveItem(reward)
        else
            local x, y, z = giver.Transform:GetWorldPosition()
            reward.Transform:SetPosition(x, y, z)
        end
    else
        --这里处理生物没有掉落物的情况，有保底回赠
        local guaranteed_item = SpawnPrefab(temp_baodi_list[math.random(#temp_baodi_list)])
        if giver.components.inventory ~= nil then
            giver.components.inventory:GiveItem(guaranteed_item)
        else
            local x, y, z = giver.Transform:GetWorldPosition()
            guaranteed_item.Transform:SetPosition(x, y, z)
        end
    end
    if inst.components.talker ~= nil then   --这一条基本不会触发
        inst.components.talker:Say(ModLanguage and "谢谢！" or "Thank You!")
    end
end
local function refusepostitem(inst, giver, item)
    if giver ~= nil and giver.components.talker ~= nil then
        giver.components.talker:Say(ModLanguage and "这不是它想要的东西" or "This isn't what it wants.")
    end
end
for k, v in pairs(traderprefabs) do
    AddPrefabPostInit(v, function(inst)
        if not inst:HasTag("trader") then inst:AddTag("trader") end
        if not TheWorld.ismastersim then return inst end
        if inst.components.trader == nil then
            inst:AddComponent("trader")
        end
        inst.components.trader.deleteitemonaccept = true    --删除玩家给出的物品
        inst.components.trader:SetAcceptTest(ontradertest)  --交易测试函数
        inst.components.trader:SetOnAccept(acceptpostitem)  --接受物品后的函数回调
        inst.components.trader:SetOnRefuse(refusepostitem)  --拒绝物品时
    end)
end
--------------------------------

-------hook流浪商人，让它能加入模组物品作为商品----------
AddPrefabPostInit("wanderingtrader", function(inst)
    if not TheWorld.ismastersim then
        return inst
    end

	--这个表是永久上架的商品，
    if inst.WARES == nil or inst.WARES.ALWAYS == nil or inst.WARES.ALWAYS[1] == nil then
        return
    end

    local always_wares = inst.WARES.ALWAYS[1]
	--天秤转化台蓝图
    if always_wares["mukuro_libra_blueprint"] == nil then
        always_wares["mukuro_libra_blueprint"] = {
            recipe = "mukuro_wanderingtradershop_librabluprint",	--对应的配方
            min = 0,		--每次最少上架
            max = 1,		--每次最多上架
            limit = 64,		--总共库存数量
        }
    end
	--人马宫星石
	if always_wares["mukuro_zodiac_sagittarius"] == nil then
        always_wares["mukuro_zodiac_sagittarius"] = {
            recipe = "mukuro_zodiac_sagittarius",	--对应的配方
            min = 0,		--每次最少上架
            max = 4,		--每次最多上架
            --limit = 1,		--总共库存数量
        }
    end
	--宝瓶宫星石
	if always_wares["mukuro_zodiac_aquarius"] == nil then
        always_wares["mukuro_zodiac_aquarius"] = {
            recipe = "mukuro_zodiac_aquarius",	--对应的配方
            min = 0,		--每次最少上架
            max = 2,		--每次最多上架
            --limit = 1,		--总共库存数量
        }
    end
end)
--------------------------------------------------


--|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||| 星尘结晶的掉落机制 ||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||

local function calcute_drop(probability, maxnum)
	local count = 1
	local max = maxnum ~= nil and maxnum or 5
	for i = 1, max do
		if math.random() < probability then
			count = count + 1
		end
	end
	return count
end
local function CheckSpawnedLoot(loot)
	--检查防止不可漂浮的物体落水
    if loot.components.inventoryitem ~= nil then
        loot.components.inventoryitem:TryToSink()
    else
        local lootx, looty, lootz = loot.Transform:GetWorldPosition()
        if ShouldEntitySink(loot, true) or TheWorld.Map:IsPointNearHole(Vector3(lootx, 0, lootz)) then
            SinkEntity(loot)
        end
    end
end
local function onkill_other(inst, data)
	--combat组件中包含：attacker:PushEvent("killed", { victim = self.inst, attacker = attacker })
	--health组件中包含：TheWorld:PushEvent("entity_death", { inst = self.inst, cause = cause, afflicter = afflicter })
	--if data == nil or data.victim == nil or data.attacker == nil then
	--	return
	--end
	if data == nil or data.inst == nil or data.afflicter == nil then
		return
	end
	local target = data.inst
	local t_maxhealth = target.components.health ~= nil and target.components.health.maxhealth or nil
	local t_posx, t_posy, t_posz = target.Transform:GetWorldPosition()
	local baseweight = 0.07		--基础掉落常数
	local probability = 0		--最后计算得出的实际概率
	local realcount = 0			--真实掉落数

	if target:HasTag("player") then return end	--死的是玩家不会触发


	if t_maxhealth ~= nil then
		local healnum = math.ceil(t_maxhealth / 800)
		--仅拥有巨兽标签的可以计算并重复掉落
		if target:HasTag("epic") then
			probability = 1 - (1 - baseweight) ^ healnum	--同 1-math.pow(1-baseweight,shouldnum)
			realcount = calcute_drop(probability, math.ceil(math.sqrt(healnum)))
		end
	end

	if inst.components.mukuro_savemoddata ~= nil and target:HasTag("monster") then
		--每种怪物首次击杀额外掉落两个，包括非巨兽
		local kill_first = inst.components.mukuro_savemoddata.array_data[target.prefab]
		if kill_first ~= true then
			realcount = realcount + 2
			inst.components.mukuro_savemoddata.array_data[target.prefab] = true
		end
		--然后无论是否首杀，都有几率额外再掉落0~2个
		for i = 0, 2 do
			if math.random() < 0.06 then
				realcount = realcount + 1
			end
		end
	end
	
	--if target.components.lootdropper then
	--	for i = 1, realcount do
	--		table.insert(target.components.lootdropper.loot, "mukuro_stardust")
	--	end
	--end
	--不走掉落器组件，方便计算和控制
	for i = 1, realcount do
		local reward = SpawnPrefab("mukuro_stardust")
		local rx,ry,rz = 0, 0, 0
		if reward ~= nil and reward.Physics ~= nil then
        	local angle = math.random() * TWOPI
        	reward.Physics:SetVel(math.cos(angle), 5, math.sin(angle))
        	if target.Physics ~= nil then
        	    local len = reward:GetPhysicsRadius(0) + target:GetPhysicsRadius(0)
        	    rx = t_posx + math.cos(angle) * len
        	    rz = t_posz + math.sin(angle) * len
        	end
			reward:DoTaskInTime(1, CheckSpawnedLoot)
		end
		reward.Transform:SetPosition(rx, t_posy, rz)
	end
end

---------------------------hook世界添加组件-----------------
AddPrefabPostInit("world", function(inst)
    if not inst.ismastersim then
        return
    end
	inst:AddComponent("mukuro_aquarius_manage")		--用于判断是否已有宝瓶空间
	inst:AddComponent("mukuro_count_prefabs")		--用于生物计数（比如青蛙死亡计数）
	inst:AddComponent("mukuro_savemoddata")			--用于判断首杀，和星尘结晶掉落有关
	inst:AddComponent("mukuro_stardust_ore_manage")	--用于星尘晶矿的区域生成与定时补缺

	--在health中TheWorld:PushEvent("entity_death", { inst = self.inst, cause = cause, afflicter = afflicter })
	inst:ListenForEvent("entity_death", function (inst, data)
					
		onkill_other(inst, data)--生物死亡触发星尘结晶掉落，无论原因是否为玩家
		
		if data.afflicter ~= nil and data.afflicter:HasTag("player") then
			--青蛙死亡计数
			if data.inst:HasTag("frog") then
				inst.components.mukuro_count_prefabs:AddCount(data.inst.prefab, 1)
				if inst.components.mukuro_count_prefabs:GetCount(data.inst.prefab) >= 100 then
					local loot_blueprint = SpawnPrefab("mukuro_geministatue_sketch")
					if loot_blueprint == nil then return end
					loot_blueprint.Transform:SetPosition(data.inst:GetPosition():Get())
					if loot_blueprint.Physics ~= nil then
					    loot_blueprint.Physics:SetVel(2 * math.cos(math.random() * TWOPI), 8, 2 * math.sin(math.random() * TWOPI))
					end
					inst.components.mukuro_count_prefabs:ReleaseCount(data.inst.prefab)
				end
			--猴子死亡计数（由于地上和洞穴的数据分开，因此这里只有杀火药猴才算，不然合计太麻烦）
			elseif data.inst.prefab == "powder_monkey" then
				inst.components.mukuro_count_prefabs:AddCount(data.inst.prefab, 1)
				if inst.components.mukuro_count_prefabs:GetCount(data.inst.prefab) >= 20 then
					local loot_blueprint = SpawnPrefab("mukuro_zodiac_cancer_blueprint")
					if loot_blueprint == nil then return end
					loot_blueprint.Transform:SetPosition(data.inst:GetPosition():Get())
					if loot_blueprint.Physics ~= nil then
					    loot_blueprint.Physics:SetVel(2 * math.cos(math.random() * TWOPI), 8, 2 * math.sin(math.random() * TWOPI))
					end
					inst.components.mukuro_count_prefabs:ReleaseCount(data.inst.prefab)
				end
			end
		end
		
	end)
end)


--|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||| 星尘结晶的掉落机制设置完毕 ||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||




--|||||针对上下线的设置||||||||||||||||||
-- 当前位置是否在水中（海洋、不可通行、不在平台上）
local function InOcean(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    return TheWorld.Map:IsOceanAtPoint(x, y, z, false)
		and not TheWorld.Map:IsPassableAtPoint(x, y, z)
		and TheWorld.Map:GetPlatformAtPoint(x, z) == nil
end
--hook所有玩家
AddPlayerPostInit(function(inst)
    if not TheWorld.ismastersim then return end
	--测试，地图节点判定
	--for i, id in ipairs(TheWorld.topology.ids) do
	--    print(i, id, TheWorld.topology.nodes[i].area)
	--end
	--处于火象羊地皮上时逐渐升温直到50℃
    inst:DoPeriodicTask(1, function(inst)
        if inst:HasTag("playerghost") then return end
        if inst.components.temperature == nil then return end

        local x, y, z = inst.Transform:GetWorldPosition()
        if TheWorld.Map:GetTileAtPoint(x, y, z) ~= WORLD_TILES.FIRE_ARIES then return end

        local cur = inst.components.temperature:GetCurrent()
		local rate = inst.components.temperature.rate
        if cur < TUNING.MOD_MUKURO.ZODIAC.aries.turf_template then
            inst.components.temperature:SetTemperature(math.min(TUNING.MOD_MUKURO.ZODIAC.aries.turf_template, cur + math.abs(rate)))
        end
    end)


	local old_onload = inst.OnLoad
    inst.OnLoad = function(inst, data, ...)

		if inst.components.drownable ~= nil and InOcean(inst) then
        	inst.components.drownable.enabled = false
        end

        if old_onload ~= nil then
            old_onload(inst, data, ...)
        end

		-- 装备了护符且在海上进入游泳
        inst:DoTaskInTime(0, function(inst)
            local inv = inst.components.inventory
            local equipped = inv ~= nil and inv:EquipHasTag("mukuro_zodiac_capricorn")
            local in_ocean = InOcean(inst)
		
            if equipped and in_ocean and not inst:HasTag("playerghost")
                and (inst.components.rider == nil or not inst.components.rider:IsRiding())
                and (inst.components.health == nil or not inst.components.health:IsDead())
                and (inst.sg.currentstate == nil or inst.sg.currentstate.name ~= "mukuro_swim")
                then
                inst.sg:GoToState("mukuro_swim")
            end
        end)
    end
end)
--||||||||||||||||||||||||||||||||||||||||||||||||||
