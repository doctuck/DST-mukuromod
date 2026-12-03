local unpack = unpack or table.unpack

local assets = {
    Asset("ANIM", "anim/mukuro_zodiac.zip"),
    Asset("IMAGE", "images/inventoryimages/mukuro_zodiac.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_zodiac.xml"),
}

local prefabs = {}


---@param prefabname string 预设物名
---@param data table 所需的动画和贴图{anim="", imagename=""}
local function common_fn(prefabname, data, prepristine_fn)
    local inst = CreateEntity() --定义 inst变量 指代 创建实体函数

    inst.entity:AddTransform()              --添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()              --添加动画状态
    inst.entity:AddSoundEmitter()           --添加声音组件
    inst.entity:AddNetwork()                --加入服务器
    --inst.entity:AddLight()                  --拥有光源

    MakeInventoryPhysics(inst)              --使用物品物理
    MakeInventoryFloatable(inst, "small")   --可漂浮

    inst.AnimState:SetBank("zodiac")  --地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_zodiac") --地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation(data.anim)    --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名


    inst:AddTag(prefabname)      --物品识别标签

	if prepristine_fn ~= nil then
        prepristine_fn(inst)
    end

    inst.entity:SetPristine()        --同步初始化

    if not TheWorld.ismastersim then --主客机划分
        return inst
    end

    inst:AddComponent("inspectable")   --可检查


    inst:AddComponent("inventoryitem") --可放入背包
    inst.components.inventoryitem.imagename = data.imagename
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_zodiac.xml"
    inst.components.inventoryitem:SetSinks(false)          --设置true可以落水，掉海里直接消失。

    return inst
end

--白羊宫星石：临时提升生命上限，叠层造成真伤，受到致命伤害时仅一次将生命值回满
local function ariesequip(inst, owner)
    inst._hitcount = 0
    if owner ~= nil and owner.components.health ~= nil then
        if owner:IsValid() and not owner.components.health:IsDead() then
        	local old_current = owner.components.health.currenthealth
			local new_max = owner.components.health.maxhealth + TUNING.MOD_MUKURO.ZODIAC.aries.maxhealth
            owner.components.health:SetMaxHealth(new_max)
            owner.components.health:SetVal(math.min(new_max, old_current + TUNING.MOD_MUKURO.ZODIAC.aries.maxhealth), nil, nil)
        end
    end
    if inst._onblocked ~= nil then
        inst:ListenForEvent("onhitother", inst._onblocked, owner) --监听穿戴者攻击时
    end
	if inst.components.fueled ~= nil then
		inst.components.fueled:StartConsuming()
	end
end
local function ariesunequip(inst, owner)

    if owner ~= nil and owner.components.health ~= nil and owner:IsValid() then
        local old_current = owner.components.health.currenthealth
		local new_current = old_current > 50 and old_current - TUNING.MOD_MUKURO.ZODIAC.aries.maxhealth or old_current
        owner.components.health:SetMaxHealth(owner.components.health.maxhealth - TUNING.MOD_MUKURO.ZODIAC.aries.maxhealth)
        owner.components.health:SetVal(new_current, nil, nil)
    end

    if owner ~= nil and inst._onblocked ~= nil then
        inst:RemoveEventCallback("onhitother", inst._onblocked, owner)
    end

    if inst._hitcount ~= 0 then inst._hitcount = 0 end
    if inst._resettask then
        inst._resettask:Cancel()
        inst._resettask = nil
    end

	if inst.components.fueled ~= nil then
        inst.components.fueled:StopConsuming()
    end
