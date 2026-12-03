--物品升级组件，服务端


--推送给客户端
local function PushUpgradeToReplica(self)
    if self.inst.replica.mukuro_upgrade ~= nil then
        self.inst.replica.mukuro_upgrade:SetUpgrade(self.upgrade)
    end
end
local function PushMaxToReplica(self)
    if self.inst.replica.mukuro_upgrade ~= nil then
        self.inst.replica.mukuro_upgrade:SetMaxLevel(self.maxlv)
    end
end


local Upgrade = Class(function(self, inst)
        self.inst = inst
        self.upgrade = {}
        self.maxlv = {}
    end,
    nil,
    {}
)

--设置应该拥有的等级类型和当前等级
---@param key string|table 类型，为table时格式应为{ key=amount, … }
---@param amount number|nil 初始值，参数key为table类型时此项无效
---@param maxlevel number|nil 等级最大值，参数key为table类型时将统一设置
function Upgrade:SetUpgrade(key, amount, maxlevel)
    local num = amount ~= nil and amount or 0
    local max = maxlevel ~= nil and maxlevel or 1
    if type(key) == "table" then
        for k,v in pairs(key) do
            self.upgrade[k] = v
            self.maxlv[k] = max
        end
    else
        self.upgrade[key] = num
        self.maxlv[key] = max
    end
    --完成后同步给客户端
    PushUpgradeToReplica(self)
    PushMaxToReplica(self)
end


--检查是否存在对应类型的等级
---@param key string
---@return boolean
function Upgrade:IsExist(key)
    if next(self.upgrade) == nil then
        return false
    end
    return self.upgrade[key] ~= nil
end

--检查是否存在任意对应类型的等级
---@param tags table
function Upgrade:IsExistAny(tags)
    local result = false
    for _, v in pairs(tags) do
        if self:IsExist(v) then
            result = true
        end
    end
    return result
end

--设置物品某类型等级的最大值,若不存在对应类型则增设一个
---@param type string
---@param amount number
function Upgrade:SetMaxLevel(type, amount)
    self.maxlv[type] = math.max(1, amount)    --等级上限最低为1
    if not self:IsExist(type) then
        self.upgrade[type] = 0
    end
    PushMaxToReplica(self)
end

--使对应类型的等级上升
---@param type string
---@param amount number
function Upgrade:UpdateLv(type, amount)
    if type == nil then
        return false
    end
    if amount < 0 then return false end
    if self:IsExist(type) then
        if self:GetLevel(type) < self:GetMaxLevel(type) then
            self.upgrade[type] = math.min(self.upgrade[type] + amount, self:GetMaxLevel(type))
            PushUpgradeToReplica(self)  --升级成功才会推送事件，降低消耗
            return true
        else
            return false
        end
    else
        return false
    end
end

--使对应类型的等级下降
---@param type string
---@param amount number|nil
function Upgrade:DeclineLv(type, amount)
    if type == nil then
        return false
    end
    --参数为空就默认下降一个等级
    local num = amount ~= nil and math.abs(amount) or 1
    if self:IsExist(type) then
        self.upgrade[type] = math.max(0, self.upgrade[type] - num)
        PushUpgradeToReplica(self)  --推送事件
        return true
    else
        return false
    end

end

--获取对应类型的当前等级
---@param key string
function Upgrade:GetLevel(key)
    return self:IsExist(key) and self.upgrade[key] or nil
end

--获取对应类型等级可拥有的最大上限
---@param key string
function Upgrade:GetMaxLevel(key)
    return self.maxlv[key]
end

function Upgrade:OnSave()
    return {
        upgrade = self.upgrade,
        max = self.maxlv,
    }
end

function Upgrade:OnLoad(data)
    if data ~= nil then
        self.upgrade = data.upgrade
        self.maxlv = data.max
    end
    PushMaxToReplica(self)
    PushUpgradeToReplica(self)
end

return Upgrade