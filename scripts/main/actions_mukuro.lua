local ModLanguage = TUNING.MUKUROCONFIG.modlanguage

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||传送相关模块（抄星璃mod的，感谢！）|||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--地点安全检查
local function CheckClientUnSafe(inst,position)
    local x, y, z = nil, nil, nil
    if position == nil then
        x, y, z = inst.Transform:GetWorldPosition()
    else
        x, y, z = position.x, position.y, position.z
    end
    if inst:GetCurrentPlatform() then
        return false
    else
        local platform = TheWorld.Map:GetPlatformAtPoint(x, z)
        if platform then
            return false
    	end
    end
    if TheWorld.Map:IsOceanTileAtPoint(x, y, z) or TheWorld.Map:IsInvalidTileAtPoint(x, y, z) then
        return true
    end
end
local MICHAEL_RATAIBU_MAP = {}
local MICHAEL_RATAIBU_TP = Action({ rmb = true, do_not_locomote = true, map_action = true, map_works_on_unexplored = true })
MICHAEL_RATAIBU_TP.id = "MICHAEL_RATAIBU_TP"
MICHAEL_RATAIBU_TP.str = ModLanguage and "传送" or "Teleport"
MICHAEL_RATAIBU_TP.fn = function(act)
    if not act or not act.doer or not act.pos then
        return false
    end

    local doer = act.doer
    local pos = act.pos:GetPosition()
    local playerpos = act.doer:GetPosition()

    --检查目标地点是否安全
    if CheckClientUnSafe(doer, pos) then
        doer:RemoveTag("mukuro_michael_rataibu")
        return false, "UNSAFE"
    end
    if not doer.components.mukuro_reiryoku then
        return false
    end
    --检查灵力是否足够
    if doer.components.mukuro_reiryoku:GetCurrent() < TUNING.MOD_MUKURO.mukuro_michael.rataibu.travel then
        doer:RemoveTag("mukuro_michael_rataibu")
        --doer:PushEvent("rataibu_travel_fail")
        return false, "NOREIRYOKU"
    end
    doer:PushEvent("spawn_hole_bymukuro", {playerpos = playerpos, targetpos = pos})     --由玩家生成传送门
    --doer.Transform:SetPosition(pos.x, pos.y, pos.z)     --正式传送\取消方案，改为手动点击传送门传送
    if doer.components.mukuro_reiryoku then
        doer.components.mukuro_reiryoku:DoDelta(-(doer.components.mukuro_reiryoku.max * 0.1))
    end
    doer:RemoveTag("mukuro_michael_rataibu")
    return true
end
MICHAEL_RATAIBU_TP.closes_map = true

AddAction(MICHAEL_RATAIBU_TP)

AddStategraphActionHandler('wilson', ActionHandler(ACTIONS.MICHAEL_RATAIBU_TP))
AddStategraphActionHandler('wilson_client', ActionHandler(ACTIONS.MICHAEL_RATAIBU_TP))

MICHAEL_RATAIBU_MAP[MICHAEL_RATAIBU_TP.code] = function(act, targetpos)
    local doer = act.doer
    if doer and doer:HasTag("mukuro_michael_rataibu") then
        --Class BufferedAction(self, doer, target, action, invobject, pos, recipe, distance, forced, rotation, arrivedist)
        return BufferedAction(doer, nil, ACTIONS.MICHAEL_RATAIBU_TP, nil, targetpos)
    end
end
AddComponentPostInit('playercontroller', function(self)
    if self._michael_rataibu_tp then return end
    self._michael_rataibu_tp = true

    local old_GetMapActions = self.GetMapActions
    local old_OnMapAction = self.OnMapAction

    self.GetMapActions = function(this, position, maptarget, ...)
        local LMBaction, RMBaction = old_GetMapActions(this, position, maptarget, ...)
        if this.inst:HasTag("mukuro_michael_rataibu") then
            local act = BufferedAction(this.inst, nil, ACTIONS.MICHAEL_RATAIBU_TP)
            local px, py, pz = position:Get()
            if MICHAEL_RATAIBU_MAP[ACTIONS.MICHAEL_RATAIBU_TP.code] then
                RMBaction = MICHAEL_RATAIBU_MAP[ACTIONS.MICHAEL_RATAIBU_TP.code](act, Vector3(px, py, pz))
            end
        end
        return LMBaction, RMBaction
    end

    self.OnMapAction = function(this, actioncode, position, maptarget, ...)
        local act = MOD_ACTIONS_BY_ACTION_CODE[ACTIONS.MICHAEL_RATAIBU_TP.mod_name]
            and MOD_ACTIONS_BY_ACTION_CODE[ACTIONS.MICHAEL_RATAIBU_TP.mod_name][actioncode]
        if act and act.map_action and this.inst:HasTag("mukuro_michael_rataibu") then
            if this.ismastersim then
                local LMBaction, RMBaction = this:GetMapActions(position, maptarget)
                if act.rmb then
                    if RMBaction then
                        this.locomotor:PushAction(RMBaction, true)
                    end
                else
                    if LMBaction then
                        this.locomotor:PushAction(LMBaction, true)
                    end
                end
            elseif this.locomotor == nil then
                SendRPCToServer(RPC.DoActionOnMap, actioncode, position.x, position.z)
            elseif this:CanLocomote() then
                local _, RMBaction = this:GetMapActions(position, maptarget)
                if RMBaction then
                    if RMBaction.action and RMBaction.action.do_not_locomote then   --兼容“延迟预测”选项 <——AI说的
                        SendRPCToServer(RPC.DoActionOnMap, actioncode, position.x, position.z)
                    else
                        RMBaction.preview_cb = function()
                            SendRPCToServer(RPC.DoActionOnMap, actioncode, position.x, position.z)
                        end
                        this.locomotor:PreviewAction(RMBaction, true)
                    end
                end
            end
            return
        end
        return old_OnMapAction(this, actioncode, position, maptarget, ...)
    end
end)
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||传送模块结束|||||||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||拆“封印的包裹”|||||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local CHAI_BUNDLE =  Action({ mount_valid = false, priority = 99 }) --mount_valid意思是是否可在骑行时使用该动作，priority表示优先级
CHAI_BUNDLE.id = "CHAI_BUNDLE"
CHAI_BUNDLE.strfn = function(act)
    --这里固定只有act一个参数，它是BufferedAction类(这个类可以在bufferedaction.lua里看到具体定义)的一个实体，根据组件动作处理器的不同，act的数据会有变化。
    --总的来说常用于函数操作的有4个数据doer,target,invobject,pos
    --doer就是动作的执行方，target就是动作的目标，
    --invobject就是动作执行时对应的物品，比如说EAT这个动作，invobject就是要吃的东西
    --pos就是动作执行的地点，对地面执行的动作会用到这个数据。
    --这里可以返回动作的执行名称，但存放名称的表必须放在 AddAction(动作ID) 方法之后，否则无法显示甚至崩溃报错
    return "CHAI"
