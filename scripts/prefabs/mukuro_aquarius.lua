
local spaceassets = {
    Asset("ANIM", "anim/aquarius_ui_15x4.zip"),
}
local assets = {
    Asset("ANIM", "anim/mukuro_aquarius.zip"),
	Asset("IMAGE", "images/inventoryimages/mukuro_aquarius.tex"),	--配方栏、小地图等贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_aquarius.xml"),
}

local prefabs = {"collapse_small", "aquarius_space"}

local opener_listeners = {}
local drop_listeners = {}

--同步玩家物品栏中所有的宝瓶座星石状态
local function SyncAllKeys(doer, state)
    if doer == nil or doer.components.inventory == nil then
        return
    end
    doer.components.inventory:ForEachItem(function(item)
        if item.prefab == "mukuro_zodiac_aquarius" and item.chest_state ~= nil then
            item.chest_state:set(state)
        end
    end)
end

--玩家被移除时
local function OnOpenerRemoved(inst, doer)
    if inst:IsValid() and inst.components.container ~= nil and inst.components.container:IsOpenedBy(doer) then
        inst.components.container:Close(doer)
    end
    opener_listeners[doer] = nil
end

-- 当掉落时
local function OnDoerDropItem(inst, data, doer)
    if not inst:IsValid() or inst.components.container == nil then
        return
    end
    -- 玩家当前没有打开本容器，则无需处理
    if not inst.components.container:IsOpenedBy(doer) then
        return
    end
    local item = data ~= nil and data.item or nil
    if item == nil or item.prefab ~= "mukuro_zodiac_aquarius" then
        return
    end

    inst.components.container:Close(doer)
    -- 被丢下的宝瓶座星石已不在玩家身上，SyncAllKeys函数覆盖不到，所以需要单独改为false
    if item.chest_state ~= nil then
        item.chest_state:set(false)
    end
end

local function OnAnyOpenStorage(inst, data)
    if inst.components.container.opencount > 1 then
        inst.Network:SetClassifiedTarget(nil)
    else
        inst.Network:SetClassifiedTarget(data.doer)
    end
end

local function OnAnyCloseStorage(inst, data)
    local opencount = inst.components.container.opencount
    if opencount == 0 then
        inst.Network:SetClassifiedTarget(inst)
    elseif opencount == 1 then
        local opener = next(inst.components.container.openlist)
        inst.Network:SetClassifiedTarget(opener)
    end
end

-- 容器被开启时（适用于多玩家开启同一容器的情况）
local function onanyopen(inst, data)
    local doer = data ~= nil and data.doer or nil
    if doer == nil then
        return
    end

    doer.SoundEmitter:PlaySound("dontstarve/wilson/chest_open")

	--开启时扣除开启者理智并提示固定潮湿值
    if doer.components.moisture ~= nil then
        doer.components.moisture:DoDelta(TUNING.MOD_MUKURO.ZODIAC.aquarius.moisval)
    end
    if inst.components.moisture ~= nil then
        inst.components.moisture:DoDelta(TUNING.MOD_MUKURO.ZODIAC.aquarius.moisval, true)
    end
    if doer.components.sanity then
        doer.components.sanity:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.aquarius.sancost)
    end

    OnAnyOpenStorage(inst, data)

    -- 同步该玩家所有宝瓶座星石的chest_state属性为true
    SyncAllKeys(doer, true)

    -- 注册 onremove 监听，处理玩家下线消失时该玩家的容器widget没关，容器检索不到下线玩家的情况（因为这里设置了跳过容器组件的更新，所以需要手动管理）
    if opener_listeners[doer] == nil then
        local fn = function() OnOpenerRemoved(inst, doer) end
        opener_listeners[doer] = fn
        inst:ListenForEvent("onremove", fn, doer)
    end

    -- 注册 dropitem 监听，宝瓶座星石被丢时立即关闭
    if drop_listeners[doer] == nil then
        local fn = function(_, data2) OnDoerDropItem(inst, data2, doer) end
        drop_listeners[doer] = fn
        inst:ListenForEvent("dropitem", fn, doer)
    end
end

-- 容器被关闭时（适用于多玩家开启同一容器，但非全部关闭的情况）
local function onanyclose(inst, data)
    local doer = data ~= nil and data.doer or nil
    if doer == nil then
        return
    end

    local onremove_fn = opener_listeners[doer]
    if onremove_fn ~= nil then
        inst:RemoveEventCallback("onremove", onremove_fn, doer)
        opener_listeners[doer] = nil
    end

    local drop_fn = drop_listeners[doer]
    if drop_fn ~= nil then
        inst:RemoveEventCallback("dropitem", drop_fn, doer)
        drop_listeners[doer] = nil
    end

	-- 关闭时清理，每次打开重新判定来源
    local building = TheSim:FindFirstEntityWithTag("mukuro_aquarius")
    if building ~= nil and building.ranged_openers ~= nil then
        building.ranged_openers[doer] = nil
    end

    doer.SoundEmitter:PlaySound("dontstarve/wilson/chest_close")

    OnAnyCloseStorage(inst, data)

	-- 同步该玩家身上所有宝瓶座星石为false
    SyncAllKeys(doer, false)
end

