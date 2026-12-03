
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

--开技能施法
local RETARGET_MUST_TAGS = { "_combat","_health" }    --必须要有这里面的标签
local RETARGET_CANT_TAGS = { "companion", "wall", "INLIMBO", "player" } --不能有这里面的标签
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

--二级排除列表，不在这个列表的才可以打包(列表内的是物品名不是携带的标签)
local CANT_BUNDLE = {"multiplayer_portal","multiplayer_portal_moonrock","carnival_host","hermitcrab","chester","chester_eyebone","hutch","hutch_fishbowl","stalker_atrium","charlie","charlie_npc","charlie_npc_alt","wanderingtrader","wanderingtrader_revealed","cave_exit","mukuro_cancerhouse_exitdoor", "mukuro_michael_bundle"}
--上面这个列表对应的是：绚丽之门，            天体传送门，                    良羽鸦，      寄居蟹隐士，    切斯特，    眼骨，           哈奇，   星空（哈奇鱼缸）， 远古织影者，    查理，      npc查理，         暗影女王，       怪皮弗娄牛，         流浪商人，                楼梯，       巨蟹安全屋的房门,			 封印的包裹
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
    end

    local ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 2, nil, {"_container", "FX", "INLIMBO", "player", "playerghost", "portal"}, nil)    --容器、特效、被隐藏的实体、传送门，玩家都不打包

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
    local tprefabnames = {}  -- 主表
    local prefabIndex = {}   -- 子表引用
    for _, item in pairs(ents) do
        if not table.contains(CANT_BUNDLE, item.prefab) then    --筛选出无法被打包的物品，将可打包的封装起来。
            local tempa = item:GetSaveRecord()
            local stacknum = 1                                  --堆叠数量

            table.insert(container.containertable, tempa)       --存储（包含物品当前状态）
            if item.components.stackable then   -- 如果有堆叠组件
                stacknum = item.components.stackable:StackSize()
            end
            local name = tostring(item:GetDisplayName())

            if prefabIndex[name] then   --如果已有，则数量 +1，避免显示内容过多(不改变原始堆叠)
                prefabIndex[name].count = tostring(tonumber(prefabIndex[name].count) + stacknum)
            else        --如果没有，则新增一项
                prefabIndex[name] = { name = name, count = tostring(stacknum) }
            end

            --针对巨蟹安全屋做的额外工作（闭技能收纳只收纳外部建筑，不破坏真实房子位置内的物品）
            if item.prefab == "mukuro_cancerhouse" and item.components.teleporter ~= nil then
                local pre_exit = item.components.teleporter.targetTeleporter
                if pre_exit.components.teleporter ~= nil then
                    pre_exit.components.teleporter:Target(nil)
                end
                local tx, ty, tz = pre_exit.Transform:GetWorldPosition()
                local players = TheSim:FindEntities(tx, 0, tz, 20, nil, { "INLIMBO" }, {"player", "playerghost"})
                for i, v in ipairs(players) do
                    --将玩家传送到自身这边
                    if v.Physics ~= nil then
                        v.Physics:Teleport(pos.x, pos.y, pos.z)
                    elseif v.Transform ~= nil then
                        v.Transform:SetPosition(pos.x, pos.y, pos.z)
                    end
                    if v._cancercamera ~= nil then
                        v._cancercamera:set(false)
                    end
                    if v._incancerhouse ~= nil then
                        v._incancerhouse:set(false)
                    end
                end
                item.components.teleporter:Target(nil)
                local fxbase = TheSim:FindEntities(item:GetPosition().x, 0, item:GetPosition().z, 2, {"FX", "cancerhousebasefx"}, { "INLIMBO" }, nil)
                if next(fxbase) ~= nil then
                    for _ , fx in pairs(fxbase) do
                        fx:Remove()
                    end
                end
                item:DoTaskInTime(0, item.Remove)
            else
                item:DoTaskInTime(0, item.Remove)
            end
        else
            return false
        end
    end
    --将改好的子表存入主表，方便转移与同步
    for k, v in pairs(prefabIndex) do
        table.insert(tprefabnames, v)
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

    --释放
    --tprefabnames = nil
    prefabIndex = nil

    mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.seguva.pack)  --扣除打包物品所消耗的灵力

    return true
end