end

CHAI_BUNDLE.fn = function (act)
    local doer = act.doer
    local invobject = act.invobject
    if type(invobject.containertable) ~= "table" or next(invobject.containertable) == nil then
		invobject:DoTaskInTime(0, invobject.Remove)
        return false, "NOITEM"
    end
    local pos = doer:GetPosition()
    for k, v in pairs(invobject.containertable) do
        local tempitem = SpawnSaveRecord(v)
        local col = (k - 1) % 4 + 1
        local row = math.floor((k - 1) / 4)
        --如果物品是可以放进背包的则放进背包，否则放在地上
        if tempitem.components.inventoryitem then
            doer.components.inventory:GiveItem(tempitem)
        --如果物品是mukuro_cancerhouse
        elseif tempitem.prefab == "mukuro_cancerhouse" then
            local fxbase = TheSim:FindEntities(pos.x + row, 0, pos.z + col, 2, {"FX", "cancerhousebasefx"}, { "INLIMBO" }, nil)
            if next(fxbase) == nil then
                fxbase = nil
                fxbase = SpawnPrefab("mukuro_cancerhousebase")
                fxbase.Transform:SetPosition(pos.x + row, 0, pos.z + col)
                --fxbase.entity:SetParent(tempitem)
            end
            tempitem.Transform:SetPosition(pos.x + row, pos.y, pos.z + col)
        else
            tempitem.Transform:SetPosition(pos.x + row, pos.y, pos.z + col)
        end
        
    end
    invobject:DoTaskInTime(0, invobject.Remove)
    return true
end

AddAction(CHAI_BUNDLE) --加入动作于服务器
STRINGS.ACTIONS.CHAI_BUNDLE = {
    CHAI = ModLanguage and "释放" or "Release",
}

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.CHAI_BUNDLE, "bundle"))        --联机版和单机版都需要写的,第一个参数不能改（最后一个dolongaction参数可在官方data/databundles/scripts/stategraphsSGwilson.lua中查看更多）
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.CHAI_BUNDLE, "bundle")) --只有联机版需要写，第一个参数不能改

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||拆“封印的包裹”动作结束|||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||升级“封解主”的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local MICHAEL_UPGRADE = Action({mount_valid = true, priority = 10})
MICHAEL_UPGRADE.id = "MICHAEL_UPGRADE"
MICHAEL_UPGRADE.strfn = function (act)
    --这里固定只有act一个参数，它是BufferedAction类(这个类可以在bufferedaction.lua里看到具体定义)的一个实体，根据组件动作处理器的不同，act的数据会有变化。
    --总的来说常用于函数操作的有4个数据doer,target,invobject,pos
    --doer就是动作的执行方，target就是动作的目标，
    --invobject就是动作执行时对应的物品，比如说EAT这个动作，invobject就是要吃的东西
    --pos就是动作执行的地点，对地面执行的动作会用到这个数据。
    --这里可以返回动作的执行名称，但存放名称的表必须放在 AddAction(动作ID) 方法之后，否则无法显示甚至崩溃报错
    return "UP"
end
MICHAEL_UPGRADE.fn = function (act)
    local doer = act.doer
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if obj.components.mukuro_upgradeable ~= nil then
        if obj.components.mukuro_upgradeable:Do(obj, target) then
            target:PushEvent("michael_update")
            return true
		else
			return false
        end
    else
        return false, "NOCOMPONENTS"
    end
end

AddAction(MICHAEL_UPGRADE)

STRINGS.ACTIONS.MICHAEL_UPGRADE = {
    UP = ModLanguage and "强化" or "strengthen",
}

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.MICHAEL_UPGRADE, "domediumaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.MICHAEL_UPGRADE, "domediumaction"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||升级“封解主”的动作结束|||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||修灵装的动作||||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local REPAIR_ELOAH = Action({mount_valid = true, paused_valid = true, priority = 24})  --骑乘有效，暂停有效，不做其余限制
REPAIR_ELOAH.id = "REPAIR_ELOAH"
REPAIR_ELOAH.strfn = function(act)
    return "REPAIR"
end
REPAIR_ELOAH.fn = function (act)
    local doer = act.doer		--动作执行者
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品

    if obj.prefab == "moonglass" and (target.components.armor and target.components.armor:GetPercent() == 1) then
        return false, "FULLCONDITION"   --灵装耐久度满时，不需要修复
    end

	if obj.prefab == "moonglass" then
        if obj.components.stackable ~= nil and obj.components.stackable:StackSize() >= 1 then
            obj.components.stackable:Get(1):Remove()
            target.components.armor:Repair(0.11 * TUNING.MOD_MUKURO.mukuro_eloah.maxcondition)  --每次修复11%耐久
            return true
        elseif obj.components.stackable == nil then
            obj:Remove()
            target.components.armor:Repair(0.11 * TUNING.MOD_MUKURO.mukuro_eloah.maxcondition)  --每次修复11%耐久
            return true
        else
            --print("未知原因导致动作失败")
            return false
        end
    end

end

AddAction(REPAIR_ELOAH)

STRINGS.ACTIONS.REPAIR_ELOAH = {
    REPAIR = ModLanguage and "修复" or "repair",
}

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.REPAIR_ELOAH, "doshortaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.REPAIR_ELOAH, "doshortaction"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||||修灵装的动作结束||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||召唤金牛宠(拓尔斯)动作||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local SUMMON_TAURUS_BEEFALO = Action({mount_valid = false})
SUMMON_TAURUS_BEEFALO.id = "SUMMON_TAURUS_BEEFALO"
SUMMON_TAURUS_BEEFALO.str = ModLanguage and "召唤拓尔斯" or "Summon Taurus pet"
SUMMON_TAURUS_BEEFALO.fn = function (act)
	local doer = act.doer
    local obj = act.invobject
	if doer.components.hunger and doer.components.hunger.current < TUNING.MOD_MUKURO.ZODIAC.taurus.summon_beefalodoll then
		return false, "ISHUNGRY"
	end
	if TheWorld:HasTag("cave") then
		return false, "CAVELESS"
	end
	local playerpos = doer:GetPosition()
	local offset = FindWalkableOffset(playerpos, math.random() * TWOPI, 1, 4)
	if offset ~= nil then
        playerpos.x = playerpos.x + offset.x
        playerpos.z = playerpos.z + offset.z
    end
	local pet = SpawnPrefab("mukuro_taurus_beefalo")
	if pet ~= nil and pet:IsValid() then
		pet.Transform:SetPosition(playerpos.x, playerpos.y, playerpos.z)
		if pet.chech_farm ~= nil and not pet.check_farm(pet) then
			pet:Remove()
			return false, "NOFARM"
		end
		obj:Remove()
		doer.components.hunger:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.taurus.summon_beefalodoll)
		return true
	else
		return false
	end
