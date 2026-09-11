--|**************************************|
--|****大部分钩子(hook)都会放在这个文件中***|
--|**************************************|

local ModLanguage = TUNING.MUKUROCONFIG.modlanguage --获取模组使用的语言

--////////////////////////////////////////////////////////////////////////////////////////////////////////////
--badge相关
local ReiryokuBadge = require("widgets/mukuro_reiryokubadge")
local badgex, badgey, badgez = TUNING.MOD_MUKURO.badge.pos[1],TUNING.MOD_MUKURO.badge.pos[2],TUNING.MOD_MUKURO.badge.pos[3]  --读取设置好的全局变量来定位

local old_IsCharacterIngredient = GLOBAL.IsCharacterIngredient
GLOBAL.IsCharacterIngredient = function(ingredienttype)
    if ingredienttype == "decrease_reiryoku" then
        return true
    end
    return old_IsCharacterIngredient(ingredienttype)
end
--和状态显示UI放一层(生命、饥饿、理智)
AddClassPostConstruct("widgets/statusdisplays", function(self)
    if self.owner:HasTag("player") and self.owner:HasTag("mukuro") then --仅六喰可以拥有
        self.reiryoku = self:AddChild(self.owner.CreateReiryokuBadge ~= nil and self.owner.CreateReiryokuBadge(self.owner) or ReiryokuBadge(self.owner))
        self.reiryoku:SetPosition(badgex or -120, badgey or 40, badgez or 0)
        self.onreiryokudelta = nil
        self.inst:ListenForEvent("reiryoku_current_change", function(owner, data)
            if owner.replica.mukuro_reiryoku ~= nil then
                local percent = owner.replica.mukuro_reiryoku:GetPercent()
                --local max = owner.replica.mukuro_reiryoku:Max()
                --print("当前百分比为："..tostring(percent).." 最大值："..tostring(max))
                --print("当前近期值为："..tostring(owner.replica.mukuro_reiryoku:GetCurrent()))
                self.reiryoku:SetPercent(percent)
                if percent >= 0.75 and percent <= 1 then
                    self.reiryoku:SetStage(1)
                elseif percent >= 0.5 and percent < 0.75 then
                    self.reiryoku:SetStage(2)
                elseif percent >= 0.25 and percent < 0.5 then
                    self.reiryoku:SetStage(3)
                elseif percent >= 0 and percent < 0.25 then
                    self.reiryoku:SetStage(4)
                end
            --elseif owner.replica.mukuro_reiryoku == nil then
            --    print("组件为空")
            --else
            --    print("未知原因")
            end
        end, self.owner)
        local oldshowstatusnumbers = self.ShowStatusNumbers
        function self:ShowStatusNumbers()
            if oldshowstatusnumbers ~= nil then
                oldshowstatusnumbers(self)
            end
            self.reiryoku.num:Show()
        end

        local oldhidestatusnumbers = self.HideStatusNumbers
        function self:HideStatusNumbers()
            if oldhidestatusnumbers ~= nil then
                oldhidestatusnumbers(self)
            end
            self.reiryoku.num:Hide()
        end

        function self:SetReiryokuPercent(pct)
            self.reiryoku:SetPercent(pct, self.owner.replica.mukuro_reiryoku:Max())
        end

        function self:ReiryokuDelta(data)
            self:SetReiryokuPercent(data.percent)
            if self.reiryoku ~= nil and self.reiryoku.ReiryokuDelta then --一般不触发
                self.reiryoku:ReiryokuDelta(data.current)
            end
        end

        local function OnReiryokuSetGhostMode(inst, self)
            self.reiryoku:Hide()
            if self.onreiryokudelta ~= nil then
                self.inst:RemoveEventCallback("reiryoku_current_change", self.onreiryokudelta, self.owner)
            end
            self.onreiryokudelta = nil
        end
        local function OnReiryokuSetPlayerMode(inst, self)
            self.reiryoku:Show()
            if self.onreiryokudelta == nil then
                self.onreiryokudelta = function(owner, data) self:ReiryokuDelta(data) end
                self.inst:ListenForEvent("reiryoku_current_change", self.onreiryokudelta, self.owner)
            end
            self.reiryoku:SetPercent(self.owner.replica.mukuro_reiryoku:GetPercent())
        end

        local oldghostmode = self.SetGhostMode
        function self:SetGhostMode(ghostmode)
            if oldghostmode ~= nil then
                oldghostmode(self, ghostmode)
            end
            self.reiryoku_modetask = self.inst:DoStaticTaskInTime(0,
                ghostmode and OnReiryokuSetGhostMode or OnReiryokuSetPlayerMode, self)
        end
    --else
    --    print("灵力能量条加载失败(playername=" .. tostring(self.owner:GetDisplayName()) .. ".)")
    end
end)
--///////////////////////////////////////////////////////////////////////////////////////////////////////////////


