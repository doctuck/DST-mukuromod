--升级消耗的材料所拥有的组件

local Upgradeable = Class(function (self, inst)
    self.inst = inst
    self.type = {}  --应存储的格式为{ 类型=能提升的等级 }
end)

function Upgradeable:Addtype(key, amout)
    self.type[key] = amout
end

function Upgradeable:Do(inst, target)
    if not target.components.mukuro_upgrade then
        return false
    end
    local rem = false
    for k, v in pairs(self.type) do
        
        if v > 0 and target.components.mukuro_upgrade:IsExist(k) then
            local currentnum = inst.components.stackable ~= nil and inst.components.stackable:StackSize() or 1   --当前已有数量
            --距离上限的差值
            local difference = target.components.mukuro_upgrade:GetMaxLevel(k) - target.components.mukuro_upgrade:GetLevel(k)
            --如果该类型已满级，则跳过进入下一个类型判定
            if difference > 0 then
                --如果手上材料的数量足够升满级
                if math.ceil(difference / v) <= currentnum then
                    target.components.mukuro_upgrade:UpdateLv(k, difference)  --直接升满
                    --然后扣除对应数量
                    if inst.components.stackable ~= nil then
                        inst.components.stackable:Get(math.ceil(difference / v)):Remove()
                    else
                        inst:Remove()
                    end
                --如果手上全部材料消耗完也不能升满，则全部消耗并升到对应等级
                elseif currentnum*v < difference then
                    target.components.mukuro_upgrade:UpdateLv(k, currentnum*v)  --升到对应等级
                    --然后扣除对应数量
                    if inst.components.stackable ~= nil then
                        inst.components.stackable:Get(currentnum):Remove()
                    else
                        inst:Remove()
                    end
                end
                rem = true  --只要有一个类型k能存在，就说明升级成功
            end
        end

    end
    return rem
end

--[[
function Upgradeable:OnSave()
    return {
        type = self.type
    }
end

function Upgradeable:OnLoad(data)
    if data ~= nil then
        self.type = data.type
    end
end
]]
return Upgradeable