end
local function ariesfn()
    local inst = common_fn("mukuro_zodiac_aries", { anim = "aries_idle", imagename = "zodiac_aries" })
    inst:AddTag("amulet")   --护身符

    if not TheWorld.ismastersim then
        return inst
    end

    inst._hitcount = 0

    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.NECK or EQUIPSLOTS.BODY --装备在护身符位置或身体部位
    inst.components.equippable:SetOnEquip(ariesequip)
    inst.components.equippable:SetOnUnequip(ariesunequip)

	inst:AddComponent("fueled")         --可被补充燃料的
    inst.components.fueled.fueltype = FUELTYPE.MAGIC    --此类型意为无法被补充燃料(可以用模组准备的材料作为燃料补充)
    inst.components.fueled:InitializeFuelLevel(TUNING.MOD_MUKURO.ZODIAC.aries.fueltime) --设置最大持续时间，且设置初始获得时为满燃料状态
    inst.components.fueled:SetDepletedFn(inst.Remove)       --燃料消耗完时的回调函数

    inst._onblocked = function(owner, data)
        inst._hitcount = inst._hitcount + 1
        if inst._hitcount > TUNING.MOD_MUKURO.ZODIAC.aries.hitcount then
            inst._hitcount = 0
            --次数达到后，下一次造成额外真伤
            if data ~= nil and data.target ~= nil and data.target.components.health ~= nil and not data.target.components.health:IsDead() then
                data.target.components.health:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.aries.realdamage, nil, nil, nil, nil, true)
            end
        end

        if inst._resettask then
            inst._resettask:Cancel()
            inst._resettask = nil
        end
        inst._resettask = inst:DoTaskInTime(5, function() inst._hitcount = 0 end) --五秒内不攻击则叠加次数清零
    end


    inst.OnSave = function (inst, data)
        data._hitcount = inst._hitcount

    end

    inst.OnLoad = function(inst, data)
        if data and data._hitcount then
            inst._hitcount = data._hitcount
        end

        inst:DoTaskInTime(0.5, function()   --延迟半秒，确保能获取到玩家
            --载入游戏时，如果上一次退出游戏时装备了该物品，则恢复装备的状态
            local owner = inst.components.inventoryitem.owner
            if owner and inst.components.equippable:IsEquipped() then
                --先卸下再重新装备，避免无限叠加生命上限
                ariesunequip(inst, owner)
                ariesequip(inst, owner)
            end
        end)

    end
    return inst
    
end
--白羊宫星石结束


--金牛宫星石：用于召唤皮弗娄牛玩偶·拓尔斯，召唤会消耗一定饥饿值
--皮弗娄牛玩偶：仅能被金牛宫星石召唤出来, 白天和黄昏每2秒自动照料附近区域的农田，包括补充水分以及所需肥料
local function taurusfn()
    local inst = common_fn("mukuro_zodiac_taurus", { anim = "taurus_idle", imagename = "zodiac_taurus" })


    if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("mukuro_zodiac")	--用于绑定动作

    return inst
end
--金牛宫星石结束


--双子宫星石：与雕像建立联系，死亡后持有该星石的玩家可以选择复活至该雕像附近，且复活后拥有5秒无敌
--双头乌鸦雕像：记录与之交互者，当交互者死亡时读取自身留下的交互者复活次数，让玩家在自己身边复活
local function geminifn()
    local inst = common_fn("mukuro_zodiac_gemini", {anim = "gemini_idle", imagename = "zodiac_gemini"})

    if not TheWorld.ismastersim then
        return inst
    end
    inst:AddComponent("mukuro_upgradeable")
    --inst.components.mukuro_upgradeable:Addtype("respawn", 1)

	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_LARGEITEM	--最大堆叠 10 个
    
    return inst
end
--双子宫星石结束


--巨蟹宫星石：选址放在地上，提交建造材料后可生成巨蟹安全屋
--巨蟹安全屋：一间屋子，内部不下雨不下雪不打雷，不会有鸟，也不会被黑暗中的查理袭击，包含4锅3冰箱、空调、星石展示架、沙发等家具
--注：进出巨蟹宫房子都需要消耗理智，免疫虫洞掉理智的可不消耗理智进出
local function OnConstructed(inst, doer)
    local concluded = true
    for i, v in ipairs(CONSTRUCTION_PLANS[inst.prefab] or {}) do
        if inst.components.constructionsite:GetMaterialCount(v.type) < v.amount then
            concluded = false
            break
        end
    end

    --建造材料的数量足够后
    if concluded then
        local x, y, z = inst.Transform:GetWorldPosition()
        local offset = FindWalkableOffset(Vector3(x, y, z), math.random() * TWOPI, 4, 6)
        local players = TheSim:FindEntities(x,y,z, 4, {"player"})
        if next(players) ~= nil then
            x = x + offset.x
            z = z + offset.z
        end
        local thehouse = SpawnPrefab("mukuro_cancerhouse")     --生成巨蟹房子
        thehouse.Transform:SetPosition(x, y, z)
        inst.thehouse = true        --做一个标记，免得重载时又把组件加回来
        --将巨蟹宫星石还到玩家背包中
        if doer.components.inventory then
            doer.components.inventory:GiveItem(inst)
            inst:DoTaskInTime(1, function()
                inst:RemoveTag("constructionsite")
                inst:RemoveComponent("constructionsite")
            end)
        end
    end
