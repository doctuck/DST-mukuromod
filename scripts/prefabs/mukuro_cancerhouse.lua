
local assets={
    Asset("ANIM", "anim/mukuro_cancerhouse.zip"),
    Asset("IMAGE", "images/map_icons/map_mukuro_cancerhouse.tex"),
    Asset("ATLAS", "images/map_icons/map_mukuro_cancerhouse.xml"),
    
}

local prefabs = {
    "collapse_small",   --建造完成时的特效
    --"mukuro_cancerhousebase"
}


--传送门激活时调用的函数
local function OnActivate(inst, doer, migration_data)
    if doer:HasTag("player") then
        local other = inst.components.teleporter.targetTeleporter   --组件的该属性由teleporter:Target设置
        if other ~= nil then
            DeleteCloseEntsWithTag({"WORM_DANGER"}, other, 15)  --移除传送终点半径15码内带有该标签的实体
        end
        --暂时禁用地图
        if doer.components.playercontroller ~= nil then
            doer.components.playercontroller:EnableMapControls(false)
        end
        --设置玩家的状态为室内
        if doer._incancerhouse  ~= nil then
            doer._incancerhouse:set_local(false)
            doer._incancerhouse:set(true)
        end
       --暂时禁止开口
        if doer.components.talker ~= nil then
            doer.components.talker:ShutUp()
        end
        --没有虫洞免疫标签则扣除理智
        if doer.components.sanity ~= nil and not doer:HasTag("nowormholesanityloss") and not inst.disable_sanity_drain then
            doer.components.sanity:DoDelta(-TUNING.SANITY_MED)
        end

    end
    --print("激活入口时，玩家的: " .. tostring(doer._incancerhouse:value()) .. tostring(doer._cancercamera:value()))
end

--每次传送完于最近的传送门触发该函数
local function OnDoneTeleporting(inst, obj)
    --让玩家稍微偏移一下，避免出现在不可到达的地方
    if obj ~= nil and obj.Transform then
        local pos = obj:GetPosition()
        local offset = FindWalkableOffset(pos, math.random() * TWOPI, 4, 10)
        if offset ~= nil then
            pos.x = pos.x + offset.x
            pos.z = pos.z + offset.z
        end
        if obj.Physics ~= nil then
            obj.Physics:Teleport(pos.x, pos.y, pos.z)
        elseif obj.Transform ~= nil then
            obj.Transform:SetPosition(pos.x, pos.y, pos.z)
        end
    end
    --如果地图仍然禁用，则恢复
    if obj.components.playercontroller ~= nil then
        obj.components.playercontroller:EnableMapControls(true)
    end
    --print("传送结束出现在入口坐标时，玩家的._incancerhouse = " .. tostring(obj._incancerhouse:value()))

    --if obj ~= nil and obj:HasTag("player") then
    --    obj:DoTaskInTime(1, function ()
    --        obj.components.talker:Say(STRINGS.CHARACTERS.GENERIC.ANNOUNCE_MUKURO_RATAIBU_PORTAL)
    --    end)
    --end
end


