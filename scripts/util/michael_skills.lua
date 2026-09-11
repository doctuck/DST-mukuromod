
local function CenterReticuleUpdatePosition(inst, pos, reticule, ease, smoothing, dt)
    reticule.Transform:SetPosition(inst.Transform:GetWorldPosition())
    reticule.Transform:SetRotation(0)
end

local function TargetFn()
    return Vector3(ThePlayer.entity:LocalToWorldSpace(5, 0.001, 0)) -- Raised this off the ground a touch so it wont have any z-fighting with the ground biome transition tiles.
end

--灵力检查
local function CheckReiryoku(player, val)
    if player.components.mukuro_reiryoku then
        return player.components.mukuro_reiryoku:GetCurrent() >= val
    end
    return false    --此句理应不触发，仅做安全防范
end

--开技能施法（后续补充开启容器的功能）
local RETARGET_MUST_TAGS = { "_combat","_health" }    --必须要有这里面的标签
local RETARGET_CANT_TAGS = { "companion", "wall", "INLIMBO", "mukuro", "player" } --不能有这里面的标签
local function RataibuFn(inst, doer, pos)
    local ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 2, RETARGET_MUST_TAGS, RETARGET_CANT_TAGS, nil)
    if next(ents) ~= nil then   --有东西时，对范围内每一个怪物降下陨石
        for _, ent in pairs(ents) do
            local entpos = ent:GetPosition()
            --检查灵力是否足够释放
            if CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.rataibu.summon_rock) then
                SpawnPrefab("shadowmeteor").Transform:SetPosition(entpos.x, entpos.y, entpos.z)
                doer.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.rataibu.summon_rock)
            else
                inst.components.aoetargeting:SetRange(TUNING.MOD_MUKURO.mukuro_michael.skillrangedefault)        --恢复原距离
                inst.components.aoetargeting:SetEnabled(false)
                return false, "NOREIRYOKU"
            end
        end
    else
        if doer:GetPosition():DistSq(pos) < 2 then  --如果六喰位置距离施法点小于2的距离
            doer:PushEvent("pause_mukuro_state", {seguva = false})  --解除身上的三维暂停状态(如果有的话)
        else
            local x, y, z = doer.Transform:GetWorldPosition()
            doer:AddTag("mukuro_michael_rataibu")   --标记为施法状态进行中
            --让客户端打开地图
            SendModRPCToClient(GetClientModRPC("mukuro", "mukuro_showmap"), doer.userid, x, z, "tp_scroll")
        end
    end

    inst.components.aoetargeting:SetRange(TUNING.MOD_MUKURO.mukuro_michael.skillrangedefault)        --恢复原距离
    inst.components.aoetargeting:SetEnabled(false)
    return true
end

