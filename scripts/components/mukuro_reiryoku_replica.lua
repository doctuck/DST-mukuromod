
local function Ondirty(self,inst)
    self.inst:PushEvent("reiryoku_current_change", {current = self:GetCurrent(), percent = self:GetPercent(), max = self:Max()})
end


local Mukuro_Reiryoku = Class(function(self, inst)
    self.inst = inst
    self.current = net_ushortint(inst.GUID, "mukuro_reiryoku.current", "mukuro_reiryoku_current_change")
    self.max = net_ushortint(inst.GUID, "mukuro_reiryoku.max","mukuro_reiryoku_max_change")
    self.inst:ListenForEvent("mukuro_reiryoku_current_change", function(inst) Ondirty(self,inst) end)

end)
function Mukuro_Reiryoku:SetMax(num)
    self.max:set(num)
end

function Mukuro_Reiryoku:Max()
    return self.max:value()
end

function Mukuro_Reiryoku:SetCurrent(num)
    self.current:set(num)
end

function Mukuro_Reiryoku:GetCurrent()
    return self.current:value()
end

function Mukuro_Reiryoku:GetPercent()
    return self.current:value() / self.max:value()
end


return Mukuro_Reiryoku