--放技能施法
local function ShifururuFn(inst, doer, pos)
    if doer.components.spellbookcooldowns and doer.components.spellbookcooldowns:IsInCooldown("michael_shifururu") then
		--外部检查过一遍了，理应不会触发
        return false, "COOLDOWN"
    end

    --获取玩家位置
    local x, y, z = doer.Transform:GetWorldPosition()
    --检索身上的灵装, 必须要有灵装才能成功对自己施法，否则只对范围内的其他玩家施法
    if inst.components.equippable and (doer.components.inventory and doer.components.inventory:EquipHasTag("mukuro_eloah")) then
        if not doer.components.timer then
            doer:AddComponent("timer")
        end

        if doer.components.timer:TimerExists("exit_shifururu") then -- 判断定时是否存在，存在的话，就重置计时
            doer.components.timer:SetTimeLeft("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time)
        else
            doer.components.timer:StartTimer("exit_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.time) --不存在就开启一个timer来计时
            doer.components.talker:Say(STRINGS.MUKURO_STATE.GETSHIFURURU)
            doer:PushEvent("ShiFururu_Time",{entrance = true})  --注：对自己释放“放”技能不消耗灵力
        end

    end

    --检索范围内除了自己和其他六喰玩家以外的玩家
    local ents = TheSim:FindEntities(x, y or 0, z, 8, {"player"}, {"INLIMBO", "playerghost", "mukuro"}, nil)

    if next(ents) == nil and not doer:HasTag("Time_to_Shifururu") then
        inst.components.aoetargeting:SetEnabled(false)
        --调试语句
        --print(doer:HasTag("Time_to_Shifururu") and "有标签" or "做不到")
        --print(next(ents) == nil and "空列表" or "做不到")
        return false, "NOELOAH"
    elseif next(ents) == nil and doer:HasTag("Time_to_Shifururu") then   --除了六喰外，假如是空表则提前退出(说明只执行了让六喰形态解放的功能)
        inst.components.aoetargeting:SetEnabled(false)
        if doer.components.spellbookcooldowns then  --释放技能结束，进入冷却
		    doer.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.lastime )   --（冷却时间组件似乎不受世界运行速度影响，但计时器组件会受运行速度影响）
	    end
        return true
    else
        for _, ent in ipairs(ents) do    --其余在范围内的所有非六喰玩家
            --为这些玩家施加一定时间的buff
            if ent.components.debuffable == nil then    --确保目标有可被挂debuff的组件
                ent:AddComponent("debuffable")
            end
            if ent.components.debuffable:HasDebuff("mukuro_buff_releasecombat") then    --已有buff可移除并重新添加，允许多个六喰玩家轮流释放技能给群体上buff
                ent.components.debuffable:RemoveDebuff("mukuro_buff_releasecombat")
            end
            ent.components.debuffable:AddDebuff("mukuro_buff_releasecombat", "mukuro_buff_releasecombat")

        end
        inst.components.aoetargeting:SetEnabled(false)
        if doer.components.spellbookcooldowns then  --释放技能结束，进入冷却（冷却时间组件似乎不受世界运行速度影响，但计时器组件会受运行速度影响）
		    doer.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", TUNING.MOD_MUKURO.mukuro_michael.shifururu.lastime )
	    end
        if doer.components.mukuro_reiryoku then
            doer.components.mukuro_reiryoku:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.shifururu.otherplayer)
        end
        return true
    end

end