--不在这个列表的都可以打包
local CANT_BUNDLE = {"carnival_host","hermitcrab","chester","chester_eyebone","hutch","hutch_fishbowl","stalker_atrium","charlie","charlie_npc","charlie_npc_alt","player","playerghost"}
--闭技能施法
local function SeguvaFn(inst, doer, pos)
    if pos == nil then
        return false
    end
    local mukuro_reiryoku = doer.components.mukuro_reiryoku
    if not mukuro_reiryoku then --没有灵力组件的不能做
        return false
    end
    --如果范围内有六喰则执行暂停三维变化的操作，然后退出函数
    local player_pos = doer:GetPosition()
    if player_pos:DistSq(pos) < 2 then
        --此处六喰技能消耗在hook_mukuro文件内事件触发后执行
        doer:PushEvent("pause_mukuro_state", {seguva = true})
        inst.components.aoetargeting:SetEnabled(false)
        inst.components.aoetargeting:SetRange(8)    --恢复原距离
        return true
    end

    --以下功能需要六喰灵力足够才能进行
    if not CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.seguva.pack) then
        return false, "NOREIRYOKU"
    else
        mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.seguva.pack)  --先扣除，再施法，惩罚滥用者。
    end

    local ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 2, nil, {"_container", "FX", "INLIMBO", "mukuro"}, nil)    --容器、特效、被隐藏的实体，都不打包

    --如果范围内有可被挖掘的物品则先挖出来再重新搜索
    --for _, item in pairs(ents) do
    --    if item.components.workable ~= nil and item.components.workable:CanBeWorked() and item.components.workable:GetWorkAction() and item.components.workable:GetWorkAction().id == "DIG" then
    --        item.components.workable:WorkedBy(inst, 99)
    --    end
    --end
    --ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 2, nil, {"_container", "FX", "INLIMBO", "mukuro"}, nil)

    local container = SpawnPrefab("mukuro_michael_bundle")      --生成打包的包裹
    container.Transform:SetPosition(pos.x, pos.y, pos.z)

    --记录，然后打包
    local tprefabnames = {}
    for _, item in pairs(ents) do
        if not table.contains(CANT_BUNDLE, item.prefab) then    --筛选出无法被打包的物品，将可打包的封装起来。
            local tempa = item:GetSaveRecord()
            local stacknum = 1                                  --堆叠数量

            table.insert(container.containertable, tempa)       --存储（包含物品当前状态）
            if item.components.stackable then   -- 如果有堆叠组件
                stacknum = item.components.stackable:StackSize()
            end
            --table.insert(tprefabnames, tostring(item:GetDisplayName()))       --存储(保存物品的标记)
            table.insert(tprefabnames, {name = tostring(item:GetDisplayName()),count = tostring(stacknum)})

            item:DoTaskInTime(0, item.Remove)
        end
    end
    
    inst.components.aoetargeting:SetEnabled(false)
    inst.components.aoetargeting:SetRange(TUNING.MOD_MUKURO.mukuro_michael.skillrangedefault)    --恢复原距离

    --如果全都是不可打包，或者指定位置为空且大于六喰一定范围则不进行打包。
    if next(container.containertable) == nil then
        container:Remove()
        return false
    else
        container:SetContainerTable(tprefabnames)   --把存储的物品名字同步过去
    end

    return true
end

--设置武器样式
---@param mode string 形态
---@param prevent boolean 是否禁止卸下装备
local function SetWeaponMode(inst, doer, mode, image, speed, prevent)
    inst.mode = mode
    inst.components.equippable:SetPreventUnequipping(prevent) --确定是否禁止卸下
    inst.components.equippable.walkspeedmult = speed  --修改装备能增幅的移速

    if inst.components.inventoryitem then  --修改贴图
        inst.components.inventoryitem.imagename = image
    end

    if inst.OnEquip then    --重新装备，替换贴图，改变武器攻击力和攻击范围
        inst:OnEquip(doer)
    end
end
--设置灵装样式
---@param mode string 形态
---@param prevent boolean 是否禁止卸下装备
local function SetEloahMode(prefab, doer, mode, atlas, image, prevent)
    prefab.mode = mode
    prefab.components.equippable:SetPreventUnequipping(prevent) --确定是否禁止卸下

    if prefab.components.inventoryitem then  --修改贴图
        prefab.components.inventoryitem.atlasname = atlas
        prefab.components.inventoryitem.imagename = image
    end

    if prefab.OnEquip then    --重新装备，替换贴图
        prefab:OnEquip(doer)
    end
