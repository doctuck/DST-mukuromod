--资源加载
local assets = {
    Asset("ANIM", "anim/mukuro_michael.zip"),					--放地上的动画
    Asset("ANIM", "anim/swap_mukuro_michael.zip"),				--拿在手上的动画
    Asset("IMAGE", "images/inventoryimages/mukuro_michael.tex"),--贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_michael.xml"),
	Asset("ANIM", "anim/spell_icons_michael.zip"),				--技能图标动画
}

local prefabs = {"mukuro_michael_bundle"} --预设物的预设物

local SetupSpell = require("util/michael_skills").SetupSpell

--刷新武器伤害
local function flushdamage(inst)
    --更新武器伤害
    if inst.components.weapon ~= nil and inst.components.mukuro_upgrade ~= nil then
        local new_damage = 0
        for _,L in pairs(inst.components.mukuro_upgrade.upgrade) do
            new_damage = new_damage + L
        end
        inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damage + new_damage)
    end

	if inst.components.inventoryitem ~= nil and inst.components.inventoryitem:GetGrandOwner() ~= nil then
		--非六喰玩家装备固定 17 攻击力
		if not inst.components.inventoryitem:GetGrandOwner():HasTag("mukuro") then
			inst.components.weapon:SetDamage(17)
		end
	end
end

--懒人魔杖闪现（微调版）
local function onblink(staff, pos, caster)
    if caster then
		--反正总要消耗一种，精灵使用消耗灵力，其他人无法使用
		if caster.components.spiritual_energy then
			caster.components.spiritual_energy:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.rataibu.blink)
		elseif caster.components[caster.prefab .. "_reiryoku"] then
			caster.components[caster.prefab .. "_reiryoku"]:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.rataibu.blink)
        end
    end
end

local function onequip(inst, owner)
    --解决技能表延迟的问题（仅限“杖”模式，因为“戟”模式无法卸下，自然不会触发）
    if inst._updatespells ~= nil then
        inst._updatespells:set(not inst._updatespells:value())  --翻转bool型网络变量
    end

    if inst.mode == "staff" or inst.mode == nil then
        owner.AnimState:ClearOverrideSymbol("swap_object")
        owner.AnimState:OverrideSymbol("swap_object", "swap_mukuro_michael", "swap_michael_staff")
        --inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damage)
        flushdamage(inst)
        inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.range)
        inst.components.weapon:SetProjectile("mukuro_michael_flowerpro")    --攻击时生成抛射物
        inst.components.equippable:SetPreventUnequipping(false) --确定是否禁止卸下
        inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_michael.defaultspeed
        if inst.components.planardamage then
            inst:RemoveComponent("planardamage")
        end
    elseif inst.mode == "spear" then
        owner.AnimState:ClearOverrideSymbol("swap_object")
        owner.AnimState:OverrideSymbol("swap_object", "swap_mukuro_michael", "swap_michael_spear")
        inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damagespear)
        inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.rangespear)
        inst.components.weapon:SetProjectile(nil)    --攻击时不生成抛射物
        inst.components.equippable:SetPreventUnequipping(true) --确定是否禁止卸下
        inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_speed  --修改装备能增幅的移速
        if not inst.components.planardamage then
            inst:AddComponent("planardamage")
        end
        inst.components.planardamage:SetBaseDamage(TUNING.MOD_MUKURO.mukuro_michael.planardamage)
    end

	--装备时，若“开”技能大于10级，则添加懒人法杖的短距离传送能力
	if inst.components.mukuro_upgrade and owner:HasTag("doctuckos_mod_elf") then
		local staff_level = inst.components.mukuro_upgrade:GetLevel("rataibu") or 0
		if staff_level >= 10 then
			if inst.components.blinkstaff == nil then
				inst:AddComponent("blinkstaff")
			end
    		inst.components.blinkstaff:SetFX("sand_puff_large_front", "sand_puff_large_back")
    		inst.components.blinkstaff.onblinkfn = onblink
		end
	end
    
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end
local function onunequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_object")
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")

	if inst.components.blinkstaff ~= nil then
		inst:RemoveComponent("blinkstaff")
	end
end

--捡起时
local function OnPickup(inst, owner, src_pos)
    if inst.Light ~= nil then
        inst.Light:Enable(false)
    end
end
--掉落时
local function OnDropped(inst)
    if inst.Light ~= nil then
        inst.Light:Enable(true)
    end
end

--攻击时造成群攻
local function onattack(inst, attacker, target)
    if target == nil then return end    --无目标不执行

    local weapon = attacker and attacker.components.combat:GetWeapon()  --直接用inst似乎也可以
    local ix, iy, iz = attacker.Transform:GetWorldPosition()
    local tx, ty, tz = target.Transform:GetWorldPosition()

    if not attacker:HasTag("Time_to_Shifururu") then  --未处于“放”形态则返回，不造成群攻
        return
    end

    --AOE范围攻击
    local exclude_tags = { "INLIMBO", "companion", "wall", "abigail", "shadowminion", "player" }  --需要排除的标签
    --local ents = TheSim:FindEntities(tx, ty, tz, 6, { "_combat" }, exclude_tags, nil)    --查找范围内的实体
    attacker.components.combat:DoAreaAttack(target, 6, weapon, nil, nil, exclude_tags)
    --在目标位置生成一个群攻特效
    local aoefx = SpawnPrefab("deer_fire_charge")
    aoefx.Transform:SetPosition(tx, ty, tz)
    aoefx.AnimState:SetScale(4,4,4)          --放大倍率
    aoefx.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround) --设置方向地面定向，将特效贴地
    aoefx.AnimState:PlayAnimation("blast")
    aoefx:DoTaskInTime(1.2, aoefx.Remove)
end


