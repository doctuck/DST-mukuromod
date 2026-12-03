local ModLanguage = TUNING.MUKUROCONFIG.modlanguage

-- 给 followcamera 类添加构造后处理，用于接管室内相机
AddClassPostConstruct("cameras/followcamera", function(self)
    -- 保存原始的 Apply 方法
    local Old_Apply = self.Apply

    -- 重写 Apply 方法
    function self:Apply()
        -- 如果当前处于室内，并且有室内坐标，则使用自定义相机逻辑
        if self.incancerhouse == true and self.mukurocancerhousepos ~= nil then
            -- 强制朝向目标为 0
            self.headingtarget = 0

            -- 俯仰角，约 42.857 度，转换为弧度
            local pitch = 42.857142857143 * DEGREES
            -- 水平朝向角
            local heading = 0
            -- 相机距离目标点的距离
            local distance = 30
            -- 当前相机注视点，从 mukurocancerhousepos 获取
            local currentpos = Vector3(self.mukurocancerhousepos:Get())
            -- 视场角
            local fov = 35
            -- 屏幕水平偏移，这里固定为 0
            local currentscreenxoffset = 0

            -- 相机方向向量分量
            local dx = -math.cos(pitch) * math.cos(heading)
            local dy = -math.sin(pitch)
            local dz = -math.cos(pitch) * math.sin(heading)

            -- 额外的 x、z 偏移
            local xoffs, zoffs = 0, 0

            -- 如果存在相机抖动，则更新抖动偏移
            if self.shake ~= nil then
                local shakeOffset = self.shake:Update(FRAMES)
                if shakeOffset ~= nil then
                    -- 获取右向量，乘以抖动 x 分量
                    local rightOffset = self:GetRightVec() * shakeOffset.x
                    -- 将抖动偏移应用到当前注视点
                    currentpos.x = currentpos.x + rightOffset.x
                    currentpos.y = currentpos.y + rightOffset.y + shakeOffset.y
                    currentpos.z = currentpos.z + rightOffset.z
                else
                    -- 抖动结束，清空
                    self.shake = nil
                end
            end

            -- 如果存在屏幕水平偏移，计算对应的世界偏移
            if currentscreenxoffset ~= 0 then
                local hoffs = 2 * currentscreenxoffset / RESOLUTION_Y
                local magic_number = 1.03
                local screen_heights = math.tan(fov * .5 * DEGREES) * distance * magic_number
                xoffs = -hoffs * math.sin(heading) * screen_heights
                zoffs = hoffs * math.cos(heading) * screen_heights
            end

            -- 设置相机位置：当前注视点减去方向向量乘以距离，再加上偏移
            TheSim:SetCameraPos(
                currentpos.x - dx * distance + xoffs,
                currentpos.y - dy * distance,
                currentpos.z - dz * distance + zoffs
            )
            -- 设置相机方向
            TheSim:SetCameraDir(dx, dy, dz)

            -- 计算右方向（heading + 90 度）
            local right = (heading + 90) * DEGREES
            local rx = math.cos(right)
            local ry = 0
            local rz = math.sin(right)

            -- 通过叉积计算上方向向量
            local ux = dy * rz - dz * ry
            local uy = dz * rx - dx * rz
            local uz = dx * ry - dy * rx

            -- 设置相机上方向
            TheSim:SetCameraUp(ux, uy, uz)
            -- 设置视场角
            TheSim:SetCameraFOV(fov)

            -- 计算监听器距离（负值表示在相机后方一点）
            local listendist = -.1 * distance
            -- 设置音频监听器位置和方向
            TheSim:SetListener(
                dx * listendist + currentpos.x,
                dy * listendist + currentpos.y,
                dz * listendist + currentpos.z,
                dx, dy, dz,
                ux, uy, uz
            )
        else
            -- 不在室内，调用原始相机逻辑
            Old_Apply(self)
        end
    end
end)

-- 当玩家处于房间内时，修改相机
local function OnCameraFocusDirty(inst)
    if ThePlayer ~= nil and inst == ThePlayer then
        -- 如果进入了房屋
        if inst._incancerhouse:value() then
            -- 保存旧的朝向目标
            inst.old_headingtarget = TheCamera.headingtarget
            -- 强制朝向为 0
            TheCamera.headingtarget = 0
            -- 禁用相机控制
            TheCamera.controllable = false
        else
            -- 离开房屋，恢复旧的朝向目标，默认 45
            TheCamera.headingtarget = inst.old_headingtarget or 45
            inst.old_headingtarget = nil
            -- 恢复相机控制
            TheCamera.controllable = true
        end
        -- 更新玩家视野的颜色校正表
        if inst.components.playervision then
            inst.components.playervision:UpdateCCTable()
        end
    end
    --print("相机状态改变:" .. tostring(inst._incancerhouse:value()) .. "和" .. tostring(inst._cancercamera:value()))