end
--放技能施法
local function ShifururuFn(inst, doer, pos)
    if doer.components.spellbookcooldowns and doer.components.spellbookcooldowns:IsInCooldown("michael_shifururu") then
        return false, "COOLDOWN"
    end

    --获取玩家位置
    local x, y, z = doer.Transform:GetWorldPosition()
    --检索身上的灵装, 必须要有灵装才能成功对自己施法，否则只对范围内的其他玩家施法
    if inst.components.equippable and (doer.components.inventory and doer.components.inventory:EquipHasTag("mukuro_eloah")) then

        local eloah
        for _, v in pairs(doer.components.inventory.equipslots) do
            if v.prefab == "mukuro_eloah" then
                eloah = v
                break
            end
        end
        
        --第一步：更改武器的样式 和 灵装的样式
        SetWeaponMode(inst, doer, "spear", "mukuro_michael_spear", TUNING.MOD_MUKURO.mukuro_michael.shifururu.mukuro_speed, true)    --改为长矛模式(实际是长戟)

        if eloah then
            SetEloahMode(eloah, doer, "shifururu", "images/inventoryimages/mukuro_release.xml", "mukuro_release", true)
        end

        --第二步：施加buff
        if not doer.components.timer then
            doer:AddComponent("timer")
        end
        if doer.components.timer:TimerExists("exit_shifururu") then -- 判断定时是否存在，存在的话，就重置计时
            doer.components.timer:SetTimeLeft("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time)
        else
            doer.components.timer:StartTimer("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time) --不存在就开启一个timer来计时
            doer.components.talker:Say("完全解放！")
            
            doer:PushEvent("ShiFururu_Time",{entrance = true})  --注：对自己释放“放”技能不消耗灵力
        end

        doer:ListenForEvent("timerdone",function (doer, data)
            if data and data.name == "exit_shifururu" then
                doer.components.talker:Say("收拢自身，取消“放”增幅")
                SetWeaponMode(inst, doer, "staff", "mukuro_michael", TUNING.MOD_MUKURO.mukuro_michael.defaultspeed, false)
                if eloah and eloah:IsValid() then
                    SetEloahMode(eloah, doer, "basic", "images/inventoryimages/mukuro_eloah.xml", "mukuro_eloah", false)
                end
                doer:PushEvent("ShiFururu_Time", {entrance = false})
            end
        end)

    end

    --检索范围内除了自己和其他六喰玩家以外的玩家
    local ents = TheSim:FindEntities(x, y or 0, z, 6, {"player"}, {"INLIMBO", "playerghost", "mukuro"}, nil)

    if next(ents) == nil and not doer:HasTag("Time_to_Shifuru") then
        inst.components.aoetargeting:SetEnabled(false)
        --调试语句
        --print(doer:HasTag("Time_to_Shifuru") and "有标签" or "做不到")
        --print(next(ents) == nil and "空列表" or "做不到")
        return false
    elseif next(ents) == nil and doer:HasTag("Time_to_Shifuru") then   --除了六喰外，假如是空表则提前退出(说明只执行了让六喰形态解放的功能)
        inst.components.aoetargeting:SetEnabled(false)
        if doer.components.spellbookcooldowns then  --释放技能结束，进入冷却
		    doer.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.lastime )
	    end
        return true
    else
        for _, ent in ipairs(ents) do    --其余在范围内的所有非六喰玩家
            --为这些玩家施加一定时间的buff
            if ent.components.combat then
                
                if ent.components.timer:TimerExists("exit_shifururu") then -- 判断定时是否存在，存在的话，就重置计时
                    ent.components.timer:SetTimeLeft("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time)
                else
                    ent.components.timer:StartTimer("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time) --不存在就开启一个timer来计时
                    ent.components.combat.externaldamagemultipliers:SetModifier(ent, TUNING.MOD_MUKURO.mukuro_michael.shifururu.other_atk, "mukuro_shifururu_skill") --获得额外攻击倍率
                    ent.components.locomotor:SetExternalSpeedMultiplier(ent, "shifururu_speed", TUNING.MOD_MUKURO.mukuro_michael.shifururu.other_speed) --设置额外移速（备注：人物基础无加成跑步速度是6)
                end
                ent:ListenForEvent("timerdone",function (ent, data)
                    if data and data.name == "exit_shifururu" then
                        ent.components.combat.externaldamagemultipliers:RemoveModifier(ent, "mukuro_shifururu_skill") --移除额外攻击倍率
                        ent.components.locomotor:RemoveExternalSpeedMultiplier(ent, "shifururu_speed")      --移除添加的额外移速
                        ent.components.locomotor:SetExternalSpeedMultiplier(ent, "shifururu_speed", 1.0)  --设置额外移速（避免出bug)
                    end
                end)
            end

        end
        inst.components.aoetargeting:SetEnabled(false)
        if doer.components.spellbookcooldowns then  --释放技能结束，进入冷却
		    doer.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.lastime + 60 )
	    end
        return true
    end

    

end