local function spacefn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    inst.entity:AddServerNonSleepable()
    inst.entity:SetCanSleep(false)		--永不睡眠，让玩家在远处也能打开容器
    inst.entity:Hide()

    inst:AddTag("CLASSIFIED")
    inst:AddTag("aquarius_space")

	inst.persists = true
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
		inst.OnEntityReplicated = function(inst)
			inst.replica.container:WidgetSetup("zodiac_aquarius")
		end
        return inst
    end

    inst.Network:SetClassifiedTarget(inst)

    inst:AddComponent("container")      --容器组件
    inst.components.container:WidgetSetup("zodiac_aquarius")         --设置容器UI名(与预设物的名字相同时不需要客户端注册，否则就要注册一下)
    inst.components.container.skipclosesnd = true
    inst.components.container.skipopensnd = true
    inst.components.container.skipautoclose = true
    inst.components.container.onanyopenfn = onanyopen
    inst.components.container.onanyclosefn = onanyclose

    inst:AddComponent("moisture")

    return inst
end


-- =======================================================
-- 宝瓶建筑
local function Aquarius_ProxyOnUpdate(self, dt)
    if self.opencount == 0 then
        self.inst:StopUpdatingComponent(self)
        return
    end

    local ranged = self.inst.ranged_openers

    for opener in pairs(self.openlist) do
        -- 宝瓶座星石打开者：跳过距离检查
        if not (ranged and ranged[opener]) then
            -- 场景交互打开者：走官方距离检查
            if not (opener:IsValid()
                and opener:IsNear(self.inst, CONTAINER_AUTOCLOSE_DISTANCE)
                and CanEntitySeeTarget(opener, self.inst)) then
                self:Close(opener)
            end
        end
    end
end

local function AttachMaster(inst)
    if not inst:IsValid() then return end
    if inst.components.container_proxy == nil then return end
    if inst.components.container_proxy:GetMaster() ~= nil then return end

    local master = TheSim:FindFirstEntityWithTag("aquarius_space")
    if master == nil then
        master = SpawnPrefab("aquarius_space")
        if master ~= nil then
            master.Transform:SetPosition(0, 0, 0)
        end
	else
		inst.components.container_proxy:SetMaster(master)
    end
end

--检查已有数量，防止创建多个
local function check_crete(inst)

	if inst.isexist then return end

	if TheWorld.components.mukuro_aquarius_manage then
		local num = TheWorld.components.mukuro_aquarius_manage.num
		local maxnum = TheWorld.components.mukuro_aquarius_manage.maxnum
		--超过最大值则移除，否则记录新的
		if num >= maxnum then
			inst:DoTaskInTime(0, inst.Remove)
		else
			TheWorld.components.mukuro_aquarius_manage.num = num + 1
			inst.isexist = true
		end
	end
end

local function onbuilt(inst)
    inst.AnimState:PlayAnimation("place")
    inst.SoundEmitter:PlaySound("dontstarve/common/chest_craft")
	--check_crete(inst)
end

--local function onopen(inst, data)
--end
--local function onclose(inst, data)
--end

local function onhammered(inst, worker)

    if inst.components.container_proxy ~= nil then
        local master = inst.components.container_proxy:GetMaster()
        if master ~= nil and master.components.container ~= nil then
            master.components.container:DropEverything()
            master.components.container:Close()
        end
    end

    if inst.components.burnable ~= nil and inst.components.burnable:IsBurning() then
        inst.components.burnable:Extinguish()
    end
    inst.components.lootdropper:DropLoot()
    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("metal")
    inst:Remove()
end

local function OnHaunt(inst, haunter)
    return true
end

local function fn()
    local inst = CreateEntity() --定义 inst变量 指代 创建实体函数

    inst.entity:AddTransform()              --添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()              --添加动画状态
    inst.entity:AddSoundEmitter()           --添加声音组件
    inst.entity:AddNetwork()                --加入服务器

    inst.AnimState:SetBank("mukuro_aquarius") 	--地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_aquarius")	--地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation("idle")		--默认播放的动画，需要指定scml文件里的动画集合下的具体动画名

	inst:SetDeploySmartRadius(0.5)

    inst:AddTag("mukuro_aquarius")      --物品识别标签
	inst:AddTag("structure")
    inst:AddTag("chest")

    inst:AddComponent("container_proxy")

	--inst.entity:SetCanSleep(false)
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.components.container_proxy:SetCanBeOpened(true)
    inst.components.container_proxy.OnUpdate = Aquarius_ProxyOnUpdate

	inst:AddComponent("inspectable")

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetLoot({"mukuro_stardust", "mukuro_stardust", "mukuro_stardust"})

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetWorkLeft(4)
    inst.components.workable:SetOnFinishCallback(onhammered)

    inst:AddComponent("hauntable")
    inst.components.hauntable.cooldown = TUNING.HAUNT_COOLDOWN_HUGE
    inst.components.hauntable:SetOnHauntFn(OnHaunt)

	inst.ranged_openers = {}		-- 用于标记哪些玩家是通过宝瓶座星石打开的（这些玩家需要跳过距离检测）
    inst.MarkRangedOpen = function(self, doer)	-- 外部接口，动作使用，用于把玩家标记为"通过宝瓶座星石打开"
        self.ranged_openers[doer] = true
    end

    inst:ListenForEvent("onbuilt", onbuilt)

    inst:DoTaskInTime(0, function()
		AttachMaster(inst)
        check_crete(inst)
    end)

    inst:ListenForEvent("onremove", function()
        if TheWorld.components.mukuro_aquarius_manage then
            local num = TheWorld.components.mukuro_aquarius_manage.num
            if inst.isexist then
                TheWorld.components.mukuro_aquarius_manage.num = math.max(0, num - 1)
            end
        end
    end)

    inst.OnSave = function(inst, data) data.counted = inst.isexist end
    inst.OnLoad = function(inst, data) inst.isexist = data.counted end


    return inst
end


return Prefab("mukuro_aquarius", fn, assets, prefabs),
	Prefab("aquarius_space", spacefn, spaceassets),
	MakePlacer("mukuro_aquarius_placer", "mukuro_aquarius", "mukuro_aquarius", "idle")