end

AddAction(SUMMON_TAURUS_BEEFALO)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.SUMMON_TAURUS_BEEFALO, "castspell"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.SUMMON_TAURUS_BEEFALO, "castspell"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||召唤金牛宠(拓尔斯)结束||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||填充双子乌鸦雕塑复活次数的动作|||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local ADDGEMINIMARBLE = Action({mount_valid = false})
ADDGEMINIMARBLE.id = "ADDGEMINIMARBLE"
ADDGEMINIMARBLE.str = ModLanguage and "补充次数" or "Add Count"
ADDGEMINIMARBLE.fn = function(act)
    local doer = act.doer
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if obj.components.mukuro_upgradeable ~= nil and target.components.mukuro_upgrade ~= nil then
        obj.components.mukuro_upgradeable:Addtype(tostring(doer.userid) .. "_respawn", 1)
        if not target.components.mukuro_upgrade:IsExist(tostring(doer.userid) .. "_respawn") then
            target.components.mukuro_upgrade:SetUpgrade({[tostring(doer.userid) .. "_respawn"] = 0}, nil, 6)  --拥有respawn类型的物品可以升级，最多六次
        end
        if obj.components.mukuro_upgradeable:Do(obj, target) then
            target:PushEvent("geministatue_respawn_addcount", {doer = doer})
            return true
        end
    else
        return false
    end
end
AddAction(ADDGEMINIMARBLE)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.ADDGEMINIMARBLE, "give"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.ADDGEMINIMARBLE, "give"))
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||填充双子乌鸦雕塑复活次数的动作结束|||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||修复狮子座星石的动作||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local REPAIR_ZODIACLEO = Action()
REPAIR_ZODIACLEO.id = "REPAIR_ZODIACLEO"
REPAIR_ZODIACLEO.str = ModLanguage and "修复" or "repair"

REPAIR_ZODIACLEO.fn = function(act)
    local doer = act.doer       --执行动作的玩家
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if target.components.fueled == nil or target.components.fueled:IsFull() then
        return false
    end

    --local maxfuel = target.components.fueled.maxfuel

    if obj.components.stackable ~= nil and obj.components.stackable:StackSize() >= 1 then
        obj.components.stackable:Get(1):Remove()
        target.components.fueled:DoDelta(TUNING.MOD_MUKURO.ZODIAC.leo.fuealableprefab[obj.prefab], doer)
		target.components.equippable.restrictedtag = nil    --释放装备标签限制
        return true
    elseif obj.components.stackable == nil then
        obj:Remove()
        target.components.fueled:DoDelta(TUNING.MOD_MUKURO.ZODIAC.leo.fuealableprefab[obj.prefab], doer)
		target.components.equippable.restrictedtag = nil    --释放装备标签限制
        return true
    else
        --print("未知原因导致动作失败")
        return false
    end

end
AddAction(REPAIR_ZODIACLEO)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.REPAIR_ZODIACLEO, "doshortaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.REPAIR_ZODIACLEO, "doshortaction"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||修复狮子座星石的动作结束|||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||修复天蝎长弓的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local REPAIR_SCORPIO_BOW = Action()
REPAIR_SCORPIO_BOW.id = "REPAIR_SCORPIO_BOW"
REPAIR_SCORPIO_BOW.str = ModLanguage and "修复" or "Repair"
REPAIR_SCORPIO_BOW.fn = function (act)
    local doer = act.doer       --执行动作的玩家
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if target.components.finiteuses == nil or target.components.finiteuses:GetPercent() == 1 then
        return false, "NULLREPAIR"
    end

    if obj.components.stackable ~= nil and obj.components.stackable:StackSize() >= 1 then
        obj.components.stackable:Get(1):Remove()
        target.components.finiteuses:Repair( 50 )    --每次修复 50 次耐久
        return true
    elseif obj.components.stackable == nil then
        obj:Remove()
        target.components.finiteuses:Repair( 50 )
        return true
    else
        --print("未知原因导致动作失败")
        return false
    end

end
AddAction(REPAIR_SCORPIO_BOW)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.REPAIR_SCORPIO_BOW, "domediumaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.REPAIR_SCORPIO_BOW, "domediumaction"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||修复天蝎长弓的动作结束|||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||修复贤者指引的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local REPAIR_BOOK_SAGITTARIUS = Action()
REPAIR_BOOK_SAGITTARIUS.id = "REPAIR_BOOK_SAGITTARIUS"
REPAIR_BOOK_SAGITTARIUS.str = ModLanguage and "修复" or "Repair"
REPAIR_BOOK_SAGITTARIUS.fn = function (act)
	local doer = act.doer       --执行动作的玩家
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if target.components.finiteuses == nil or target.components.finiteuses:GetPercent() == 1 then
        return false, "NULLREPAIR"
    end

    if obj.components.stackable ~= nil and obj.components.stackable:StackSize() >= 1 then
        obj.components.stackable:Get(1):Remove()
        target.components.finiteuses:Repair(1)    --每次修复 1 次耐久
        return true
    elseif obj.components.stackable == nil then
        obj:Remove()
        target.components.finiteuses:Repair(1)
        return true
    else
        --print("未知原因导致动作失败")
        return false
    end
end
AddAction(REPAIR_BOOK_SAGITTARIUS)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.REPAIR_BOOK_SAGITTARIUS, "domediumaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.REPAIR_BOOK_SAGITTARIUS, "domediumaction"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||修复贤者指引的动作结束|||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||进入传送门的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||

local JUMPIN_MUKURO_PORTAL = Action({ mount_valid = false, priority = 99 }) --骑乘时不可使用，优先级99
JUMPIN_MUKURO_PORTAL.id = "JUMPIN_MUKURO_PORTAL"
JUMPIN_MUKURO_PORTAL.str = ModLanguage and "传送" or "Teleport"
JUMPIN_MUKURO_PORTAL.fn = function (act)
    local doer = act.doer
    local target = act.target
    if doer ~= nil and doer.sg ~= nil and doer.sg.currentstate.name == "mukuro_entrance_pre" then
        if target ~= nil and target.components.teleporter ~= nil and target.components.teleporter:IsActive() then
            doer.sg:GoToState("entrance_mukuro_portal", { teleporter = act.target })
            return true
        end
        doer.sg:GoToState("idle")
    end
end
AddAction(JUMPIN_MUKURO_PORTAL)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.JUMPIN_MUKURO_PORTAL, "mukuro_entrance_pre"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.JUMPIN_MUKURO_PORTAL, "mukuro_entrance_pre"))