end
local function cancerfn()
    local inst = common_fn("mukuro_zodiac_cancer", { anim = "cancer_idle", imagename = "zodiac_cancer" })
    inst:AddTag("zodiac_cancer")    --物品识别标签

    inst:AddTag("constructionsite") --建造点


    if not TheWorld.ismastersim then
        return inst
    end


    inst:AddComponent("constructionsite")
    inst.components.constructionsite:SetConstructionPrefab("construction_container")    --此处使用的预设物可在官方bundle.lua中找到，只是交付窗口的不同而已
    inst.components.constructionsite:SetOnConstructedFn(OnConstructed)  --建造的检查函数


    inst.OnSave = function(inst, data)
        return {
            thehouse = inst.thehouse
        }
    end
    inst.OnLoad = function(inst, data)
        if data ~= nil and data.thehouse ~= nil then
            inst.thehouse = data.thehouse
        end
		inst:DoTaskInTime(1, function()
			if inst.thehouse then
        	    inst:RemoveTag("constructionsite")
        	    inst:RemoveComponent("constructionsite")
			end
		end)
    end

    return inst

end
--巨蟹宫星石结束


--狮子宫星石：装备时不攻击就不会引发仇恨,且可以与部分生物交易
local function leoequip(inst, owner)
    if inst.components.fueled ~= nil then
		inst.components.fueled:StartConsuming()
	end

    -- 装备时主动进行一次清除怪物对某玩家的已有仇恨
    local x, y, z = owner.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, 16, {"_combat"}, {"INLIMBO"}, nil)

    for _, ent in ipairs(ents) do
        if ent.components.combat ~= nil and ent.components.combat.target == owner then
            ent.components.combat:DropTarget()
        end
    end
    --给玩家添加标签，使其可以免疫怪物仇恨
    owner:AddTag("has_zodiac_leo")
    
end
local function leounequip(inst, owner)
    if inst.components.fueled ~= nil then
        inst.components.fueled:StopConsuming()
    end
    --卸下时移除标签，恢复可被怪物仇恨
    owner:RemoveTag("has_zodiac_leo")
end
local function leofn()
    local inst = common_fn("mukuro_zodiac_leo", { anim = "leo_idle", imagename = "zodiac_leo" })
	inst:AddTag("amulet")		--护身符

    if not TheWorld.ismastersim then
        return inst
    end
    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.NECK or EQUIPSLOTS.BODY --装备在护身符位置或身体部位
    inst.components.equippable:SetOnEquip(leoequip)
    inst.components.equippable:SetOnUnequip(leounequip)

    inst:AddComponent("fueled")         --可被补充燃料的
    inst.components.fueled.fueltype = FUELTYPE.MAGIC    --此类型意为无法被补充燃料(可以用模组准备的材料作为燃料补充)
    inst.components.fueled:InitializeFuelLevel(TUNING.MOD_MUKURO.ZODIAC.leo.duration) --设置最大持续时间，且设置初始获得时为满燃料状态
    inst.components.fueled:SetDepletedFn(function()       --燃料消耗完时的回调函数
        if inst.components.inventoryitem ~= nil and inst.components.equippable ~= nil then
            local owner = inst.components.inventoryitem:GetGrandOwner() --自动递归找到真正的持有者
            if owner ~= nil then
                owner.components.inventory:Unequip(inst.components.equippable.equipslot, inst)
                --leounequip(inst, owner)
            end
            --添加一个玩家不可能有的限制标签，燃料耗尽时无法装备
            inst.components.equippable.restrictedtag = "zodiac_leo_fueledepleted"
        end
    end)

    inst.OnLoad = function(inst, data)
        inst:DoTaskInTime(0.5, function()   --延迟半秒，确保能获取到玩家
            --载入游戏时，如果上一次退出游戏时装备了该物品，则恢复装备的状态
            local owner = inst.components.inventoryitem:GetGrandOwner()
            if owner and inst.components.equippable:IsEquipped() then
                leoequip(inst, owner)
            end
        end)
    end

    return inst
