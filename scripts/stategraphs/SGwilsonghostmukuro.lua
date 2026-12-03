

local actionhandlers = {
}


local states = {
    State{
        name = "mukuro_entrance_pre",
        tags = {"doing", "busy", "canrotate"},

        onenter = function(inst)
            inst.components.locomotor:Stop()
            inst.AnimState:PlayAnimation("dissipate", false)
            inst.SoundEmitter:PlaySound("dontstarve/ghost/ghost_haunt", nil, nil, true)
        end,

        events = {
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
    State{
        name = "entrance_mukuro_portal",
        tags = {"doing", "busy", "canrotate"},
        onenter = function(inst, data)
            inst.components.locomotor:Stop()
            --inst.AnimState:PlayAnimation("dissipate")

            inst.sg.statemem.target = data.teleporter
            inst.sg.statemem.teleportarrivestate = "exit_mukuro_portal"

            inst.sg.statemem.target:PushEvent("starttravelsound", inst)
            if inst.sg.statemem.target ~= nil and inst.sg.statemem.target.components.teleporter ~= nil
                and inst.sg.statemem.target.components.teleporter:Activate(inst) then
                inst.sg.statemem.isteleporting = true
                if inst.components.playercontroller ~= nil then
                    inst.components.playercontroller:Enable(false)
                end
                inst:Hide()
            else
                inst.sg:GoToState("exit_mukuro_portal")
            end
        end,

        onexit = function(inst)
            if inst.sg.statemem.isteleporting then
                if inst.components.playercontroller ~= nil then
                    inst.components.playercontroller:Enable(true)
                end
                inst:Show()
            end
        end,
    },
    State{
        name = "exit_mukuro_portal",
        tags = { "doing", "busy", "canrotate", "nopredict" },
        onenter = function(inst)
            inst.components.locomotor:Stop()
            inst.AnimState:PlayAnimation("exit_mukuro_portal")
        end,
        events =
        {
            EventHandler("animover", function(inst)
                if inst.AnimState:AnimDone() then
                    inst.sg:GoToState("idle")
                end
            end),
        },
    },

}

for _, state in ipairs(states) do
    AddStategraphState("wilsonghost", state)
end

for _, actionhandler in ipairs(actionhandlers) do
    AddStategraphActionHandler("wilsonghost", actionhandler)
end