--//////////////////////////////////////////////////////////////////////////////////////////////
--hook温度组件
AddComponentPostInit("temperature", function(self)
    local old_onupdate = self.OnUpdate
    self.OnUpdate = function(self, dt, applyhealthdelta)
        if self.redirect ~= nil then
            return
        end
        return old_onupdate(self, dt, applyhealthdelta)
    end

    local old_templature_delta = self.DoDelta
    self.DoDelta = function(self, delta)
        if self.redirect ~= nil then
            self.redirect(self.inst, delta)
            return
        end
        return old_templature_delta(self, delta)
    end

end)

--星宫六喰初始化后
local function pause_sanity(inst, delta, overtime)
    return true
end
local function pause_hunger(inst, delta, overtime)
    return true
end
local function pause_health(inst, amount, overtime, cause, ignore_invincible, afflicter, ignore_absorb)
    return true
end
local function pause_temprature(inst, delta)
    return true
end
local function reiryoku_seguva(inst)
    if inst.components.mukuro_reiryoku and inst.components.mukuro_reiryoku:GetCurrent() >= 1 then
        inst.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.seguva.pause)
    else
        --灵力不足时重复发送事件退出暂停状态
        inst:PushEvent("pause_mukuro_state", {seguva = false})
    end
end
--攻击时造成群攻
local function onattack(inst,data)

    local attacker = inst
    local target = data and data.target or nil
    local weapon = attacker and attacker.components.combat:GetWeapon()

    if not attacker:HasTag("Time_to_Shifuru") then  --未处于“放”形态直接返回
        return
    end
    if target == nil then return end    --无目标不执行


    local tx, ty, tz = target.Transform:GetWorldPosition()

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
--放形态下获得的buff
local function time_to_shifuru(inst, data)

    if data and data.entrance == true then
        inst:AddTag("Time_to_Shifuru")
        inst.components.health:SetAbsorptionAmount(TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_absorb)    --获得减伤
        inst.components.combat.externaldamagemultipliers:SetModifier(inst, TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_atk, "mukuro_shifururu_skill") --获得额外攻击倍率
        inst.components.damagetyperesist:AddResist("lunar_aligned", inst, 0.9, "mukuro_shadowbonus")--受到月亮阵营生物伤害减少10%
	    inst.components.damagetyperesist:AddResist("shadow_aligned", inst, 0.9, "mukuro_lunarresist")--受到暗影阵营生物伤害减少10%
        inst.components.damagetyperesist:AddResist("explosive", inst, 0, "mukuro_explosiveresist")--受到爆炸物伤害减少100%
    elseif data and data.entrance == false then
        if inst:HasTag("Time_to_Shifuru") then
            inst:RemoveTag("Time_to_Shifuru")
        end
        inst.components.health:SetAbsorptionAmount(0)    --恢复减伤
        inst.components.combat.externaldamagemultipliers:RemoveModifier(inst, "mukuro_shifururu_skill")
        inst.components.damagetyperesist:RemoveResist("lunar_aligned", inst, "mukuro_shadowbonus")
	    inst.components.damagetyperesist:RemoveResist("shadow_aligned", inst, "mukuro_lunarresist")
        inst.components.damagetyperesist:RemoveResist("explosive", inst, "mukuro_explosiveresist")
    end
    --注：击飞免疫滑倒免疫在sg中修改
