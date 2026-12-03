--用于计数，没别的作用
local Count_Prefab = Class(function (self, inst)
	self.inst = inst
	self.array = {}
end)

---@param target string
function Count_Prefab:IsExist(target)
	return self.array[target] ~= nil and type(self.array[target]) == "table"
end

---@param target string
---@param num number|nil
function Count_Prefab:AddCount(target, num)
	local realnum = num ~= nil and math.abs(num) or 1
	if not self:IsExist(target) then
		self.array[target] = {num = realnum}
	else
		local oldnum = self.array[target].num or 0
		self.array[target].num = oldnum + realnum
	end
end

---@param target string
function Count_Prefab:GetCount(target)
	if not self:IsExist(target) then
		return -1
	else
		return self.array[target].num or 0
	end
end

---@param target string
---@param all_t boolean|nil
function Count_Prefab:ReleaseCount(target, all_t)
	if self:IsExist(target) then
		if all_t then
			self.array[target] = nil
		else
			self.array[target] = {num = 0}
		end
	end
end

function Count_Prefab:OnSave()
	return {
        count_array = self.array,
	}
end

function Count_Prefab:OnLoad(data)
	if data ~= nil then
        self.array = data.count_array
    end
end

return Count_Prefab