--解除放技能施法的施法
local function UnShifururuFn(inst, doer, pos)
	--停止计时
	doer.components.timer:StopTimer("exit_shifururu")
	doer:PushEvent("timerdone", {name = "exit_shifururu"})
	--doer:PushEvent("ShiFururu_Time", {entrance = false})

	--主动解除的只有30秒冷却
    if doer.components.spellbookcooldowns and doer.components.spellbookcooldowns:IsInCooldown("michael_shifururu") then
		doer.components.spellbookcooldowns:RestartSpellCooldown("michael_shifururu", 30 )
		--doer.components.spellbookcooldowns:StopSpellCooldown("michael_shifururu")
    end
	inst.components.aoetargeting:SetEnabled(false)
	return true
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
    local ents = TheSim:FindEntities(pos.x, pos.y or 0, pos.z, 1.2, nil, nil, nil)
    local target = ents[1]

    if target == nil or not target:IsValid() then  --没有物品或者物品无效
        return false, "NOITEM"
    end
    local safetag = {"wall" } --不会被解技能挂defbuff的标签
    --没开启pvp就将玩家和带有同伴标签的视为安全，不能被挂debuff
    if not TheNet:GetPVPEnabled() then
        table.insert(safetag, "player")
        table.insert(safetag, "playerghost")
        table.insert(safetag, "companion")
    end

    --灵力足够就能分解（若目标是生物，会因为没有合成配方而在destroystructure中第一步就返回）
    if CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.heresu.apart) then
        local destr = destroystructure(inst, target)
        --如果没有制作配方，但假如是生命体且能战斗，则挂一个持续扣血的debuff
        if destr == false and target.components.health and not target.components.health:IsDead() and target.components.combat then
            --if target:HasAnyTag(safetag) then return false end    --建好的墙没有配方但有生命组件，需要排除击杀队列，避免浪费灵力

            if CheckReiryoku(doer, TUNING.MOD_MUKURO.mukuro_michael.heresu.hit_death) then
                --target.components.health:ForceKill()    --强制击杀（太超模已取消）
                if target.components.debuffable == nil then    --确保目标有可被挂debuff的组件
                    target:AddComponent("debuffable")
                end
                if target.components.debuffable:HasDebuff("mukuro_buff_losshealth") then
                    target.components.debuffable:RemoveDebuff("mukuro_buff_losshealth")
                end
                if not target:HasOneOfTags(safetag) then
                    target.components.debuffable:AddDebuff("mukuro_buff_losshealth", "mukuro_buff_losshealth")
                end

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
local skillname = {"rataibu", "seguva", "heresu", "shifururu"}
local michael_skill_def = {
    RATAIBU = {--开技能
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
			idle = { anim = "open" },
			focus = { anim = "open_focus", loop = true },
			down = { anim = "open_pressed" },
            disabled = { anim = "open_disabled" },
		},
        widget_scale = 0.6,
		checkenabled = function(user)
			local rider = user and user.replica.rider
			return not (rider and rider:IsRiding())
		end,
    },
    SEGUVA = {--闭技能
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
		checkenabled = function(user)
			local rider = user and user.replica.rider
			return not (rider and rider:IsRiding())
		end,
    },
	HERESU = {--解技能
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
		cooldowncolor = { 78/255, 78/255, 33/255, 0.8 },
    },
    SHIFURURU = {--放技能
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
            aoet.reticule.reticuleprefab = "reticuleaoesummon"
            aoet.reticule.pingprefab = "reticuleaoesummonping"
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
		checkenabled = function(user)
			local rider = user and user.replica.rider
			return not (rider and rider:IsRiding())
		end,
        checkcooldown = function(user)
			--client safe
			return user
				and user.components.spellbookcooldowns
				and user.components.spellbookcooldowns:GetSpellCooldownPercent("michael_shifururu")
				or nil
		end,
		cooldowncolor = { 78/255, 78/255, 33/255, 0.8 }, --冷却纹理的RGBA
    },
	UNSHIFURURU = {	--解除"放"技能形态的技能
        label = STRINGS.MUKURO_MICHAEL_SKILL.UNSHIFURURU,
        onselect = function(inst)   --此函数会进入两次，选择技能时第一次进入为客户端，确认释放后第二次进入为双端
            local aoet = inst.components.aoetargeting
            local spellbook = inst.components.spellbook
            SendModRPCToServer(MOD_RPC["mukuro"]["aoetargeting_change"])
            spellbook:SetSpellName(STRINGS.MUKURO_MICHAEL_SKILL.UNSHIFURURU)

			 --aoet:SetDeployRadius(0)
            aoet:SetAlwaysValid(false)
            aoet:SetAllowWater(true)
            aoet:SetAllowRiding(true)
            --aoet:SetRange(8)
            --aoet:SetShouldRepeatCastFn(nil)
            
            aoet.reticule.validcolour = { 1, 1, 0, 1 }
            aoet.reticule.invalidcolour = { 0.75, 0.15, 0, 1 }
            aoet.reticule.reticuleprefab = "reticuleaoesummon"
            aoet.reticule.pingprefab = "reticuleaoesummonping"
            aoet.reticule.targetfn = nil
            aoet.reticule.mousetargetfn = nil
            aoet.reticule.updatepositionfn = CenterReticuleUpdatePosition
            
            if TheWorld.ismastersim then
				inst.components.aoetargeting:SetTargetFX(nil)
                inst.components.aoespell:SetSpellFn(UnShifururuFn)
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
			idle = { anim = "unexc" },
			focus = { anim = "unexc_focus", loop = true },
			down = { anim = "unexc_pressed" },
			disabled = { anim = "unexc_disabled" },
		},
        widget_scale = 0.6,
		checkenabled = function(user)
			local rider = user and user.replica.rider
			return not (rider and rider:IsRiding())
		end,
		cooldowncolor = { 78/255, 78/255, 33/255, 0.8 }, --冷却纹理的RGBA
	}

}


