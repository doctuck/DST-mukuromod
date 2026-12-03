local invitem = require("util/mukuro_lists_itemlv")

local assets={
    Asset("ANIM", "anim/mukuro_libra.zip"),		--建筑动画
    Asset("IMAGE", "images/inventoryimages/mukuro_libra.tex"),	--配方栏、小地图等贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_libra.xml"),
	Asset("ANIM", "anim/libra_ui_4x1.zip"),		--容器ui
}


local prefabs = {
	"collapse_small",
}

local LIBRA_LOOT = {}

local function ongetstatus(inst)
	local time = inst.components.timer:GetTimeLeft(STRINGS.MUKURO_LIBRA_TIMELEFT)
	local done = inst.components.container:GetItemInSlot(3) ~= nil
	return done and "DONE"
		or ((time == nil or time <= 0) and "EMPTY"
		or (time < TUNING.MOD_MUKURO.ZODIAC.libra.transtime * 0.4 and "QUICKLY"
		or (time < TUNING.MOD_MUKURO.ZODIAC.libra.transtime and "LONGTIME"
		or "CONVERING" )))
end

local function onhammered(inst, worker)
    inst.components.lootdropper:DropLoot()
    local x, y, z = inst.Transform:GetWorldPosition()
    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(x, y, z)
    fx:SetMaterial("stone")
    inst:Remove()
end

local function OnHaunt(inst, haunter)
	--作祟时停止转化
	if inst.components.timer:TimerExists(STRINGS.MUKURO_LIBRA_TIMELEFT) then
		--手动停止计时不会发送timerdone事件，因此不会让物品被转化
		inst.components.timer:StopTimer(STRINGS.MUKURO_LIBRA_TIMELEFT)
		inst.item_category = nil	--清空检索到的表，下次按“转化”按钮再重新获取
	end
	return true
end

local function onbuilt(inst)
    inst.AnimState:PlayAnimation("place")
    inst.AnimState:PushAnimation("idle", false)
end

local function UpdateItemSymbol(inst, symbol, item)
    if item == nil then
        inst.AnimState:ClearOverrideSymbol(symbol)
        return
    end

    local invitem = item.components.inventoryitem
	local imagename = invitem and invitem.imagename or item.prefab

    if imagename:sub(-4) == ".tex" then
        imagename = imagename:sub(1, -5)
    end

    local atlasname = GetInventoryItemAtlas(imagename.. ".tex", true)
	--print("libra:", TheSim:AtlasContains(atlasname, imagename .. ".tex"))
	
	if atlasname == nil then
        inst.AnimState:ClearOverrideSymbol(symbol)
		local itembuild = item.AnimState:GetBuild()
		if item.AnimState:BuildHasSymbol(imagename)	then	--如果有贴图同名通道，则使用通道替换（这样命中概率比较大）
			inst.AnimState:OverrideSymbol(symbol, itembuild, imagename)
		end
		return
    end

    inst.AnimState:OverrideSymbol(symbol, atlasname, imagename .. ".tex")
end


