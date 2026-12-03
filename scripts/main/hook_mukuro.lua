--|**************************************|
--|****大部分钩子(hook)都会放在这个文件中***|
--|**************************************|

local ModLanguage = TUNING.MUKUROCONFIG.modlanguage --获取模组使用的语言
local TEMPLATES = require "widgets/redux/templates"
--local modisopen = KnownModIndex:IsModEnabled("workshop-3736718891") --判断四糸乃模组是否开启，方便后期联动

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

--////////////***************************////////////////////////////********************/******

AddClassPostConstruct("screens/playerhud", function(self)
    local OldCreateOverlays = self.CreateOverlays
    function self:CreateOverlays(owner)
        OldCreateOverlays(self, owner)
        -- 添加按钮
        local respawn_btn = TEMPLATES.StandardButton(
            function()  --按钮被点击时触发的函数
                SendModRPCToServer(MOD_RPC["mukuro"]["respawnbyzodiacgemini"])
                self.zodiacgemini_respawnbtn:Hide()
            end,
            ModLanguage and "从\"双子乌鸦雕塑\"处\n复活" or "reborn by \"Gemini Crow Sculpture\".",
			nil
		)

        --设置按钮大小
        respawn_btn:ForceImageSize(120, 60)
        --设置文本的位置和缩放
        respawn_btn:SetTextSize(18)
        respawn_btn.text:SetRegionSize(100, 50)
        respawn_btn.text:SetHAlign(0)
        respawn_btn.text:SetVAlign(0)

        --正式添加按钮
        self.zodiacgemini_respawnbtn = self:AddChild(respawn_btn)
        -- 设置按钮的位置与缩放
        self.zodiacgemini_respawnbtn:SetVAnchor(0)     -- 设置原点y坐标位置，0、1、2分别对应屏幕中、上、下  
        self.zodiacgemini_respawnbtn:SetHAnchor(0)     -- 设置原点x坐标位置，0、1、2分别对应屏幕中、左、右
        --self.zodiacgemini_respawnbtn:SetScaleMode(SCALEMODE_PROPORTIONAL)  -- 用于保持纵横比，全局常量 SCALEMODE_PROPORTIONAL = 2
        self.zodiacgemini_respawnbtn:SetMaxPropUpscale(2)    -- 设置UI最大缩放比例
        self.zodiacgemini_respawnbtn:Hide()     --按钮初始隐藏
    end
end)

--////////////***************************////////////////////////////********************/******


--//////////////////////////////////////////////////////////////////////////////////////////////
--钓淡水鱼概率获得双倍
AddComponentPostInit("fishingrod", function(self)
    local old_Collect = self.Collect
    self.Collect = function(self)
        local caughtfish = self.caughtfish  --被钓上来的鱼
        local fisherman = self.fisherman    --钓鱼者
        local is_double = fisherman and fisherman:HasTag("mukuro_picker_double") --判断是否满足双倍钓鱼的条件
        old_Collect(self)
        --40%概率获得双倍
        if is_double and caughtfish ~= nil and math.random() < TUNING.MOD_MUKURO.mukuro_eloah.pickchance then
            local extra = SpawnPrefab(caughtfish.prefab)
            if extra ~= nil then
                -- 继承世界潮湿度
                if extra.components.inventoryitem ~= nil then
                    extra.components.inventoryitem:InheritWorldWetnessAtTarget(caughtfish)
                end

                local inventory = fisherman.components.inventory
                if inventory ~= nil then
                    inventory:GiveItem(extra, nil, fisherman:GetPosition())
                else
                    extra.Transform:SetPosition(fisherman:GetPosition():Get())
                end
            end
        end
    end
end)

--烹饪锅有概率双倍收获
local cooking = require("cooking")
AddComponentPostInit("stewer", function(self)

    local OldHarvest = self.Harvest
    self.Harvest = function(self, picker, ...)
        if not picker then return OldHarvest(self, picker, ...) end

        local rec = cooking.GetRecipe(self.inst.prefab, self.product)
        local stacksize = rec and rec.stacksize or 1
        --40%概率双倍收获
        if self.done and picker:HasTag("mukuro_picker_double") and math.random() < TUNING.MOD_MUKURO.mukuro_eloah.pickchance then
            if self.product ~= nil then
                local loot = SpawnPrefab(self.product)
                if loot ~= nil then
                    if stacksize > 1 then
                        loot.components.stackable:SetStackSize(stacksize)
                    end
                    if picker ~= nil and picker.components.inventory ~= nil then
                        picker.components.inventory:GiveItem(loot, nil, self.inst:GetPosition())
                    else
                        LaunchAt(loot, self.inst, nil, 1, 1)
                    end
                end
            end
        end
        return OldHarvest(self, picker, ...)
    end
end)

