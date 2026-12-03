local assets = {
    Asset("ANIM", "anim/mukuro_eloah.zip"),                      --放地上的动画
    Asset("IMAGE", "images/inventoryimages/mukuro_eloah.tex"),   --基础形态贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_eloah.xml"),
    Asset("ANIM", "anim/mukuro_release.zip"),                    --放形态的build
    Asset("IMAGE", "images/inventoryimages/mukuro_release.tex"), --放形态贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_release.xml"),
    Asset("ANIM", "anim/eloah_ui_1x1.zip"),                      --存放物品的容器边框
    Asset("IMAGE", "images/mukuro_slots/mukuro_slots.tex"),      --容器贴图
    Asset("ATLAS", "images/mukuro_slots/mukuro_slots.xml"),
}

local prefabs = {}


local function OnBlocked(owner, data, inst)
    if data ~= nil and not data.redirected then
        SpawnPrefab("bramblefx_armor"):SetFXOwner(owner) --采用荆棘外壳的形式反伤
    end
end
local function resistfreeze(inst, coldness, freezetime, nofreeze)
    return true
end
local function DoGetGem(inst, owner, item)
    if owner == nil then return end
    if inst.current_gem == item then return end  --已经应用过相同物品，不改变增益
    inst.current_gem = item

    --TheNet:Announce("玩家修改增益"..tostring(item.prefab))

    if item.prefab == "redgem" then     --红宝石
        --免疫火焰伤害，拥有保暖效果
        if owner.components.health ~= nil then
            owner.components.health.externalfiredamagemultipliers:SetModifier(inst, 0)  --只受到原伤害 0% 的伤害
        end
        if inst.components.insulator == nil then
            inst:AddComponent("insulator")       --气温绝缘组件
        end
        inst.components.insulator:SetInsulation(TUNING.INSULATION_LARGE)--隔离240
        inst.components.insulator:SetWinter()                   --隔离冬季（保暖效果）

    elseif item.prefab == "bluegem" then    --蓝宝石
        --免疫冻结，200%防水
        if owner.components.freezable ~= nil then
            owner.components.freezable:SetRedirectFn(resistfreeze)
        end
        if inst.components.waterproofer == nil then
            inst:AddComponent("waterproofer")
        end
        inst.components.waterproofer:SetEffectiveness(2)

    elseif item.prefab == "orangegem" then  --橙宝石
        --不会被雷劈(不是免疫闪电伤害)，被攻击时反伤
        inst.components.equippable.insulated = true
        inst:ListenForEvent("attacked", inst.onblocked, owner)

    elseif item.prefab == "yellowgem" then  --黄宝石
        --增加固定幸运值，提供光照
        if inst.components.luckitem == nil then
            inst:AddComponent("luckitem")
        end
        inst.components.luckitem:SetEquippedLuck(6)
        if inst.Light then inst.Light:Enable(true) end

    elseif item.prefab == "greengem" then   --绿宝石
        --建造消耗减半，工作效率翻倍
        if owner.components.builder ~= nil then
            owner.components.builder.ingredientmod = 0.5
        end
        if owner.components.workmultiplier == nil then
            owner:AddComponent("workmultiplier")
        end
       owner.components.workmultiplier:AddMultiplier(ACTIONS.CHOP, 2, inst) --砍树效率翻倍（斧头）
       owner.components.workmultiplier:AddMultiplier(ACTIONS.MINE, 2, inst) --挖矿效率翻倍（鹤嘴锄）
       owner.components.workmultiplier:AddMultiplier(ACTIONS.HAMMER, 2, inst)   --敲击效率翻倍（锤子）
       --owner.components.workmultiplier:AddMultiplier(ACTIONS.DIG, 2, inst)  --挖掘?叉地？效率翻倍

    elseif item.prefab == "purplegem" then  --紫宝石
        --获得固定位面防御，且免疫怪物带来的理智流失(无视疯狂光环)
        if inst.components.planardefense == nil then
            inst:AddComponent("planardefense")
        end
        inst.components.planardefense:SetBaseDefense(TUNING.MOD_MUKURO.mukuro_eloah.spaborb) --设置基础位面防御
        owner.components.sanity.neg_aura_mult = 0   --不受怪物的理智流失

    elseif item.prefab == "mukuro_tiphereth" or item.prefab == "mukuro_kaitul" then   --六喰的灵结晶和反灵结晶
        --采集、钓鱼、烹饪有概率获得双倍
        owner:AddTag("mukuro_picker_double")     --因为该内容需要hook，因此给玩家添加临时标签，具体由hook_mukuro.lua执行
    end