local function onremove(inst)
    local pos = inst:GetPosition()
    
    if pos == nil then
        for k, v in pairs(Ents) do  --从所有实体中搜索
            if v:HasTag("multiplayer_portal") then  --找到绚丽之门
                pos = v:GetPosition()
            end
        end
    end
    --如果连绚丽之门都找不到，那只能设为原点了
    if pos == nil then
        pos = Vector3(0, 0, 0)
    end

    --如果依然存在传送终点(闭技能移除的会释放传送终点，确保内部物品不清除)
    if inst.components.teleporter and inst.components.teleporter.targetTeleporter ~= nil then
        local target = inst.components.teleporter.targetTeleporter
        local tx, ty, tz = target.Transform:GetWorldPosition()
        local ents = TheSim:FindEntities(tx, 0, tz, 20, nil, { "INLIMBO" }, nil) --排除不再地图上的实体（隐藏的或在容器里的）
        --
        for i, v in ipairs(ents) do
            --传送终点附近的玩家或唯一性物品或者有生命组件的(自身被移除时，如果房子里还有玩家)
            if v:HasTag("player") or v:HasTag("irreplaceable") or v.components.health ~= nil then
                --将玩家传送到自身这边或者绚丽之门或者地图坐标原点
                if v.Physics ~= nil then
                    v.Physics:Teleport(pos.x, pos.y, pos.z)
                elseif v.Transform ~= nil then
                    v.Transform:SetPosition(pos.x, pos.y, pos.z)
                end
                if inst._cancercamera ~= nil then
                    inst._cancercamera:set(false)
                end
                if inst._incancerhouse ~= nil then
                    inst._incancerhouse:set(false)
                end
                --恢复可以地图控制的功能
                if v.components.playercontroller ~= nil then
                    v.components.playercontroller:EnableMapControls(true)
                end
            --如果终点附近有可工作组件，则将其摧毁
            elseif v.components.workable ~= nil then
                v.components.workable:Destroy(v)
            --如果有新鲜度组件，就强制腐烂
            elseif v.components.perishable ~= nil then
                v.components.perishable:SetPercent(0)
            --如果有耐久次数组件，则使其消耗完毕
            elseif v.components.finiteuses ~= nil then
                v.components.finiteuses:SetPercent(0)
            --如果有燃料(时间型耐久)组件，则燃料全部消耗
            elseif v.components.fueled ~= nil then
                v.components.fueled:SetPercent(0)
            --如果有潮湿度组件，则使其完全潮湿
            elseif v.components.moisture ~= nil then
                v.components.moisture:SetPercent(1)
            end
        end
        TheWorld:DoTaskInTime(0.5, function(world)
            --找到传送终点附近（真实房子地点）的物品
            local ents2 = TheSim:FindEntities(tx, 0, tz, 20)
            for i, v in ipairs(ents2) do
                --如果是物品，则传送到自身这边或者绚丽之门或者地图坐标原点
                if v and v.components.inventoryitem ~= nil then
                    if v.Physics ~= nil then
                        v.Physics:Teleport(pos.x, pos.y, pos.z)
                    elseif v.Transform ~= nil then
                        v.Transform:SetPosition(pos.x, pos.y, pos.z)
                    end
                    --恢复可以地图控制的功能
                    if v.components.playercontroller ~= nil then
                        v.components.playercontroller:EnableMapControls(true)
                    end
                else
                    --全部找完之后，移除传送终点
                    v:Remove()
                    
                end
            end
        end)
    end
    --inst.house = nil    --释放自身对目标真实房子的绑定（自身被移除时，这条属性改不改都无所谓了）
    TheWorld.components.mukuro_house_manage:RemoveHouse()   --世界对真实位置的管理记录数量减少一个
end

local function ChangeLight(inst)
    if TheWorld:HasTag("cave") or not TheWorld.state.isday then --洞穴一直发光，地上非白天发光
        if not inst.Light:IsEnabled() then
            inst.Light:Enable(true)
        end
    else
        if inst.Light:IsEnabled() then
            inst.Light:Enable(false)
        end
    end
end

