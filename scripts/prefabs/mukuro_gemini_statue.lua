local assets =
{
    Asset("ANIM", "anim/blueprint_sketch.zip"),
    Asset("ANIM","anim/mukuro_geministatue_marble.zip"),
    Asset("IMAGE", "images/inventoryimages/mukuro_geministatue_sketch.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_geministatue_sketch.xml"),
    Asset("IMAGE", "images/inventoryimages/mukuro_geministatue.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_geministatue.xml"),
}

local prefabs = {}

local function sketchfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("blueprint_sketch")
    inst.AnimState:SetBuild("blueprint_sketch")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("_named")
    inst:AddTag("sketch")

    MakeInventoryFloatable(inst, "med", nil, 0.75)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:RemoveTag("_named")

    inst:AddComponent("named")              --可被命名的
    inst.components.named:SetName(subfmt(STRINGS.NAMES.SKETCH, { item = STRINGS.NAMES.MUKURO_GEMINISTATUE }))

    inst:AddComponent("inspectable")        --可被检查

    inst:AddComponent("inventoryitem")      --可放入物品栏
    inst.components.inventoryitem.imagename = "mukuro_geministatue_sketch"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_geministatue_sketch.xml"

    inst:AddComponent("erasablepaper")      --可擦除

    inst:AddComponent("fuel")           --燃料组件
    inst.components.fuel.fuelvalue = TUNING.SMALL_FUEL


    inst.GetRecipeName = function() return "mukuro_geministatue_builder" end
    inst.GetSpecificSketchPrefab = function() return "mukuro_geministatue_sketch" end

    MakeHauntableLaunch(inst)

    return inst
end


local function onequip(inst,owner)
    owner.AnimState:ClearOverrideSymbol("swap_body")              --装备前清空通道
    owner.AnimState:OverrideSymbol("swap_body", inst.prefab .. "_marble", "swap_body")
end
local function onunequip(inst, owner)
    local player_build = owner.AnimState:GetBuild() --用作保险，确保卸下时会使用原本的材质包(含皮肤)，而不是只能使用默认材质包
    owner.AnimState:ClearOverrideSymbol("swap_body")
    owner.AnimState:OverrideSymbol("swap_body", player_build, "swap_body")
end

local function onbuiltfn(inst, builder)
    local prototyper = builder.components.builder.current_prototyper
    local base_ingredient = prototyper.components.pickable.caninteractwith and prototyper.components.pickable.product or nil

    if base_ingredient ~= nil and prototyper.components.pickable ~= nil and prototyper.components.prototyper ~= nil then
        prototyper.components.pickable:SetUp(inst.prefab, 1000000)
        prototyper.components.pickable:Pause()
        prototyper.AnimState:ClearOverrideSymbol("cutstone01")
        prototyper.AnimState:ClearOverrideSymbol("swap_body")
        prototyper.AnimState:OverrideSymbol("swap_body", "mukuro_geministatue_marble", "swap_body")

        prototyper.components.prototyper.trees.SCULPTING = TECH.SCULPTING_ONE.SCULPTING

        inst:Remove()
    end

end
local function onworkfinished(inst)
    inst.SoundEmitter:PlaySound("dontstarve/wilson/rock_break")
    inst.components.lootdropper:DropLoot()
    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("stone")
    inst:Remove()
end

local function MakeBecamePlayerCallback(inst, userid)
    local key = tostring(userid) .. "_respawn"

    return function(player, data)
        if player == nil or not player:HasTag("playerghost") then
            return
        end

        local onlycount = inst.components.mukuro_upgrade:GetLevel(key)
        --print("玩家" .. tostring(userid) .. "的剩余复活次数为：" .. tostring(onlycount))

        if onlycount and onlycount > 0 then
            SendModRPCToClient(GetClientModRPC("mukuro", "mukuroshow_respawnbtn"), player.userid, player)
        else
            -- 次数耗尽，移除监听并清理
            local uid = tostring(userid)
            local record = inst.respawnplayer and inst.respawnplayer[uid]
            if record ~= nil then
                if record.player ~= nil and record.player:IsValid() and record.recallfn ~= nil then
                    inst:RemoveEventCallback("ms_becameghost", record.recallfn, record.player)
                end
                inst.respawnplayer[uid] = nil
            end
        end
    end
end