end


local function  DoLoseGem(inst, owner, item)
    if owner == nil then return end
    --if inst.current_gem ~= item then return end
    inst.current_gem = nil
    --TheNet:Announce("玩家移除增益"..tostring(item.prefab))
    
    if item.prefab == "redgem" then     --红宝石
        if owner.components.health ~= nil then
            owner.components.health.externalfiredamagemultipliers:RemoveModifier(inst)  --移除免疫火焰的效果
        end
        if inst.components.insulator ~= nil then
            inst:RemoveComponent("insulator")       --移除绝缘组件
        end

    elseif item.prefab == "bluegem" then    --蓝宝石
        --不再免疫冻结，也不再具有防水效果
        if owner.components.freezable ~= nil then
            owner.components.freezable:SetRedirectFn(nil)
        end
        if inst.components.waterproofer ~= nil then
            inst:RemoveComponent("waterproofer")
        end

    elseif item.prefab == "orangegem" then  --橙宝石
        --取消不会被雷劈(不是免疫闪电伤害)，被攻击时不再反伤
        inst.components.equippable.insulated = true
        inst:RemoveEventCallback("attacked", inst.onblocked, owner)

    elseif item.prefab == "yellowgem" then  --黄宝石
        --删除幸运值，关闭光照
        if inst.components.luckitem ~= nil then
            inst.components.luckitem:SetEquippedLuck(0)
            inst:RemoveComponent("luckitem")
        end
        if inst.Light then inst.Light:Enable(false) end

    elseif item.prefab == "greengem" then   --绿宝石
        --建造消耗不再减半，工作效率恢复
        if owner.components.builder ~= nil then
            owner.components.builder.ingredientmod = 1
        end
        --if owner.components.workmultiplier == nil then
        --    owner:AddComponent("workmultiplier")
        --end
        owner.components.workmultiplier:RemoveMultiplier(ACTIONS.CHOP,   inst) --砍树效率（斧头）
        owner.components.workmultiplier:RemoveMultiplier(ACTIONS.MINE,   inst) --挖矿效率（鹤嘴锄）
        owner.components.workmultiplier:RemoveMultiplier(ACTIONS.HAMMER, inst) --敲击效率（锤子）

    elseif item.prefab == "purplegem" then  --紫宝石
        if inst.components.planardefense ~= nil then
            inst.components.planardefense:SetBaseDefense(0) --设置基础位面防御
            inst:RemoveComponent("planardefense")
        end
        owner.components.sanity.neg_aura_mult = 1

    elseif item.prefab == "mukuro_tiphereth" or item.prefab == "mukuro_kaitul" then   --六喰的灵结晶和反灵结晶
        --移除采集、钓鱼、烹饪概率双倍
        owner:RemoveTag("mukuro_picker_double")     --因为该内容需要hook，因此给玩家添加临时标签，具体由hook_mukuro.lua执行
    end
end

--基础形态需要变换的通道
local basic_symbol = { "arm_lower", "arm_upper", "arm_upper_skin", "foot", "hairpigtails", "hand", "headbase",
    "headbase_hat", "leg", "torso", "swap_body" }
--放形态需要变换的通道
local shifururu_symbol = { "arm_lower", "arm_upper", "arm_upper_skin", "foot", "hair_hat", "hairpigtails", "hand",
    "headbase", "headbase_hat", "leg", "torso", "swap_body" }

