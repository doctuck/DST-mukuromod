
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



local states = {
    State{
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
    State{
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
    State{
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
}

for _, state in ipairs(states) do
    AddStategraphState("wilson_client", state)
end

for _, actionhandler in ipairs(actionhandlers) do
    AddStategraphActionHandler("wilson_client", actionhandler)
end
--[[
AddStategraphPostInit("wilson_client", function(sg)

    local oldidle = sg.states.idle.onenter
    sg.states.idle.onenter = function (inst, pushanim)
        if inst:HasTag("mukuro") and not inst.AnimState:GetCurrentBankName("wilson") then
            inst.AnimState:SetBank("wilson")
        end
        return oldidle(inst,pushanim)
    end

    --hook攻击的sg
    local oldattack = sg.states.attack.onenter
    sg.states.attack.onenter = function(inst, ...)
        local combat = inst.replica.combat
		if combat:InCooldown() then
			inst.sg:RemoveStateTag("abouttoattack")
			inst:ClearBufferedAction()
			inst.sg:GoToState("idle", true)
			return
		end
        if inst:HasTag("mukuro") and not inst.AnimState:GetCurrentBankName("wilson") then
            inst.AnimState:SetBank("wilson")
        end
        return oldattack(inst, ...)
    end

end)
--]]--