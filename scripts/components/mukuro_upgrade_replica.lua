--物品升级组件，客户端

-- 把表序列化为 "key=val;key=val" 形式的字符串
local function SerializeUpgrade(tbl)
    local parts = {}
    for k, v in pairs(tbl) do
        parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
    end
    return table.concat(parts, ";")
end

--把字符串反序列化为表
local function DeserializeUpgrade(str)
    local result = {}
    if str == nil or str == "" then
        return result
    end
    for entry in string.gmatch(str, "([^;]+)") do
        local k, v = entry:match("^([^=]+)=(.*)$")
        if k ~= nil then
            local n = tonumber(v)
            if n ~= nil then
                result[k] = n
            end
        end
    end
    return result
end


local function OnUpgradeDirty(self, inst)
    if self._upgrade_data ~= nil then
        self.upgrade = DeserializeUpgrade(self._upgrade_data:value())
    end
    self.inst:PushEvent("upgradechanged", self.upgrade)
end

local function OnMaxLvDirty(self, inst)
    if self._maxlv_data ~= nil then
        self.maxlv = DeserializeUpgrade(self._maxlv_data:value())
    end
end


local Upgrade = Class(function(self, inst)
    self.inst = inst
    self.upgrade = {}
    self.maxlv = {}

    self._upgrade_data  = net_string(inst.GUID, "upgrade.data",   "upgradedirty")
    self._maxlv_data = net_string(inst.GUID, "upgrade.maxlv", "upgrademaxlvdirty")


    self.inst:ListenForEvent("upgradedirty",     function() OnUpgradeDirty(self, inst) end)
    self.inst:ListenForEvent("upgrademaxlvdirty", function() OnMaxLvDirty(self, inst) end)
end)

function Upgrade:SetMaxLevel(maxlv) --此处参数应该是表
    if self._maxlv_data ~= nil then
        self._maxlv_data:set(SerializeUpgrade(maxlv))
    end
end
function Upgrade:SetUpgrade(upgrade) --此处参数应该是表
    if self._upgrade_data ~= nil then
        self._upgrade_data:set(SerializeUpgrade(upgrade))
    end
end


--判断是否存在对应类型的等级
---@param key string
function Upgrade:IsExist(key)
    if next(self.upgrade) == nil then
        return false
    end
    return self.upgrade[key] ~= nil
end
--检查是否存在列表中任意对应类型的等级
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

--获取对应类型的当前等级
---@param key string
function Upgrade:GetLevel(key)
    return self.upgrade[key]
end

--获取对应类型等级可拥有的最大上限
function Upgrade:GetMaxLevel(key)
    return self.maxlv[key]
end

return Upgrade