--官方拆解法杖, 直接抄过来用就行
local DESTSOUNDS =
{
    {   --magic
        soundpath = "dontstarve/common/destroy_magic",
        ing = { "nightmarefuel", "livinglog" },
    },
    {   --cloth
        soundpath = "dontstarve/common/destroy_clothing",
        ing = { "silk", "beefalowool" },
    },
    {   --tool
        soundpath = "dontstarve/common/destroy_tool",
        ing = { "twigs" },
    },
    {   --gem
        soundpath = "dontstarve/common/gem_shatter",
        ing = { "redgem", "bluegem", "greengem", "purplegem", "yellowgem", "orangegem" },
    },
    {   --wood
        soundpath = "dontstarve/common/destroy_wood",
        ing = { "log", "boards" },
    },
    {   --stone
        soundpath = "dontstarve/common/destroy_stone",
        ing = { "rocks", "cutstone" },
    },
    {   --straw
        soundpath = "dontstarve/common/destroy_straw",
        ing = { "cutgrass", "cutreeds" },
    },
}
local DESTSOUNDSMAP = {}
for i, v in ipairs(DESTSOUNDS) do
    for i2, v2 in ipairs(v.ing) do
        DESTSOUNDSMAP[v2] = v.soundpath
    end
end
DESTSOUNDS = nil    --释放表

local function CheckSpawnedLoot(loot)
    if loot.components.inventoryitem ~= nil then
        loot.components.inventoryitem:TryToSink()
    else
        local lootx, looty, lootz = loot.Transform:GetWorldPosition()
        if ShouldEntitySink(loot, true) or TheWorld.Map:IsPointNearHole(Vector3(lootx, 0, lootz)) then
            SinkEntity(loot)
        end
    end
end
local function SpawnLootPrefab(inst, lootprefab)
    if lootprefab == nil then
        return
    end

    local loot = SpawnPrefab(lootprefab)
    if loot == nil then
        return
    end

    local x, y, z = inst.Transform:GetWorldPosition()

    if loot.Physics ~= nil then
        local angle = math.random() * TWOPI
        loot.Physics:SetVel(2 * math.cos(angle), 10, 2 * math.sin(angle))

        if inst.Physics ~= nil then
            local len = loot:GetPhysicsRadius(0) + inst:GetPhysicsRadius(0)
            x = x + math.cos(angle) * len
            z = z + math.sin(angle) * len
        end

        loot:DoTaskInTime(1, CheckSpawnedLoot)
    end

    loot.Transform:SetPosition(x, y, z)

	loot:PushEvent("on_loot_dropped", {dropper = inst})

    return loot
end

local function destroystructure(staff, target)
    --获取物品配方
    local recipe = AllRecipes[target.prefab]
    if recipe == nil or FunctionOrValue(recipe.no_deconstruction, target) then
        --Action filters should prevent us from reaching here normally
        return false
    end

    local ingredient_percent =
        (   (target.components.finiteuses ~= nil and not FunctionOrValue(recipe.decon_ignores_finiteuses, target) and target.components.finiteuses:GetPercent()) or
            (target.components.fueled ~= nil and target.components.inventoryitem ~= nil and target.components.fueled:GetPercent()) or
            (target.components.armor ~= nil and target.components.inventoryitem ~= nil and target.components.armor:GetPercent()) or
            1
        ) / recipe.numtogive

    --V2C: Can't play sounds on the staff, or nobody
    --     but the user and the host will hear them!
    local caster = staff.components.inventoryitem.owner --法杖持有者
    --由于封解主除了六喰以外无法开启法术轮盘，因此此处无需判断caster是否为六喰

    -- If the target is a mimic, drop nightmarefuel instead of any of the recipe loot.
    if target.components.itemmimic then
        if caster then
		    caster.SoundEmitter:PlaySound("dontstarve/creatures/monkey/poopsplat")
        end
        target.components.itemmimic:TurnEvil(caster)
    else
        for i, v in ipairs(recipe.ingredients) do
            if caster ~= nil and DESTSOUNDSMAP[v.type] ~= nil then
                caster.SoundEmitter:PlaySound(DESTSOUNDSMAP[v.type])
            end
            if string.sub(v.type, -3) ~= "gem" or string.sub(v.type, -11, -4) == "precious" then
                --V2C: always at least one in case ingredient_percent is 0%
                local amt = v.amount == 0 and 0 or math.max(1, math.ceil(v.amount * ingredient_percent))
                for _ = 1, amt do
                    SpawnLootPrefab(target, v.type)
                end
            end
        end

        if target.components.inventory ~= nil then
            target.components.inventory:DropEverything()
        end

        if target.components.container ~= nil then
            target.components.container:DropEverything(nil, true)
        end

        if target.components.spawner ~= nil and target.components.spawner:IsOccupied() then
            target.components.spawner:ReleaseChild()
        end

        if target.components.occupiable ~= nil and target.components.occupiable:IsOccupied() then
            local item = target.components.occupiable:Harvest()
            if item ~= nil then
                item.Transform:SetPosition(target.Transform:GetWorldPosition())
                item.components.inventoryitem:OnDropped()
            end
        end

        if target.components.trap ~= nil then
            target.components.trap:Harvest()
        end

        if target.components.dryer ~= nil then
            target.components.dryer:DropItem()
        end

        if target.components.harvestable ~= nil then
            target.components.harvestable:Harvest()
        end

        if target.components.stewer ~= nil then
            target.components.stewer:Harvest()
        end

        if target.components.constructionsite ~= nil then
            target.components.constructionsite:DropAllMaterials()
        end

        if target.components.inventoryitemholder ~= nil then
            target.components.inventoryitemholder:TakeItem()
        end

        target:PushEvent("ondeconstructstructure", caster)

        if not target.no_delete_on_deconstruct then
            if target.components.stackable ~= nil then
                --if it's stackable we only want to destroy one of them.
                target.components.stackable:Get():Remove()
            else
                target:Remove()
            end
        end
    end

    if caster ~= nil then
        caster.SoundEmitter:PlaySound("dontstarve/common/staff_dissassemble")
        --有灵力组件时消耗灵力
        if caster.components.mukuro_reiryoku then
            caster.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.heresu.apart)
        end
        if caster.components.spellbookcooldowns then  --释放技能结束，进入冷却
		    caster.components.spellbookcooldowns:RestartSpellCooldown("michael_heresu", TUNING.MOD_MUKURO.mukuro_michael.heresu.apart_cooltime )
	    end
        return true
    end
