--资源加载
local assets = {
    Asset("ANIM", "anim/mukuro_michael.zip"),                    --放地上的动画
    Asset("ANIM", "anim/swap_mukuro_michael.zip"),               --拿在手上的动画
    Asset("IMAGE", "images/inventoryimages/mukuro_michael.tex"), --贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_michael.xml"),
}

local prefabs = {} --预设物的预设物

local SetupSpell = require("util/michael_skills").SetupSpell

local function onequip(inst, owner)

    if inst.mode == "staff" or inst.mode == nil then
        owner.AnimState:ClearOverrideSymbol("swap_object")
        owner.AnimState:OverrideSymbol("swap_object", "swap_mukuro_michael", "swap_michael")
        inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damage)
        inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.range)
    elseif inst.mode == "spear" then
        owner.AnimState:ClearOverrideSymbol("swap_object")
        owner.AnimState:OverrideSymbol("swap_object", "swap_mukuro_michael", "swap_michael_spear")
        inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damagespear)
        inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.rangespear)
    end
    
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end
local function onunequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_object")
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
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
    inst:AddTag("sticky_weapon")              --不脱手的武器标签

    inst.MiniMapEntity:SetIcon("mukuro_michael.tex")   --添加小地图图标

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
    inst.components.inventoryitem:SetSinks(false) --设置true可以落水，掉海里直接消失。

    inst:AddComponent("equippable")     --可装备组件
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_michael.defaultspeed  --装备时的移动速度
    inst.components.equippable:SetPreventUnequipping(false)         --不禁止卸下
    --inst.components.equippable.restrictedtag = "mukuro"   --限制仅拥有标签的玩家可装备

    inst:AddComponent("weapon")     --武器组件
    inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.mukuro_michael.damage)
    inst.components.weapon:SetRange(TUNING.MOD_MUKURO.mukuro_michael.range)
    --inst.components.weapon:SetProjectile("")    --攻击时生成抛射物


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