end
--狮子宫星石结束


--室女宫星石：召唤两位暗影仆人帮助收集资源，限制使用次数6次，不可修复，用完即毁
local function NoHoles(pt)
    return not TheWorld.Map:IsPointNearHole(pt)
end
local function SummonShadowWorkers(inst, doer)
    if doer == nil or not doer:IsValid() then
        return
    end
    local pt = doer:GetPosition()
    local radius = math.random(3, 6)
    local offset = FindWalkableOffset(pt, math.random() * TWOPI, radius, 6, true, true, NoHoles)
    if offset ~= nil then
        pt.x = pt.x + offset.x
        pt.z = pt.z + offset.z
    end
    --
    for i = 1, 2 do
        local worker = SpawnPrefab("shadowworker")
        worker.Transform:SetPosition(pt.x, 0, pt.z)
        --
        if worker.components.follower == nil then
            worker:AddComponent("follower")
        end
        worker.components.follower:SetLeader(doer)
    end
    doer:AddTag("summonshadowworker")

end
local function virgofn()
    local inst = common_fn("mukuro_zodiac_virgo", { anim = "virgo_idle", imagename = "zodiac_virgo" })

    if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("finiteuses")		--次数型耐久
	inst.components.finiteuses:SetMaxUses(TUNING.MOD_MUKURO.ZODIAC.virgo.finiteuses)	--设置耐久
    inst.components.finiteuses:SetUses(TUNING.MOD_MUKURO.ZODIAC.virgo.finiteuses)		--获得时可以使用的耐久
	inst.components.finiteuses:SetConsumption(ACTIONS.VIRGO_SUMMON, 1)   --使用召唤暗影仆人的动作时消耗 1 耐久
	inst.components.finiteuses:SetOnFinished(inst.Remove)   --耐久消耗完时执行的函数

	inst:AddComponent("mukuro_zodiac")	--用于绑定动作

    --给外部调用的
    inst.SummonShadowWorkers = SummonShadowWorkers

    return inst
end
--室女宫星石结束


--天秤宫星石：用于与流浪商人交易获得天秤转化台蓝图
--天秤转化台：建筑，放入一个物品和星尘结晶，等待一定时间后转换为其他同等稀有度道具，包含物品本身。转换比例1：1.
local function librafn()
	local inst = common_fn("mukuro_zodiac_libra", { anim = "libra_idle", imagename = "zodiac_libra" })

    if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_MEDITEM	--最大堆叠 20 个

	return inst
end
--天秤宫星石结束


--天蝎宫星石：用于修补天蝎长弓，每个星石可修复 13% 耐久
--天蝎长弓：武器，攻击范围10，物理攻击力17，可使用次数300次，攻击时随机触发一项效果
local function scorpiofn()
	local inst = common_fn("mukuro_zodiac_scorpio", { anim = "scorpio_idle", imagename = "zodiac_scorpio" })

	if not TheWorld.ismastersim then
        return inst
    end
	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM	--最大堆叠 40 个

	return inst
end
--天蝎宫星石结束


--人马宫星石：用于补充指引魔典的阅读次数
--指引魔典：书籍，阅读后回满生命值，扣除15理智值和生命值，临时解锁全部科技，制造任意一件物品后移除，可阅读六次
local function sagittariusfn()
	local inst = common_fn("mukuro_zodiac_sagittarius", { anim = "sagittarius_idle", imagename = "zodiac_sagittarius" })

	if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("stackable")
	inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM	--最大堆叠 40 个

	return inst
