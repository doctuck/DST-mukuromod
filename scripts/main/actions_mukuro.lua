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
    doer:PushEvent("spawn_hole_bymukuro", {playerpos = playerpos, targetpos = pos})     --让玩家那边生成虫洞
    doer.Transform:SetPosition(pos.x, pos.y, pos.z)     --正式传送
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
        tempitem.Transform:SetPosition(pos.x + row, pos.y, pos.z + col)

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

--系统定义的场景有5个，可以在componentactions.lua中找到，分别使用不同的参数
--SCENE：参数inst, doer, actions, right。这一场景指的是在游戏主界面上对着实体的操作。比如右键点击收获浆果。
--USEITEM：参数inst, doer, target, actions, right。这一场景是选取一件物品，再点击地图上的东西或装备栏的物品，比如给篝火添加燃料 
--POINT：参数inst, doer, pos, actions, right。这一场景指的是对地图上任意一点执行的操作，比如装备传送法杖后，你可以右键点击地板，传送过去。
--EQUIPPED：参数inst, doer, target, actions, right。这一场景指的是装备了一件物品后，可以实施的操作，比如装备斧头后可以砍树。 
--INVENTORY：参数inst, doer, actions, right。这一场景是点击物品栏执行的操作。比如右键点击物品栏里的木甲，就会自动装备到身上。
--ISVALID：参数inst, action, right。这个不是定义的场景，是用于检测动作是否合法的，我们可以忽略它。
AddComponentAction("INVENTORY", "inventoryitem",  --第一个参数是动作类型， 第二个参数是关联的组件，第三个参数是调用的函数
    function(inst, doer, actions, right)
        --该函数内部都是客机环境
        if inst.prefab == "mukuro_michael_bundle" then
            table.insert(actions, ACTIONS.CHAI_BUNDLE)   --插入到官方的动作执行表中，这样就能显示动作
        end
    end
)
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--|||||||||||||||||||||拆“封印的包裹”动作结束|||||||||||||||||||||||
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||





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
