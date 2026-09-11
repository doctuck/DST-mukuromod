local assets = {
    Asset("ANIM", "anim/mukuro_eloah.zip"),                    --放地上的动画
    Asset("IMAGE", "images/inventoryimages/mukuro_eloah.tex"), --基础形态贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_eloah.xml"),
    Asset("ANIM", "anim/mukuro_release.zip"),                   --放形态的build
    Asset("IMAGE", "images/inventoryimages/mukuro_release.tex"), --放形态贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_release.xml"),
}

local prefabs = {}

--基础形态需要变换的通道
local basic_symbol = {"arm_lower", "arm_upper", "arm_upper_skin", "foot", "hairpigtails", "hand", "headbase", "headbase_hat", "leg", "torso","swap_body"}
--放形态需要变换的通道
local shifururu_symbol = {"arm_lower", "arm_upper", "arm_upper_skin", "foot", "hair_hat", "hairpigtails", "hand", "headbase", "headbase_hat", "leg", "torso", "swap_body"}

local function onequip(inst, owner)

    if inst.mode == "basic" then
        for _, s in pairs(basic_symbol) do
            owner.AnimState:ClearOverrideSymbol(s) --装备前清空通道
            owner.AnimState:Hide("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, inst.prefab, s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    elseif inst.mode == "shifururu" then
        for _, s in pairs(shifururu_symbol) do
            owner.AnimState:ClearOverrideSymbol(s) --装备前清空通道
            owner.AnimState:Show("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, "mukuro_release", s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    --else    --仅调试使用
    --    TheNet:Say("物品mode属性获取错误")
    --    print("mukuro_eloah物品mode属性获取错误")
    end

    --修改为飞行物理
    if owner.components.drownable then
        owner.components.drownable.enabled = false
    end
    owner.Physics:SetCollisionGroup(COLLISION.FLYERS)
    owner.Physics:SetCollisionMask(
        TheWorld:CanFlyingCrossBarriers() and COLLISION.GROUND or COLLISION.WORLD,
		COLLISION.FLYERS
	)
    

end

local function onunequip(inst, owner)
    local player_build = owner.AnimState:GetBuild() --用作保险，卸下时会使用原本的材质包(含皮肤)，而不是只能使用默认材质包

    if inst.mode == "basic" then
        for _, s in pairs(basic_symbol) do
            owner.AnimState:ClearOverrideSymbol(s) --装备前清空通道
            owner.AnimState:OverrideSymbol(s, player_build, s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    elseif inst.mode == "shifururu" then
        for _, s in pairs(shifururu_symbol) do
            owner.AnimState:ClearOverrideSymbol(s) --装备前清空通道
            owner.AnimState:Hide("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, player_build, s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    end


    --卸下时恢复原物理
    if owner.components.drownable then
        owner.components.drownable.enabled = true
    end
    owner.Physics:SetCollisionGroup(COLLISION.CHARACTERS)
    owner.Physics:SetCollisionMask(
        COLLISION.WORLD,
		COLLISION.OBSTACLES,
		COLLISION.SMALLOBSTACLES,
		COLLISION.CHARACTERS,
		COLLISION.GIANTS
	)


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
    inst.entity:AddNetwork()                  --加入服务器

    MakeInventoryPhysics(inst)                --可物理模拟（如果没有这个，则无法进行相关action）
    MakeInventoryFloatable(inst, "small")     --可漂浮

    inst.AnimState:SetBank("mukuro_eloah")  --地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_eloah") --地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation("idle")      --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名


    inst:AddTag("warable")                    --该物品属于衣服
    inst:AddTag("mukuro_eloah")               --神威灵装·六番
    inst:AddTag("nosteal")                    --不可被偷

    inst.entity:SetPristine()                 --同步初始化

    if not TheWorld.ismastersim then          --主客机划分
        return inst
    end

    inst:AddComponent("inspectable")          --可检查

    inst:AddComponent("inventoryitem")        --可放入背包
    inst.components.inventoryitem.imagename = "mukuro_eloah"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_eloah.xml"
    inst.components.inventoryitem:SetSinks(false) --设置true可以落水，掉海里直接消失。
    
    inst:AddComponent("equippable")           --可装备的
    inst.components.equippable.equipslot = EQUIPSLOTS.BODY --装备在身体部位
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable:SetPreventUnequipping(false)         --不禁止卸下
    inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_eloah.speed     --装备时的移动速度 120%
    inst.components.equippable.dapperness = TUNING.MOD_MUKURO.mukuro_eloah.dappnerss     --每分钟恢复6理智
    inst.components.equippable.spireng = TUNING.MOD_MUKURO.mukuro_eloah.recoverreiryouku     --每分钟恢复6灵力
    inst.components.equippable.restrictedtag = "mukuro"   --限制仅拥有标签的玩家可装备

    inst:AddComponent("armor")                              --护甲组件
    inst.components.armor:InitIndestructible(TUNING.MOD_MUKURO.mukuro_eloah.absorb)           --60%保护度，且无限耐久
    inst:AddComponent("planardefense")                      --位面防御组件
    inst.components.planardefense:SetBaseDefense(TUNING.MOD_MUKURO.mukuro_eloah.spaborb)        --基础位面防御

    inst.mode = "basic"     --默认情况下为基础款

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
            if inst.mode == "shifururu" then
                inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_release.xml"
                inst.components.inventoryitem.imagename = "mukuro_release"
            else
                inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_eloah.xml"
                inst.components.inventoryitem.imagename = "mukuro_eloah"
            end
            if owner and inst.components.equippable:IsEquipped() then
                onequip(inst, owner)
            end
        end)

    end


    return inst
end


return Prefab("mukuro_eloah", fn, assets, prefabs)