end
--解技能施法
local function HeresuFn(inst, doer, pos)
    if doer.components.spellbookcooldowns and doer.components.spellbookcooldowns:IsInCooldown("michael_heresu") then
        return false, "COOLDOWN"
    end
    --寻找范围内的实体，但只取第一个。
    local ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 1, nil, nil, nil)
    local target = ents[1]

    if not target or not target:IsValid() then  --没有物品或者物品无效
        return false, "NOITEM"
    end
    local safetag = {"wall", "player", "playerghost" } --不会被解技能强制击杀的标签

    --灵力足够就能分解（若目标是生物，会因为没有合成配方而在destroystructure中第一步就返回）
    if CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.heresu.apart) then
        local destr = destroystructure(inst, target)
        --如果没有制作配方，但假如是生命体，则进行强制击杀
        if destr == false and target.components.health and not target.components.health:IsDead() then
            if target:HasAnyTag(safetag) then return false end    --建好的墙没有配方但有生命组件，需要排除击杀队列

            if CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.heresu.hit_death) then
                target.components.health:ForceKill()    --使用官方的强制击杀接口，出问题了找官方[doge]
                doer.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.heresu.hit_death)
                if doer.components.spellbookcooldowns then  --释放技能结束，进入冷却
		            doer.components.spellbookcooldowns:RestartSpellCooldown("michael_heresu", TUNING.MOD_MUKURO.mukuro_michael.heresu.lastime )
	            end
            else
                return false, "NOREIRYOKU"
            end
        elseif destr ~= true then   --destr == nil or false
            return false
        end
    else
        return false, "NOREIRYOKU"
    end


    inst.components.aoetargeting:SetEnabled(false)
    inst.components.aoetargeting:SetRange(TUNING.MOD_MUKURO.mukuro_michael.skillrangedefault)    --恢复原距离
    return true
end


local function StartAOETargeting(inst)
    --客户端显示
    local playercontroller = ThePlayer.components.playercontroller
    if playercontroller then
        playercontroller:StartAOETargetingUsing(inst)
    end
end