----|||||||||||||||||进入巨蟹安全屋||||||||||||||||||||||
local ENTER_CANCERHOUSE = Action({ mount_valid = false, priority = 99 }) --骑乘时不可使用，优先级99
ENTER_CANCERHOUSE.id = "ENTER_CANCERHOUSE"
ENTER_CANCERHOUSE.strfn = function(act)
    if act.doer ~= nil and act.doer:HasTag("playerghost") then
        return "HAUNT"
    end
    return act.target ~= nil and string.upper(act.target.prefab) or nil
end
ENTER_CANCERHOUSE.fn = function (act)
    local doer = act.doer
    local target = act.target
    if doer ~= nil and doer.sg ~= nil and doer.sg.currentstate.name == "mukuro_entrance_pre" then
        if target ~= nil and target.components.teleporter ~= nil and target.components.teleporter:IsActive() then
            doer.sg:GoToState("entrance_mukuro_portal", { teleporter = act.target })
            return true
        end
        doer.sg:GoToState("idle")
    end
end
AddAction(ENTER_CANCERHOUSE)

STRINGS.ACTIONS.ENTER_CANCERHOUSE = {
    HAUNT = ModLanguage and "作祟" or "haunt",
    MUKURO_CANCERHOUSE = ModLanguage and "进入" or "enter",
    MUKURO_CANCERHOUSE_EXITDOOR = ModLanguage and "离开" or "exit"
}

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.ENTER_CANCERHOUSE, "mukuro_entrance_pre"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.ENTER_CANCERHOUSE, "mukuro_entrance_pre"))


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||进入传送门的动作结束|||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||开关空调的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER = Action({priority = 15})
CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER.id = "CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER"
CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER.strfn = function(act)
    if act.target:HasTag("isopen") and not act.target.AnimState:IsCurrentAnimation("close") then
        return "CLOSE"
    else
        return "OPEN"
    end
    --return act.target:HasTag("isopen") and "CLOSE" or "OPEN"
end
CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER.fn = function(act)
    local doer = act.doer
    local target = act.target
    if target == nil or not target:IsValid() or not target:HasTag("mukuro_cancerhouse_airconditioner") then
        return false
    end
    if target.components.fueled == nil then
        return false
    end

    if target:HasTag("isopen") then
        target:PushEvent("cancerhouse_airconditioner_close")
    else
        if not target.components.fueled:IsEmpty() then
            target:PushEvent("cancerhouse_airconditioner_open")
        else
            return false
        end
    end
    return true
end
AddAction(CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER)
STRINGS.ACTIONS.CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER = {
    OPEN = ModLanguage and "开" or "open",
    CLOSE = ModLanguage and "关" or "close"
}
AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER, "give"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER, "give"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||开关空调的动作结束||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||||||修空调的动作|||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER = Action({priority = 10})
REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER.id = "REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER"
REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER.str = ModLanguage and "更换电池" or "Replace the battery"
REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER.fn = function(act)
    local doer = act.doer       --执行动作的玩家
    local obj = act.invobject   --这里指要被消耗的物品
    local target = act.target   --这里指要被操作的物品
    if (obj == nil or not obj:IsValid()) or (target == nil or not target:IsValid()) or (doer == nil or not doer:IsValid()) then
        return false
    end
    if target.components.fueled == nil or target.components.fueled:IsFull() then
        return false
    end

    local maxfuel = target.components.fueled.maxfuel

    --使用电子元件每次补充50%耐久
    if obj.prefab == "transistor" then
        if obj.components.stackable ~= nil and obj.components.stackable:StackSize() >= 1 then
            obj.components.stackable:Get(1):Remove()
            target.components.fueled:DoDelta(maxfuel * 0.5, doer)
            return true
        elseif obj.components.stackable == nil then
            obj:Remove()
            target.components.fueled:DoDelta(maxfuel * 0.5, doer)
            return true
        else
            --print("未知原因导致动作失败")
            return false
        end
    else
        return false
    end
end
AddAction(REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER, "give"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER, "give"))

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||修空调的动作结束||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||||||坐沙发的动作|||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local MUKURO_SIT_SOFA = Action({priority = 10, mount_valid = false})
MUKURO_SIT_SOFA.id = "MUKURO_SIT_SOFA"
MUKURO_SIT_SOFA.str = ModLanguage and "坐" or "sit on"
MUKURO_SIT_SOFA.fn = function(act)
    local doer = act.doer
    local target = act.target
    if target:HasTag("sofa_busy_1") and target:HasTag("sofa_busy_2") then
        --两个位置都坐满人了
        return false, "OCCUPIED"
    end
	if target:HasTag("sleeping_busy") then
		--有人睡在沙发上（睡眠占用两个位置）
		return false, "HASSLEEP"
	end
    return true
end
AddAction(MUKURO_SIT_SOFA)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.MUKURO_SIT_SOFA, "mukuro_sit_start"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.MUKURO_SIT_SOFA, "mukuro_sit_start"))
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||坐沙发的动作结束|||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||||睡沙发的动作||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local MUKURO_SLEEP_SOFA = Action({rmb = true, priority = 15, mount_valid = false})
MUKURO_SLEEP_SOFA.id = "MUKURO_SLEEP_SOFA"
MUKURO_SLEEP_SOFA.str = ModLanguage and "睡" or "To Sleep"
MUKURO_SLEEP_SOFA.fn = function(act)
	local doer = act.doer
    local target = act.target
	if target:HasTag("sofa_busy_1") or target:HasTag("sofa_busy_2") then
        --任意位置有人坐着都不能睡
        return false, "OCCUPIED"
    end
	if target:HasTag("sleeping_busy") then
		--有人睡在沙发上则不能睡
		return false, "HASSLEEP"
	end
	return true
end
AddAction(MUKURO_SLEEP_SOFA)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.MUKURO_SLEEP_SOFA, "mukuro_sleep"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.MUKURO_SLEEP_SOFA, "mukuro_sleep"))
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||||睡沙发的动作结束||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||使用室女座星石召唤暗影仆人|||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||

local VIRGO_SUMMON =  Action({ mount_valid = true, priority = 10 }) --mount_valid意思是是否可在骑行时使用该动作，priority表示优先级
VIRGO_SUMMON.id = "VIRGO_SUMMON"
VIRGO_SUMMON.str = ModLanguage and "召唤" or "Summon"
    --这里固定只有act一个参数，它是BufferedAction类(这个类可以在bufferedaction.lua里看到具体定义)的一个实体，根据组件动作处理器的不同，act的数据会有变化。
    --总的来说常用于函数操作的有4个数据doer,target,invobject,pos
    --doer就是动作的执行方,
    --target就是动作的目标，
    --invobject就是动作执行时对应的物品，比如说EAT这个动作，invobject就是要吃的东西
    --pos就是动作执行的地点，对地面执行的动作会用到这个数据。
    --这里可以返回动作的执行名称，但存放名称的表必须放在 AddAction(动作ID) 方法之后，否则无法显示甚至崩溃报错