local spell_skills = {}
local function DoUpdateSpells(inst, force)
	local owner =  nil
    --获取物品的持有者(因为是双端，不知道为什么服务器没拿到客机的数据，所以只能分开获取，反正总能拿到一个)
    if TheNet:GetIsClient() then
        owner = inst.replica.inventoryitem:IsHeld() and ThePlayer or nil
    elseif TheNet:GetIsServer() then
        owner = inst.components.inventoryitem:IsHeld() and inst.components.inventoryitem.owner or nil
    end

	if owner == nil or not owner:HasTag("mukuro") then
        return
    end
    if not inst.replica.mukuro_upgrade then --必须要有升级组件才能执行
        return
    end
    spell_skills = {}   --每次更新前释放干净
    --所有技能均需要对应类型等级达到 20 级解锁
    for _, name in pairs(skillname) do
        if inst.replica.mukuro_upgrade:IsExist(name) and inst.replica.mukuro_upgrade:GetLevel(name) >= 20 then
            table.insert(spell_skills, michael_skill_def[string.upper(name)])
        end
    end
	if owner._mukuro_shifururu ~= nil and owner._mukuro_shifururu:value() == true then
		table.insert(spell_skills, michael_skill_def["UNSHIFURURU"])
	end

    inst.components.spellbook:SetItems(spell_skills)    --重新插入技能表
    
end

local function OnOpenSpellBook(inst)
    
end

local function OnCloseSpellBook(inst)
end

--根据玩家z坐标判断玩家是否在巨蟹安全屋内，屋内不能使用封解主的法术
local function checkz(z)
    if z and z >= 1750 and z <= 2050 then
        return true
    end
    return false
end
local function CanUseSpellBook(inst, player)
    if player:HasTag("mukuro") and inst.replica.equippable:IsEquipped() and not checkz(player:GetPosition().z)  then
        return true
    end
    return false
end

local function SetupSpell(inst)
    
    local spellbook = inst:AddComponent("spellbook")               --法术轮盘组件
    local aoetargeting = inst:AddComponent("aoetargeting")          --范围指示器组件
    spellbook:SetRequiredTag("mukuro")
    spellbook:SetRadius(100)
    spellbook:SetFocusRadius(100)--UIAnimButton don't use focus radius SPELLBOOK_FOCUS_RADIUS
    spellbook:SetItems(spell_skills)
    --spellbook:SetOnOpenFn(OnOpenSpellBook)
    --spellbook:SetOnCloseFn(OnCloseSpellBook)
    spellbook:SetCanUseFn(CanUseSpellBook)                 --决定谁能使用该法术轮盘
    
    aoetargeting:SetAllowWater(true)
    aoetargeting.reticule.validcolour = { 1, .75, 0, 1 }
    aoetargeting.reticule.invalidcolour = { .5, 0, 0, 1 }
    aoetargeting:SetEnabled(false)
    --aoetargeting.reticule.ease = true
    aoetargeting.reticule.mouseenabled = true
    --aoetargeting.StartTargeting = StartTargeting
    
    inst._updatespells = net_bool(inst.GUID, "mukuro_michael.mukuro_updateskills", "update_michael_skills")

    
    inst:ListenForEvent("update_michael_skills", function ()
        inst:DoTaskInTime(0,function () --听到事件后延迟一帧再执行更新，让数据能够同步
            DoUpdateSpells(inst)
        end)
    end)

    if not TheWorld.ismastersim then
        return inst
    end
    inst:AddComponent("aoespell")

end
return {SetupSpell = SetupSpell}