end
--人马宫星石结束


--魔羯宫星石：护符，佩戴时可解锁下水游泳功能，且可翻转疯狂光环变为一半的理智光环
local function capricornequip(inst, owner)
	if inst.components.fueled ~= nil then
		inst.components.fueled:StartConsuming()
	end
	--反转疯狂光环，默认 0.5 倍反转
    if owner.components.sanity then
        owner.components.sanity.neg_aura_absorb = TUNING.MOD_MUKURO.ZODIAC.capricorn.mul
    end

end
local function capricornunequip(inst, owner)
    if inst.components.fueled ~= nil then
        inst.components.fueled:StopConsuming()
    end
	--取消反转疯狂光环
    if owner.components.sanity then
        owner.components.sanity.neg_aura_absorb = 0
    end

end
local function capricornfn()
	local inst = common_fn("mukuro_zodiac_capricorn", { anim = "capricorn_idle", imagename = "zodiac_capricorn" })

	inst:AddTag("amulet")
	inst:AddTag("allow_action_on_impassable")

	if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("equippable")
	inst.components.equippable.equipslot = EQUIPSLOTS.NECK or EQUIPSLOTS.BODY --装备在护身符位置或身体部位
    inst.components.equippable:SetOnEquip(capricornequip)
    inst.components.equippable:SetOnUnequip(capricornunequip)

	inst:AddComponent("fueled")         --可被补充燃料的
    inst.components.fueled.fueltype = FUELTYPE.MAGIC    --此类型意为无法被补充燃料(可以用模组准备的材料作为燃料补充)
    inst.components.fueled:InitializeFuelLevel(TUNING.MOD_MUKURO.ZODIAC.capricorn.duration) --设置最大持续时间，且设置初始获得时为满燃料状态
    inst.components.fueled:SetDepletedFn(function()       --燃料消耗完时的回调函数
        if inst.components.inventoryitem ~= nil and inst.components.equippable ~= nil then
            local owner = inst.components.inventoryitem:GetGrandOwner() --自动递归找到真正的持有者
            if owner ~= nil then
                owner.components.inventory:Unequip(inst.components.equippable.equipslot, inst)
                --capricornequip(inst, owner)
            end
            --添加一个玩家不可能有的限制标签，燃料耗尽时无法装备
            inst.components.equippable.restrictedtag = "zodiac_capricorn_fueledepleted"
        end
    end)

	inst:AddComponent("mukuro_zodiac")	--一个空组件，用于绑定动作

    inst.OnLoad = function(inst, data)
        inst:DoTaskInTime(0.5, function()   --延迟半秒，确保能获取到玩家
            --载入游戏时，如果上一次退出游戏时装备了该物品，则恢复装备的状态
            local owner = inst.components.inventoryitem:GetGrandOwner()
            if owner and inst.components.equippable:IsEquipped() then
                capricornequip(inst, owner)
            end
        end)
    end

	return inst
end
--魔羯宫星石结束

--宝瓶宫星石：可在任何地方开启宝瓶空间
--宝瓶空间：提供15*4*3超大储物空间，每个世界仅能有一个，地上地下分开，所有玩家可通过宝瓶星石共享该空间。
local function aquarius_drop(inst)
    inst.chest_state:set(false)
end
local function aquariusfn()
	local function prepristine(inst)
        inst.chest_state = net_bool(inst.GUID, "inst_chest_state", "inst_chest_state_dirty")
    end

    local inst = common_fn("mukuro_zodiac_aquarius", { anim = "aquarius_idle", imagename = "zodiac_aquarius" }, prepristine)

    if not TheWorld.ismastersim then
        return inst
    end

	inst.components.inventoryitem:SetOnDroppedFn(aquarius_drop)     --掉落时调用对应函数

	inst.chest_state:set(false)
	inst.OnSave = function (inst, data)
		data.chest_state = inst.chest_state:value()
	end
	inst.OnLoad = function (inst, data)
		local temp_state = (data ~= nil and data.chest_state ~= nil) and data.chest_state or false
		inst.chest_state:set(temp_state)
	end

    return inst