VIRGO_SUMMON.fn = function (act)
    local doer = act.doer
    local inv = act.invobject
    if not doer:IsValid() or doer.components.sanity == nil or inv == nil then
        return false
    end

    if doer.components.sanity.current >= TUNING.MOD_MUKURO.ZODIAC.virgo.costsan then
        if inv.SummonShadowWorkers ~= nil then
            inv:SummonShadowWorkers(inv, doer)
            doer.components.sanity:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.virgo.costsan)
            return true
        end
    end
    return false
end

AddAction(VIRGO_SUMMON) --加入动作于服务器

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.VIRGO_SUMMON, "castspellmind"))        --联机版和单机版都需要写的,第一个参数不能改（最后一个dolongaction参数可在官方data/databundles/scripts/stategraphsSGwilson.lua中查看更多）
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.VIRGO_SUMMON, "castspellmind")) --只有联机版需要写，第一个参数不能改
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||室女座星石召唤暗影仆人动作结束||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--||||||||||||||||||||||||使用宝瓶星石|||||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local OPEN_AQUARIUS = Action({mount_valid = true, priority = 10})
OPEN_AQUARIUS.id = "OPEN_AQUARIUS"
OPEN_AQUARIUS.strfn = function (act)
	--客户端环境
	local doer = act.doer
    local inv = act.invobject
	if inv.chest_state ~= nil and inv.chest_state:value() == true then
		return "CLOSE"
	else
		return "OPEN"
	end
end

OPEN_AQUARIUS.fn = function (act)
	local doer = act.doer
    local inv = act.invobject

	if inv ~= nil and inv.chest_state ~= nil then
        local aquarius = nil
        for _, v in pairs(Ents) do
            if v:HasTag("mukuro_aquarius") then
                aquarius = v
                break
            end
        end

        if aquarius ~= nil and aquarius:IsValid() and aquarius.components.container_proxy ~= nil then
            local proxy = aquarius.components.container_proxy
            local master = proxy:GetMaster()

            if master ~= nil and master.components.container ~= nil then
                if proxy:IsOpenedBy(doer) then
                    proxy:Close(doer)
                    inv.chest_state:set(false)
                else
                    if aquarius.MarkRangedOpen ~= nil then
                        aquarius:MarkRangedOpen(doer)
                    end
                    proxy:Open(doer)
                    inv.chest_state:set(true)
                end
                return true
            end
        end

        return false, "NOSPACE"
    end
    return false
end

AddAction(OPEN_AQUARIUS)
STRINGS.ACTIONS.OPEN_AQUARIUS = {
	OPEN = ModLanguage and "开启" or "open",
	CLOSE = ModLanguage and "关闭" or "close"
}

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.OPEN_AQUARIUS, "give"))        --联机版和单机版都需要写的,第一个参数不能改（最后一个dolongaction参数可在官方data/databundles/scripts/stategraphsSGwilson.lua中查看更多）
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.OPEN_AQUARIUS, "give")) --只有联机版需要写，第一个参数不能改
--|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
local SAVE_ITEM_TO_AQUARIUS = Action({priority = 2})
SAVE_ITEM_TO_AQUARIUS.id = "SAVE_ITEM_TO_AQUARIUS"
SAVE_ITEM_TO_AQUARIUS.str = ModLanguage and "存放" or "Store"
SAVE_ITEM_TO_AQUARIUS.fn = function (act)

	local create = {}
    for _, v in pairs(Ents) do
        if v:HasTag("mukuro_aquarius") then
            create.target = v	--这里指要被操作的物品
            break
        end
    end

    if create.target == nil or not create.target:IsValid() or create.target.components.container_proxy == nil then
		return false
	end
	create.doer = act.doer	--执行动作的玩家
	create.obj = act.obj	--这里指要被消耗的物品

	if ACTIONS.STORE.fn ~= nil and next(create) ~= nil then
		return ACTIONS.STORE.fn(create)
	else
		return false
	end
end

AddAction(SAVE_ITEM_TO_AQUARIUS)
AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.SAVE_ITEM_TO_AQUARIUS, "doshortaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.SAVE_ITEM_TO_AQUARIUS, "doshortaction"))
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||使用宝瓶星石结束|||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||



--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||||使用双鱼宫星石|||||||||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--用于记录位置
local TELEPORT_PISCES = Action({mount_valid = false, distance = 1, rmb = true})
TELEPORT_PISCES.id = "TELEPORT_PISCES"
TELEPORT_PISCES.str = ModLanguage and "记录" or "record the position"
TELEPORT_PISCES.fn = function (act)
	local doer = act.doer
	local pos = act:GetActionPoint()
	if doer == nil or not doer:IsValid() then return false end

	if pos == nil or pos.x == nil then
		return false, "NOPOS"
	end

	local obj = nil
	if doer.components.inventory ~= nil then
		for k, v in pairs(doer.components.inventory.equipslots) do
    	    if v:HasTag("mukuro_zodiac_pisces") then
    	        obj = v
    	    end
    	end
	end
	if obj ~= nil then
		obj.pisces_pos = {x = pos.x, y = pos.y, z = pos.z, worldid = TheShard:GetShardId()}
		obj.zodiac_pisces_position:set(true)
		doer.components.talker:Say(ModLanguage and "新坐标记录完成" or "New coordinate record completed")
		return true
	end
	return false
end
AddAction(TELEPORT_PISCES) --加入动作于服务器
AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.TELEPORT_PISCES, "doshortaction"))        --联机版和单机版都需要写的,第一个参数不能改（最后一个dolongaction参数可在官方data/databundles/scripts/stategraphsSGwilson.lua中查看更多）
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.TELEPORT_PISCES, "doshortaction")) --只有联机版需要写，第一个参数不能改
--用于开启传送门
local SPAWN_PISCES_PORTAL = Action({mount_valid = false, priority = 99})
SPAWN_PISCES_PORTAL.id = "SPAWN_PISCES_PORTAL"
SPAWN_PISCES_PORTAL.str = ModLanguage and "开启" or "open"
SPAWN_PISCES_PORTAL.fn = function (act)
	local doer = act.doer
	local inv = act.invobject
	if inv == nil or not inv:IsValid() or doer == nil or not doer:IsValid() then
		return false
	end

	if inv.components.finiteuses:GetUses() <= 0 then
		return false, "NOUSES"
	end

	if inv.OpenPiscesPortal ~= nil then
		return inv.OpenPiscesPortal(inv, doer)
	end