end

-- 玩家相机状态改变时
local function OnFocalFocusDirty(inst)
    if ThePlayer ~= nil and inst == ThePlayer then
        -- 如果进入了房屋相机模式
        --print("室内相机状态获取：" .. tostring(inst._cancercamera:value()))
        if inst._cancercamera:value() then
            -- 获取玩家当前位置
            local x, y, z = inst.Transform:GetWorldPosition()
            -- 查找房屋中心点
            local ents = GLOBAL.TheSim:FindEntities(x, y, z, 20, {"mukuro_cancerhouse_centerpoint"})
            for i, v in ipairs(ents) do
                if v then
                    inst.mukuro_cancercamera = v
                    -- 开启室内相机标志
                    TheCamera.incancerhouse = true
                    -- 获取 tile 的世界坐标
                    local x1, y1, z1 = v.Transform:GetWorldPosition()
                    -- 设置相机注视点，y 抬高 1.5
                    TheCamera.mukurocancerhousepos = Vector3(x1, 1.5, z1)
                    break
                end
            end
        else
            -- 关闭室内相机
            TheCamera.incancerhouse = false
            TheCamera.mukurocancerhousepos = nil
            -- 清空记录的 tile
            if inst.mukuro_cancercamera ~= nil then
                inst.mukuro_cancercamera = nil
            end
        end
    end
end

-- 加载时检查玩家是否在房屋内
local function OnFocusCamera(inst)
    --print("玩家加载游戏触发前：" .. tostring(inst._incancerhouse:value()) .. "和" .. tostring(inst._cancercamera:value()))
    -- 获取玩家位置
    local x, y, z = inst.Transform:GetWorldPosition()
    -- 查找附近是否有房屋 tile
    local ents = TheSim:FindEntities(x, y, z, 20, {"mukuro_cancerhouse_centerpoint"})
    if #ents > 0 then
        -- 如果在房屋内，设置网络变量
        if inst._incancerhouse ~= nil then
            inst._incancerhouse:set(true)
        end
        if inst._cancercamera ~= nil then
            inst._cancercamera:set(true)
        end
        -- 禁用地图控制
        if inst.components.playercontroller ~= nil then
            inst.components.playercontroller:EnableMapControls(false)
        end
    --print("玩家加载游戏触发后：" .. tostring(inst._incancerhouse:value()) .. "和" .. tostring(inst._cancercamera:value()))
    end
end

-- 玩家实体初始化后
AddPlayerPostInit(function(inst)
    -- 用于同步室内状态
    inst._incancerhouse = net_bool(inst.GUID, "inst._incancerhouse", "player_in_cancerhouse")
    inst._cancercamera = net_bool(inst.GUID, "inst._cancercamera", "player_change_camera")


    if TheWorld.ismastersim then
        inst:DoTaskInTime(0.8, OnFocusCamera)
    end

    -- 监听网络变量变化
    if not TheNet:GetIsServer() then
        inst:ListenForEvent("player_in_cancerhouse", OnCameraFocusDirty)
        inst:ListenForEvent("player_change_camera", OnFocalFocusDirty)
    end

	inst:DoTaskInTime(0.5, function(inst)
		local inhouse = FindEntity(inst, 30, nil, {"mukuro_cancerhouse_exitdoor"}, nil, nil)
		if inhouse ~= nil and inhouse.prefab == "mukuro_cancerhouse_exitdoor" then
			if inst._incancerhouse ~= nil then
    		    inst._incancerhouse:set_local(false)
				inst._incancerhouse:set(true)
    		end
		end
	end)

end)
--===============================================

-- 判断 z 坐标是否在房屋区域范围内
local function checkz(z)
    if z and z >= 1750 and z <= 2050 then   --这个判定范围要比实际大一点，确保涵盖整个房屋的范围
        return true
    end
    return false
end

-- 判断配方是否在房屋区域内禁止制作
local function checkrecipe(z)
    z = math.abs(z or 0)
    return z >= 1750 and z <= 2050