end
AddPrefabPostInit("mukuro", function(inst)

    inst.AnimState:SetScale(1.1,1.1,0)

    if not TheWorld.ismastersim then --此行往上，主客机共有环境；此条件内部，客机环境；此条件往下，服务器环境
        return inst
    end

    inst:AddComponent("mukuro_reiryoku")                                                      --添加新的能量槽——灵力
    inst.components.mukuro_reiryoku:SetMax(TUNING.MOD_MUKURO.badge.mukuro_reiryoku.max)       --设置灵力最大值
    inst.components.mukuro_reiryoku.rate = TUNING.MOD_MUKURO.badge.mukuro_reiryoku.accumulate --设置基础恢复速度

    inst:AddComponent("mukuro_savemoddata")    --一个自定义组件，在其他地方有用到
    if not inst.components.timer then inst:AddComponent("timer") end    --确保拥有计时器组件


    local OldGetAttacked = inst.components.combat.GetAttacked
    inst.components.combat.GetAttacked = function(self, attacker, damage, weapon, stimuli, spdamage, ...)
        if self.inst.components.health and self.inst.components.health:IsDead() then
            return true
        end

        if math.random() <= 0.15 then   --常态15%概率闪避物理攻击
            damage = 0  --物理伤害归0
        end

        return OldGetAttacked(self, attacker, damage, weapon, stimuli, spdamage, ...)
    end

    inst:ListenForEvent("onattackother", onattack)      --监听击中事件（执行攻击时发送）
    inst:ListenForEvent("spawn_hole_bymukuro", function (player, data)      --虫洞生成
        if next(data) == nil then return end
        local worm1 = SpawnPrefab("wormhole")
        local worm2 = SpawnPrefab("wormhole")
        worm1.Transform:SetPosition(data.playerpos.x,data.playerpos.y,data.playerpos.z)
        worm2.Transform:SetPosition(data.targetpos.x,data.targetpos.y,data.targetpos.z)
        worm1.components.teleporter:Target(worm2)
        worm2.components.teleporter:Target(worm1)
        worm1:PushEvent("mukuro_remove_this")
        worm2:PushEvent("mukuro_remove_this")
    end)
    inst:ListenForEvent("pause_mukuro_state",function(player, data)         --闭技能对自己使用时
        if data.seguva == true then
            inst.components.talker:Say(STRINGS.MUKURO_STATE.PAUSE)
            inst.components.sanity.redirect = pause_sanity
            inst.components.health.redirect = pause_health
            inst.components.hunger.redirect = pause_hunger
            inst.components.temperature.redirect = pause_temprature
            inst.reiryoku_pausetask = inst:DoPeriodicTask(1, reiryoku_seguva)
            if not inst:HasTag("pause_three_dimensional") then
                inst:AddTag("pause_three_dimensional")      --标记为三维已暂停
            end
        else
            if inst:HasTag("pause_three_dimensional") then
                inst.components.talker:Say(STRINGS.MUKURO_STATE.GENERIC)
            end
            inst.components.sanity.redirect = nil
            inst.components.health.redirect = nil
            inst.components.hunger.redirect = nil
            inst.components.temperature.redirect = nil
            if inst.reiryoku_pausetask ~= nil then
                inst.reiryoku_pausetask:Cancel()
                inst.reiryoku_pausetask = nil
            end
            if inst:HasTag("pause_three_dimensional") then
                inst:RemoveTag("pause_three_dimensional")  --移除三维已暂停标签
            end
        end
    end)
    
    inst:ListenForEvent("ShiFururu_Time", time_to_shifuru)  --放技能对自己使用时

    inst:DoTaskInTime(0,function ()
        if inst.components.timer:TimerExists("exit_shifururu") then
            inst:PushEvent("ShiFururu_Time",{entrance = true})
        end
    end)
    
end)
--//////////////////////////////////////////////////////////////////////////////////////////////


--/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
--能力值相关的配方hook(抄星璃mod的，太感谢了！)
local old_IsCharacterIngredient = GLOBAL.IsCharacterIngredient
GLOBAL.IsCharacterIngredient = function(ingredienttype)
    if ingredienttype == "decrease_mukuro_reiryoku" then
        return true
    end
    return old_IsCharacterIngredient(ingredienttype)
