local PERIOD = 1
local function onmax(self, max)
    self.inst.replica.mukuro_reiryoku:SetMax(max)
end

local function oncurrent(self, current)
    self.inst.replica.mukuro_reiryoku:SetCurrent(current)
end

local function OnTaskTick(inst, self)
    if TheNet:IsServerPaused() or inst:HasTag("playerghost") then	--服务器暂停时以及人物死亡时不更新
		return
	end
    self:DoDec(PERIOD)
end


local Mukuro_Reiryoku = Class(function(self, inst)
        self.inst = inst
        self.max = 100
        self.current = self.max * 0.6
		self.min = 0
        self.rate = (TUNING.MOD_MUKURO.badge.mukuro_reiryoku.accumulate) or (10/60) --基础速率
        self.real_rate = self.rate  --真实速率,由多种因素计算而来,不可随意变动
        self.inst:DoPeriodicTask(PERIOD, OnTaskTick, nil, self)
    end,
    nil,
    {
        max = onmax,
        current = oncurrent,
    }
)
function Mukuro_Reiryoku:SetMax(amount)
    self.max = math.abs(amount)
    if self.current > math.abs(amount) then
        self.current = math.abs(amount)
    end
    self:DoDelta(0)
end

function Mukuro_Reiryoku:DoDelta(delta, overtime)
    local oldcurrent = self.current
	if self.redirect ~= nil then
		self.redirect(self.inst, delta, overtime)
	end
    self.current = math.max(self.min, math.min(self.max, self.current + delta))
    self.inst:PushEvent("mukuro_reiryoku_delta",{old = oldcurrent, new = self.current, per = self.current/self.max})
    --print("有变化了,新值="..tostring(self.current))
end

function Mukuro_Reiryoku:DoDec(dt,ignore_damage)
    local new_rate = self:Recalc()
    self.real_rate = new_rate + self.rate
    self:DoDelta(self.real_rate * dt, true)
end

function Mukuro_Reiryoku:LongUpdate(dt)
    self:DoDec(dt)
end

function Mukuro_Reiryoku:Recalc()

    --装备的影响
    local equip_rate = 0
    if self.inst.components.inventory then                                --存在物品栏组件
        for _, v in pairs(self.inst.components.inventory.equipslots) do          --查找装备栏的装备
            if v.components.equippable then                               --如果装备有可装备组件
                if v.components.equippable.spireng ~= nil then            --可装备组件上挂载的spireng变量不为空的话
                    equip_rate = equip_rate + v.components.equippable.spireng --把这件装备的此条目数字加上去
                end
            end
        end
    end

    --环境影响
    local env_rate = 0
    if TheWorld.state.isfullmoon then --满月(使用 TheWorld.state.moonphase == "full" 也能实现相同效果)
        env_rate = env_rate + TUNING.MOD_MUKURO.badge.mukuro_reiryoku.fullmoon
    end

    local all_rate = equip_rate + env_rate
    
    return all_rate or 0
end

function Mukuro_Reiryoku:GetPercent()
    return self.current / self.max
end

function Mukuro_Reiryoku:GetCurrent()
    return self.current
end

function Mukuro_Reiryoku:OnSave()
    return {
        max = self.max,
        current = self.current,
    }
end

function Mukuro_Reiryoku:OnLoad(data)
    if data.current ~= nil then
        self.current = data.current
    end
    if data.max ~= nil then
        self.max = data.max
    end
    self:DoDelta(0) --刷新一下限制范围
end

return Mukuro_Reiryoku