end
AddAction(SPAWN_PISCES_PORTAL) --加入动作于服务器
AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.SPAWN_PISCES_PORTAL, "mukuro_pisces_openportal"))        --联机版和单机版都需要写的,第一个参数不能改（最后一个dolongaction参数可在官方data/databundles/scripts/stategraphsSGwilson.lua中查看更多）
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.SPAWN_PISCES_PORTAL, "mukuro_pisces_openportal")) --只有联机版需要写，第一个参数不能改

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||使用双鱼宫星石的动作结束|||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||装备魔羯座星石时的下水游泳动作||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--进入游泳
local MUKURO_SWIMMING_ENTRANCE = Action({mount_valid = false, rmb=true, distance= 4, encumbered_valid=false })
MUKURO_SWIMMING_ENTRANCE.id = "MUKURO_SWIMMING_ENTRANCE"
MUKURO_SWIMMING_ENTRANCE.str = ModLanguage and "下水" or "go swimming"

MUKURO_SWIMMING_ENTRANCE.fn = function (act)
	local doer = act.doer

	if doer == nil or not doer:IsValid() then return false end
	if doer.components.inventory:EquipHasTag("mukuro_zodiac_capricorn") then
		--关闭落水
		if doer.components.drownable then
    	    doer.components.drownable.enabled = false
    	end
		return true
	end
	return false
end
AddAction(MUKURO_SWIMMING_ENTRANCE)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.MUKURO_SWIMMING_ENTRANCE, "mukuro_hop_pre"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.MUKURO_SWIMMING_ENTRANCE, "mukuro_hop_pre"))

--退出游泳
local MUKURO_SWIMMING_EXIT = Action({mount_valid = false, rmb=true, distance= 4, encumbered_valid=false })
MUKURO_SWIMMING_EXIT.id = "MUKURO_SWIMMING_EXIT"
MUKURO_SWIMMING_EXIT.str = ModLanguage and "上岸" or "go ashore"

MUKURO_SWIMMING_EXIT.fn = function (act)
	local doer = act.doer
	if doer ~= nil and doer:IsValid() then
		if doer.components.drownable then
    	    doer.components.drownable.enabled = false
    	end
		return true
	end
	return false
end
AddAction(MUKURO_SWIMMING_EXIT)

AddStategraphActionHandler("wilson", ActionHandler(ACTIONS.MUKURO_SWIMMING_EXIT, "mukuro_hop_pre"))
AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS.MUKURO_SWIMMING_EXIT, "mukuro_hop_pre"))

----///////////////***********************/////////////////////////////////////
--hook"动作收集"组件，处理佩戴魔羯座星石无法下水的情况--

--判断玩家是否在海上
local function IsPlayerOverOcean(inst)
    if inst == nil then
        return false
    end
    local x, y, z = inst.Transform:GetWorldPosition()
	--海洋但不是虚空返回true
    return TheWorld.Map:IsOceanAtPoint(x, y, z, false) and not TheWorld.Map:IsPassableAtPoint(x, y, z)
end

local function MakeMukuroSwimAction(inst, position)

	--判断是否装备了摩羯宫星石
    if not inst.replica.inventory:EquipHasTag("mukuro_zodiac_capricorn") then
        return nil
    end
	--判断是否在骑乘状态
    if inst.replica.rider ~= nil and inst.replica.rider:IsRiding() then
        return nil
    end

    if inst.replica.health ~= nil and inst.replica.health:IsDead() then
        return nil
    end

	local x,y,z = position:Get()

    if TheWorld.Map:IsOceanAtPoint(x, y, z, false) then
		if IsPlayerOverOcean(inst) or inst:HasTag("swimming") then
            return nil
        end
        return BufferedAction(inst, nil, ACTIONS.MUKURO_SWIMMING_ENTRANCE, nil, position)
    end

    if (TheWorld.Map:IsVisualGroundAtPoint(x, y, z) or TheWorld.Map:GetPlatformAtPoint(x, z) ~= nil) and IsPlayerOverOcean(inst) then
        return BufferedAction(inst, nil, ACTIONS.MUKURO_SWIMMING_EXIT, nil, position)
    end

    return nil
end

AddComponentPostInit("playeractionpicker", function(self)

    local old_GetRightClickActions = self.GetRightClickActions
    self.GetRightClickActions = function(self, position, target, spellbook)

        local actions = old_GetRightClickActions(self, position, target, spellbook)

        if self.disable_right_click then
            return actions
        end
        -- 只处理鼠标不在实体上的情况（海洋/岸边的点动作）
        if target ~= nil or position == nil then
            return actions
        end

        local extra = MakeMukuroSwimAction(self.inst, position)
        if extra == nil then
            return actions
        end

        if self.actionfilter ~= nil and not self.actionfilter(self.inst, extra) then
            return actions
        end

        -- 去重，避免和 AddComponentAction("POINT", ...) 的路径重复
        for _, v in ipairs(actions) do
            if v.action == extra.action then
                return actions
            end
        end

        table.insert(actions, extra)
        return actions
    end
end)
--hook结束
----///////////////***********************/////////////////////////////////////

--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||魔羯座星石时的下水游泳动作结束||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||





--系统定义的场景有5个，可以在componentactions.lua中找到，分别使用不同的参数
--SCENE：参数inst, doer, actions, right。这一场景指的是在游戏主界面上对着实体的操作。比如右键点击收获浆果。
--USEITEM：参数inst, doer, target, actions, right。这一场景是选取一件物品，再点击地图上的东西或装备栏的物品，比如给篝火添加燃料 
--POINT：参数inst, doer, pos, actions, right, target。这一场景指的是对地图上任意一点执行的操作，比如装备传送法杖后，你可以右键点击地板传送过去。
--EQUIPPED：参数inst, doer, target, actions, right。这一场景指的是装备了一件物品后，可以实施的操作，比如装备斧头后可以砍树。 
--INVENTORY：参数inst, doer, actions, right。这一场景是点击物品栏执行的操作。比如右键点击物品栏里的木甲，就会自动装备到身上。
--ISVALID：参数inst, action, right。这个不是定义的场景，是用于检测动作是否合法的，可忽略。

AddComponentAction("POINT", "mukuro_zodiac",
	function (inst, doer, pos, actions, right, target)
		local x,y,z = pos:Get()
		local doerx, doery, doerz = doer.Transform:GetWorldPosition()
		----判断目标地点是海洋
		if right and TheWorld.Map:IsOceanAtPoint(x, y, z, false) and not TheWorld.Map:IsPassableAtPoint(x, 0, z) then
			--要求玩家处于地面或在漂浮平台上
			if TheWorld.Map:IsVisualGroundAtPoint(doerx, doery, doerz) or TheWorld.Map:GetPlatformAtPoint(doerx, doerz) ~= nil then
				table.insert(actions, ACTIONS.MUKURO_SWIMMING_ENTRANCE)	--摩羯宫星石下水游泳动作
			end
		end
		--目标地点是地面
		if right and (TheWorld.Map:IsVisualGroundAtPoint(x, y, z) or TheWorld.Map:GetPlatformAtPoint(x, z) ~= nil) then
			--玩家身处海洋但不在漂浮平台
			if TheWorld.Map:IsOceanAtPoint(doerx, doery, doerz, false) and not TheWorld.Map:IsPassableAtPoint(doerx, doery, doerz) and doer:HasTag("swimming") then
				table.insert(actions, ACTIONS.MUKURO_SWIMMING_EXIT)		--摩羯宫星石出水动作
			end
		end

		--双鱼宫星石记录位置
		if right and (TheWorld.Map:IsAboveGroundAtPoint(x,y,z) or TheWorld.Map:GetPlatformAtPoint(x,z) ~= nil) and not TheWorld.Map:IsGroundTargetBlocked(pos) then
			--判断是否是可传送地点
            if IsTeleportingPermittedFromPointToPoint(x, y, z, doerx, doery, doerz) and doer.replica.inventory:EquipHasTag("mukuro_zodiac_pisces") then
                table.insert(actions, ACTIONS.TELEPORT_PISCES)
            end
		end
	end
)