--烤制食物有概率多一份
AddComponentPostInit("cooker", function(cooker)
    local OldCookItem = cooker.CookItem
    cooker.CookItem = function(self, item, chef)
        local newitem = OldCookItem(self, item, chef)
        --40%概率
        if chef:HasTag("mukuro_picker_double") and math.random() < TUNING.MOD_MUKURO.mukuro_eloah.pickchance then
            local extraItem = SpawnPrefab(newitem.prefab)
            if extraItem ~= nil and chef.components.inventory ~= nil then
                chef.components.inventory:GiveItem(extraItem)
            end
        end
        return newitem
    end
end)

--计算偏移
local function GetOffset(pos, min, max)
	local offset = FindWalkableOffset(pos, math.random() * TWOPI, min, max)
	local offset_x, offset_z = 0, 0
    if offset ~= nil then
        offset_x = pos.x + offset.x
        offset_z = pos.z + offset.z
    end
	return offset_x, pos.y, offset_z
end

--星宫六喰初始化后
local function pause_sanity(inst, delta, overtime)
    return true
end
local function pause_hunger(inst, delta, overtime)
    return true
end
--[[        --已取消通过任何方式达到暂停生命值的目的,否则太超模
local function pause_health(inst, amount, overtime, cause, ignore_invincible, afflicter, ignore_absorb)
    --放形态下不提供生命值暂停功能
    if inst:HasTag("Time_to_Shifururu") then
        return false
    end
    return true
end
]]

--local function pause_temprature(inst, delta)
--    return true
--end
--“闭”技能期间灵力值持续消耗
local function reiryoku_seguva(inst)
    if inst.components.mukuro_reiryoku and inst.components.mukuro_reiryoku:GetCurrent() >= 1 then
        inst.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.seguva.pause)
    else
        --灵力不足时重复发送事件退出暂停状态
        inst:PushEvent("pause_mukuro_state", {seguva = false})
    end
end

--设置武器样式
---@param mode string 形态
local function SetWeaponMode(prefab, doer, mode, image)
    prefab.mode = mode
    --inst.components.equippable:SetPreventUnequipping(prevent) --确定是否禁止卸下

    if prefab.components.inventoryitem then  --修改贴图
        prefab.components.inventoryitem.imagename = image
    end

    if prefab.OnEquip then    --重新装备，替换贴图，改变武器攻击力和攻击范围
        prefab:OnEquip(doer)
    end
end
--设置灵装样式
---@param mode string 形态
local function SetEloahMode(prefab, doer, mode, atlas, image)
    prefab.mode = mode
    --prefab.components.equippable:SetPreventUnequipping(prevent) --确定是否禁止卸下

    if prefab.components.inventoryitem then  --修改贴图
        prefab.components.inventoryitem.atlasname = atlas
        prefab.components.inventoryitem.imagename = image
    end

    if prefab.OnEquip then    --重新装备，替换贴图
        prefab:OnEquip(doer)
    end