local function fn()
    local inst = CreateEntity() --定义 inst变量 指代 创建实体函数

    --/////////////////////////////////////////////////////////////////////////////////////////
    --//Entity组件是在主客机端都会运行的，这部分组件必须写在网络代码片段的上面，包含以下内容：
    --//Transform：变换组件，控制Prefab的位置、方向、缩放等等。
    --//AnimState：动画组件，控制Prefab的材质(Build)，动画集合(Bank)和动画播放(Animation)。
    --//Phiysics：物理组件，控制Prefab的物理行为，比如速度，碰撞类型等等。
    --//Light：光照组件，添加该组件可使得Prefab成为一个光源。
    --//Network：网络组件，添加与否决定了一个Prefab在主机上生成时，是否会被客户端“看”到。
    --//MapEntity：地图实体组件，使用该组件可以为Prefab在小地图上创建一个图标。
    --//SoundEmitter：声音组件，控制Prefab的声音集合和播放。
    --//添加一个Entity组件的代码是inst.entity:AddXXX()
    --/////////////////////////////////////////////////////////////////////////////////////////
    inst.entity:AddTransform()                --添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()                --添加动画状态
    --inst.entity:AddSoundEmitter()     --添加声音组件
    inst.entity:AddMiniMapEntity()            --具有小地图图标
    inst.entity:AddNetwork()                  --加入服务器

    MakeInventoryPhysics(inst)                --可物理模拟（如果没有这个，则无法进行相关action）
    MakeInventoryFloatable(inst, "small")     --可漂浮

    inst.AnimState:SetBank("mukuro_michael")  --地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_michael") --地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation("idle")      --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名


    inst:AddTag("weapon")                     --武器
    inst:AddTag("nosteal")                    --不可被偷
    inst:AddTag("mukuro_michael")             --封解主
    inst:AddTag("spacestaff")                 --空间法杖
    inst:AddTag("sticky_weapon")              --不脱手的武器

    inst.MiniMapEntity:SetIcon("mukuro_michael.tex")   --添加小地图图标

    inst.entity:AddLight()                 --添加光源组件
    inst.Light:SetFalloff(0.4)              --光源衰减，取值(0.05~1)，衰减越高，光线传播距离越短小
    inst.Light:SetIntensity(0.6)           --光源强度，取值(0~1)
    inst.Light:SetRadius(0.2)              --光源半径,0.6个单位=1码
    inst.Light:Enable(false)               --初始设置为关
    inst.Light:SetColour(180 / 255, 195 / 255, 50 / 255)--光源颜色

    inst.entity:SetPristine()                 --同步初始化

    SetupSpell(inst)                          --导入技能

    if not TheWorld.ismastersim then          --主客机划分
        return inst
    end

    inst.mode = "staff"             -- 武器形态，初始化为杖形态

    inst:AddComponent("inspectable")   --可检查

    inst:AddComponent("inventoryitem") --可放入物品栏
    inst.components.inventoryitem.imagename = "mukuro_michael"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_michael.xml"
	inst.components.inventoryitem.keepondeath = true			--死亡不掉落 封解主
    inst.components.inventoryitem:SetOnPickupFn(OnPickup)       --拾起时调用对应函数
    inst.components.inventoryitem:SetOnDroppedFn(OnDropped)     --掉落时调用对应函数
    inst.components.inventoryitem:SetSinks(false) --设置true可以落水，掉海里直接消失。

    inst:AddComponent("equippable")     --可装备组件
	inst.components.equippable.equipslot = EQUIPSLOTS.HANDS --装备在手部部位
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_michael.defaultspeed  --装备时的移动速度
    inst.components.equippable:SetPreventUnequipping(false)         --不禁止卸下
    --inst.components.equippable.restrictedtag = "mukuro"   --限制仅拥有标签的玩家可装备

    inst:AddComponent("weapon")     --武器组件
    inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damage)   --设置初始伤害
    inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.range)
    inst.components.weapon:SetOnAttack(onattack)
    --inst.components.weapon:SetProjectile("mukuro_michael_flowerpro")    --攻击时生成抛射物
    --inst.components.weapon:SetOnProjectileLaunch(function(inst, attacker, target) --抛射物投出前触发的函数
    --end)


    inst:AddComponent("mukuro_upgrade") --升级组件
    inst.components.mukuro_upgrade:SetUpgrade({["rataibu"] = 0, ["seguva"] = 0, ["heresu"] = 0, ["shifururu"] = 0}, nil, 20)
    inst:ListenForEvent("michael_update",function (inst, data)
        if inst._updatespells ~= nil then
            inst._updatespells:set(not inst._updatespells:value())  --翻转bool型网络变量
        end
		if inst.mode == "staff" then
        	flushdamage(inst)
		end
    end)


    inst.OnEquip = onequip
    inst.OnUnEquip =  onunequip

    inst.OnSave = function (inst, data)
        data.mode = inst.mode
    end

    inst.OnLoad = function(inst, data)
        if data and data.mode then
            inst.mode = data.mode
        end

        inst:DoTaskInTime(0.5, function()   --延迟半秒，确保能获取到玩家
            --载入游戏时，如果上一次退出游戏时装备了该物品，则恢复装备的状态
            local owner = inst.components.inventoryitem.owner
            if inst.mode == "spear" then
                --inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_michael.xml"
                inst.components.inventoryitem.imagename = "mukuro_michael_spear"
            else
                inst.components.inventoryitem.imagename = "mukuro_michael"
            end
            if owner and inst.components.equippable:IsEquipped() then
                onequip(inst, owner)
            end
        end)

    end

    MakeHauntableLaunch(inst) --可被鬼魂作祟并能够弹起来
    return inst
end
return Prefab("mukuro_michael", fn, assets, prefabs)