end
CHARACTER_INGREDIENT.MUKURO_REIRYOKU = "decrease_mukuro_reiryoku"
local function AddNewCharacterIngredient(Builder)
    local old_HasCharacterIngredient = Builder.HasCharacterIngredient
    function Builder:HasCharacterIngredient(ingredient)
        if ingredient.type == CHARACTER_INGREDIENT.MUKURO_REIRYOKU then
            local amount_required = ingredient.amount
            local current = 0
            if self.inst.components.mukuro_reiryoku ~= nil then
                current = math.ceil(self.inst.components.mukuro_reiryoku.current)
            elseif self.inst.replica.mukuro_reiryoku ~= nil then
                current = math.ceil(self.inst.replica.mukuro_reiryoku:GetCurrent())
            end
            return current >= amount_required, current
        end
        return old_HasCharacterIngredient(self, ingredient)
    end

    local old_RemoveIngredients = Builder.RemoveIngredients
    if not old_RemoveIngredients then
        return
    end
    function Builder:RemoveIngredients(ingredients, recname, discounted)
        if self.freebuildmode then
            return
        end
        local recipe = AllRecipes[recname]
        if recipe then
            for k, v in pairs(recipe.character_ingredients) do
                if v.type == CHARACTER_INGREDIENT.MUKURO_REIRYOKU then
                    self.inst.components.mukuro_reiryoku:DoDelta(-v.amount)
                end
            end
        end
        old_RemoveIngredients(self, ingredients, recname, discounted)
    end
end
AddComponentPostInit("builder", function(self)
    AddNewCharacterIngredient(self)
end)
AddClassPostConstruct("components/builder_replica", function(self)
    AddNewCharacterIngredient(self)
end)
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////



--//////****************//////////////////////////*************/////////////
--在预设物初始化后
----蚁狮陷坑----------
local function ontimeoutbymukuro(inst, data)
    if data ~= nil and data.name == "sinkhole_bymukuro" and inst.components.timer then
        inst.components.timer:StopTimer("sinkhole_bymukuro")
        inst:Remove()
        --TheNet:Say("空间震影响消失")
    end
end
AddPrefabPostInit("antlion_sinkhole", function(inst)
    if not TheWorld.ismastersim then
        return inst
    end
    inst:ListenForEvent("spawnbymukuro", function(inst, data)
        inst.components.timer:StartTimer("sinkhole_bymukuro", math.random(6,TUNING.TOTAL_DAY_TIME * 0.5))
        --TheNet:Say("空间震生成")
    end)
    inst:ListenForEvent("timerdone", ontimeoutbymukuro)
end)
----虫洞----------
AddPrefabPostInit("wormhole", function(inst)
    if not TheWorld.ismastersim then
        return
    end
    if not inst.components.timer then
        inst:AddComponent("timer")
    end
    inst:ListenForEvent("mukuro_remove_this", function (inst)
        inst.components.timer:StartTimer(ModLanguage and "距离消失剩余：" or "Remaining-time:", 15)
        inst.mukuromod_player = true
    end)
    inst:ListenForEvent("timerdone", function (inst, data)
        if data~=nil and (data.name == "距离消失剩余：" or data.name == "Remaining-time:") then
            inst.components.timer:StopTimer("距离消失剩余：" or "Remaining-time:")
            if not (inst.components.teleporter:IsBusy() or inst.components.playerprox:IsPlayerClose()) then
                inst:Remove()
            else
                inst:DoTaskInTime(3, inst.Remove)
            end
        end
    end)
end)
----------------------
-----//////****************//////////////////////////*************/////////////
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--动作的HOOK或覆盖
ACTIONS.USESPELLBOOK.strfn = function(act)
	return (act.doer:HasTag("pyromaniac") and "PYROKINESIS")
        or (act.doer:HasTag("mukuro") and "REMOTE")
		or (act.doer:HasTag("handyperson") and "REMOTE")
		or (act.doer:HasTag("dogrider") and "WOBY")
        or (act.invobject and act.invobject:HasTag("abigail_flower") and "GHOSTTALK")
		or nil