end
--放形态下获得的buff
local function time_to_shifururu(inst, data)
    if data == nil then return end
    local weapon, eloah
    for _, v in pairs(inst.components.inventory.equipslots) do
        if v.prefab == "mukuro_michael" then
            weapon = v
        end
        if v.prefab == "mukuro_eloah" then
            eloah = v
        end
    end
    if data.entrance == true and (weapon == nil or eloah == nil) then   --封解主或灵装任意为空都无法进入放形态
        return
    end
    if data.entrance == false then  --若在战斗中失去了灵装，时间结束后依然能退出状态
        if weapon ~= nil then
            SetWeaponMode(weapon, inst, "staff", "mukuro_michael")
        end
        if eloah ~= nil then
            SetEloahMode(eloah, inst, "basic", "images/inventoryimages/mukuro_eloah.xml", "mukuro_eloah")
        end
    end

    if data.entrance == true then
        inst:AddTag("Time_to_Shifururu")
        SetWeaponMode(weapon, inst, "spear", "mukuro_michael_spear")
        SetEloahMode(eloah, inst, "shifururu", "images/inventoryimages/mukuro_release.xml", "mukuro_release")
        inst.components.health:SetAbsorptionAmount(TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_absorb)    --获得减伤
        inst.components.combat.externaldamagemultipliers:SetModifier(inst, TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_atk, "mukuro_shifururu_skill") --获得额外攻击倍率
        inst.components.damagetyperesist:AddResist("lunar_aligned", inst, 0.9, "mukuro_shadowbonus")--受到月亮阵营生物伤害减少10%
	    inst.components.damagetyperesist:AddResist("shadow_aligned", inst, 0.9, "mukuro_lunarresist")--受到暗影阵营生物伤害减少10%
        inst.components.damagetyperesist:AddResist("explosive", inst, 0, "mukuro_explosiveresist")--受到爆炸物伤害减少100%
		inst._mukuro_shifururu:set(true)
    elseif data.entrance == false then
        if inst:HasTag("Time_to_Shifururu") then
            inst:RemoveTag("Time_to_Shifururu")
        end
        inst.components.health:SetAbsorptionAmount(0)    --恢复减伤
        inst.components.combat.externaldamagemultipliers:RemoveModifier(inst, "mukuro_shifururu_skill")
        inst.components.damagetyperesist:RemoveResist("lunar_aligned", inst, "mukuro_shadowbonus")
	    inst.components.damagetyperesist:RemoveResist("shadow_aligned", inst, "mukuro_lunarresist")
        inst.components.damagetyperesist:RemoveResist("explosive", inst, "mukuro_explosiveresist")
		inst._mukuro_shifururu:set(false)
    end
    --注：击飞免疫 滑倒免疫 在sg中修改
end

--采集时双倍掉落
local function pickwork(inst, data)
    --**此方案改自流萤mod，在此表示感谢**--
    --数据空，被采集的对象为空，目标是交易者，或者采集圣匣，这些都不进行双倍采集
    if data == nil or data.object == nil or data.object.components.trader ~= nil or data.object.prefab == "vault_key_pedestal" then return end
    --没有对应标签时仅常规收集
    if not inst:HasTag("mukuro_picker_double") then return end

    local target = data.object   --被采集目标
    --local lootitem = data.loot  --掉落物
    local pickable = target.components.pickable --采集者
    
    if pickable and math.random() < TUNING.MOD_MUKURO.mukuro_eloah.pickchance then
        local pt = pickable.inst:GetPosition()  --获取被采集物的位置
        --针对使用掉落表生成产物的
        if pickable.use_lootdropper_for_product then
            local loot = {}
            for _, prefab in ipairs(pickable.inst.components.lootdropper:GenerateLoot()) do
                table.insert(loot, pickable.inst.components.lootdropper:SpawnLootPrefab(prefab))    --读取掉落表里的产物
            end
            for i, item in ipairs(loot) do
                if item.components.inventoryitem ~= nil then
                    inst.components.inventory:GiveItem(item, nil, pt)
                end
            end
        --针对不使用掉落表，直接生成产物的
        elseif pickable.product ~= nil then
            local loot = SpawnPrefab(pickable.product)  --额外生成一个
            if loot ~= nil then
                --让生成的新物品与原物品保持相同世界潮湿度
                if loot.components.inventoryitem ~= nil then
                    loot.components.inventoryitem:InheritWorldWetnessAtTarget(pickable.inst)
                end
                if pickable.numtoharvest > 1 and loot.components.stackable ~= nil then
                    loot.components.stackable:SetStackSize(pickable.numtoharvest)
                end
                inst.components.inventory:GiveItem(loot, nil, pt)
            end
        end
    end

end

local function GetLinkedSpellBook(inst)
	local item = inst.replica.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
	return item ~= nil and item:HasTag("mukuro_michael") and item or nil
