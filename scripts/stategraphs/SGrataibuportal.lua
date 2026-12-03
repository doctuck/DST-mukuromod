require("stategraphs/commonstates")

local actionhandlers=
{

}

local events=
{

}

local states=
{
	State{
		name = "idle",
		tags = {"idle"},
		onenter = function(inst)
			inst.AnimState:PlayAnimation("rataibu_portal_loop", true)
			inst.sg:SetTimeout(TUNING.MOD_MUKURO.mukuro_michael.rataibu.portal_left)
		end,
		ontimeout = function(inst)
            inst.sg:GoToState("close")
        end,

	},

	State{
		name = "open",
		tags = {"idle", "open"},
		onenter = function(inst)
			inst.AnimState:PlayAnimation("rataibu_portal_open")
		end,
	},

	State{
		name = "close",
		tags = {"busy"},
		onenter = function(inst)
			inst.AnimState:PlayAnimation("rataibu_portal_close")
			inst.SoundEmitter:PlaySound("dontstarve/common/teleportworm/close")
			if inst.MiniMapEntity then
				inst.MiniMapEntity:SetEnabled(false)
			end
		end,

		events=
		{
			EventHandler("animover", function(inst)
				if inst.components.teleporter and inst.components.teleporter:GetTarget() ~= nil then
					inst.components.teleporter:Target(nil)
				end
				if inst.StopMapReveal ~= nil then
					inst:StopMapReveal()
				end
				inst:Remove()
			end),
		},
	},
}

return StateGraph("mukuro_rataibu_portal", states, events, "idle", actionhandlers)