AddComponentAction("INVENTORY", "mukuro_zodiac",
	function (inst, doer, actions, right)
		--使用金牛宫星石召唤拓尔斯
		if inst.prefab == "mukuro_zodiac_taurus" then
			table.insert(actions, ACTIONS.SUMMON_TAURUS_BEEFALO)
		--室女宫星石召唤暗影仆人
		elseif inst.prefab == "mukuro_zodiac_virgo" then
	        table.insert(actions, ACTIONS.VIRGO_SUMMON)
		--使用双鱼宫星石开启传送门
		elseif inst.prefab == "mukuro_zodiac_pisces" then
			--有记录位置时才出现，免得误触整天提示（由于坐标数据存在服务端，这里是客户端判定，所以只能通过网络变量决定）
			if inst.zodiac_pisces_position ~= nil and inst.zodiac_pisces_position:value() == true then
				table.insert(actions, ACTIONS.SPAWN_PISCES_PORTAL)
			end
		end
	end
)


AddComponentAction("INVENTORY", "inventoryitem",  --第一个参数是动作类型， 第二个参数是关联的组件，第三个参数是调用的函数
    function(inst, doer, actions, right)
        --该函数内部都是客机环境
        if inst.prefab == "mukuro_michael_bundle" then
            --插入到官方的动作执行表中，这样就能显示动作
            table.insert(actions, ACTIONS.CHAI_BUNDLE)		--拆封印的包裹
		elseif inst.prefab == "mukuro_zodiac_aquarius" then
			table.insert(actions, ACTIONS.OPEN_AQUARIUS)	--开启或关闭“宝瓶空间”
        end
    end
)


AddComponentAction("USEITEM","mukuro_upgradeable",     --相同场景绑定相同组件时，不同动作应根据判断条件写在一起
    function (inst, doer, target, actions, right)
		--升级“封解主”
        if inst:HasTag("consumes_for_mukuro") and target:HasTag("mukuro_michael") then
            table.insert(actions, ACTIONS.MICHAEL_UPGRADE)
		--填充双子乌鸦雕塑复活次数
        elseif inst:HasTag("mukuro_zodiac_gemini") and target:HasTag("mukuro_geministatue") then
            table.insert(actions, ACTIONS.ADDGEMINIMARBLE)
        end
    end
)

AddComponentAction("USEITEM","inventoryitem",     --相同场景绑定相同组件时，不同动作应根据判断条件写在一起
    function (inst, doer, target, actions, right)   --最后一个参数决定动作在鼠标右键还是左键，默认是右键
        --使用月亮碎片可以修复灵装
        if inst.prefab == "moonglass" and target.prefab == "mukuro_eloah" then
            table.insert(actions, ACTIONS.REPAIR_ELOAH)
        --使用列表内的物品可以修复狮子座星石
        elseif table.contains(TUNING.MOD_MUKURO.ZODIAC.leo.fuealableprefab, inst.prefab) and target.prefab == "mukuro_zodiac_leo" then
            table.insert(actions, ACTIONS.REPAIR_ZODIACLEO)
        --使用电子元件可延长空调持续时间
        elseif inst.prefab == "transistor" and target.prefab == "mukuro_cancerhouse_airconditioner" then
            table.insert(actions, ACTIONS.REPAIR_MUKUROCANCERHOUSE_AIRCONDITIONER)
		--使用天蝎宫星石可修复天蝎长弓
		elseif inst.prefab == "mukuro_zodiac_scorpio" and target.prefab == "mukuro_scorpio_bow" then
			table.insert(actions, ACTIONS.REPAIR_SCORPIO_BOW)
		--使用人马宫星石可修复贤者指引
		elseif inst.prefab == "mukuro_zodiac_sagittarius" and target.prefab == "mukuro_book_sagittarius" then
			table.insert(actions, ACTIONS.REPAIR_BOOK_SAGITTARIUS)
		--往宝瓶宫星石中存放物品
		elseif target.prefab == "mukuro_zodiac_aquarius" and inst.replica.inventoryitem ~= nil then
			local rider = doer.replica.rider
			if rider and rider:IsRiding() then
				--骑乘时只能往自己身上的宝瓶宫星石放物品，不能往其他地方的宝瓶宫星石放物品
				local target_inventoryitem = target.replica.inventoryitem
				if target_inventoryitem and target_inventoryitem:IsGrandOwner(doer) then
					table.insert(actions, ACTIONS.SAVE_ITEM_TO_AQUARIUS)
				end
			else
				table.insert(actions, ACTIONS.SAVE_ITEM_TO_AQUARIUS)
			end
        end
    end
)

AddComponentAction("SCENE","teleporter",     --相同场景绑定相同组件时，不同动作应根据判断条件写在一起
    function (inst, doer, actions, right)
        if inst:HasTag("teleporter") and inst:HasTag("rataibu_portal") then   --("teleporter")标签由teleporter组件给予，当传送门激活时可以拥有
            table.insert(actions, ACTIONS.JUMPIN_MUKURO_PORTAL)         --进入传送门
        elseif inst:HasTag("teleporter") and inst:HasOneOfTags({"mukuro_cancerhouse_exitdoor", "mukuro_cancerhouse"}) then
            table.insert(actions, ACTIONS.ENTER_CANCERHOUSE)    --进入巨蟹安全屋
        end
    end
)

AddComponentAction("SCENE","mukuro_savemoddata",
    function(inst, doer, actions, right)
        if inst:HasTag("mukuro_cancerhouse_sofa") then
            if not right then
				--坐沙发
                table.insert(actions, ACTIONS.MUKURO_SIT_SOFA)
			elseif right then
				--睡沙发
                table.insert(actions, ACTIONS.MUKURO_SLEEP_SOFA)
            end
        elseif inst:HasTag("mukuro_cancerhouse_airconditioner") then
			--开关空调
            table.insert(actions, ACTIONS.CHANGE_MUKUORCANCERHOUSE_AIRCONDITIONER)
        end
    end
)