end

-- 遍历需要限制的配方(禁用薇诺娜的传送装置，木牌传送，懒人传送塔，传送焦点)
for i, v in ipairs{"winona_teleport_pad_item", "homesign", "townportal", "telebase"} do
    local recipe = AllRecipes[v]
    if recipe then
        -- 保存原有的 testfn
        local old = recipe.testfn or nil
        -- 重写 testfn
        recipe.testfn = function(pt, rot, ...)
            -- 如果位置在房屋区域内，禁止制作
            if checkrecipe(pt.z) then
                return false
            end
            -- 否则调用原有逻辑
            if old ~= nil then
                return old(pt, rot, ...)
            end
            return true
        end
    end
end

-- 记录所有已创建的房屋位置和尺寸
local Mukuro_cancerhousees = {}

-- 世界初始化后处理
AddPrefabPostInit("world", function(inst)
    local map = Map
    if map then
        -- 为 Map 添加创建房屋的方法
        map.CreatMukuroHouse = function(self, x, z, house, size)
            Mukuro_cancerhousees[house] = {x, z, size}
        end
        -- 为 Map 添加移除房屋的方法
        map.RemoveMukuroHouse = function(self, house)
            if Mukuro_cancerhousees[house] ~= nil then
                Mukuro_cancerhousees[house] = nil
            end
        end

        local old_IsAboveGroundAtPoint = map.IsAboveGroundAtPoint
        map.IsAboveGroundAtPoint = function(self, x, y, z, ...)
            -- 如果 z 在房屋区域
            if checkz(z) then
                -- 遍历所有已注册房屋
                for k, v in pairs(Mukuro_cancerhousees) do
                    if v[3] ~= nil then
                        -- 有尺寸参数，使用矩形范围判断
                        if z >= v[2] - 6.5 and z <= v[2] + 6.5 and x >= v[1] - 5.5 and x <= v[1] + 5 then
                            return true
                        end
                    else
                        -- 无尺寸参数，使用多边形判断
                        if v and z >= v[2] - 12 and z <= v[2] + 12 and x >= v[1] - 8 and x <= v[1] + 8 then
                            if TheSim:WorldPointInPoly(x, z, {
                                {v[1] - 6.2, v[2] + 10},
                                {v[1] - 6.2, v[2] - 10.6},
                                {v[1] + 7.8, v[2] - 12},
                                {v[1] + 7.8, v[2] + 12}
                            }) then
                                return true
                            end
                        end
                    end
                end
            end
            return old_IsAboveGroundAtPoint(self, x, y, z, ...)
        end

        -- 让地图认为房子区域是地面
        local old_IsVisualGroundAtPoint = map.IsVisualGroundAtPoint
        map.IsVisualGroundAtPoint = function(self, x, y, z, ...)
            if checkz(z) then
                for k, v in pairs(Mukuro_cancerhousees) do
                    if v[3] ~= nil then
                        if z >= v[2] - 6.5 and z <= v[2] + 6.5 and x >= v[1] - 5.5 and x <= v[1] + 5 then
                            return true
                        end
                    else
                        if v and z >= v[2] - 12 and z <= v[2] + 12 and x >= v[1] - 8 and x <= v[1] + 8 then
                            if TheSim:WorldPointInPoly(x, z, {
                                {v[1] - 6.2, v[2] + 10},
                                {v[1] - 6.2, v[2] - 10.6},
                                {v[1] + 7.8, v[2] - 12},
                                {v[1] + 7.8, v[2] + 12}
                            }) then
                                return true
                            end
                        end
                    end
                end
            end
            return old_IsVisualGroundAtPoint(self, x, y, z, ...)
        end

        local old_GetTileCenterPoint = map.GetTileCenterPoint
        map.GetTileCenterPoint = function(self, x, y, z)
            -- 如果 z 在房屋区域，返回对齐到 4 格的中心点
            if checkz(z) then
                return math.floor(x / 4) * 4 + 2, 0, math.floor(z / 4) * 4 + 2
            end
            -- 否则调用原始逻辑
            if z then
                return old_GetTileCenterPoint(self, x, y, z)
            else
                return old_GetTileCenterPoint(self, x, y)
            end
        end
    end

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("mukuro_house_manage")
end)


