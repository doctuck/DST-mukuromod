local function Temp_ToggleOffPhysics(inst)
	inst.sg.statemem.isphysicstoggle = true
	inst.Physics:SetCollisionMask(COLLISION.GROUND)
end
local function Temp_ToggleOnPhysics(inst)
	inst.sg.statemem.isphysicstoggle = nil
	if inst.replica.inventory and inst.replica.inventory:EquipHasTag("mukuro_eloah") then
		inst.Physics:SetCollisionGroup(COLLISION.FLYERS)
		inst.Physics:SetCollisionMask(
			TheWorld:CanFlyingCrossBarriers() and COLLISION.GROUND or COLLISION.WORLD,
			COLLISION.FLYERS
		)
	else
		inst.Physics:SetCollisionMask(
			COLLISION.WORLD,
			COLLISION.OBSTACLES,
			COLLISION.SMALLOBSTACLES,
			COLLISION.CHARACTERS,
			COLLISION.GIANTS
		)
	end
end

--判断是否游泳待机
local function ShouldStaySwimming(inst)
	if inst == nil or not inst:IsValid() then return false end
	if inst:HasTag("playerghost") then return false end
	if inst.components.inventory == nil or not inst.components.inventory:EquipHasTag("mukuro_zodiac_capricorn") then return false end
	if not inst:HasTag("swimming") then return false end
	if inst.components.rider ~= nil and inst.components.rider:IsRiding() then return false end
	if inst.components.health ~= nil and inst.components.health:IsDead() then return false end
	local x, y, z = inst.Transform:GetWorldPosition()
	if not TheWorld.Map:IsOceanAtPoint(x, y, z, false) then return false end
	if TheWorld.Map:IsPassableAtPoint(x, y, z) then return false end
	if TheWorld.Map:GetPlatformAtPoint(x, z) ~= nil then return false end
	return true
end

local function OnSwimTalk(inst, data)
	if inst.sg.statemem.talktask then
		inst.sg.statemem.talktask:Cancel()
		inst.sg.statemem.talktask = nil
	end
	if data then
		if not ShouldStaySwimming(inst) then return end
		inst.components.locomotor:Stop()
		inst.components.locomotor:Clear()
		
		inst.AnimState:PlayAnimation("mukuro_swimming_talk_loop", true)

		inst.sg.statemem.talktask = inst:DoTaskInTime(data.duration or (2 + math.random() * 0.5), function(inst)
			inst.sg.statemem.talktask = nil
			if inst.sg:HasStateTag("swimming") then
				inst.sg:GoToState("mukuro_swim_idle")
			end
		end)
		return true
	end
	if inst.sg:HasStateTag("swimming") then
		inst.sg:GoToState("mukuro_swim_idle")
	end
end


--坐沙发和睡沙发时的三维变化
---@param data boolean|nil true表示睡眠，false表示坐，nil表示移除buff
local function sofabuff(inst, data)
	if inst.cancerhouse_sofabuff ~= nil then
		inst.cancerhouse_sofabuff:Cancel()
		inst.cancerhouse_sofabuff = nil
	end

	if data == nil then
		return
	end

	inst.cancerhouse_sofabuff = inst:DoPeriodicTask(1, function()
		--睡眠时(因为此状态没有前摇后摇，所以需要读取当前动画判断时机)
		if inst.AnimState:IsCurrentAnimation("dozy") and data == true then
			if inst.components.hunger ~= nil then
				inst.components.hunger:DoDelta(-2)
			end
			if inst.components.sanity ~= nil then
				inst.components.sanity:DoDelta(2)
			end
			if inst.components.health ~= nil then
				inst.components.health:DoDelta(3)
			end
			if inst.components.spiritual_energy ~= nil then
				inst.components.spiritual_energy:DoDelta(2)
			elseif inst.components[tostring(inst.prefab) .. "_reiryoku"] ~= nil then
				inst.components[tostring(inst.prefab) .. "_reiryoku"]:DoDelta(2)
			end
			--坐下时
		elseif data == false then
			if inst.components.hunger ~= nil then
				inst.components.hunger:DoDelta(-1)
			end
			if inst.components.sanity ~= nil then
				inst.components.sanity:DoDelta(1)
			end
			if inst.components.health ~= nil then
				inst.components.health:DoDelta(2)
			end
			if inst.components.spiritual_energy ~= nil then
				inst.components.spiritual_energy:DoDelta(1)
			elseif inst.components[tostring(inst.prefab) .. "_reiryoku"] ~= nil then
				inst.components[tostring(inst.prefab) .. "_reiryoku"]:DoDelta(1)
			end
		end
	end)