--[[以下是RPC部分]]
--rpc中，分为AddModRPCHandler和SendModRPCToServer两个部分
--AddModRPCHandler是服务端接收消息的部分，SendModRPCToServer是客户端向服务端发送消息部分
--AddModRPCHandler参数1是mod名称，参数2是动作id，参数3是收到消息后要执行的函数，函数中第一个参数固定是玩家实体，第二个参数是客户端发送过来的数据
--另外还有SendModRPCToClient(CLIENT_MOD_RPC["自定义字符串1"]["自定义字符串2"],player.userid,data)，是服务端向客户端发送消息的方法，搭配的有AddClientModRPCHandler("自定义字符串1","自定义字符串2",function(player,data)end)

--技能轮盘的范围指示器设置
AddModRPCHandler("mukuro","aoetargeting_change", function(inst, data)
    local item = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    if item and item.prefab == "mukuro_michael" then
        if item.components.aoetargeting then
            item.components.aoetargeting:SetEnabled(true)
        end
    end
end)

--负责开启地图的RPC
AddClientModRPCHandler("mukuro", "mukuro_showmap", function(x, z, sound)
    local tx, ty, tz = x, 0, z
    local player = ThePlayer
    if player ~= nil and player.HUD ~= nil then
        player:DoTaskInTime(0, function()
            if sound and TheFocalPoint.entity:GetParent() == player then
                TheFocalPoint.SoundEmitter:PlaySound("dontstarve/HUD/Together_HUD/learn_map")
            end
            player.HUD.controls:ShowMap(Vector3(tx, ty, tz))
        end)
    end
end)
--圆环范围大小
AddModRPCHandler("mukuro","reticule_change", function(inst, data)
    local item = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    if item and item.prefab == "mukuro_michael" then
        if item.components.aoetargeting then
            item.components.aoetargeting:SetRange(TUNING.MOD_MUKURO.mukuro_michael.skillrange)
        end
    end
end)
--雕像复活玩家
AddClientModRPCHandler("mukuro", "mukuroshow_respawnbtn", function(player)
    --print("[Debug] ".."引入的实体为：player = " .. tostring(player.prefab))
    player.HUD.zodiacgemini_respawnbtn:Show()
end)
AddModRPCHandler("mukuro", "respawnbyzodiacgemini", function(player)
    local Double_Headed_Raven_Statue = {}
    local num = 0
    local statue_marble = nil
    local playerpos = player:GetPosition()

    --遍历世界范围所有雕塑
    for _, DHRS in pairs(Ents) do
        if DHRS:HasTag("mukuro_geministatue") then
            local vpos = DHRS:GetPosition()
            table.insert(Double_Headed_Raven_Statue, {revivalpoint = DHRS, distsq = vpos:DistSq(playerpos) } )  --type(revivalpoint)=entity, type(distsq)=number
        end
    end
    if #Double_Headed_Raven_Statue <= 0 then return false end   --没有雕塑就退出（按照逻辑先后来说，能进入此处的不应该触发该分支）
    -- 按距离从近到远排序
    table.sort(Double_Headed_Raven_Statue, function(a, b)
        return a.distsq < b.distsq
    end)
    -- 读取该玩家的剩余次数
    -- 从最近的开始找，找到第一个还有剩余复活次数的雕像
    for _, entity in ipairs(Double_Headed_Raven_Statue) do
        if entity.revivalpoint:IsValid() and entity.revivalpoint.components.mukuro_upgrade ~= nil then
            local rn = entity.revivalpoint.components.mukuro_upgrade:GetLevel(tostring(player.userid) .. "_respawn")
            if rn ~= nil and rn > 0 then
                statue_marble = entity.revivalpoint
                num = rn
                break
            end
        end
    end

    if player:HasTag("playerghost") and num >= 1 and statue_marble ~= nil and statue_marble.components.mukuro_upgrade ~= nil then
        if statue_marble.components.mukuro_upgrade:DeclineLv(tostring(player.userid) .. "_respawn") then
            --将玩家传送至雕像附近
            local pos = statue_marble:GetPosition()
            local offset = FindWalkableOffset(pos, math.random() * TWOPI, 2, 6)
            if offset ~= nil then
                pos.x = pos.x + offset.x
                pos.z = pos.z + offset.z
            end
            if player.Physics ~= nil then
                player.Physics:Teleport(pos.x, pos.y, pos.z)
            elseif player.Transform ~= nil then
                player.Transform:SetPosition(pos.x, pos.y, pos.z)
            end
            player:PushEvent("respawnfromghost", {source = statue_marble})
            --雕像只提供半状态恢复（可由设置界面自行调整）
            --延迟等玩家脱离灵魂状态
            player:DoTaskInTime(1.2, function()
                if player.components.health ~= nil and player.components.hunger ~= nil and player.components.sanity ~= nil then
                    player.components.health:SetPercent(TUNING.MOD_MUKURO.ZODIAC.gemini.hshrecover)
                    player.components.hunger:SetPercent(TUNING.MOD_MUKURO.ZODIAC.gemini.hshrecover)
                    player.components.sanity:SetPercent(TUNING.MOD_MUKURO.ZODIAC.gemini.hshrecover)
                end
                player:AddTag("rebornbyzodiacgemini")
                player.AnimState:SetMultColour(1, 1, 1, 0.2)
                player:DoStaticTaskInTime(0.8, function(inst)
                    inst.components.colourtweener:StartTween({ 1, 1, 1, 1 }, 3, function(inst)
                        player:RemoveTag("rebornbyzodiacgemini")	--3秒颜色混合恢复完毕，移除标签
                    end, false)
                end)
                --print("玩家".. tostring(player.userid) .. "当前剩余复活次数为：" .. tostring(statue_marble.components.mukuro_upgrade:GetLevel(tostring(player.userid) .. "_respawn")))
            end)
            --给予玩家3.8秒无敌(实测发现因为动画占用时长的原因，所以意义不大，符合预期)
            local OldGetAttacked = player.components.combat.GetAttacked
            player.components.combat.GetAttacked = function(self, attacker, damage, weapon, stimuli, spdamage, ...)
                if self.inst.components.health and self.inst.components.health:IsDead() then
                    return true
                end
                for k, v in pairs(self.inst.components.inventory.equipslots) do
                    if v.prefab == "armorskeleton" or v.prefab == "ruinshat" then --有骨甲或铥矿皇冠时优先用原来的（理应不会触发，因为是鬼魂状态，但某些模组鬼魂也能装备……）
                        return OldGetAttacked(self, attacker, damage, weapon, stimuli, spdamage, ...)
                    end
                end
                if self.inst:HasTag("respawnbyzodiacgemini") then
                    damage = 0  --物理伤害归0
                    spdamage = nil      --位面伤害无视
                end

                return OldGetAttacked(self, attacker, damage, weapon, stimuli, spdamage, ...)
            end

        end
    end
end)
