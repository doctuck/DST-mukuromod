--巨蟹座星石所需的房子组件，处理室内装饰
--该组件改自澄闪mod，十分感谢模组大佬们代码开源
local Mukuro_House = Class(function(self, inst)
	self.inst = inst
	self.num = 1
	self.pos = {x = -1800, y = 0, z = 2000}		--这个位置总不会和其他模组冲突了吧……(注：这个范围必须在 ±2000 范围内)
	self.maxnum = 120	--限制住以免建造太多（应该不会有人能造这么多个吧……）
end)

function Mukuro_House:BuildHouse()
	self.num = self.num + 1
end

function Mukuro_House:RemoveHouse()
	self.num = math.max(1, self.num - 1)
end

function Mukuro_House:IsMax()
	return self.num >= self.maxnum
end

function Mukuro_House:GetPosition()
	if self:IsMax() then
		return
	end
	
	local x, z = self.pos.x, self.pos.z
	local t = math.ceil(self.num/5) -1	--对5求余
	
	x = x + 50 * t
	z = z - 50 * ((self.num - 5 * t) - 1)
	return x, z
end

function Mukuro_House:OnSave()
    return{
        num = self.num,
    }
end

function Mukuro_House:OnLoad(data)
    if data.num ~= nil then
		self.num = data.num
	end
end

return Mukuro_House