local function onequip(inst, owner)
    if inst.mode == "basic" then
        for _, s in pairs(basic_symbol) do
            owner.AnimState:ClearOverrideSymbol(s)              --装备前清空通道
            owner.AnimState:Hide("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, inst.prefab, s)   --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
        inst.components.equippable:SetPreventUnequipping(false) --确定是否禁止卸下
    elseif inst.mode == "shifururu" then
        for _, s in pairs(shifururu_symbol) do
            owner.AnimState:ClearOverrideSymbol(s)                 --装备前清空通道
            owner.AnimState:Show("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, "mukuro_release", s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
        inst.components.equippable:SetPreventUnequipping(true)     --确定是否禁止卸下
        --else    --仅调试使用
        --    TheNet:Say("物品mode属性获取错误")
        --    print("mukuro_eloah物品mode属性获取错误")
    end

    if inst.components.container ~= nil then       --开启容器
        local item = inst.components.container:GetItemInSlot(1)
        if item ~= nil then
            DoGetGem(inst, owner, item)
        end
        inst.components.container:Open(owner)
    end

    --修改为飞行物理
    if owner.components.drownable then
        owner.components.drownable.enabled = false
    end
	if owner.Physics ~= nil then
    	owner.Physics:SetCollisionGroup(COLLISION.FLYERS)
    	owner.Physics:SetCollisionMask(
    	    TheWorld:CanFlyingCrossBarriers() and COLLISION.GROUND or COLLISION.WORLD,
    	    COLLISION.FLYERS
    	)
	end
end

local function onunequip(inst, owner)
    local player_build = owner.AnimState:GetBuild() --用作保险，卸下时会使用原本的材质包(含皮肤)，而不是只能使用默认材质包

    if inst.mode == "basic" then
        for _, s in pairs(basic_symbol) do
            owner.AnimState:ClearOverrideSymbol(s)             --装备前清空通道
            owner.AnimState:OverrideSymbol(s, player_build, s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    elseif inst.mode == "shifururu" then
        for _, s in pairs(shifururu_symbol) do
            owner.AnimState:ClearOverrideSymbol(s)             --装备前清空通道
            owner.AnimState:Hide("HAIR_HAT")
            owner.AnimState:OverrideSymbol(s, player_build, s) --OverrideSymbol(oldsymbol, newbuild, newsymbol)参数1是替换的动画部件(通道)，2是使用的动画(材质包)，3是替换的新部件(通道)
        end
    end

    if inst.components.container ~= nil then       --关闭容器
        local pst_item = inst.components.container:GetItemInSlot(1)
        if pst_item ~= nil then
            DoLoseGem(inst, owner, pst_item)    --卸下时先让对应增益失效，再关闭容器，避免未装备时依然提供增益
        end
        inst.components.container:Close(owner)
    end

    --卸下时恢复原物理
    if owner.components.drownable then
        owner.components.drownable.enabled = true
    end
	if owner.Physics ~= nil then
    	owner.Physics:SetCollisionGroup(COLLISION.CHARACTERS)
    	owner.Physics:SetCollisionMask(
    	    COLLISION.WORLD,
    	    COLLISION.OBSTACLES,
    	    COLLISION.SMALLOBSTACLES,
    	    COLLISION.CHARACTERS,
    	    COLLISION.GIANTS
    	)
	end
end

--捡起时（拿在手上时也会调用该函数）
local function OnPickup(inst, owner, src_pos)
    if inst.components.container ~= nil then
        inst.components.container:Close(owner)
    end
end
-- 扔下来时
local function OnDropped(inst)
    inst.Light:Enable(false)		--关闭光源,避免有人往里面塞黄宝石后卸下永亮光源
end

-- 容器打开时回调
local function onopen(inst)
    inst.SoundEmitter:PlaySound("dontstarve/wilson/chest_open")
end
-- 容器关闭时回调
local function onclose(inst)

    inst.SoundEmitter:PlaySound("dontstarve/wilson/chest_close")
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
    inst.entity:AddTransform()              --添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()              --添加动画状态
    inst.entity:AddSoundEmitter()           --添加声音组件
    inst.entity:AddNetwork()                --加入服务器
    inst.entity:AddLight()                  --拥有光源

    MakeInventoryPhysics(inst)              --可物理模拟（如果没有这个，则无法进行相关action）
    MakeInventoryFloatable(inst, "small")   --可漂浮

    inst.AnimState:SetBank("mukuro_eloah")  --地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_eloah") --地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation("idle")    --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名
    inst.AnimState:SetScale(1.3, 1.3, 1.3)  --动画放大倍率


    inst:AddTag("warable")			--该物品属于衣服
	inst:AddTag("clothing")			--该物品属于衣服
    inst:AddTag("mukuro_eloah")		--神威灵装·六番
    inst:AddTag("nosteal")			--不可被偷

    inst.Light:SetFalloff(0.98)			--光源衰减，取值(0.05~1)，衰减越高，光线传播距离越短小
    inst.Light:SetIntensity(0.9)		--光源强度，取值(0~1)
    inst.Light:SetRadius(6)				--光源半径
    inst.Light:Enable(false)			--初始设置为关
    inst.Light:SetColour(180 / 255, 195 / 255, 50 / 255)--光源颜色

    inst.entity:SetPristine()        --同步初始化

    if not TheWorld.ismastersim then --主客机划分
        return inst
    end

    inst:AddComponent("inspectable")   --可检查

    inst:AddComponent("inventoryitem") --可放入背包
    inst.components.inventoryitem.imagename = "mukuro_eloah"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_eloah.xml"
	inst.components.inventoryitem.keepondeath = true			--死亡不掉落灵装
    inst.components.inventoryitem:SetOnPickupFn(OnPickup)       --拾起时调用对应函数
    inst.components.inventoryitem:SetOnDroppedFn(OnDropped)     --掉落时调用对应函数
    inst.components.inventoryitem:SetSinks(false)          --设置true可以落水，掉海里直接消失。

    inst:AddComponent("equippable")                        --可装备的
    inst.components.equippable.equipslot = EQUIPSLOTS.BODY --装备在身体部位
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable:SetPreventUnequipping(false)                              --不禁止卸下
    inst.components.equippable.walkspeedmult = TUNING.MOD_MUKURO.mukuro_eloah.speed      --装备时的移动速度 120%
    inst.components.equippable.dapperness = TUNING.MOD_MUKURO.mukuro_eloah.dappnerss     --每分钟恢复6理智
    inst.components.equippable.spireng = TUNING.MOD_MUKURO.mukuro_eloah.recoverreiryouku --每分钟恢复6灵力
    inst.components.equippable.restrictedtag = "mukuro"                                  --限制仅拥有标签的玩家可装备

    inst:AddComponent("armor")                                                           --护甲组件
    --inst.components.armor:InitIndestructible(TUNING.MOD_MUKURO.mukuro_eloah.absorb)      --60%保护度，且无限耐久
    inst.components.armor:InitCondition(TUNING.MOD_MUKURO.mukuro_eloah.maxcondition, TUNING.MOD_MUKURO.mukuro_eloah.absorb)    --设置耐久值和保护度


    inst:AddComponent("container")                                                       --容器组件
    inst.components.container:WidgetSetup("mukuro_eloah")                                --设置容器UI名(与预设物的名字相同时不需要客户端注册)
    inst.components.container.onopenfn = onopen                                          --打开时调用函数
    inst.components.container.onclosefn = onclose                                        --关闭时调用函数

    --inst:AddComponent("mukuro_savemoddata") --用于绑定动作用，无其他意义

    inst:ListenForEvent("itemget",function (inst, data) --根据放入的不同宝石获取对应能力 data = { slot = in_slot, item = item, src_pos = src_pos }
        local equiped = inst.components.equippable:IsEquipped() --必须装备时放入才行，物品栏内放入虽然能监听到此事件，但不会提供增益
        local owner = inst.components.inventoryitem and inst.components.inventoryitem.owner or nil
        if data ~= nil and equiped == true then
            DoGetGem(inst, owner, data.item)
        end
    end)
    inst:ListenForEvent("itemlose", function (inst, data)
        local owner = inst.components.inventoryitem and inst.components.inventoryitem.owner or nil
        if data ~= nil then
            DoLoseGem(inst, owner, data.prev_item)   --宝石离开时失去对应能力 data = { slot = slot, prev_item = item }
        end
    end)


    inst.current_item = nil
    inst.mode = "basic" --默认情况下为基础款

    inst.OnEquip = onequip
    inst.OnUnEquip = onunequip

    inst.onblocked = function(owner, data)  OnBlocked(owner, data, inst) end

    inst.OnSave = function(inst, data)
        data.mode = inst.mode
    end

    inst.OnLoad = function(inst, data)
        if data and data.mode then
            inst.mode = data.mode
        end

        inst:DoTaskInTime(0.5, function() --延迟半秒，确保能获取到玩家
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