--生成房子内饰
local function OnSpawn(inst, data)

    if not TheWorld.components.mukuro_house_manage or TheWorld.components.mukuro_house_manage:IsMax()then
        return
    end
    --获取房子真正想生成的位置
    local x,z = TheWorld.components.mukuro_house_manage:GetPosition()

    --移除目标点半径15码内所有物品(不包含自身底部特效)
    local removeents = TheSim:FindEntities(x, 0, z, 15, nil, {"cancerhousebasefx"}, nil)
    for i,v in ipairs(removeents) do
        v:Remove()
    end

    local house_tile =  SpawnPrefab("mukuro_cancerhouse_centerpoint") --中心点
    house_tile.Transform:SetPosition(x, 0, z)


    local wallpaper = SpawnPrefab("mukuro_cancerhouse_wallpaper")  --墙纸
    wallpaper.Transform:SetPosition(x+1, 0, z)


    local floor = SpawnPrefab("mukuro_cancerhouse_woodfloor") --地板
    floor.Transform:SetPosition(x - 6.2, 0, z + 11.2)


    local light = SpawnPrefab("mukuro_cancerhouse_light")   --天花板上的挂灯
    light.Transform:SetPosition(x, 0, z)

    --自带四锅三冰箱
    local cookpot_1 = SpawnPrefab("cookpot")
    cookpot_1.Transform:SetPosition(x - 4.1, 0, z + 4.3)
    local cookpot_2 = SpawnPrefab("cookpot")
    cookpot_2.Transform:SetPosition(x - 4.1, 0, z + 7.4)
    local cookpot_3 = SpawnPrefab("cookpot")
    cookpot_3.Transform:SetPosition(x - 0.4, 0, z + 4.3)
    local cookpot_4 = SpawnPrefab("cookpot")
    cookpot_4.Transform:SetPosition(x - 0.4, 0, z + 7.4)
    local icebox_1 = SpawnPrefab("icebox")
    icebox_1.Transform:SetPosition(x - 2.8, 0, z + 5.7)
    local icebox_2 = SpawnPrefab("icebox")
    icebox_2.Transform:SetPosition(x - 1.8, 0, z + 5.0)
    local icebox_3 = SpawnPrefab("icebox")
    icebox_3.Transform:SetPosition(x - 1.8, 0, z + 6.3)

    local wallphoto = SpawnPrefab("mukuro_cancerhouse_wallphoto")   --星宫星石展示墙
    wallphoto.Transform:SetPosition(x, 1, z - 9.8)

    local airconditioner = SpawnPrefab("mukuro_cancerhouse_airconditioner") --空调
    airconditioner.Transform:SetPosition(x - 4, 0, z - 8)

    local sofa = SpawnPrefab("mukuro_cancerhouse_sofa") --沙发
    sofa.Transform:SetPosition(x - 4, 0, z - 4.8)

    local exit = SpawnPrefab("mukuro_cancerhouse_exitdoor")     --出口
    exit.Transform:SetPosition(x + 7.5, 0, z + 0.2)

    
    exit.components.teleporter:Target(inst)
    inst.components.teleporter:Target(exit)

    local function addairwall(x,z)
        local wall = SpawnPrefab("mukuro_cancerhouse_airwall") --空气墙
        if wall ~= nil then
            wall.Physics:SetCollides(false)
            wall.Physics:Teleport(x, 0, z)
            wall.Physics:SetCollides(true)
        end
    end
    --行1
    for r1 = -12, 10 do
        addairwall(x - 5, z + r1 + 0.5)
    end

    --行2
    for r2 = -12, 10 do
        addairwall(x + 9, z + r2 + 0.5)
    end

    --列1
    for l1 = -12, 8 do
        addairwall(x + l1 + 0.5, z - 10)
    end
    
    for l2 = -12, 8 do
        addairwall(x + l2 + 0.5, z + 10)
    end 

    inst.house = true
    TheWorld.components.mukuro_house_manage:BuildHouse()
 
end

local function onworkfinished(inst)
    inst.SoundEmitter:PlaySound("dontstarve/wilson/rock_break")
    inst.components.lootdropper:DropLoot()
    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("stone")
    inst:Remove()
end

local function onsave(inst, data)
    data.house = inst.house or nil
end