-- 工具函数：查找某个函数的指定upvalue
local function GetUpvalue(fn, name)
    if type(fn) ~= "function" then return nil end
    for i = 1, math.huge do
        local n, v = debug.getupvalue(fn, i)
        if not n then break end
        if n == name then
            return v, i
        end
    end
    return nil
end
--房屋区域禁止青蛙雨
AddComponentPostInit("frograin", function(self)
    if not TheWorld.ismastersim then return end

    -- 链式查找 local GetSpawnPoint
    local ToggleUpdate = GetUpvalue(self.SetSpawnTimes, "ToggleUpdate")
    if not ToggleUpdate then return end

    local ScheduleSpawn = GetUpvalue(ToggleUpdate, "ScheduleSpawn")
    if not ScheduleSpawn then return end

    local SpawnFrogForPlayer = GetUpvalue(ScheduleSpawn, "SpawnFrogForPlayer")
    if not SpawnFrogForPlayer then return end

    local GetSpawnPoint, idx = GetUpvalue(SpawnFrogForPlayer, "GetSpawnPoint")
    if not GetSpawnPoint or not idx then return end

    local old_GetSpawnPoint = GetSpawnPoint
    local function NewGetSpawnPoint(pt)
        if checkz(pt.z) then
            return nil
        end
        return old_GetSpawnPoint(pt)
    end

    -- 替换 SpawnFrogForPlayer 闭包中对 GetSpawnPoint 的引用
    debug.setupvalue(SpawnFrogForPlayer, idx, NewGetSpawnPoint)
end)
--在房屋区域禁用野火
AddComponentPostInit("burnable", function(self)
    if not TheWorld.ismastersim then
        return
    end

    local old_StartWildfire = self.StartWildfire
    if old_StartWildfire then
        self.StartWildfire = function(self, ...)
            local inst = self.inst
            if inst and inst.Transform then
                local x, y, z = inst.Transform:GetWorldPosition()
                if checkz(z) then
                    return
                end
            end
            return old_StartWildfire(self, ...)
        end
    end
end)

-- 限制传送法杖
AddPrefabPostInit("telestaff", function(inst)
    if inst.components.spellcaster then
        local old = inst.components.spellcaster.CastSpell
        inst.components.spellcaster.CastSpell = function(self, target, pos)
            local caster = inst.components.inventoryitem.owner or target
            if caster then
                local x, y, z = caster.Transform:GetWorldPosition()
                -- 如果施法者在房屋区域，禁止传送并提示
                if checkz(z) then
                    if caster and caster.components.talker then
                        caster.components.talker:Say(ModLanguage and "此区域禁用" or "This area is off-limits!")
                    end
                    return false
                end
            end
            return old(self, target, pos)
        end
    end
end)

-- 使用砂石传送到外面 解除视野锁定
AddPrefabPostInit("townportaltalisman", function(inst)
    if inst.components.teleporter then
        local old = inst.components.teleporter.onActivate
        -- 重写 onActivate
        inst.components.teleporter.onActivate = function(aaa, doer)
            if old ~= nil then old(aaa, doer) end
            if doer and doer:HasTag("player") then
                -- 清除室内状态
                if doer._incancerhouse ~= nil and doer._incancerhouse:value() == true then
                    doer._incancerhouse:set(false)
                end
                if doer._cancercamera ~= nil and doer._cancercamera:value() == true then
                    doer._cancercamera:set(false)
                end
                -- 恢复地图控制
                if doer.components.playercontroller ~= nil then
                    doer.components.playercontroller:EnableMapControls(true)
                end
            end
        end
    end
end)

-- playercontroller 组件后处理
AddComponentPostInit("playercontroller", function(self)
    local oldEnableMapControls = self.EnableMapControls
    -- 重写 EnableMapControls
    function self:EnableMapControls(val)
        -- 如果在室内且尝试开启地图控制，直接返回
        if self.ismastersim and val then
            if self.inst._cancercamera ~= nil and self.inst._cancercamera:value() == true then
                return
            end
        end
        oldEnableMapControls(self, val)
    end
end)

-- 室内颜色校正表，使用原版 identity 颜色立方体
local CANCERHOUSE_COLOR = {
    day = "images/colour_cubes/identity_colourcube.tex",
    dusk = "images/colour_cubes/identity_colourcube.tex",
    night = "images/colour_cubes/identity_colourcube.tex",
    full_moon = "images/colour_cubes/identity_colourcube.tex",
}

