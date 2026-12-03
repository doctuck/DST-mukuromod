local Mukuro_Aquarius_Space = Class(function(self, inst)
	self.inst = inst
	self.num = 0
	self.maxnum = 1
end)


function Mukuro_Aquarius_Space:OnSave()
    return{
        num = self.num,
    }
end

function Mukuro_Aquarius_Space:OnLoad(data)
    if data.num ~= nil then
		self.num = data.num
	end
end


return Mukuro_Aquarius_Space