local function onload(inst, data)
    if data and data.house ~= nil then
        inst.house = data.house
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    inst.Light:SetFalloff(0.6)             --光源衰减，取值(0.05~1)，衰减越高，光线传播距离越短小
    inst.Light:SetIntensity(0.9)           --光源强度，取值(0~1)
    inst.Light:SetRadius(1.2)              --光源半径,0.6个单位=1码
    inst.Light:Enable(false)               --初始设置为关
    inst.Light:SetColour(180 / 255, 195 / 255, 50 / 255)--光源颜色

    MakeObstaclePhysics(inst, 2.4)
    inst.MiniMapEntity:SetIcon("map_mukuro_cancerhouse.tex")

    inst:AddTag("structure")            --建筑
    inst:AddTag("antlion_sinkhole_blocker") --免疫蚁狮陷坑带来的破坏(此标签不移除蚁狮地裂的特效，只是建筑本身不会被破坏而已)
    inst:AddTag("mukuro_cancerhouse")   --物品识别标签


    inst.AnimState:SetBank("mukuro_cancerhouse")
    inst.AnimState:SetBuild("mukuro_cancerhouse")
    inst.AnimState:PlayAnimation("idle")
	inst.AnimState:SetScale(1.5, 1.5, 1.5)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")    --可检查组件

    inst:AddComponent("lootdropper")    --掉落器组件
    local lootprefabnum = {cookiecuttershell = 3, turf_woodfloor = 2, beefalowool = 5, moonrocknugget = 7}
    local loot = {}
    for i, j in pairs(lootprefabnum) do
        for _ = 1, lootprefabnum[i] do
            table.insert(loot, i)
        end
    end
    inst.components.lootdropper:SetLoot(loot) --固定掉落
    

    inst:AddComponent("sanityaura")     --理智光环组件
    inst.components.sanityaura.aura = 300 / 60      --中心点每分钟300点
    inst.components.sanityaura.max_distsq = 8*8      --最大作用范围(半径的平方)
    --inst.components.sanityaura.aurafn = function(inst, observer)    --设置线性衰减
    --    local dist = math.sqrt(observer:GetDistanceSqToInst(inst))
    --    local max_dist = 8
    --    local max_aura = 200 / 60   --正中心200/min（实际应该吃不到，因为有物理碰撞）
    --    if dist >= max_dist then
    --        return 0
    --    end
    --    return max_aura * (1 - dist / max_dist)
    --end


    inst:AddComponent("teleporter")     --传送组件，没有这个进不来也出不去
    inst.components.teleporter.onActivate = OnActivate
    inst.components.teleporter.offset = 0
    inst:ListenForEvent("doneteleporting", OnDoneTeleporting)

    inst:AddComponent("workable")   --可被工作的
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)  --被锤子工作
    inst.components.workable:SetWorkLeft(TUNING.MOD_MUKURO.ZODIAC.cancer.workablecount)            --默认状态下需要几次才能破坏
    inst.components.workable:SetOnFinishCallback(onworkfinished)    --被破坏后的回调函数


    --inst:AddComponent("timer")  --添加计时器组件
    --inst:ListenForEvent("timerdone", TimeDone)

    inst:ListenForEvent("onbuilt", function(inst, data)
        if data ~= nil and data.pos ~= nil then
            local buildfx = Spawn("collapse_small")
            buildfx.Transform:SetPosition(data.pos:Get())
            buildfx:DoTaskInTime(1.2, buildfx.Remove)
        end
    end)

    inst:DoPeriodicTask(0.5, ChangeLight)

    --执行一帧左右让传送终点的真实房子生成
    inst:DoTaskInTime(1/30, function(inst)
        local housebase = SpawnPrefab("mukuro_cancerhousebase") --地面特效补充
        housebase.Transform:SetPosition(inst:GetPosition():Get())
        if not inst.house then  --说明自身没有真实房子存在
            OnSpawn(inst)
        end
    end)

    --在真实房子生成以后，再次检查是否建立了传送
    inst:DoTaskInTime(31/30, function()
        local a = false
        if inst.components.teleporter and inst.components.teleporter.targetTeleporter == nil then
            for k, v in pairs(Ents) do
                if v:HasTag("mukuro_cancerhouse_exitdoor") and v.components.teleporter ~= nil and v.components.teleporter.targetTeleporter == nil then
                    --如果找到的传送终点也没有传送起点，则双方互相绑定
                    inst.components.teleporter:Target(v)
                    v.components.teleporter:Target(inst)
                    a = true
                    break   --成功找到了就中断
                end
            end
            --全都找不到，但自己的属性house却存在，则重新生成
            if a == false and inst.house == true then
                OnSpawn(inst)
            end
        end
    end)

    --监听自身被移除时的事件
    inst:ListenForEvent("onremove", onremove)

    inst.OnSave = onsave
    inst.OnLoad = onload

	MakeHauntableWork(inst)
    MakeLargePropagator(inst)

    return inst
end

local function housebasefn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    inst.AnimState:SetBank("mukuro_cancerhousebase")
    inst.AnimState:SetBuild("mukuro_cancerhouse")
    inst.AnimState:PlayAnimation("baseidle")
    inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)       --图层层级
    inst.AnimState:SetSortOrder(0)    --相同图层时的排序
	inst.AnimState:SetScale(1.4, 1.4, 1.4)

    inst:AddTag("NOCLICK")
	inst:AddTag("NOBLOCK")
    inst:AddTag("FX") --不能加这个，否则不能被封解主一起打包也太奇怪了(已改为父子实体绑定，即便有也可以一同移除)
    inst:AddTag("antlion_sinkhole_blocker")
    inst:AddTag("cancerhousebasefx")    --物品识别标签

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end


    return inst
end

return Prefab("mukuro_cancerhousebase", housebasefn, assets, prefabs),
       Prefab("mukuro_cancerhouse", fn, assets, prefabs)
       