--封解主全部可施放的技能列表
local michael_skill_def = {
    {--开技能
        label = STRINGS.MUKURO_MICHAEL_SKILL.RATAIBU,
        onselect = function(inst)   --此函数会进入两次，选择技能时第一次进入为客户端，确认释放后第二次进入为双端
            SendModRPCToServer(MOD_RPC["mukuro"]["aoetargeting_change"])    --发送RPC让范围指示器能显示
            SendModRPCToServer(MOD_RPC["mukuro"]["reticule_change"])        --发送RPC改变施法距离
            inst.components.spellbook:SetSpellName(STRINGS.MUKURO_MICHAEL_SKILL.RATAIBU)    --技能显示名
			--inst.components.spellbook:SetSpellAction(nil)

            inst.components.aoetargeting:SetDeployRadius(0)
            inst.components.aoetargeting:SetAlwaysValid(false)
            inst.components.aoetargeting:SetAllowWater(true)        --水上可用
            inst.components.aoetargeting:SetAllowRiding(true)       --骑乘时可用
            --inst.components.aoetargeting:SetShouldRepeatCastFn(nil)
            inst.components.aoetargeting.reticule.reticuleprefab = "reticuleaoefiretarget_1"
            inst.components.aoetargeting.reticule.pingprefab = "reticuleaoefiretarget_1ping"
            inst.components.aoetargeting.reticule.mousetargetfn = nil
            inst.components.aoetargeting.reticule.targetfn = TargetFn
            inst.components.aoetargeting.reticule.updatepositionfn = nil
            
            if TheWorld.ismastersim then
				inst.components.aoetargeting:SetTargetFX("reticuleaoefiretarget_1")
                inst.components.aoespell:SetSpellFn(RataibuFn)
                inst.components.spellbook:SetSpellFn(nil)
            end
            
            -- 启动指示器（不用官方原版的StartTargeting()函数是因为有bug）
            if inst.components.reticule == nil then
	    	    local owner = ThePlayer
	    	    if owner and owner.components.playercontroller ~= nil then
	    	    	local inventoryitem = inst.replica.inventoryitem
	    	    	if inventoryitem ~= nil and inventoryitem:IsGrandOwner(owner) then
	    	    		inst:AddComponent("reticule")
	    	    		for k, v in pairs(inst.components.aoetargeting.reticule) do
	    	    			inst.components.reticule[k] = v
	    	    		end
	    	    		owner.components.playercontroller:RefreshReticule(inst)
	    	    	end
	    	    end
            end
        end,
        execute = StartAOETargeting,
		bank = "spell_icons_michael",
		build = "spell_icons_michael",
		anims =
		{
			idle = { anim = "open" },
			focus = { anim = "open_focus", loop = true },
			down = { anim = "open_pressed" },
            disabled = { anim = "open_disabled" },
		},
        widget_scale = 0.6,
    },
    {--闭技能
        label = STRINGS.MUKURO_MICHAEL_SKILL.SEGUVA,
        onselect = function(inst)   --此函数会进入两次，选择技能时第一次进入为客户端，确认释放后第二次进入为双端
            SendModRPCToServer(MOD_RPC["mukuro"]["aoetargeting_change"])

            inst.components.spellbook:SetSpellName(STRINGS.MUKURO_MICHAEL_SKILL.SEGUVA)
			--inst.components.spellbook:SetSpellAction(nil)

            inst.components.aoetargeting:SetDeployRadius(0)
            inst.components.aoetargeting:SetAlwaysValid(false)
            inst.components.aoetargeting:SetAllowWater(true)
            inst.components.aoetargeting:SetAllowRiding(true)
            --inst.components.aoetargeting:SetShouldRepeatCastFn(nil)
            inst.components.aoetargeting.reticule.reticuleprefab = "reticuleaoesmallhostiletarget"
            inst.components.aoetargeting.reticule.pingprefab = "reticuleaoesmallping"
            inst.components.aoetargeting.reticule.mousetargetfn = nil
            inst.components.aoetargeting.reticule.targetfn = TargetFn
            inst.components.aoetargeting.reticule.updatepositionfn = nil
            
            if TheWorld.ismastersim then
				inst.components.aoetargeting:SetTargetFX("reticuleaoefiretarget_1")
                inst.components.aoespell:SetSpellFn(SeguvaFn)
                inst.components.spellbook:SetSpellFn(nil)
            end
            SendModRPCToServer(MOD_RPC["mukuro"]["reticule_change"])    --改一下施法距离
            -- 启动指示器
            if inst.components.reticule == nil then
	    	    local owner = ThePlayer
	    	    if owner and owner.components.playercontroller ~= nil then
	    	    	local inventoryitem = inst.replica.inventoryitem
	    	    	if inventoryitem ~= nil and inventoryitem:IsGrandOwner(owner) then
	    	    		inst:AddComponent("reticule")
	    	    		for k, v in pairs(inst.components.aoetargeting.reticule) do
	    	    			inst.components.reticule[k] = v
	    	    		end
	    	    		owner.components.playercontroller:RefreshReticule(inst)
	    	    	end
	    	    end
            end
        end,
        execute = StartAOETargeting,
		bank = "spell_icons_michael",
		build = "spell_icons_michael",
		anims =
		{
			idle = { anim = "close" },
			focus = { anim = "close_focus", loop = true },
			down = { anim = "close_pressed" },
            disabled = { anim = "close_disabled" },
		},
        widget_scale = 0.6,
    },
    {--放技能
        label = STRINGS.MUKURO_MICHAEL_SKILL.SHIFURURU,
        onselect = function(inst)   --此函数会进入两次，选择技能时第一次进入为客户端，确认释放后第二次进入为双端
            local aoet = inst.components.aoetargeting
            local spellbook = inst.components.spellbook
            SendModRPCToServer(MOD_RPC["mukuro"]["aoetargeting_change"])
            spellbook:SetSpellName(STRINGS.MUKURO_MICHAEL_SKILL.SHIFURURU)

            --aoet:SetDeployRadius(0)
            aoet:SetAlwaysValid(false)
            aoet:SetAllowWater(true)
            aoet:SetAllowRiding(true)
            --aoet:SetRange(8)
            --aoet:SetShouldRepeatCastFn(nil)
            
            aoet.reticule.validcolour = { 1, 1, 0, 1 }
            aoet.reticule.invalidcolour = { 0.75, 0.15, 0, 1 }
            aoet.reticule.reticuleprefab = "reticulemultitarget"
            aoet.reticule.pingprefab = "reticulemultitargetping"
            aoet.reticule.targetfn = nil
            aoet.reticule.mousetargetfn = nil
            aoet.reticule.updatepositionfn = CenterReticuleUpdatePosition
            
            if TheWorld.ismastersim then
				inst.components.aoetargeting:SetTargetFX(nil)
                inst.components.aoespell:SetSpellFn(ShifururuFn)
                inst.components.spellbook:SetSpellFn(nil)
            end
            -- 启动指示器
            if inst.components.reticule == nil then
	    	    local owner = ThePlayer
	    	    if owner and owner.components.playercontroller ~= nil then
	    	    	local inventoryitem = inst.replica.inventoryitem
	    	    	if inventoryitem ~= nil and inventoryitem:IsGrandOwner(owner) then
	    	    		inst:AddComponent("reticule")
	    	    		for k, v in pairs(inst.components.aoetargeting.reticule) do
	    	    			inst.components.reticule[k] = v
	    	    		end
	    	    		owner.components.playercontroller:RefreshReticule(inst)
	    	    	end
	    	    end
            end
        end,
        execute = StartAOETargeting,
        bank = "spell_icons_michael",
		build = "spell_icons_michael",
		anims =
		{
			idle = { anim = "exc" },
			focus = { anim = "exc_focus", loop = true },
			down = { anim = "exc_pressed" },
            cooldown = { anim = "exc_cooldown"},
			disabled = { anim = "exc_disabled" },
		},
        widget_scale = 0.6,
        checkcooldown = function(user)
			--client safe
			return user
				and user.components.spellbookcooldowns
				and user.components.spellbookcooldowns:GetSpellCooldownPercent("michael_shifururu")
				or nil
		end,
		cooldowncolor = { 166/255, 165/255, 166/255, 0.8 },
    },
    {--解技能
        label = STRINGS.MUKURO_MICHAEL_SKILL.HERESU,
        onselect = function(inst)   --此函数会进入两次，选择技能时第一次进入为客户端，确认释放后第二次进入为双端
            SendModRPCToServer(MOD_RPC["mukuro"]["aoetargeting_change"])

            inst.components.spellbook:SetSpellName(STRINGS.MUKURO_MICHAEL_SKILL.HERESU)
			--inst.components.spellbook:SetSpellAction(nil)

            inst.components.aoetargeting:SetDeployRadius(0)
            inst.components.aoetargeting:SetAlwaysValid(false)
            inst.components.aoetargeting:SetAllowWater(true)
            inst.components.aoetargeting:SetAllowRiding(true)
            --inst.components.aoetargeting:SetShouldRepeatCastFn(nil)
            inst.components.aoetargeting.reticule.reticuleprefab = "reticuleaoe5line"
            inst.components.aoetargeting.reticule.pingprefab = "reticuleaoeping5line"
            inst.components.aoetargeting.reticule.mousetargetfn = nil
            inst.components.aoetargeting.reticule.targetfn = TargetFn
            inst.components.aoetargeting.reticule.updatepositionfn = nil
            
            if TheWorld.ismastersim then
				inst.components.aoetargeting:SetTargetFX("reticuleaoe5line")
                inst.components.aoespell:SetSpellFn(HeresuFn)
                inst.components.spellbook:SetSpellFn(nil)
            end
            SendModRPCToServer(MOD_RPC["mukuro"]["reticule_change"])    --改一下施法距离
            -- 启动指示器
            if inst.components.reticule == nil then
	    	    local owner = ThePlayer
	    	    if owner and owner.components.playercontroller ~= nil then
	    	    	local inventoryitem = inst.replica.inventoryitem
	    	    	if inventoryitem ~= nil and inventoryitem:IsGrandOwner(owner) then
	    	    		inst:AddComponent("reticule")
	    	    		for k, v in pairs(inst.components.aoetargeting.reticule) do
	    	    			inst.components.reticule[k] = v
	    	    		end
	    	    		owner.components.playercontroller:RefreshReticule(inst)
	    	    	end
	    	    end
            end
        end,
        execute = StartAOETargeting,
		bank = "spell_icons_michael",
		build = "spell_icons_michael",
		anims =
		{
			idle = { anim = "apart" },
			focus = { anim = "apart_focus", loop = true },
			down = { anim = "apart_pressed" },
            cooldown = { anim = "apart_cooldown"},
            disabled = { anim = "apart_disabled" },
		},
        widget_scale = 0.6,
        checkcooldown = function(user)
			--client safe
			return user
				and user.components.spellbookcooldowns
				and user.components.spellbookcooldowns:GetSpellCooldownPercent("michael_heresu")
				or nil
		end,
		cooldowncolor = { 166/255, 165/255, 166/255, 0.8 },
    }
}