-- playervision 组件后处理
AddComponentPostInit("playervision", function(self)
    local old_UpdateCCTable = self.UpdateCCTable
    function self:UpdateCCTable()
        old_UpdateCCTable(self)
        -- 如果当前没有颜色校正表
        if self.currentcctable == nil then
            -- 如果在室内，使用室内颜色校正
            if self.inst._incancerhouse ~= nil and self.inst._incancerhouse:value() == true then
                self.currentcctable = CANCERHOUSE_COLOR
                self.inst:PushEvent("ccoverrides", CANCERHOUSE_COLOR)
            else
                self.inst:PushEvent("ccoverrides", nil)
            end
        end
    end
end)

-- 房子里面不会潮湿
AddComponentPostInit("moisture", function(self)
    local old = self.GetMoistureRate
    function self:GetMoistureRate()
        -- 如果世界没有下雨，湿度变化为 0
        if not TheWorld.state.israining then
            return 0
        end
        -- 如果在室内，湿度变化为 0
        if self.inst._incancerhouse ~= nil and self.inst._incancerhouse:value() == true then
            return 0
        end
        return old(self)
    end
end)

-- areaaware 组件处理
AddComponentPostInit("areaaware", function(self)
    local old = self.UpdatePosition
    function self:UpdatePosition(x, y, z, ...)
        -- 如果在房屋区域，重置区域信息
        if checkz(z) then
            self.lastpt.x, self.lastpt.z = x, z
            if self.current_area_data ~= nil then
                self.current_area = -1
                self.current_area_data = nil
                self.inst:PushEvent("changearea", self:GetCurrentArea())
            end
            return
        end
        return old(self, x, y, z, ...)
    end
end)

-- 房屋区域不生成鸟
AddComponentPostInit("birdspawner", function(self)
    local old_GetSpawnPoint = self.GetSpawnPoint
    function self:GetSpawnPoint(pt)
        -- 如果在房屋区域，不生成鸟
        if checkz(pt.z) then
            return nil
        else
            return old_GetSpawnPoint(self, pt)
        end
    end
end)

--房屋区域不会有蚁狮地陷坑洞
AddComponentPostInit("sinkholespawner", function(self)
    local old_SpawnSinkhole = self.SpawnSinkhole
    function self:SpawnSinkhole(spawnpt)
        --如果属于房屋建造的区域，直接返回
        if checkz(spawnpt.z) then
            return
        end

        -- 不在保护区附近，交给原函数处理
        return old_SpawnSinkhole(self, spawnpt)
    end
end)



--室内走路音效
local Old_PlayFootstep = GLOBAL.PlayFootstep
GLOBAL.PlayFootstep = function(inst, volume, ispredicted, ...)
    -- 如果在室内相机模式，播放木板脚步声
    if inst and inst._cancercamera ~= nil and inst._cancercamera:value() == true then
        local sound = inst.SoundEmitter
        if sound ~= nil then
            sound:PlaySound(
                inst.sg ~= nil and inst.sg:HasStateTag("running") and "dontstarve/movement/run_woods" or "dontstarve/movement/walk_woods"
                ..
                (
                    (inst:HasTag("smallcreature") and "_small") or
                    (inst:HasTag("largecreature") and "_large" or "")
                ),
                nil,
                volume or 1,
                ispredicted
            )
        end
    else
        -- 否则调用原始逻辑
        Old_PlayFootstep(inst, volume, ispredicted, ...)
    end
end

-- 清除雪覆盖的辅助函数
local Old_MakeSnowCovered = GLOBAL.MakeSnowCovered
local function ClearSnowCoveredPristine(inst)
    inst.AnimState:ClearOverrideSymbol("snow", "snow", "snow")
    inst:RemoveTag("SnowCovered")
    inst.AnimState:Hide("snow")
end
GLOBAL.MakeSnowCovered = function(inst, ...)
    Old_MakeSnowCovered(inst, ...)
    inst:DoTaskInTime(0, function()
        if inst.Transform ~= nil then
            local x, y, z = inst.Transform:GetWorldPosition()
            -- 如果在房屋区域，清除雪覆盖
            if checkz(z) then
                ClearSnowCoveredPristine(inst)
            end
        end
    end)
end

