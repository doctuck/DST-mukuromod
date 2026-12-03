--资源加载
local assets = {
    Asset("ANIM", "anim/mukuro_michael_fx.zip"), --特效动画
	Asset("ANIM", "anim/mukuro_low_absorb.zip")
}

--添加预制物的预制物
local prefabs = {}

-- 把表序列化为 "key=val;key=val" 形式的字符串
local function SerializeUpgrade(tbl)
    local parts = {}
    for k, v in pairs(tbl) do
        parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
    end
    return table.concat(parts, ";")
end

--把字符串反序列化为表
local function DeserializeUpgrade(str)
    local result = {}
    if str == nil or str == "" then
        return result
    end
    for entry in string.gmatch(str, "([^;]+)") do
        local k, v = entry:match("^([^=]+)=(.*)$")
        if k ~= nil then
            local n = tonumber(v)
            if n ~= nil then
                result[k] = n
            end
        end
    end
    return result
end

local function onhit(inst, attacker, target)
    local fx = SpawnPrefab("michael_shatter_fire")
    fx.Transform:SetPosition(target.Transform:GetWorldPosition())

    inst:DoTaskInTime(2/30, inst.Remove)
end


--抛射的光球
local function fnproj()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst, nil, nil)
    RemovePhysicsColliders(inst)

    inst.AnimState:SetBank("michael_beam")
    inst.AnimState:SetBuild("mukuro_michael_fx")
    inst.AnimState:PlayAnimation("attack_proj")

    inst.Transform:SetEightFaced()      --设置八面朝向

    inst:AddTag("FX")                --该预制物是特效
    inst:AddTag("NOCLICK")           --该特效预制物不可被点击
    inst:AddTag("mukuro_michael_fx2") --添加标签用于检索和判断

	inst.persists = false
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("projectile")
    inst.components.projectile:SetSpeed(100)
    inst.components.projectile:SetOnHitFn(onhit)
    inst.components.projectile:SetLaunchOffset(Vector3(0.5, 0, 0))

    return inst
end

--从天而降的冲击波
local function fnlight()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()
    inst.entity:AddPhysics()

    --MakeInventoryPhysics(inst)
    --MakeInventoryFloatable(inst, nil, nil)
    --RemovePhysicsColliders(inst)
    inst.Physics:ClearCollisionMask()
    inst.Physics:SetSphere(1)

    inst.AnimState:SetBank("michael_beam")
    inst.AnimState:SetBuild("mukuro_michael_fx")
    inst.AnimState:PlayAnimation("attack_ground")

    inst.Transform:SetNoFaced()      --设置无面朝向

    inst:AddTag("FX")                --该预制物是特效
    inst:AddTag("NOCLICK")           --该特效预制物不可被点击
    inst:AddTag("mukuro_michael_fx1") --添加标签用于检索和判断

	inst.persists = false
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    return inst
end

--花瓣投射
local function fnflower()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst, nil, nil)
    RemovePhysicsColliders(inst)

    inst.AnimState:SetBank("michael_beam")
    inst.AnimState:SetBuild("mukuro_michael_fx")
    inst.AnimState:PlayAnimation("attack_flower_proj")
    
    inst.Transform:SetNoFaced()      --设置无面朝向
    --inst.Transform:SetEightFaced()    --设置八面朝向
    --inst.AnimState:SetOrientation(1)
    --inst.Transform:SetScale(3, 1, 1)

    inst:AddTag("FX")                --该预制物是特效
    inst:AddTag("NOCLICK")           --该特效预制物不可被点击
    inst:AddTag("mukuro_michael_flowerpro") --添加标签用于检索和判断

	inst.persists = false
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("projectile")
    inst.components.projectile:SetSpeed(60)
    inst.components.projectile:SetOnHitFn(onhit)
    inst.components.projectile:SetLaunchOffset(Vector3(0, 0, 0))

    return inst
end

--爆炸火花
local function fnfirefx()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()
    inst.entity:AddPhysics()

    --MakeInventoryPhysics(inst)
    --MakeInventoryFloatable(inst, nil, nil)
    --RemovePhysicsColliders(inst)
    inst.Physics:ClearCollisionMask()
    inst.Physics:SetSphere(1)

    inst.AnimState:SetBank("michael_beam")
    inst.AnimState:SetBuild("mukuro_michael_fx")
    inst.AnimState:PlayAnimation("channel_loop")

    inst.Transform:SetNoFaced()      --设置无面朝向

    inst:AddTag("FX")                --该预制物是特效
    inst:AddTag("NOCLICK")           --该特效预制物不可被点击
    inst:AddTag("michael_shatter_fire") --添加标签用于检索和判断

	inst.persists = false
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoTaskInTime(0.4, inst.Remove)

    return inst
end

local function lowabsorbfn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
	inst.entity:AddPhysics()

	inst.Physics:ClearCollisionMask()	--清除物理碰撞

	inst.AnimState:SetBank("mukuro_low_absorb")
    inst.AnimState:SetBuild("mukuro_low_absorb")
    inst.AnimState:PlayAnimation("idle_loop", true)
	inst.AnimState:SetLayer(LAYER_WORLD)		--图层设置(详见官方data/scripts/constants.lua的全局变量)
    inst.AnimState:SetSortOrder(4) 				--图层排序，用于相同层级时的判断,0表示最底层

	inst:AddTag("FX")				--该预制物是特效
    inst:AddTag("NOCLICK")			--该特效预制物不可被点击
    inst:AddTag("buff_lowabsorb")	--添加标签用于检索和判断

	inst.entity:SetPristine()
	if not TheWorld.ismastersim then
        return inst
    end

	--玩家离开世界时，移除该特效
	--inst:ListenForEvent("ms_playerdespawn", function()
    --    inst:Remove()
    --end, TheWorld)

	return inst
end

--爆炸白光
local function bowfxfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()
    inst.entity:AddPhysics()

    --MakeInventoryPhysics(inst)
    --MakeInventoryFloatable(inst, nil, nil)
    --RemovePhysicsColliders(inst)
    inst.Physics:ClearCollisionMask()
    inst.Physics:SetSphere(1)

    inst.AnimState:SetBank("michael_beam")
    inst.AnimState:SetBuild("mukuro_michael_fx")
    inst.AnimState:PlayAnimation("scorpio_hit_fx")

    inst.Transform:SetNoFaced()      --设置无面朝向

    inst:AddTag("FX")                --该预制物是特效
    inst:AddTag("NOCLICK")           --该特效预制物不可被点击
    inst:AddTag("michael_shatter_lunar") --添加标签用于检索和判断

	inst.persists = false
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoTaskInTime(0.4, inst.Remove)

    return inst
end


return Prefab("mukuro_michael_fx1", fnlight, assets, prefabs),
    Prefab("mukuro_michael_fx2", fnproj, assets, prefabs),
    Prefab("mukuro_michael_flowerpro", fnflower, assets, prefabs),
    Prefab("michael_shatter_fire", fnfirefx, assets, prefabs),
	Prefab("mukuro_low_absorb", lowabsorbfn, assets),
	Prefab("mukuro_scorpio_bowfx", bowfxfn, assets)