local function EnsureRespawnListener(inst, userid)
    local key = tostring(userid)
    inst.respawnplayer = inst.respawnplayer or {}
    if inst.respawnplayer[key] == nil then
        inst.respawnplayer[key] = {}
    end

    local record = inst.respawnplayer[key]

    -- 移除旧监听
    if record.player ~= nil and record.player:IsValid() and record.recallfn ~= nil then
        inst:RemoveEventCallback("ms_becameghost", record.recallfn, record.player)
    end
    record.player = nil
    record.recallfn = nil

    -- 找玩家
    local player = nil
    for _, p in pairs(AllPlayers) do
        if tostring(p.userid) == key then
            player = p
            break
        end
    end
    if player == nil then
        return
    end

    local recallfn = MakeBecamePlayerCallback(inst, key)
    record.player = player
    record.recallfn = recallfn
    inst:ListenForEvent("ms_becameghost", recallfn, player)
end

local function onrespawnplayer(inst, data)
    if data == nil or data.doer == nil then
        return
    end
    local userid = tostring(data.doer.userid)
    inst.respawnplayer = inst.respawnplayer or {}
    inst.respawnplayer[userid] = inst.respawnplayer[userid] or {}

    EnsureRespawnListener(inst, userid)
end

local function onsave(inst, data)
    local ids = {}
    if inst.respawnplayer ~= nil then
        for userid, _ in pairs(inst.respawnplayer) do
            table.insert(ids, userid)
        end
    end
    data.respawnplayer_ids = ids
end

local function onload(inst, data)
    inst.respawnplayer = {}
    if data ~= nil and data.respawnplayer_ids ~= nil then
        for _, userid in pairs(data.respawnplayer_ids) do
            inst.respawnplayer[tostring(userid)] = {}
        end
    end

    inst:DoTaskInTime(0, function()
        for userid, _ in pairs(inst.respawnplayer) do
            EnsureRespawnListener(inst, userid)
        end
    end)
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeHeavyObstaclePhysics(inst, 0.6)
    inst:SetPhysicsRadiusOverride(0.6)

    inst.AnimState:SetBank("mukuro_geministatue_marble")
    inst.AnimState:SetBuild("mukuro_geministatue_marble")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("heavy")                --重物
    inst:AddTag("structure")            --建筑
    inst:AddTag("antlion_sinkhole_blocker") --免疫蚁狮陷坑带来的破坏(此标签不移除蚁狮地裂的特效，只是建筑本身不会被破坏而已)
    inst:AddTag("mukuro_geministatue")  --物品识别标签

    inst.gymweight = 4      --这个参数似乎是实体称重或放健身房时的提供重量

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")   --可检查

    inst:AddComponent("heavyobstaclephysics")       --重物碰撞
    inst.components.heavyobstaclephysics:SetRadius(0.6)

    inst:AddComponent("submersible")    --可沉水打捞

    inst:AddComponent("inventoryitem")      --可放入物品栏
    inst.components.inventoryitem.imagename = "mukuro_geministatue"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_geministatue.xml"
    inst.components.inventoryitem.cangoincontainer = false  --不进常规容器（即只能装备栏）
    inst.components.inventoryitem:SetSinks(true)    --设置true可以落水，掉海里直接消失。

    inst:AddComponent("equippable")                        --可装备的
    inst.components.equippable.equipslot = EQUIPSLOTS.BODY --装备在身体部位
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT     --装备时的移动速度为重物的移动速度（）85%

    inst:AddComponent("workable")   --可被工作的
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)  --被锤子工作
    inst.components.workable:SetWorkLeft(10)            --默认状态下需要几次才能破坏
    inst.components.workable:SetOnFinishCallback(onworkfinished)    --被破坏后的回调函数

    inst:AddComponent("lootdropper")        --可掉落物品
    inst.components.lootdropper:SetLoot({"marble"}) --固定掉落一块大理石

    --inst:AddComponent("hauntable")      --可被作祟的
    --inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)  --只能被作祟一次（注：本雕塑的复活功能不从这里走）

    inst:AddComponent("mukuro_upgrade")
    --inst.components.mukuro_upgrade:SetUpgrade({["respawn"] = 0}, nil, 6)  --拥有respawn类型的物品可以升级，最多六次
    inst:ListenForEvent("geministatue_respawn_addcount", onrespawnplayer)    --给予雕像对应星石后的回调函数

    inst.respawnplayer = {}
    inst:ListenForEvent("ms_playerjoined", function(world, player)
        local key = tostring(player.userid)
        if inst.respawnplayer[key] then
            EnsureRespawnListener(inst, key)
        end
    end, TheWorld)

    inst.OnSave = onsave
    inst.OnLoad = onload

    inst.OnBuiltFn = onbuiltfn

    return inst
end




return Prefab("mukuro_geministatue_sketch", sketchfn, assets),
    Prefab("mukuro_geministatue", fn, assets, prefabs)