end
AddPrefabPostInit("mukuro", function(inst)

    inst._mukuro_seguva = net_bool(inst.GUID, "_mukuro_seguva","_mukuro_seguva")    --用于判定当前是否处于“闭”技能暂停部分身体状态的持续期间
	inst._mukuro_shifururu = net_bool(inst.GUID, "_mukuro_shifururu", "_mukuro_shifururu")	--用于判断是否处于“放”技能期间，便于决定是否展示解除形态的技能

	inst.getlinkedspellbookfn = GetLinkedSpellBook

    if not TheWorld.ismastersim then --此行往上，主客机共有环境；此条件内部，客机环境；此条件往下，服务器环境
        return inst
    end

    inst:AddComponent("mukuro_reiryoku")                                                      --添加新的能量槽——灵力
    inst.components.mukuro_reiryoku:SetMax(TUNING.MOD_MUKURO.badge.mukuro_reiryoku.max)       --设置灵力最大值
    inst.components.mukuro_reiryoku.rate = TUNING.MOD_MUKURO.badge.mukuro_reiryoku.accumulate --设置基础恢复速度

    inst:AddComponent("mukuro_savemoddata")    --一个自定义组件，在其他地方有用到
    if not inst.components.timer then inst:AddComponent("timer") end    --确保拥有计时器组件


	local _old_PrefersToEat = inst.components.eater.PrefersToEat		--六喰会拒绝吃新鲜度为黄和红的食物
	inst.components.eater.PrefersToEat = function(self, food)
	    if food ~= nil
	        and food.components ~= nil
	        and food.components.perishable ~= nil
	        and not food.components.perishable:IsFresh()
	    then
	        return false
	    end

	    return _old_PrefersToEat(self, food)
	end

    inst:ListenForEvent("picksomething", pickwork)   --data = { object = self.inst, loot = loot }


    inst:ListenForEvent("spawn_hole_bymukuro", function (player, data)      --传送门生成
        if next(data) == nil then return end
        local portal1 = SpawnPrefab("mukuro_rataibu_portal")
        local portal2 = SpawnPrefab("mukuro_rataibu_portal")
		local ix,iy,iz = GetOffset(data.playerpos, 0.5, 2)
        portal1.Transform:SetPosition(ix, data.playerpos.y, iz)
        portal2.Transform:SetPosition(data.targetpos.x,data.targetpos.y,data.targetpos.z)
        portal1.components.teleporter:Target(portal2)
        portal2.components.teleporter:Target(portal1)
        portal1:PushEvent("mukuro_remove_this")
        portal2:PushEvent("mukuro_remove_this")
    end)
    inst:ListenForEvent("pause_mukuro_state",function(player, data)         --闭技能对自己使用时
        if data.seguva == true then
            inst.components.sanity.redirect = pause_sanity
            --inst.components.health.redirect = pause_health
            inst.components.hunger.redirect = pause_hunger
            --inst.components.temperature.redirect = pause_temprature
            inst.components.temperature.settemp = inst.components.temperature:GetCurrent()  --设置以当前温度暂停
            if inst.reiryoku_pausetask ~= nil then
                inst.reiryoku_pausetask:Cancel()
                inst.reiryoku_pausetask = nil
            end
            inst.reiryoku_pausetask = inst:DoPeriodicTask(1, reiryoku_seguva)
            if not inst._mukuro_seguva:value() then
				inst.components.talker:Say(STRINGS.MUKURO_STATE.PAUSE)
                inst._mukuro_seguva:set(true)      --标记为部分状态已暂停
            end
        else
            inst.components.sanity.redirect = nil
            --inst.components.health.redirect = nil
            inst.components.hunger.redirect = nil
            --inst.components.temperature.redirect = nil
            inst.components.temperature.settemp = nil
            if inst.reiryoku_pausetask ~= nil then
                inst.reiryoku_pausetask:Cancel()
                inst.reiryoku_pausetask = nil
            end
            if inst._mukuro_seguva:value() then
				inst.components.talker:Say(STRINGS.MUKURO_STATE.GENERIC)
                inst._mukuro_seguva:set(false)
            end
        end
    end)
    
    inst:ListenForEvent("ShiFururu_Time", time_to_shifururu)  --放技能对自己使用时

    inst:DoTaskInTime(0,function ()
        if inst.components.timer:TimerExists("exit_shifururu") then
            inst:PushEvent("ShiFururu_Time",{entrance = true})
            if inst.components.spellbookcooldowns then
                --重载游戏时检查若状态还在则继续冷却(spellbookcooldowns组件无自带保存冷却时间的功能)
                inst.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", inst.components.timer:GetTimeLeft("exit_shifururu"))
            end
        end
    end)
    inst:ListenForEvent("timerdone",function (inst, data)
        if data and data.name == "exit_shifururu" then
            inst.components.talker:Say(STRINGS.MUKURO_STATE.REMOVESHIFURURU)
            --TheNet:Say(STRINGS.MUKURO_STATE.REMOVESHIFURURU)
            inst:PushEvent("ShiFururu_Time", {entrance = false})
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


--hook暗影仆从的AI，使其不工作10秒就移除
--[[
local function IsWorkerBusy(inst)
    return inst.sg:HasAnyStateTag("working", "busy")
end
local function InstallSpawnOverride(inst)
    if inst._spawn_override_installed or inst.GetSpawnPoint == nil then
        return
    end
    local original_fn = inst.GetSpawnPoint
    inst.GetSpawnPoint = function(inst)
        local leader = inst.components.follower ~= nil and inst.components.follower.leader or nil
        if leader ~= nil and leader:HasTag("summonshadowworker") then
            return leader:GetPosition()
        end
        return original_fn(inst)
    end
    inst._spawn_override_installed = true
end
local function InstallIdleWatch(inst)
    if inst.prefab ~= "shadowworker" or inst._idle_watch_task ~= nil then
        return
    end
    inst._last_busy_time = GetTime()
    inst:ListenForEvent("newstate", function(inst, data)
        if IsWorkerBusy(inst) then
            inst._last_busy_time = GetTime()
        end
    end)

    inst._idle_watch_task = inst:DoPeriodicTask(0.5, function(inst)
        if IsWorkerBusy(inst) then
            inst._last_busy_time = GetTime()
        elseif GetTime() - inst._last_busy_time >= TUNING.MOD_MUKURO.ZODIAC.virgo.disappear then  --不工作超过一定时间就自动消失
            inst._last_busy_time = GetTime()
            inst:PushEvent("seekoblivion")
            if inst.components.follower ~= nil and inst.components.follower.leader ~= nil and inst.components.follower.leader:HasTag("summonshadowworker") then
                inst.components.follower.leader:RemoveTag("summonshadowworker")
            end
        end
    end)
end
AddBrainPostInit("shadowwaxwellbrain", function(brain)
    local inst = brain.inst

    InstallSpawnOverride(inst)
    if not inst._spawn_override_installed then
        inst:DoTaskInTime(0, InstallSpawnOverride)
    end
    
    InstallIdleWatch(inst)
end)
]]--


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

local old_read_fn = ACTIONS.READ.fn
ACTIONS.READ.fn = function(act)
    local target = act.target or act.invobject
	--对于本模组的书籍
    if target ~= nil and target:HasTag("mukuro_book") and target.components.book ~= nil and act.doer ~= nil then
        return target.components.book:OnRead(act.doer)	--直接从书籍自己的组件上走，不走reader组件
    end
    return old_read_fn(act)
end
--增加动作，仅针对本模组的书籍，无标签也能插入READ动作
AddComponentAction("SCENE", "book", function(inst, doer, actions, right)
    if inst:HasTag("mukuro_book") and not doer:HasTag("reader") and not inst:HasTag("fire") and not inst:HasTag("smolder") then
        table.insert(actions, ACTIONS.READ)
    end
end)
AddComponentAction("INVENTORY", "book", function(inst, doer, actions, right)
    if inst:HasTag("mukuro_book") and not doer:HasTag("reader") then
        table.insert(actions, ACTIONS.READ)
    end
end)
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
--hook一下book组件，不然检测不到reader组件还是会报错
AddComponentPostInit("book", function(self)
	local old_DoReadPenalties = self.DoReadPenalties
	function self:DoReadPenalties(reader)
		if reader.components.sanity ~= nil and self.inst:HasTag("mukuro_book") then
			--有阅读组件的，自己算倍率去。
			local mult = reader.components.reader and reader.components.reader:GetSanityPenaltyMultiplier() or 1
			reader.components.sanity:DoDelta((self.read_sanity or 0) * mult)
		else
			return old_DoReadPenalties(self, reader)
		end
	end
end)
--||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||



-- 修改目标state（两边同时修改的才放这里，单独的放在对应SG底部）
local function SGwilson(sg)
    local locomote_fn = sg.events.locomote.fn
    sg.events.locomote.fn = function(inst, data)
        local mukuro_inventory = inst.replica.inventory
        --非六喰玩家持有或未身着灵装时用原来的
        if not inst:HasTag("mukuro") or (not mukuro_inventory or not mukuro_inventory:EquipHasTag("mukuro_eloah")) then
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
    --------------------
    
    if sg.events and sg.events.attacked then    --放形态下免疫受击硬直效果
        local oldattackedfn = sg.events.attacked.fn
        sg.events.attacked.fn = function(inst, data)
            if inst:HasTag("player") then
                if inst:HasTag("mukuro") and inst:HasTag("Time_to_Shifururu") then
                    return
                elseif oldattackedfn then
                    return oldattackedfn(inst, data)
                end
            end
        end
    end

    if sg.events and sg.events.knockback then   --进入放形态时免疫击飞
		local oldknockbackfn = sg.events.knockback.fn
		sg.events.knockback.fn = function(inst, data)
			if inst:HasTag("mukuro") and inst:HasTag("Time_to_Shifururu") then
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
    
	--修改使用天蝎长弓时的攻击动作，避免违和感
	local attack_handler = sg.actionhandlers[ACTIONS.ATTACK]
	if attack_handler ~= nil then
	    local old_deststate = attack_handler.deststate
	    attack_handler.deststate = function(inst, action)
	        local weapon = inst.replica.combat and inst.replica.combat:GetWeapon() or nil
	        if weapon and weapon:HasTag("mukuro_scorpio_bow") then
	            return "mukuro_scorpio_bow_attack"
	        end
	        return old_deststate(inst, action)
	    end
	end


    --[[
    local old_castaoe = sg.actionhandlers[ACTIONS.CASTAOE].deststate    --修改封解主施法动作(太违和了，放弃)
    sg.actionhandlers[ACTIONS.CASTAOE].deststate = function(inst, action)
        if action.invobject ~= nil and action.invobject:HasTag("mukuro_michael") then

            return "veryquickcastspell"
        end
        return old_castaoe(inst, action)
    end--]]--

end
AddStategraphPostInit("wilson", SGwilson)
AddStategraphPostInit("wilson_client", SGwilson)



AddComponentPostInit("locomotor", function(self)
    -- 六喰身着灵装时禁用跳船（下面这样写不用考虑主客机同步和玩家开关延迟补偿, 让组件自己考虑去）
    local OldScanForPlatform = self.ScanForPlatform
    function self:ScanForPlatform(...)
        local can_hop, hop_x, hop_z, target_platform, blocked = OldScanForPlatform(self, ...)

        if self.inst:HasTag("mukuro") and (self.inst.replica.inventory and self.inst.replica.inventory:EquipHasTag("mukuro_eloah")) then
            can_hop = false
            blocked = true
        end

        return can_hop, hop_x, hop_z, target_platform, blocked
    end

    --六喰身着灵装时禁用所有地面的速度增益或减益
    local OldTempGroundSpeedMultiplier = self.TempGroundSpeedMultiplier
    function self:TempGroundSpeedMultiplier(...)
        if self.inst:HasTag("mukuro") and self.inst.replica.inventory and self.inst.replica.inventory:EquipHasTag("mukuro_eloah") then
            return 1
        else
            OldTempGroundSpeedMultiplier(self, ...)
        end
    end

    --飞行时免疫大部分减速(内容来自“夕”模组，十分感谢)
	local oldSetExternalSpeedMultiplier = self.SetExternalSpeedMultiplier
	self.SetExternalSpeedMultiplier = function(self, source, key, m)
        if self.inst:HasTag("mukuro") and self.inst.replica.inventory and self.inst.replica.inventory:EquipHasTag("mukuro_eloah") then
            if key == nil then
				return
			elseif m == nil or m <= 1 then  --此处可让减速失效
				self:RemoveExternalSpeedMultiplier(source, key)
				return
			end
			local src_params = self._externalspeedmultipliers[source]
			if src_params == nil then
				self._externalspeedmultipliers[source] = {
					multipliers = { [key] = m },
					onremove = function(source)
						self._externalspeedmultipliers[source] = nil
						self.externalspeedmultiplier = self:RecalculateExternalSpeedMultiplier(self._externalspeedmultipliers)
					end,
				}
				self.inst:ListenForEvent("onremove", self._externalspeedmultipliers[source].onremove, source)
				self.externalspeedmultiplier = self:RecalculateExternalSpeedMultiplier(self._externalspeedmultipliers)
			elseif src_params.multipliers[key] ~= m then
				src_params.multipliers[key] = m
				self.externalspeedmultiplier = self:RecalculateExternalSpeedMultiplier(self._externalspeedmultipliers)
			end
        elseif oldSetExternalSpeedMultiplier then
            return oldSetExternalSpeedMultiplier(self, source, key, m)
        end
    end
end)


--hook可燃组件，走在火象羊地皮上不自燃
AddComponentPostInit("burnable", function(self)
    local OldStartWildfire = self.StartWildfire
    self.StartWildfire = function(self, ...)
        if TheWorld ~= nil and TheWorld.ismastersim then
            local x, y, z = self.inst.Transform:GetWorldPosition()
			--所处位置为火象羊地皮上时，不会自燃
            if TheWorld.Map:GetTileAtPoint(x, y, z) == WORLD_TILES.FIRE_ARIES then
                return
            end
        end
        return OldStartWildfire(self, ...)
    end
end)


-- Hook战斗组件, 携带狮子座星石时不攻击就不会引发仇恨
AddComponentPostInit("combat", function(self)

    local old_SetRetargetFunction = self.SetRetargetFunction
    function self:SetRetargetFunction(period, fn)
        if fn ~= nil then
            local oldfn = fn
            fn = function(inst)
                local target, forcechange = oldfn(inst)
                --携带特定标签时不会被仇恨，但被该玩家攻击过则不再阻止
                if target ~= nil and target:HasTag("has_zodiac_leo") and target ~= self.lastattacker then
                    return nil
                end
                return target, forcechange
            end
        end
        return old_SetRetargetFunction(self, period, fn)
    end

    local old_SetTarget = self.SetTarget
    function self:SetTarget(target, ...)
         if target ~= nil and (target:HasTag("has_zodiac_leo") or target._block_aggro) and target ~= self.lastattacker then
            return
        end
        return old_SetTarget(self, target, ...)
    end
end)
-- 子实体生成时，如果目标是拥有特定标签的玩家，阻止其被设为仇恨
AddComponentPostInit("childspawner", function(self)
    local old_DoSpawnChild = self.DoSpawnChild
    function self:DoSpawnChild(target, prefab, radius, ...)
        if target ~= nil and target:HasTag("has_zodiac_leo") then
            target._block_aggro = true
            local child, b, c = old_DoSpawnChild(self, target, prefab, radius, ...)
            target._block_aggro = nil
            return child, b, c
        end
        return old_DoSpawnChild(self, target, prefab, radius, ...)
    end
end)

--修改行为组件，当玩家携带狮子座星石时不会主动远离
local PREFAB_LIST = {
    babybeefalo = true,     -- 小皮弗娄牛
    koalefant_summer = true,-- 夏考拉大象
    koalefant_winter = true,-- 冬考拉大象
    grassgekko = true,      -- 草壁虎
    grassgator = true,      -- 草鳄鱼
    butterfly = true,       -- 蝴蝶
    moonbutterfly = true,   -- 月娥
    carrat = true,          -- 胡萝卜鼠
    rabbit = true,          -- 兔子
    rabbitking_lucky = true,-- 机缘兔子
    lightninggoat = true,   -- 伏特羊
    spat = true,            -- 钢羊
    penguin = true,         -- 企鸥
    lightcrab = true,       -- 发光蟹
    deer = true,            -- 无眼鹿（注：无眼鹿不远离玩家并非好事，这里添加进来相当于做取舍）

}
AddGlobalClassPostConstruct("behaviours/runaway", "RunAway", function(self, inst, ...)
    if inst.prefab and PREFAB_LIST[inst.prefab] then
        self.hunternotags = self.hunternotags or {}
        --不远离具有"has_zodiac_leo"标签的玩家
        if not table.contains(self.hunternotags, "has_zodiac_leo") then
            table.insert(self.hunternotags, "has_zodiac_leo")
        end
    end
end)
--携带狮子座星石时鸟不会主动远离玩家
local SHOULDFLYAWAY_MUST_TAGS = { "notarget", "INLIMBO" } -- NOTE: SHOULDFLYAWAY_MUST_TAGS is actually used as canttags in FindEntity. Not renaming for mod compatibility
local SHOULDFLYAWAY_CANT_TAGS = { "player", "monster", "scarytoprey" } -- NOTE: SHOULDFLYAWAY_CANT_TAGS is actually used as oneoftags in FindEntity. Not renaming for mod compatibility
local function New_ShouldFlyAway(inst)
    return
        not inst.sg:HasAnyStateTag("sleeping", "busy", "flight")
        and (TheWorld.state.isnight or TheWorld.state.islunarhailing or
            (inst.components.health ~= nil and inst.components.health.takingfiredamage and not (inst.components.burnable and inst.components.burnable:IsBurning())) or
            FindEntity(inst, inst.flyawaydistance, function(ent) return not ent:HasTag("has_zodiac_leo") end, nil, SHOULDFLYAWAY_MUST_TAGS, SHOULDFLYAWAY_CANT_TAGS) ~= nil)
end
local function ReplaceThreatNear(node, inst)
    if node.name == "Threat Near" then
        node.fn = function() return New_ShouldFlyAway(inst) end
        return true
    end
    if node.children then
        for _, child in ipairs(node.children) do
            if ReplaceThreatNear(child, inst) then
                return true
            end
        end
    end
    return false
end

AddBrainPostInit("birdbrain", function(brain)
    local root = brain.bt and brain.bt.root
    if root then
        ReplaceThreatNear(root, brain.inst)
    end
end)



--//////////////////////////////////////////////////////////////////////////
--让六喰的料理入锅
local foodbymukuro = require("util/mukuro_foodlists")
for _, v in pairs(foodbymukuro) do
    -- 将料理添加到烹饪锅
    AddCookerRecipe("cookpot", v)
    AddCookerRecipe("archive_cookpot", v)
    --将所有料理添加到便携锅
    AddCookerRecipe("portablecookpot", v)


    if v.card_def then
        -- 如果有食谱卡定义则生成对应的食谱卡，大厨料理食谱卡无法被解读
        AddRecipeCard("cookpot", v)
    end
    RegisterInventoryItemAtlas(v.atlasname, v.imagename .. ".tex")
    if v.cookbook_atlas then
        table.insert(Assets, Asset("ALTAS", v.cookbook_atlas))
        RegisterInventoryItemAtlas(v.cookbook_atlas, v.cookbook_tex)
    end
end

---添加调味
GenerateSpicedFoods(foodbymukuro)
-- 生成的调味料理定义在官方的表中，但是由于模组加载晚于游戏因此需要自行添加到调味站配方
local spicedfoods = require("spicedfoods")
for _, v in pairs(spicedfoods) do
    if v.whethermod ~= true and v.whethermod == "mukuro_modfood" then
        -- 设定模组料理为非官方料理
        v.official = false
        -- 将调味料理配方添加到便携式调味站
        AddCookerRecipe("portablespicer", v)
    end
end
--//////////////////////////////////////////////////////////////////////////





--||||||*******|||||
--对部分物品显示文字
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
            --针对本模组的两个灵结晶
            if target:HasTag("mukuro_kaitul") or target:HasTag("mukuro_tiphereth") then
                str = str .. "\n灵力: +100"
            end
            --目标是封解主
            if target:HasTag("mukuro_michael") then
                local lvname, lvnum = "", 0
                local nametozh = {rataibu = "开", seguva = "闭", shifururu = "放", heresu = "解"}
                if target.replica.mukuro_upgrade then
                    str = str .. "\n"
                    for key, val in pairs(target.replica.mukuro_upgrade.upgrade) do
                        lvname = ModLanguage and nametozh[key] or tostring(key)
                        lvnum = val --target.replica.mukuro_upgrade:GetLevel(key)
                        str = str..lvname..":"..lvnum.." "
                    end
                end
            end
            --目标是灵装六番
            if target:HasTag("mukuro_eloah") then
                local lvname, lvnum = "", 0
                if target.replica.mukuro_upgrade then
                    str = str .. "\n"
                    for key, val in pairs(target.replica.mukuro_upgrade.upgrade) do
                        lvname = key
                        lvnum = target.replica.mukuro_upgrade:GetLevel(key)
                        str = str..lvname..":"..lvnum.." "
                    end
                end
                local tilereiyoku = ModLanguage and "灵力：+" or "spiritual_energy: +"
				local danwei = ModLanguage and "/分" or "/min"
                str = str .. "\n" .. tilereiyoku .. TUNING.MOD_MUKURO.mukuro_eloah.recoverreiryouku * 60 .. danwei
            end
            --如果目标是双子乌鸦雕塑
            if target:HasTag("mukuro_geministatue") then
                local tempstr = ModLanguage and " 剩余：" or " remaining: "
                if target.replica.mukuro_upgrade then
                    for key, val in pairs(target.replica.mukuro_upgrade.upgrade) do
                        local player = UserToPlayer(key:match("^(.-)_respawn$"))    --使用ID获取玩家实体
                        local pid = player ~= nil and player.name or "missing name"
                        local renum = val ~= nil and val or 0
                        str = str.. "\n"..pid..tempstr..renum
                    end
                end
            end
        end
        return old_SetString(text, str)
    end
end)
--||||||*******|||||