end
--宝瓶宫星石结束


--双鱼宫星石：手持点击一处地面，记录当前位置，之后在物品栏中使用可跨世界传送，可使用 3 次，无法修复
local function OpenPiscesPortal(inst, doer)
	--这个函数衔接动作ACTIONS.SPAWN_PISCES_PORTAL，所以可以带上自定义的返回值
    local pos = inst.pisces_pos
    if pos == nil or pos.x == nil or pos.z == nil then
        return false, "NO_LOCATION"
    end

    local worldid = pos.worldid			--获取记录的世界分片ID
    local current_worldid = TheShard:GetShardId()	--获取当前世界分片ID
	local px, py, pz = doer.Transform:GetWorldPosition()	--获取玩家当前的位置

	--如果是跨世界传送
    if worldid ~= nil and worldid ~= current_worldid then
		--判定目标世界是否可以连接
        if not Shard_IsWorldAvailable(worldid) then
            return false, "ABNORMAL"
        end

        local entrance = SpawnPrefab("mukuro_rataibu_portal")
        entrance.Transform:SetPosition(px, py, pz)
		entrance:PushEvent("mukuro_remove_this", {time = TUNING.MOD_MUKURO.ZODIAC.pisces.timedone})

		--绑定到目标世界的对应位置，但目标位置不生成传送门（不然呢？我哪懂在暂停加载的异世界造物的方法）
        entrance.components.teleporter:MigrationTarget(worldid, pos.x, pos.y, pos.z)

        return true
    end

    -- 同世界就生成入口和出口并绑定
    local entrance = SpawnPrefab("mukuro_rataibu_portal")
    entrance.Transform:SetPosition(px, py, pz)

    local exit = SpawnPrefab("mukuro_rataibu_portal")
    exit.Transform:SetPosition(pos.x, pos.y, pos.z)

    entrance.components.teleporter:Target(exit)
    exit.components.teleporter:Target(entrance)

	entrance:PushEvent("mukuro_remove_this", {time = TUNING.MOD_MUKURO.ZODIAC.pisces.timedone})
    exit:PushEvent("mukuro_remove_this", {time = TUNING.MOD_MUKURO.ZODIAC.pisces.timedone})

    return true
end
local function piscesfn()
	local inst = common_fn("mukuro_zodiac_pisces", { anim = "pisces_idle", imagename = "zodiac_pisces" })

	inst.zodiac_pisces_position = net_bool(inst.GUID, "inst.zodiac_pisces","Zodiac_PiscesDirty")

	if not TheWorld.ismastersim then --主客机划分
        return inst
    end

	inst:AddComponent("equippable")
	inst.components.equippable.equipslot = EQUIPSLOTS.HANDS

	inst:AddComponent("finiteuses")		--次数型耐久
	inst.components.finiteuses:SetMaxUses(TUNING.MOD_MUKURO.ZODIAC.pisces.finiteuses)	--设置耐久
    inst.components.finiteuses:SetUses(TUNING.MOD_MUKURO.ZODIAC.pisces.finiteuses)		--获得时可以使用的耐久
	inst.components.finiteuses:SetConsumption(ACTIONS.SPAWN_PISCES_PORTAL, 1)   --使用传送动作时消耗 1 耐久
	--inst.components.finiteuses:SetOnFinished()   --耐久消耗完时执行的函数

	inst:AddComponent("mukuro_zodiac")		--没有任何作用的空组件，用于绑定动作

    inst.OpenPiscesPortal = OpenPiscesPortal

	inst.OnSave = function (inst, data)
		data.pisces_pos = inst.pisces_pos
		data.zodiac_pisces_position = inst.zodiac_pisces_position:value()
	end
	inst.OnLoad = function (inst, data)
		if data ~= nil then
			inst.pisces_pos = data.pisces_pos
			inst.zodiac_pisces_position:set(data.zodiac_pisces_position)
		end
	end

	return inst
end


