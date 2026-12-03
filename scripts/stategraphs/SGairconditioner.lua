require("stategraphs/commonstates")

local actionhandlers =
{

}

local events =
{

}

local states =
{
    State {
        name = "open",
        tags = { "idle", "open", "busy" },
        onenter = function(inst)
            inst.AnimState:PlayAnimation("open")
            --把温度调节的事交给中心点执行
            local ent = FindEntity(inst, 20, nil, { "mukuro_cancerhouse_centerpoint" }, nil, nil)
            if ent ~= nil then
                if ent._air_task ~= nil then
                    ent._air_task:Cancel()
                    ent._air_task = nil
                end
                --使玩家体温逐渐接近空调设置的温度
                ent._air_task = ent:DoPeriodicTask(1, function()
                    local titlepos = ent:GetPosition()
                    local players = TheSim:FindEntities(titlepos.x, 0, titlepos.z , 11, {"player"}, nil, nil)
                    if #players > 0 then
                        for _, player in ipairs(players) do
                            if player._incancerhouse ~= nil and player._incancerhouse:value() then
                                local cur = player.components.temperature:GetCurrent()
                                --local delta = (cur < 30 and 1 or (cur > 30 and -1 or 0)) / math.ceil(math.sqrt(TUNING.MOD_MUKURO.ZODIAC.cancer.duration_air)) --固定值的方案顶不住夏冬季环境温度
                                local delta = (30 - cur) / math.floor(math.sqrt(TUNING.MOD_MUKURO.ZODIAC.cancer.duration_air))      --曲线调节，并在30℃附近上下浮动
                                player.components.temperature:SetTemperature(cur + delta)
                            end
                        end
                    else
                        inst.sg:GoToState("close")
                    end
                end)
            else
                print("附近找不到房屋中心点") --调试用
            end
        end,
        events =
        {
            EventHandler("animover", function(inst)
                if inst.AnimState:AnimDone() then
                    if inst.components.fueled ~= nil then
                        inst.components.fueled:StartConsuming()
                    end
                    inst.sg:GoToState("idle")
                end
            end),
        },
    },
    State {
        name = "idle",
        tags = { "idle" },
        onenter = function(inst)
            inst.AnimState:PlayAnimation("idle_loop", true)
            inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
        end,
        ontimeout = function(inst)
            inst.sg:GoToState("idle")
        end,

    },
    State {
        name = "close",
        tags = { "idle", "busy" },
        onenter = function(inst)
            inst.AnimState:PlayAnimation("close")
        end,
        timeline = {
            FrameEvent(4, function(inst) inst.sg:RemoveStateTag("busy") end)
        },
        events = {
            EventHandler("animover", function(inst)
                if inst.AnimState:AnimDone() then
                    local ent = FindEntity(inst, 20, nil, { "mukuro_cancerhouse_centerpoint" }, nil, nil)
                    if ent ~= nil and ent._air_task ~= nil then
                        ent._air_task:Cancel()
                        ent._air_task = nil
                    end
                    if inst.components.fueled ~= nil then
                        inst.components.fueled:StopConsuming()
                    end
                end
            end)
        }
    }
}


return StateGraph("mukuro_cancerhouse_airconditioner", states, events, "close", actionhandlers)