-- 引入玩家通用扩展
local ex_fns = require "prefabs/player_common_extensions"
local old_Ghost = ex_fns.OnRespawnFromGhost
ex_fns.OnRespawnFromGhost = function(inst, data)
    old_Ghost(inst, data)
    inst:DoTaskInTime(12 * FRAMES, function()
        if inst.mukuro_cancercamera == nil then
            local x, y, z = inst.Transform:GetWorldPosition()
            local ents = GLOBAL.TheSim:FindEntities(x, y, z, 20, {"mukuro_cancerhouse_centerpoint"})
            for i, v in ipairs(ents) do
                if v then
                    -- 如果在房屋内，恢复室内状态
                    if inst._incancerhouse ~= nil then
                        inst._incancerhouse:set(true)
                    end
                    if inst._cancercamera ~= nil then
                        inst._cancercamera:set(true)
                    end
                    if inst.components.playercontroller ~= nil then
                        inst.components.playercontroller:EnableMapControls(false)
                    end
                    break
                end
            end
        end
    end)
end



local old_update = {rain = nil, caverain = nil, snow = nil}
local emitters = GLOBAL.EmitterManager
local oldPostUpdate = emitters.PostUpdate or nil
function emitters:PostUpdate(...)
    -- 遍历所有无限生命周期的发射器
    for inst, data in pairs(self.awakeEmitters.infiniteLifetimes) do
        -- 如果是雨、洞穴雨或雪
        if (inst.prefab == "rain" or inst.prefab == "caverain" or inst.prefab == "snow") and data.updateFunc ~= nil then
            if old_update[inst] == nil then
                old_update[inst] = data.updateFunc
            end
            local x, y, z = inst.Transform:GetWorldPosition()
            -- 如果在房屋区域，将 updateFunc 替换为空函数，停止粒子更新
            if checkz(z) then
                data.updateFunc = function(...) end
            else
                data.updateFunc = old_update[inst]
            end
        end
    end
    -- 调用原始 PostUpdate
    if oldPostUpdate ~= nil then
        oldPostUpdate(emitters, ...)
    end
end

--房屋区域禁止出现闪电，但保留雷声制造室外打雷的效果
local function IsInNoLightningZone(x, y, z)
    if not checkz(z) then
        return false
    end

    for _, v in pairs(Mukuro_cancerhousees) do
        if v[3] ~= nil then
            if z >= v[2] - 6.5 and z <= v[2] + 6.5 and x >= v[1] - 5.5 and x <= v[1] + 5 then
                return true
            end
        else
            if z >= v[2] - 12 and z <= v[2] + 12 and x >= v[1] - 8 and x <= v[1] + 8 then
                if TheSim:WorldPointInPoly(x, z, {
                    {v[1] - 6.2, v[2] + 10},
                    {v[1] - 6.2, v[2] - 10.6},
                    {v[1] + 7.8, v[2] - 12},
                    {v[1] + 7.8, v[2] + 12}
                }) then
                    return true
                end
            end
        end
    end

    return false
end

AddPrefabPostInit("lightning", function(inst)

    local x, y, z = inst.Transform:GetWorldPosition()
    if IsInNoLightningZone(x, y, z) then
        -- 闪电动画透明度归零
        inst.AnimState:SetAddColour(1,1,1,0)
         --保险起见，实体缩放也缩小至最小
        inst.Transform:SetScale(0, 0, 0)
    end
end)


--改一下从出口离开时的变化
AddComponentPostInit("teleporter", function(self)
	local old_ReceivePlayer = self.ReceivePlayer
	function self:ReceivePlayer(doer, source, skiptime)
		old_ReceivePlayer(self,doer,source,skiptime)
		if self.inst:HasTag("mukuro_cancerhouse_exitdoor") and doer then
			local x,y,z = doer.Transform:GetWorldPosition()
			local ents = TheSim:FindEntities(x, y, z, 20, {"mukuro_cancerhouse_exitdoor"})
			if # ents > 0 then	--能找到就没事，返回原逻辑
				return
			end

			doer:SnapCamera()
			doer:ScreenFade(true,1)
			if doer._cancercamera ~= nil then
    		    doer._cancercamera:set(false)
    		end
    		if doer._incancerhouse ~= nil then
    		    doer._incancerhouse:set(false)
    		end
			if doer.components.playercontroller ~= nil then
				doer.components.playercontroller:EnableMapControls(true)
			end
			for k,v in pairs(Ents) do
				if v:HasTag("multiplayer_portal") then
					x, y, z  = v.Transform:GetWorldPosition()
					doer.Physics:Teleport(x, 0, z)
					break
				end
			end
		end
	end
end)