--用于蓝图(此函数创建的蓝图要求配方名需与预设物名一致)
local function MakeBluePrint(prefabname)
	STRINGS.NAMES[string.upper(prefabname) .. "_BLUEPRINT"] = STRINGS.NAMES[string.upper(prefabname)] .. STRINGS.NAMES.BLUEPRINT
	local blurprintasset = {
		Asset("ANIM", "anim/mukuro_blueprint_rare.zip")
	}
	local function blueprintfn()
	    local inst = CreateEntity()
	    inst.entity:AddTransform()                --添加变化(大小、位置、形状等)
	    inst.entity:AddAnimState()                --添加动画状态
	    inst.entity:AddNetwork()                  --加入服务器

	    MakeInventoryPhysics(inst)                --可物理模拟（如果没有这个，则无法进行相关action）
	    MakeInventoryFloatable(inst, "small", 0.1, 0.70)  --可漂浮

	    inst.AnimState:SetBank("mukuro_blueprint_rare")
	    inst.AnimState:SetBuild("mukuro_blueprint_rare")
	    inst.AnimState:PlayAnimation("idle")

	    inst:AddTag("_named")


	    inst.entity:SetPristine()
	    if not TheWorld.ismastersim then
	        return inst
	    end

	    inst:RemoveTag("_named")

	    -- 添加蓝图所需组件
	    inst:AddComponent("inspectable")

	    inst:AddComponent("inventoryitem")
	    inst.components.inventoryitem.imagename = "mukuro_blueprint_rare"
	    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_blueprint_rare.xml"

	    inst:AddComponent("erasablepaper")
	    inst:AddComponent("named")
	    inst:AddComponent("teacher")
	    inst.components.teacher.onteach = function(inst, learner)
	        learner:PushEvent("learnrecipe", { teacher = inst, recipe = inst.components.teacher.recipe })
	    end


	    inst:AddComponent("fuel")
	    inst.components.fuel.fuelvalue = TUNING.SMALL_FUEL

	    -- 绑定指定配方
	    local r = GetValidRecipe(prefabname)
	    if r then
	        inst.recipetouse = r.name
	        inst.components.teacher:SetRecipe(r.name)
	        inst.components.named:SetName(STRINGS.NAMES[string.upper(prefabname)] .. STRINGS.NAMES.BLUEPRINT)
	    else
	        inst.recipetouse = "unknown"
	        inst.components.teacher:SetRecipe("unknown")
	        inst.components.named:SetName("Unknown Blueprint")
	    end

	    MakeSmallBurnable(inst, TUNING.SMALL_BURNTIME)  --可燃烧的
	    MakeSmallPropagator(inst)                       --燃烧可传播
	    MakeHauntableLaunch(inst)                       --可被鬼魂作祟

	    return inst
	end
	return Prefab(prefabname .. "_blueprint", blueprintfn, blurprintasset)
end

local zodiac_defs = {
    { "mukuro_zodiac_aries",       ariesfn },
    { "mukuro_zodiac_aquarius",    aquariusfn },
    { "mukuro_zodiac_cancer",      cancerfn },
    { "mukuro_zodiac_taurus",      taurusfn },
    { "mukuro_zodiac_virgo",       virgofn },
    { "mukuro_zodiac_gemini",      geminifn },
    { "mukuro_zodiac_leo",         leofn },
    { "mukuro_zodiac_libra",       librafn },
    { "mukuro_zodiac_scorpio",     scorpiofn },
    { "mukuro_zodiac_sagittarius", sagittariusfn },
    { "mukuro_zodiac_capricorn",   capricornfn },
    { "mukuro_zodiac_pisces",      piscesfn },
}

local ret = {}

for _, def in ipairs(zodiac_defs) do
    local prefabname, fn = def[1], def[2]

    -- 星石本体
    table.insert(ret, Prefab(prefabname, fn, assets, prefabs))

    -- 对应蓝图
    table.insert(ret, MakeBluePrint(prefabname))
end
--火象羊地皮蓝图
table.insert(ret, MakeBluePrint("turf_fire_aries"))

return unpack(ret)