end
ACTIONS.CLOSESPELLBOOK.strfn = function(act)
	return (act.doer:HasTag("pyromaniac") and "PYROKINESIS")
        or (act.doer:HasTag("mukuro") and "REMOTE")
		or (act.doer:HasTag("handyperson") and "REMOTE")
        or (act.invobject and act.invobject:HasTag("abigail_flower") and "GHOSTTALK")
		or nil
end
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||



-- 修改目标state（两边同时修改的才放这里，单独的放在对应SG底部）
local function SGwilson(sg)
    local locomote_fn = sg.events.locomote.fn
    sg.events.locomote.fn = function(inst, data)
        local mukuro_inventory = inst.replica.inventory
        if not inst:HasTag("mukuro") or (not mukuro_inventory or not mukuro_inventory:EquipHasTag("mukuro_eloah")) then    --非六喰玩家持有或未身着灵装时
            return locomote_fn(inst, data)
        end

        local old_GoToState = inst.sg.GoToState
        inst.sg.GoToState = function(self, state, ...)
            if state == "run_start" then
                state = "run_mukuro_start"
            elseif state == "run_stop" then
                state = "run_mukuro_stop"
            end
            return old_GoToState(self, state, ...)
        end

        locomote_fn(inst, data)
        inst.sg.GoToState = old_GoToState
    end

    if sg.events and sg.events.knockback then   --进入放形态时免疫击飞
		local oldknockbackfn = sg.events.knockback.fn
		sg.events.knockback.fn = function(inst, data)
			if inst:HasTag("mukuro") and inst:HasTag("Time_to_Shifuru") then
				return
			elseif oldknockbackfn then
				return oldknockbackfn(inst, data)
			end
		end
	end

    if sg.events and sg.events.feetslipped then     --穿戴灵装时免疫滑倒
		local oldfeetslippedfn = sg.events.feetslipped.fn
		sg.events.feetslipped.fn = function(inst)
			if inst:HasTag("mukuro") and (inst.replica.inventory and inst.replica.inventory:EquipHasTag("mukuro_eloah")) then
				return
			elseif oldfeetslippedfn then
				return oldfeetslippedfn(inst)
			end
		end
	end
end
AddStategraphPostInit("wilson", SGwilson)
AddStategraphPostInit("wilson_client", SGwilson)



-- 六喰身着灵装时禁用跳船（下面这样写不用考虑主客机同步和玩家开关延迟补偿, 让组件自己考虑去）
AddComponentPostInit("locomotor", function(self)
    local OldScanForPlatform = self.ScanForPlatform
    function self:ScanForPlatform(...)
        local can_hop, hop_x, hop_z, target_platform, blocked = OldScanForPlatform(self, ...)

        if self.inst:HasTag("mukuro") and (self.inst.replica.inventory and self.inst.replica.inventory:EquipHasTag("mukuro_eloah")) then
            can_hop = false
            blocked = true
        end

        return can_hop, hop_x, hop_z, target_platform, blocked
    end
end)




--||||||*******|||||
--让”封印的包裹“里的物品能够显示出来
AddClassPostConstruct("widgets/hoverer", function(self)
    local old_SetString = self.text.SetString

    self.text.SetString = function(text, str)
        local target = TheInput:GetHUDEntityUnderMouse() --适用于实体在物品栏
        if target ~= nil then
            target = target.widget ~= nil and target.widget.parent ~= nil and target.widget.parent.item
        else
            target = TheInput:GetWorldEntityUnderMouse() --适用于实体在游戏内的地皮上
        end
        if target and target.entity ~= nil then
            --目标是封印的包裹
            if target:HasTag("mukuro_michael_bundle") then
                if target.client_tableprefabnames and next(target.client_tableprefabnames) ~= nil then
                    -- 遍历。
                    for _, v in ipairs(target.client_tableprefabnames) do
                        str = str .. "\n" .. v.name .. "x" .. v.count
                    end
                end
            end
            --针对能恢复灵力的物品
            --if target:HasTag("recoverspiritual") then
            --    str = str .. "\n灵力: +100"
            --end
        end
        return old_SetString(text, str)
    end
end)
--||||||*******|||||