local function OnOpenSpellBook(inst)
end

local function OnCloseSpellBook(inst)
end

local function CanUseSpellBook(inst, player)
    if player:HasTag("mukuro") and player.replica.inventory:EquipHasTag("mukuro_michael") then
        return true
    end
    return false
end

local function SetupSpell(inst)
    
    local spelllbook = inst:AddComponent("spellbook")               --法术轮盘组件
    local aoetargeting = inst:AddComponent("aoetargeting")          --范围指示器组件
    spelllbook:SetRequiredTag("mukuro")
    spelllbook:SetRadius(100)
    spelllbook:SetFocusRadius(100)--UIAnimButton don't use focus radius SPELLBOOK_FOCUS_RADIUS)
    spelllbook:SetItems(michael_skill_def)
    --spellbook:SetOnOpenFn(OnOpenSpellBook)
    --spellbook:SetOnCloseFn(OnCloseSpellBook)
    spelllbook:SetCanUseFn(CanUseSpellBook)                 --决定谁能使用该法术轮盘
    
    aoetargeting:SetAllowWater(true)
    aoetargeting.reticule.validcolour = { 1, .75, 0, 1 }
    aoetargeting.reticule.invalidcolour = { .5, 0, 0, 1 }
    aoetargeting:SetEnabled(false)
    --aoetargeting.reticule.ease = true
    aoetargeting.reticule.mouseenabled = true
    --aoetargeting.StartTargeting = StartTargeting
    
    if not TheWorld.ismastersim then
        return
    end
    inst:AddComponent("aoespell")

end
return {SetupSpell = SetupSpell}