local failitem = {}
---@param itemtable table
local function createprefab(itemtable)
	if #itemtable <= 0 then return nil end
	local num = math.random(#itemtable)
	local item = SpawnPrefab(itemtable[num])
	if item ~= nil and item.components.inventoryitem then
		return item
	else
		if item ~= nil then item:Remove() end	--针对不能放入物品栏但已经在服务器生成的物品
		table.insert(failitem, itemtable[num])
		local result = true
		local newitems = {}
		for _, v in pairs(itemtable) do
			--把所有尚未尝试过的留出来
			if not table.contains(failitem, v) then
				result = false
				table.insert(newitems, v)
			end
		end
		return result == false and createprefab(newitems) or nil
	end
end

local function OnLibraTimerDone(inst, data)
	if data ~= nil and data.name == STRINGS.MUKURO_LIBRA_TIMELEFT then
		if inst.item_category == nil then return end
		if not (inst.components.container:GetItemInSlot(1) and inst.components.container:GetItemInSlot(2)) then
			inst.item_category = nil
			return
		end
		--转化过程中可以打开，但计时结束时不允许开启
		inst.components.container.canbeopened = false

		if inst.components.container:IsOpen() then
			inst.components.container:Close()
		end
		
		local reward_items = type(invitem[inst.item_category]) == "table" and invitem[inst.item_category] or {}
		-- 从分类列表中随机选择一件物品
		failitem = {}
		local newitem = createprefab(reward_items) --分类时没有检查每个物品是否都能直接生成，所以这里需要递归直到能生成
		failitem = {}	--清空避免叠加过大

		if newitem ~= nil then
			--确保3号槽位为空（理论上为空，但以防万一）
    		if inst.components.container:GetItemInSlot(3) ~= nil and inst.components.container:GetItemInSlot(3).prefab ~= reward_items.prefab then
				--有东西就全部丢出来
    		    inst.components.container:DropItemBySlot(3)
    		end
			
			local item1 = inst.components.container:GetItemInSlot(1)
			local item2 = inst.components.container:GetItemInSlot(2)

			--如果放入的是堆叠物品(按木桶原理消耗材料)
			local item_num, item1_num, item2_num = 1,1,1
			if item1 ~= nil and item1.components.stackable ~= nil then
				item1_num = item1.components.stackable:StackSize()
			end
			if item2 ~= nil and item2.components.stackable ~= nil then
				item2_num = item2.components.stackable:StackSize()
			end
			item_num = math.min(item1_num, item2_num)

			-- 将新物品放入3号槽位
			local givenum = 1
			--如果有堆叠组件就改堆叠数量
			if newitem.components.stackable ~= nil and item_num > 1 then
				local maxsize = newitem.components.stackable.maxsize
				givenum = math.min(item_num, maxsize)
    			newitem.components.stackable:SetStackSize(givenum)
			end
			inst.components.container.mukuro_allow_slot3 = true		--临时添加让物品能放入
			inst.components.container:GiveItem(newitem, 3, nil, nil)	--直接给堆叠好的整份
			inst.components.container.mukuro_allow_slot3 = nil		--放完就清空
			inst.AnimState:PlayAnimation("idle", false)

			--移除1号槽位和2号槽位的物品（转化比例1+1：1，因此产生多少就对应移除多少）
			if item1.components.stackable ~= nil then
				item1.components.stackable:Get(givenum):Remove()
			else
				item1:Remove()
			end
			if item2.components.stackable ~= nil then
				item2.components.stackable:Get(givenum):Remove()
			else
				item2:Remove()
			end

			inst:DoTaskInTime(0, function()
				--延迟一帧，检查1号槽位和2号槽位是否还有东西
				if inst.components.container:GetItemInSlot(1) == nil and inst.components.container:GetItemInSlot(2) == nil then
					inst.AnimState:PushAnimation("convertdone", false)
				end
			end)

		end
		inst.item_category = nil
		inst.components.container.canbeopened = true	--转化结束，此时可以打开容器
	end
end

local function playersay(player, msg)
	if player ~= nil and player.components.talker ~= nil then
		player.components.talker:Say(msg)
	end
end
local function convert_item(inst, data)
	if inst.components.container == nil then return end
	local container = inst.components.container
	local player = nil
	if data ~= nil and data.doer ~= nil then
		player = data.doer
	end

    -- 检查三号位是否已有物品未取出
    if inst.components.container:GetItemInSlot(3) ~= nil then
        if data ~=nil and data.doer ~= nil and data.doer.components.talker ~= nil then
        	data.doer.components.talker:Say(STRINGS.MUKURO_LIBRA_FAIL.HASITEM_3)
		end
        return false
    end

    -- 检查一号位物品是否在物品分类表中，并获取所在子表
    local item1 = container:GetItemInSlot(1)
    if item1 == nil then
		playersay(player, STRINGS.MUKURO_LIBRA_FAIL.NOITEM_1)
		return false
	end

	inst.item_category = nil
    for k, v in pairs(invitem) do
        if table.contains(v, item1.prefab) then
            inst.item_category = k	--将物品的分类存储起来，等计时结束方便查找
            break
        end
    end
	--如果取不到分类表却能放入转换台，说明大概率是模组物品（废弃，改为无法参与转化）
	--if inst.item_category == nil then
	--	local templist = table.getkeys(invitem)
	--	inst.item_category = templist[math.random(#templist)]
	--end
	if inst.item_category == nil then
		playersay(player, STRINGS.MUKURO_LIBRA_FAIL.CANT_ANY_LIST)
		return false
	end


    -- 检查二号位是否为星尘结晶（在容器testfn那边做了限制，理应不触发，这里是为了以防万一）
    local item2 = container:GetItemInSlot(2)
    if item2 == nil or item2.prefab ~= "mukuro_stardust" then
        playersay(player, STRINGS.MUKURO_LIBRA_FAIL.NOITEM_2)
        return false
    end

    -- 三条检查都通过，开始计时并关闭容器
    if inst.components.timer ~= nil then
    	inst.components.timer:StopTimer(STRINGS.MUKURO_LIBRA_TIMELEFT)
		--开始计时
		inst.components.timer:StartTimer(STRINGS.MUKURO_LIBRA_TIMELEFT, TUNING.MOD_MUKURO.ZODIAC.libra.transtime)
		inst.AnimState:PlayAnimation("getitem", false)

    	container:Close(data and data.doer or nil)	--关闭容器
		return true
    end
end


local function OnSave(inst, data)
	data.item_category = inst.item_category
end

local function OnLoad(inst, data)
	if data ~= nil then
		inst.item_category = data.item_category
	end
end

local function fn()
	local inst = CreateEntity()
	inst.entity:AddTransform()			--添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()			--添加动画状态
    --inst.entity:AddSoundEmitter()		--添加声音组件
    inst.entity:AddMiniMapEntity()		--具有小地图图标
    inst.entity:AddNetwork()			--加入服务器

	MakeObstaclePhysics(inst, 0.3)

	inst:SetDeploySmartRadius(1)			--配方最小占用半径/2

	inst.MiniMapEntity:SetIcon("mukuro_libra.tex")

	inst.AnimState:SetBank("mukuro_libra")
    inst.AnimState:SetBuild("mukuro_libra")
    inst.AnimState:PlayAnimation("idle", false)
	inst.AnimState:SetScale(0.85, 0.85, 0.85)

	inst:AddTag("structure")			--建筑
	inst:AddTag("mukuro_libra")			--物品识别标签

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("inspectable")
	inst.components.inspectable.getstatus = ongetstatus

	inst:AddComponent("workable")			--可工作
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetWorkLeft(6)
    inst.components.workable:SetOnFinishCallback(onhammered)	--被完全破坏时的回调

	inst:AddComponent("lootdropper")		--掉落器
	LIBRA_LOOT = {}		--清空
	for i = 1, 5 do
		table.insert(LIBRA_LOOT, "mukuro_stardust")
	end
	inst.components.lootdropper:SetLoot(LIBRA_LOOT)		--设置为固定掉落

	inst:AddComponent("hauntable")						--可作祟的
    inst.components.hauntable.cooldown = TUNING.HAUNT_COOLDOWN_HUGE	--作祟的冷却时间
    inst.components.hauntable:SetOnHauntFn(OnHaunt)			--作祟触发的回调函数

	inst:AddComponent("timer")			--计时器

	inst:AddComponent("container")		--容器
	inst.components.container:WidgetSetup("mukuro_libra")	--设置容器UI名(与预设物的名字相同时不需要客户端注册)

	inst:ListenForEvent("itemget",function(inst, data)
    	UpdateItemSymbol(inst, "item_left",  inst.components.container:GetItemInSlot(1))
    	UpdateItemSymbol(inst, "item_right", inst.components.container:GetItemInSlot(3))
	end)

	inst:ListenForEvent("itemlose",function (inst, data) --data = { slot = in_slot, item = item, src_pos = src_pos }
		UpdateItemSymbol(inst, "item_left",  inst.components.container:GetItemInSlot(1))
    	UpdateItemSymbol(inst, "item_right", inst.components.container:GetItemInSlot(3))
		if not inst.components.timer:TimerExists(STRINGS.MUKURO_LIBRA_TIMELEFT) then return end	--没有说明未开始转化，存取随意
		--计时期间若取出物品则停止转化，3号槽位是否取出不影响转化
		if inst.components.timer:GetTimeLeft(STRINGS.MUKURO_LIBRA_TIMELEFT) > 0 and (data.slot == 1 or data.slot == 2) then
			inst.components.timer:StopTimer(STRINGS.MUKURO_LIBRA_TIMELEFT)
			inst.item_category = nil
		end
    end)

	inst:ListenForEvent("onbuilt", onbuilt)

	inst:ListenForEvent("mukuro_libra_start_convert", convert_item)		--转化按钮被按下时

	inst:ListenForEvent("timerdone", OnLibraTimerDone)

	inst.OnSave = OnSave
    inst.OnLoad = OnLoad

	return inst
end
--全局函数：function MakePlacer(name, bank, build, anim, onground, snap, metersnap, scale, fixedcameraoffset, facing, postinit_fn, offset, onfailedplacement)
return Prefab("mukuro_libra", fn, assets, prefabs),
		MakePlacer("mukuro_libra_placer", "mukuro_libra", "mukuro_libra", "idle")	--放置时的建筑虚影