end

local actionhandlers = {
}

local states = {
	State {
		name = "run_mukuro_start",
		tags = { "moving", "running", "canrotate", "autopredict", "noslip" },

		onenter = function(inst)
			inst.sg.mem.footsteps = 0
			inst.components.locomotor:RunForward()
			inst.AnimState:PlayAnimation("run_mukuro_pre")
			--inst.sg:SetTimeout(0.5)
		end,

		onupdate = function(inst)
			inst.components.locomotor:RunForward()
		end,

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("run_mukuro")
				end
			end),
		},
	},
	State {
		name = "run_mukuro",
		tags = { "moving", "running", "canrotate", "autopredict", "noslip" },

		onenter = function(inst)
			inst.components.locomotor:RunForward()
			if not inst.AnimState:IsCurrentAnimation("run_mukuro_loop") then
				inst.AnimState:PlayAnimation("run_mukuro_loop", true)
			end

			inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
		end,

		onupdate = function(inst)
			inst.components.locomotor:RunForward()
		end,

		ontimeout = function(inst)
			inst.sg:GoToState("run_mukuro")
		end,
	},
	State {
		name = "run_mukuro_stop",
		tags = { "canrotate", "idle", "autopredict", "noslip" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			--inst.Physics:Stop()
			inst.AnimState:PlayAnimation("run_mukuro_pst")
			--inst.sg:SetTimeout(0.5)
		end,

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},
		--onexit = function(inst)
		--    if not inst.sg.statemem.stop then
		--		inst.AnimState:SetBank("wilson")
		--	end
		--end,
	},
	State {
		name = "mukuro_entrance_pre",
		tags = { "doing", "busy", "canrotate" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			inst.AnimState:PlayAnimation("entrance_rataibu_portal_pre")
		end,

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					if inst.bufferedaction ~= nil then
						inst:PerformBufferedAction()
					else
						inst.sg:GoToState("idle")
					end
				end
			end),
		},
	},
	State {
		name = "entrance_mukuro_portal",
		tags = { "doing", "busy", "canrotate", "nopredict", "nomorph" },
		onenter = function(inst, data)
			Temp_ToggleOffPhysics(inst)
			inst.components.locomotor:Stop()

			inst.sg.statemem.target = data.teleporter --执行传送的物品（传送门）
			inst.sg.statemem.heavy = inst.components.inventory:IsHeavyLifting()

			local pos = nil
			if data.teleporter ~= nil and data.teleporter.components.teleporter ~= nil then
				data.teleporter.components.teleporter:RegisterTeleportee(inst) --提前登记一个将要传送的实体。
				pos = data.teleporter:GetPosition()                --获取眼前传送门的位置
			end
			inst.sg.statemem.teleporterexit = data.teleporterexit  --可以为空

			inst.AnimState:PlayAnimation("entrance_mukuro_portal") --改成自己的动画

			local MAX_JUMPIN_DIST = 3                              --最大跳跃距离
			local MAX_JUMPIN_DIST_SQ = MAX_JUMPIN_DIST * MAX_JUMPIN_DIST --最大跳跃距离的平方
			local MAX_JUMPIN_SPEED = 6                             --跳跃速度

			local dist
			if pos ~= nil then
				inst:ForceFacePoint(pos:Get())          --让玩家强制面对面前的传送门
				local distsq = inst:GetDistanceSqToPoint(pos:Get()) --获取玩家和传送门间的3D直线距离
				if distsq <= .25 * .25 then
					dist = 0
					inst.sg.statemem.speed = 0
				elseif distsq >= MAX_JUMPIN_DIST_SQ then
					dist = MAX_JUMPIN_DIST
					inst.sg.statemem.speed = MAX_JUMPIN_SPEED
				else
					dist = math.sqrt(distsq)
					inst.sg.statemem.speed = MAX_JUMPIN_SPEED * dist / MAX_JUMPIN_DIST
				end
			else
				inst.sg.statemem.speed = 0
				dist = 0
			end

			inst.Physics:SetMotorVel(inst.sg.statemem.speed * .5, 0, 0)

			inst.sg.statemem.teleportarrivestate = "exit_mukuro_portal" -- 这个可以覆盖传送组件中要通往的stategraph
		end,
		timeline =
		{
			TimeEvent(.5 * FRAMES, function(inst)
				inst.Physics:SetMotorVel(inst.sg.statemem.speed * (inst.sg.statemem.heavy and .55 or .75), 0, 0)
			end),
			TimeEvent(1 * FRAMES, function(inst)
				inst.Physics:SetMotorVel(
					inst.sg.statemem.heavy and inst.sg.statemem.speed * .6 or inst.sg.statemem.speed, 0, 0)
			end),

			--Heavy lifting
			TimeEvent(12 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(inst.sg.statemem.speed * .5, 0, 0)
				end
			end),
			TimeEvent(13 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(inst.sg.statemem.speed * .4, 0, 0)
				end
			end),
			TimeEvent(14 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(inst.sg.statemem.speed * .3, 0, 0)
				end
			end),
			--Normal
			TimeEvent(15 * FRAMES, function(inst)
				if not inst.sg.statemem.heavy then
					inst.Physics:Stop()
				end

				-- this is just hacked in here to make the sound play BEFORE the player hits the wormhole
				if inst.sg.statemem.target ~= nil then
					if inst.sg.statemem.target:IsValid() then
						inst.sg.statemem.target:PushEvent("starttravelsound", inst)
					else
						inst.sg.statemem.target = nil
					end
				end
			end),
			--Heavy lifting
			TimeEvent(20 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:Stop()
				end
			end),
		},
		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					local should_teleport = false
					if inst.sg.statemem.target ~= nil and
						inst.sg.statemem.target:IsValid() and
						inst.sg.statemem.target.components.teleporter ~= nil then
						--Unregister first before actually teleporting
						inst.sg.statemem.target.components.teleporter:UnregisterTeleportee(inst)
						local teleporterexit = inst.sg.statemem.teleporterexit
						if teleporterexit then
							if not teleporterexit:IsValid() then
								teleporterexit = teleporterexit.overtakenhole
								--this is just for an overtaken tentacle_pillar, otherwise nil
							end
							if inst.sg.statemem.target.components.teleporter:UseTemporaryExit(inst, teleporterexit) then
								should_teleport = true
							end
						else
							if inst.sg.statemem.target.components.teleporter:Activate(inst) then
								should_teleport = true
							end
						end
					end
					if should_teleport then
						inst.sg.statemem.isteleporting = true
						inst.components.health:SetInvincible(true)
						if inst.components.playercontroller ~= nil then
							inst.components.playercontroller:Enable(false)
						end
						inst:Hide()
						inst.DynamicShadow:Enable(false)
						return
					end
					inst.sg:GoToState("exit_mukuro_portal")
				end
			end),
		},
		onexit = function(inst)
			if inst.sg.statemem.isphysicstoggle then
				Temp_ToggleOnPhysics(inst)
			end
			inst.Physics:Stop()

			if inst.sg.statemem.isteleporting then
				inst.components.health:SetInvincible(false)
				if inst.components.playercontroller ~= nil then
					inst.components.playercontroller:Enable(true)
				end
				inst:Show()
				inst.DynamicShadow:Enable(true)
			elseif inst.sg.statemem.target ~= nil
				and inst.sg.statemem.target:IsValid()
				and inst.sg.statemem.target.components.teleporter ~= nil then
				inst.sg.statemem.target.components.teleporter:UnregisterTeleportee(inst)
			end
		end,
	},
	State {
		name = "exit_mukuro_portal",
		tags = { "doing", "busy", "canrotate", "nopredict", "nomorph" },

		onenter = function(inst)
			Temp_ToggleOffPhysics(inst)
			inst.components.locomotor:Stop()
			inst.sg.statemem.heavy = inst.components.inventory:IsHeavyLifting()
			inst.AnimState:PlayAnimation("exit_mukuro_portal") --改成自己的动画
			inst.Physics:SetMotorVel(4, 0, 0)
		end,
		timeline =
		{
			--Heavy lifting
			TimeEvent(4 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(3, 0, 0)
				end
			end),
			TimeEvent(12 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(2, 0, 0)
				end
			end),
			TimeEvent(12.2 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					if inst.sg.statemem.isphysicstoggle then
						Temp_ToggleOnPhysics(inst)
					end
					inst.SoundEmitter:PlaySound("dontstarve/movement/bodyfall_dirt")
				end
			end),
			TimeEvent(16 * FRAMES, function(inst)
				if inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(1, 0, 0)
				end
			end),

			--Normal
			TimeEvent(10 * FRAMES, function(inst)
				if not inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(3, 0, 0)
				end
			end),
			TimeEvent(15 * FRAMES, function(inst)
				if not inst.sg.statemem.heavy then
					inst.Physics:SetMotorVel(2, 0, 0)
				end
			end),
			TimeEvent(15.2 * FRAMES, function(inst)
				if not inst.sg.statemem.heavy then
					if inst.sg.statemem.isphysicstoggle then
						Temp_ToggleOnPhysics(inst)
					end
					inst.SoundEmitter:PlaySound("dontstarve/movement/bodyfall_dirt")
				end
			end),

			TimeEvent(17 * FRAMES, function(inst)
				inst.Physics:SetMotorVel(inst.sg.statemem.heavy and .5 or 1, 0, 0)
			end),
			TimeEvent(18 * FRAMES, function(inst)
				inst.Physics:Stop()
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},

		onexit = function(inst)
			if inst.sg.statemem.isphysicstoggle then
				Temp_ToggleOnPhysics(inst)
			end
		end,
	},
	State{
        name = "mukuro_pisces_openportal",
        tags = { "doing", "busy", "canrotate" },

        onenter = function(inst)
            inst.AnimState:PlayAnimation("build_loop", false)

            inst.components.locomotor:Stop()

        end,

        timeline =
        {
            TimeEvent(10 * FRAMES, function(inst)
				if not inst:PerformBufferedAction() then
					inst.sg.statemem.action_failed = true
	                inst.SoundEmitter:PlaySound("dontstarve/wilson/hit")
				else
	                inst.SoundEmitter:PlaySound("turnoftides/common/together/moon_glass/mine")
                end
            end),
			TimeEvent(14 * FRAMES, function(inst)
				if not inst.sg.statemem.action_failed then
					inst:DoTaskInTime(6 * FRAMES, function() inst.components.talker:Say(GetString(inst, "ANNOUNCE_MUKURO_PISCES_PORTAL")) end)
				end
			end),
			TimeEvent(16 * FRAMES, function(inst)
				inst.sg:RemoveStateTag("busy")
			end),
        },

        events =
        {
            EventHandler("animqueueover", function(inst)
                if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
                end
            end),
        },
    },
	State {
		name = "mukuro_sit_start",
		tags = { "busy" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			local buffaction = inst:GetBufferedAction()
			local chair = buffaction ~= nil and buffaction.target or nil
			if chair == nil or not chair:IsValid() then
				inst:ClearBufferedAction()
				inst.sg:GoToState("idle")
				return
			end
			inst.Transform:SetRotation(chair.Transform:GetRotation())
			inst:PerformBufferedAction()
			inst.sg.statemem.chair = chair
			inst.AnimState:PlayAnimation("sit_pre")
		end,

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("mukuro_sit", inst.sg.statemem.chair)
				end
			end),
		},
	},

	State {
		name = "mukuro_sit",
		tags = { "overridelocomote", "canrotate" },

		onenter = function(inst, chair)
			if chair == nil or not chair:IsValid() then
				inst.sg:GoToState("idle")
				return
			end
			inst.sg.statemem.chair = chair
			inst.components.locomotor:StopMoving()

			local chairpos = chair:GetPosition()

			--椅子有两个座位，分别用两个标签控制
			if not chair:HasTag("sofa_busy_1") then
				chair:AddTag("sofa_busy_1")
				inst:AddTag("sitting_on_chair_1")
				inst.Physics:Teleport(chairpos.x, chairpos.y, chairpos.z - 0.6)
			elseif not chair:HasTag("sofa_busy_2") then
				chair:AddTag("sofa_busy_2")
				inst:AddTag("sitting_on_chair_2")
				inst.Physics:Teleport(chairpos.x, chairpos.y, chairpos.z + 0.6)
			end

			inst.Transform:SetRotation(chair.Transform:GetRotation())
			Temp_ToggleOffPhysics(inst)

			if inst:HasTag("mukuro") then
				inst.AnimState:SetBankAndPlayAnimation("wilson_sit", "mukuro_sit_loop", true)
			else
				inst.AnimState:SetBankAndPlayAnimation("wilson_sit", "sit" .. tostring(math.random(2)) .. "_loop", true)
			end

			sofabuff(inst, false)

			-- 椅子被移除时自动下坐
			inst.sg.statemem.onremovechair = function()
				inst.sg:GoToState("mukuro_sit_stop")
			end
			inst:ListenForEvent("onremove", inst.sg.statemem.onremovechair, chair)
		end,

		events =
		{
			EventHandler("locomote", function(inst, data)
				if (data ~= nil and data.remoteoverridelocomote) or inst.components.locomotor:WantsToMoveForward() then
					inst.sg:GoToState("mukuro_sit_stop")
				end
				return true
			end),
			EventHandler("hungerdelta", function(inst, data)
				if data.newpercent and data.newpercent <= 0 then
					inst.sg:GoToState("mukuro_sit_stop")
				end
			end),
			EventHandler("onremove", function(inst)
				if inst.sg.statemem.chair ~= nil then
					inst.sg.statemem.chair:RemoveTag("sofa_busy_1")
					inst.sg.statemem.chair:RemoveTag("sofa_busy_2")
				end
			end),
		},

		onexit = function(inst)
			sofabuff(inst, nil)
			local chair = inst.sg.statemem.chair
			if chair ~= nil and inst.sg.statemem.onremovechair ~= nil then
				inst:RemoveEventCallback("onremove", inst.sg.statemem.onremovechair, chair)
			end
			if inst:HasTag("sitting_on_chair_1") then
				inst:RemoveTag("sitting_on_chair_1")
				chair:RemoveTag("sofa_busy_1")
			else
				inst:RemoveTag("sitting_on_chair_2")
				chair:RemoveTag("sofa_busy_2")
			end
		end,
	},

	State {
		name = "mukuro_sit_stop",
		tags = { "busy" },

		onenter = function(inst)
			Temp_ToggleOnPhysics(inst)
			inst.Transform:SetFourFaced()
			inst.AnimState:SetBankAndPlayAnimation("wilson_sit", "sit_off")

			sofabuff(inst, nil)
			if inst.sg.statemem.chair ~= nil then
				local x, y, z = inst.sg.statemem.chair.Transform:GetWorldPosition()
				inst.Physics:Teleport(x + 2.1, 0, z)
			else
				local x, y, z = inst.Transform:GetWorldPosition()
				inst.Physics:Teleport(x + 2.1, 0, z)
			end
		end,

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.AnimState:SetBank("wilson")
					inst.sg:GoToState("idle")
				end
			end),
		},
	},

	State {
		name = "mukuro_sleep",
		tags = { "doing", "busy" },

		onenter = function(inst)
			local buffaction = inst:GetBufferedAction()
			local chair = buffaction ~= nil and buffaction.target or nil

			inst.AnimState:PlayAnimation("yawn", false)
			inst.AnimState:PushAnimation("dozy", false)

			sofabuff(inst, true)

			if chair ~= nil then
				inst.sg.statemem.target = chair
				chair:AddTag("sleeping_busy")

				local x, y, z = chair.Transform:GetWorldPosition()
				inst.Physics:Teleport(x, y + 1, z)
				inst.Physics:SetActive(false)
				chair.Physics:SetActive(false)
			end
		end,

		timeline =
		{
			TimeEvent(2 * FRAMES, function(inst)
				inst.sg:RemoveStateTag("busy")
			end),
		},

		events =
		{
			EventHandler("onremove", function(inst)
				if inst.sg.statemem.target ~= nil then
					inst.sg.statemem.target:RemoveTag("sleeping_busy")
				end
			end),

			EventHandler("hungerdelta", function(inst, data)
				if data.newpercent and data.newpercent <= 0 then
					if inst.sg.statemem.target ~= nil then
						inst.sg.statemem.target:RemoveTag("sleeping_busy")
					end
					inst.sg:GoToState("wakeup")
				end
			end),
			EventHandler("animover", function (inst)
				inst:AddStateTag("sleeping")
			end)
		},

		onexit = function(inst)
			local x, y, z = inst.Transform:GetWorldPosition()

			sofabuff(inst, nil)

			if inst.Physics then
				inst.Physics:Teleport(x + 2, 0, z)
				inst.Physics:SetActive(true)
			elseif inst.Transform then
				inst.Transform:SetPosition(x + 2, 0, z)
			end

			if inst.sg.statemem.target ~= nil then
				inst.sg.statemem.target.Physics:SetActive(true)
				inst.sg.statemem.target:RemoveTag("sleeping_busy")
			end
			inst:RemoveStateTag("sleeping")
		end,
	},
	State {
		name = "mukuro_scorpio_bow_attack",
		tags = { "attack", "abouttoattack" },

		onenter = function(inst)
			if inst.components.combat:InCooldown() then
				inst.sg:RemoveStateTag("abouttoattack")
				inst:ClearBufferedAction()
				inst.sg:GoToState("idle", true)
				return
			end

			local buffaction = inst:GetBufferedAction()
			local target = buffaction and buffaction.target or nil

			if target and target:IsValid() then
				inst:ForceFacePoint(target.Transform:GetWorldPosition())
			end

			inst.components.combat:SetTarget(target)
			inst.components.combat:StartAttack()
			inst.components.locomotor:Stop()

			--由于此处骑乘与非骑乘的动画都是mukuro_bow同名，所以不用判断是否骑乘，游戏会自动切换wilsonbeefalo的同名动画
			inst.AnimState:PlayAnimation("mukuro_bow_pre")
			inst.AnimState:PushAnimation("mukuro_bow", false)

			inst.sg:SetTimeout(14 * FRAMES)
		end,

		timeline = {
			FrameEvent(16, function(inst)
				inst:PerformBufferedAction()
				inst.sg:RemoveStateTag("abouttoattack")
			end),
		},

		ontimeout = function(inst)
			inst.sg:RemoveStateTag("attack")
			inst.sg:AddStateTag("idle")
		end,

		events = {
			EventHandler("equip", function(inst) inst.sg:GoToState("idle") end),
			EventHandler("unequip", function(inst) inst.sg:GoToState("idle") end),
			EventHandler("animqueueover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},

		onexit = function(inst)
			inst.components.combat:SetTarget(nil)
			if inst.sg:HasStateTag("abouttoattack") then
				inst.components.combat:CancelAttack()
			end
		end,
	},
	State {
		name = "mukuro_hop_pre",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst)
			if inst.components.inventory == nil or not inst.components.inventory:EquipHasTag("mukuro_zodiac_capricorn")
				or inst.components.rider == nil or inst.components.rider:IsRiding()
				or inst.components.health == nil or inst.components.health:IsDead() then
				inst.sg:GoToState("idle")
				return
			end

			local buffaction = inst:GetBufferedAction()
			local pos = buffaction and buffaction:GetActionPoint() or nil

			inst.sg.statemem.mukuro_tpos = pos

			inst.components.locomotor:Stop()

			if pos ~= nil then
				inst:ForceFacePoint(pos.x, pos.y, pos.z)
				--记录本次动作是下水还是上岸
				if TheWorld.Map:IsOceanAtPoint(pos.x, pos.y, pos.z, false) then
					inst.sg.mem.mukuro_to_water = true
				else
					inst.sg.mem.mukuro_to_water = nil
				end
			end

			inst:PerformBufferedAction()

			inst.AnimState:PlayAnimation("boat_jump_pre")
			inst.AnimState:PushAnimation("boat_jump_loop", true)
			inst.sg:SetTimeout(0.4)
		end,

		ontimeout = function(inst)
			inst.sg:GoToState("mukuro_hop_loop", inst.sg.statemem.mukuro_tpos)
		end,

		--events = {
		--	EventHandler("animover", function(inst)
		--		if inst.AnimState:AnimDone() then
		--			inst.sg:GoToState("mukuro_hop_loop", inst.sg.statemem.mukuro_tpos)
		--		end
		--	end),
		--},

		onexit = function(inst)
			--Temp_ToggleOnPhysics(inst)
		end,
	},
	State {
		name = "mukuro_hop_loop",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst, pos)
			inst.sg.statemem.mukuro_tpos = pos

			Temp_ToggleOffPhysics(inst) --临时关闭物理

			inst.AnimState:PlayAnimation("boat_jump_loop", true)

			if pos ~= nil then
				local x, y, z = inst.Transform:GetWorldPosition()
				inst.sg.statemem.start_x = x
				inst.sg.statemem.start_z = z
				inst.sg.statemem.elapsed = 0
				local dx, dz = pos.x - x, pos.z - z
				local dist = math.sqrt(dx * dx + dz * dz)
				inst.sg.statemem.duration = math.clamp(dist / 6, 0.15, 0.8)
			else
				inst.sg.statemem.duration = nil
			end
		end,

		onupdate = function(inst, dt)
			local pos = inst.sg.statemem.mukuro_tpos
			if pos == nil or inst.sg.statemem.duration == nil then
				inst.sg:GoToState("mukuro_hop_pst")
				return
			end

			inst.sg.statemem.elapsed = inst.sg.statemem.elapsed + dt
			local t = math.min(inst.sg.statemem.elapsed / inst.sg.statemem.duration, 1)

			local x = inst.sg.statemem.start_x + (pos.x - inst.sg.statemem.start_x) * t
			local z = inst.sg.statemem.start_z + (pos.z - inst.sg.statemem.start_z) * t
			inst.Transform:SetPosition(x, 0, z)

			if t >= 1 then
				inst.sg:GoToState("mukuro_hop_pst")
			end
		end,
		onexit = function(inst)
			Temp_ToggleOnPhysics(inst) --恢复物理
		end
	},
	State {
		name = "mukuro_hop_pst",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst)
			if inst.components.locomotor ~= nil then
				inst.components.locomotor:StopMoving()
			end

			inst.Physics:Stop()

			inst.AnimState:PlayAnimation("boat_jump_pst", false)
		end,

		events = {
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					if inst.sg.mem.mukuro_to_water then
						inst.sg.mem.mukuro_to_water = nil
						inst:AddTag("swimming")
						inst.sg:GoToState("mukuro_swim_idle")
					else
						inst.sg:GoToState("idle")
					end
				end
			end),
		},
	},
	State {
		name = "mukuro_swim_idle",
		tags = { "swimming", "canrotate", "overridelocomote", "idle" },

		onenter = function(inst)
			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end

			if inst.components.locomotor ~= nil then
				inst.components.locomotor:Stop()
				inst.components.locomotor:Clear()
			end
			inst.AnimState:PlayAnimation("mukuro_swimming")
			inst.AnimState:SetPercent("mukuro_swimming", 0)
			if inst.components.moisture ~= nil then
				inst.components.moisture:AddRateBonus(inst, TUNING.MOD_MUKURO.ZODIAC.capricorn.moi, "mukuro_swim")
			end
		end,

		onupdate = function(inst)
			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end
			local locomotor = inst.components.locomotor
			if locomotor ~= nil and locomotor:WantsToMoveForward() then
				inst.sg:GoToState("mukuro_swim")
			end
		end,

		events = {
			EventHandler("locomote", function(inst, data)
				if data ~= nil and data.dir ~= nil then
					inst.Transform:SetRotation(data.dir)
				end
				if inst.components.locomotor ~= nil and inst.components.locomotor:WantsToMoveForward() then
					inst.sg:GoToState("mukuro_swim")
				end
				return true
			end),
			EventHandler("unequip", function(inst, data)
				if data ~= nil and data.item:HasTag("mukuro_zodiac_capricorn") then
					--不在飞行碰撞组且没装备灵装六番，则进入落水（其他模组可能有其他装备其他改法，碰到了再做兼容，暂时不管了）
					if not (inst.Physics ~= nil and inst.Physics:GetCollisionGroup() == COLLISION.FLYERS) and not inst.components.inventory:EquipHasTag("mukuro_eloah") then
						inst.sg:GoToState("sink")
					end
				end
			end),
			EventHandler("ontalk", OnSwimTalk),
			EventHandler("donetalking", OnSwimTalk),
		},

		onexit = function(inst)
			if inst.sg.statemem.talktask then
				inst.sg.statemem.talktask:Cancel()
				inst.sg.statemem.talktask = nil
			end
			if inst.components.moisture then
				inst.components.moisture:RemoveRateBonus(inst, "mukuro_swim")
			end
		end,
	},
	State {
		name = "mukuro_swim",
		tags = { "swimming", "canrotate", "overridelocomote" },

		onenter = function(inst)
			if not inst:HasTag("swimming") then
				inst:AddTag("swimming")
			end

			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end

			inst.AnimState:PlayAnimation("mukuro_swimming", true)

			if inst.components.moisture ~= nil then
				inst.components.moisture:AddRateBonus(inst, TUNING.MOD_MUKURO.ZODIAC.capricorn.moi, "mukuro_swim")
			end
		end,

		onupdate = function(inst)
			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end
			if inst.sg.statemem.talktask then return end

			if inst.components.locomotor ~= nil then
				--inst.components.locomotor:RunForward()
				if inst.components.locomotor:WantsToMoveForward() then
					inst.components.locomotor:RunForward()
				else
					inst.sg:GoToState("mukuro_swim_idle")
				end
			end
		end,

		events = {
			EventHandler("locomote", function(inst, data)
				if data ~= nil and data.dir ~= nil then
					inst.Transform:SetRotation(data.dir)
				end
				if inst.components.locomotor ~= nil and not inst.components.locomotor:WantsToMoveForward() then
					inst.sg:GoToState("mukuro_swim_idle")
				end
				return true
			end),

			EventHandler("unequip", function(inst, data)
				if data ~= nil and data.item:HasTag("mukuro_zodiac_capricorn") then
					--没装备灵装六番进入落水（其他模组可能有其他装备其他改法，碰到了再做兼容，暂时不管了）
					if not inst.components.inventory:EquipHasTag("mukuro_eloah") then
						--开启落水
						if inst.components.drownable then
    					    inst.components.drownable.enabled = true
    					end
						inst.sg:GoToState("sink")
					else
						inst.sg:GoToState("idle")
					end
				end
			end),
			EventHandler("ontalk", OnSwimTalk),
			EventHandler("donetalking", OnSwimTalk),
		},

		onexit = function(inst)
			if inst.sg.statemem.talktask then
				inst.sg.statemem.talktask:Cancel()
				inst.sg.statemem.talktask = nil
			end
			if inst.components.moisture then
				inst.components.moisture:RemoveRateBonus(inst, "mukuro_swim")
			end
			inst:RemoveTag("swimming")
		end,
	}


}

for _, state in ipairs(states) do
	AddStategraphState("wilson", state)
end

for _, actionhandler in ipairs(actionhandlers) do
	AddStategraphActionHandler("wilson", actionhandler)
end

AddStategraphPostInit("wilson", function(sg)
	local idle = sg.states["idle"]
	if idle ~= nil then
		local old_onenter = idle.onenter
		idle.onenter = function(inst, pushanim)
			if ShouldStaySwimming(inst) then
				if inst.components.locomotor ~= nil then
					inst.components.locomotor:Stop()
					inst.components.locomotor:Clear()
				end
				inst:ClearBufferedAction()
				inst.sg:GoToState("mukuro_swim_idle")
				return
			end
			old_onenter(inst, pushanim)
		end
	end
end)
