local actionhandlers = {
}

--[[local function ClientCommonState(name, tags, server_states)
    return State({
        name = name,
        tags = tags,
        server_states = server_states,

        onenter = function(inst)
            if inst.components.locomotor then
                inst.components.locomotor:Stop()
            end
            inst.sg:SetTimeout(2)
            inst:PerformPreviewBufferedAction()
        end,

        onupdate = function(inst)
            if inst.sg:ServerStateMatches() then
                if inst.entity:FlattenMovementPrediction() then
                    inst.sg:GoToState("idle", "noanim")
                end
            elseif inst.bufferedaction == nil then
                inst.sg:GoToState("idle")
            end
        end,

        ontimeout = function(inst)
            inst.sg:GoToState("idle", true)
        end,
    })
end--]]

local function ShouldStaySwimming(inst)
	if inst == nil or not inst:IsValid() or inst:HasTag("playerghost") then return false end
	if inst.replica.inventory == nil or not inst.replica.inventory:EquipHasTag("mukuro_zodiac_capricorn") then return false end
	if not inst:HasTag("swimming") then return false end
	if inst.replica.rider ~= nil and inst.replica.rider:IsRiding() then return false end
	if inst.replica.health ~= nil and inst.replica.health:IsDead() then return false end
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


local states = {
	State {
		name = "run_mukuro_start",
		tags = { "moving", "running", "canrotate" },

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
		tags = { "moving", "running", "canrotate" },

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
		tags = { "canrotate", "idle" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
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
		server_states = { "mukuro_entrance_pre", "entrance_mukuro_portal" },

		onenter = function(inst)
			inst.components.locomotor:Stop()

			--local heavy = inst.replica.inventory:IsHeavyLifting()
			inst.AnimState:PlayAnimation("entrance_rataibu_portal_pre", false)

			inst:PerformPreviewBufferedAction()
			inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
		end,

		onupdate = function(inst)
			if inst.sg:ServerStateMatches() then
				if inst.entity:FlattenMovementPrediction() then
					inst.sg:GoToState("idle", "noanim")
				end
			elseif inst.bufferedaction == nil then
				inst.sg:GoToState("idle")
			end
		end,

		ontimeout = function(inst)
			inst:ClearBufferedAction()
			inst.sg:GoToState("idle")
		end,
	},
	State{
		name = "mukuro_pisces_openportal",
		server_states = { "mukuro_pisces_openportal" },
		forward_server_states = true,
		onenter = function(inst) inst.sg:GoToState("use_pisces_busy") end,
	},
	State{
        name = "use_pisces_busy",
        tags = { "doing", "busy" },

        onenter = function(inst)
            inst.components.locomotor:Stop()
            inst.AnimState:PlayAnimation("pickup_lag", false)

            inst:PerformPreviewBufferedAction()
            inst.sg:SetTimeout(2)
        end,

        onupdate = function(inst)
			if inst.sg:ServerStateMatches() then
                if inst.entity:FlattenMovementPrediction() then
                    inst.sg:GoToState("idle", "noanim")
                end
            elseif inst.bufferedaction == nil then
				inst.AnimState:PlayAnimation("pickup_pst")
				inst.sg:GoToState("idle", true)
            end
        end,

        ontimeout = function(inst)
            inst:ClearBufferedAction()
			inst.AnimState:PlayAnimation("pickup_pst")
			inst.sg:GoToState("idle", true)
        end,
    },
	State {
		name = "mukuro_sit_start",
		tags = { "busy" },
		server_states = { "mukuro_sit_start", "mukuro_sit" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			local buffaction = inst:GetBufferedAction()
			local chair = buffaction ~= nil and buffaction.target or nil
			if chair ~= nil and chair:IsValid() then
				inst.Transform:SetRotation(chair.Transform:GetRotation())
				inst.sg.statemem.chair = chair
			end
			inst.AnimState:PlayAnimation("sit_pre")
			inst.AnimState:PushAnimation("sit_lag", false)
			inst:PerformPreviewBufferedAction()
			inst.sg:SetTimeout(2)
		end,

		onupdate = function(inst)
			if inst.sg:ServerStateMatches() then
				if inst.entity:FlattenMovementPrediction() then
					inst.sg:GoToState("mukuro_sit", inst.sg.statemem.chair)
				end
			elseif inst.bufferedaction == nil then
				inst.AnimState:PlayAnimation("sit_off_pst")
				inst.sg:GoToState("idle", true)
			end
		end,

		events =
		{
			EventHandler("sg_cancelmovementprediction", function(inst)
				if inst.sg:ServerStateMatches() then
					inst.sg:GoToState("mukuro_sit", inst.sg.statemem.chair)
					return true
				end
			end),
		},

		ontimeout = function(inst)
			inst:ClearBufferedAction()
			inst.AnimState:PlayAnimation("sit_off_pst")
			inst.sg:GoToState("idle", true)
		end,
	},

	State {
		name = "mukuro_sit",
		tags = { "overridelocomote", "canrotate" },
		server_states = { "mukuro_sit_start", "mukuro_sit" },

		onenter = function(inst, chair)
			inst.entity:SetIsPredictingMovement(false)
			inst.sg:SetTimeout(2)
			inst.sg.statemem.chair = chair
			inst.sg.statemem.rot = inst.Transform:GetRotation()
			if chair ~= nil and chair:IsValid() then
				if inst:HasTag("mukuro") then
					inst.AnimState:SetBankAndPlayAnimation("wilson_sit", "mukuro_sit_loop", true)
				else
					inst.AnimState:SetBankAndPlayAnimation("wilson_sit", "sit" .. tostring(math.random(2)) .. "_loop",
						true)
				end
			end
		end,

		onupdate = function(inst)
			if inst.bufferedaction == nil and not inst:HasTag("sitting_on_chair") then
				inst.sg.statemem.not_interrupted = true
				inst.sg:GoToState("idle", "noanim")
			end
		end,

		ontimeout = function(inst)
			if inst.bufferedaction ~= nil and inst.bufferedaction.ispreviewing then
				inst:ClearBufferedAction()
				inst.sg.statemem.not_interrupted = true
				inst.sg:GoToState("idle")
			end
		end,

		events =
		{
			EventHandler("sg_cancelmovementprediction", function(inst)
				if inst.sg:ServerStateMatches() then
					return true
				end
				inst.sg.statemem.not_interrupted = true
			end),
			EventHandler("locomote", function(inst)
				if inst.components.locomotor:WantsToMoveForward() then
					inst.sg.statemem.not_interrupted = true
					inst.sg:GoToState("mukuro_sit_stop", inst.sg.statemem.rot)
				end
				return true
			end),
		},

		onexit = function(inst)
			inst.entity:SetIsPredictingMovement(true)
			if not inst.sg.statemem.not_interrupted then
				inst.AnimState:SetBank("wilson")
				local chair = inst.sg.statemem.chair
				local radius = inst:GetPhysicsRadius(0) +
					(chair and chair:IsValid() and chair:GetPhysicsRadius(0) or 0.25)
				if radius > 0 then
					local x, y, z = inst.Transform:GetWorldPosition()
					local x1, y1, z1 = chair.Transform:GetWorldPosition()
					if x == x1 and z == z1 then
						local _ispassableatpoint = GetActionPassableTestFnAt(x, y, z)
						local rot = inst.Transform:GetRotation() * DEGREES
						x = x1 + radius * math.cos(rot)
						z = z1 - radius * math.sin(rot)
						if _ispassableatpoint(x, 0, z, true) then
							inst.Physics:Teleport(x, 0, z)
						end
					end
				end
			end
		end,
	},

	State {
		name = "mukuro_sit_stop",
		tags = { "busy" },
		server_states = { "mukuro_sit_stop" },

		onenter = function(inst, rot)
			inst.components.playercontroller:RemotePredictOverrideLocomote()
			if rot ~= nil then
				inst.Transform:SetRotation(rot)
			end
			local buffaction = inst:GetBufferedAction()
			if buffaction == nil or buffaction.action == ACTIONS.WALKTO then
				inst.components.locomotor:Stop()
				inst.components.locomotor:Clear()
				inst:ClearBufferedAction()
			end
			inst.AnimState:PlayAnimation("sit_off")
			inst.AnimState:PushAnimation("sit_off_lag", false)
			inst.sg:SetTimeout(2)
		end,

		onupdate = function(inst)
			if inst.sg:ServerStateMatches() then
				if inst.entity:FlattenMovementPrediction() then
					inst.sg:GoToState("idle")
				end
			end
		end,

		ontimeout = function(inst)
			inst.components.locomotor:Clear()
			inst.AnimState:PlayAnimation("sit_off_pst")
			inst.sg:GoToState("idle", true)
		end,
	},
	State {
		name = "mukuro_sleep",
		tags = { "doing", "busy" },

		onenter = function(inst)
			local buffaction = inst:GetBufferedAction()
			if buffaction ~= nil then
				inst:PerformPreviewBufferedAction()

				if buffaction.target ~= nil and buffaction.target:IsValid() then
					local x, y, z = buffaction.target.Transform:GetWorldPosition()
					inst.Physics:Teleport(x, y + 1, z)
					inst.Physics:SetActive(false)
				end
			end

			inst:PerformPreviewBufferedAction()

			inst.AnimState:PlayAnimation("yawn", false)
		end,

		timeline =
		{
			TimeEvent(2 * FRAMES, function(inst)
				inst:PerformPreviewBufferedAction()
				inst.sg:RemoveStateTag("busy")
				inst:ClearBufferedAction()
			end),
		},

		onexit = function(inst)
			local x, y, z = inst.Transform:GetWorldPosition()
			inst.Physics:SetActive(true)
			inst.Physics:Teleport(x + 2, 0, z)
		end
	},
	State {
		name = "mukuro_scorpio_bow_attack",
		tags = { "attack" },
		server_states = { "mukuro_scorpio_bow_attack" },

		onenter = function(inst)
			inst.components.locomotor:Stop()

			inst.AnimState:PlayAnimation("mukuro_bow_pre")
			inst.AnimState:PushAnimation("mukuro_bow", false)

			local buffaction = inst:GetBufferedAction()
			if buffaction ~= nil then
				inst:PerformPreviewBufferedAction()

				if buffaction.target and buffaction.target:IsValid() then
					inst:FacePoint(buffaction.target:GetPosition())
					inst.sg.statemem.attacktarget = buffaction.target
					inst.sg.statemem.retarget = buffaction.target
				end
			end

			inst.sg:SetTimeout(2)
		end,

		onupdate = function(inst)
			if inst.sg:HasStateTag("idle") then
				if inst.sg:HasStateTag("attack") and not (inst:HasTag("attack") and inst.sg:ServerStateMatches()) then
					local equip = inst.replica.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
					if equip == nil or not equip:HasTag("mukuro_scorpio_bow") then
						inst.sg:GoToState("idle", "noanim")
					else
						inst.sg:RemoveStateTag("attack")
					end
				end
			elseif inst.sg:ServerStateMatches() then
				if inst.entity:FlattenMovementPrediction() then
					inst.sg:AddStateTag("idle")
					inst.sg:AddStateTag("canrotate")
					inst.entity:SetIsPredictingMovement(false)
					inst.sg.statemem.attacktarget = nil
					inst.sg.statemem.retarget = nil
				end
			elseif inst.bufferedaction == nil then
				inst.sg:GoToState("idle")
			end
		end,

		ontimeout = function(inst)
			if not inst.sg:HasStateTag("idle") then
				inst:ClearBufferedAction()
				inst.sg:GoToState("idle")
			end
		end,

		onexit = function(inst)
			inst.entity:SetIsPredictingMovement(true)
		end,
	},
	State {
		name = "mukuro_hop_pre",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst)
			local buffaction = inst:GetBufferedAction()
			local pos = buffaction and buffaction:GetActionPoint() or nil
			inst.sg.statemem.mukuro_tpos = pos

			inst.AnimState:PlayAnimation("boat_jump_pre", false)
			inst.AnimState:PushAnimation("boat_jump_loop", true)

			if pos ~= nil then
				--记录本次动作是下水还是上岸
				if TheWorld.Map:IsOceanAtPoint(pos.x, pos.y, pos.z, false) then
					inst.sg.mem.mukuro_to_water = true
				else
					inst.sg.mem.mukuro_to_water = nil
				end
			end
			if buffaction ~= nil then
				inst:PerformPreviewBufferedAction()
			end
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
	},
	State {
		name = "mukuro_hop_loop",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst, pos)
			inst.sg.statemem.mukuro_tpos = pos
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
	},
	State {
		name = "mukuro_hop_pst",
		tags = { "busy", "doing", "nointerrupt", "jumping", "nomorph", "nosleep", "nopredict" },

		onenter = function(inst, data)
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
			inst.AnimState:PlayAnimation("mukuro_swimming", true)
			inst.AnimState:SetPercent("mukuro_swimming", 0)
		end,

		onupdate = function(inst)
			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end
			if inst.components.locomotor ~= nil and inst.components.locomotor:WantsToMoveForward() then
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
			EventHandler("ontalk", OnSwimTalk),
			EventHandler("donetalking", OnSwimTalk),
		},

		onexit = function(inst)
			if inst.sg.statemem.talktask then
				inst.sg.statemem.talktask:Cancel()
				inst.sg.statemem.talktask = nil
			end
			inst:RemoveTag("swimming")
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
		end,

		onupdate = function(inst)
			if not ShouldStaySwimming(inst) then
				inst.sg:GoToState("idle")
				return
			end
			if inst.sg.statemem.talktask then return end
			if inst.components.locomotor ~= nil then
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
			EventHandler("ontalk", OnSwimTalk),
			EventHandler("donetalking", OnSwimTalk),
		},

		onexit = function(inst)
			inst:RemoveTag("swimming")
		end,
	},

}

for _, state in ipairs(states) do
	AddStategraphState("wilson_client", state)
end

for _, actionhandler in ipairs(actionhandlers) do
	AddStategraphActionHandler("wilson_client", actionhandler)
end

AddStategraphPostInit("wilson_client", function(sg)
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
