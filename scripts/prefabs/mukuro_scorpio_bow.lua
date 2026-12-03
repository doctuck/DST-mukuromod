--天蝎长弓
local assets = {
	Asset("ANIM", "anim/mukuro_scorpio_bow.zip"),                 --放在地上的动画
	Asset("ANIM", "anim/swap_mukuro_scorpio_bow.zip"),            --拿在手上的动画
	Asset("IMAGE", "images/inventoryimages/mukuro_scorpio_bow.tex"), --物品栏贴图
	Asset("ATLAS", "images/inventoryimages/mukuro_scorpio_bow.xml"),
	Asset("ANIM", "anim/scorpio_arrow.zip")                       --箭矢
}

local prefabs = {}

local function onequip(inst, owner)
	owner.AnimState:ClearOverrideSymbol("swap_object")
	owner.AnimState:OverrideSymbol("swap_object", "swap_mukuro_scorpio_bow", "swap_bow")

	owner.AnimState:Show("ARM_carry")
	owner.AnimState:Hide("ARM_normal")
end
local function onunequip(inst, owner)
	owner.AnimState:ClearOverrideSymbol("swap_object")

	owner.AnimState:Show("ARM_normal")
	owner.AnimState:Hide("ARM_carry")
end

local function OnPreHit(inst, attacker, target)
	if target == nil or not target:IsValid() or target.components.health == nil or target.components.health:IsDead() then
		return
	end
	inst.target_cur_health = target.components.health.currenthealth
	inst.roll = math.random(1000)
	if inst.roll >= 140 and inst.roll < 270 then
		inst.components.projectile:SetStimuli("electric")
	end
end

--击中目标后的回调函数
local function OnHit(inst, attacker, target)
	if target == nil or not target:IsValid() then
		inst:Remove()
		return
	end

	local health = target.components.health
	if health == nil or health:IsDead() then
		inst:Remove()
		return
	end

	--播放命中声音(好像没放出来，或者是太小了？)
	attacker.SoundEmitter:PlaySound("winter2025/combriner/hit")

	local fx = SpawnPrefab("mukuro_scorpio_bowfx")
	fx.Transform:SetPosition(target:GetPosition():Get())

	--随机触发一项效果：
	--53% 无效果，
	--20% 叠加一层毒素(最多持续20秒，最多4层，每层可造成5点伤害，每次叠加时刷新持续时间)，
	--13% 使此次伤害附带电流
	--10% 使目标减伤下降 10%，持续十秒，不可叠加，重复触发可刷新持续时间
	--3% 使目标恢复 2% 的生命， 
	--1% 概率扣除目标50%最大生命值若不足则会直接死亡, 可被自身减伤抵挡
	local ran = inst.roll ~= nil and inst.roll or math.random()
	local maxhealth = target.components.health.maxhealth

	if ran < 10 then
		target.components.health:DoDelta(-maxhealth * 0.5, nil, nil, nil, nil, false)
	elseif ran >= 10 and ran < 40 then
		if inst.target_cur_health ~= nil then
			target.components.health:SetVal(inst.target_cur_health + maxhealth * 0.02)
		else
			target.components.health:DoDelta(maxhealth * 0.01)
		end
		inst.target_cur_health = nil
	elseif ran >= 40 and ran < 140 then
		--target.components.health:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.scorpio.defaultdamage, nil, nil, nil, nil, true)
		if target.components.debuffable == nil then    --确保目标有可被挂debuff的组件
            target:AddComponent("debuffable")
        end
		--添加buff
		--target:AddDebuff("mukuro_buff_fragile", "mukuro_buff_fragile")		--此方案不会跳过目标身上的buff测试，但能省去确认组件存在的步骤
		target.components.debuffable:AddDebuff("mukuro_buff_fragile", "mukuro_buff_fragile")
	elseif ran >= 140 and ran < 270 then
		--添加电击功能的部分放prehit去了
		SpawnElectricHitSparks(attacker, target, true)
	elseif ran >= 270 and ran < 470 then
		if target.components.debuffable == nil then    --确保目标有可被挂debuff的组件
            target:AddComponent("debuffable")
        end
		--添加buff,可重复触发，每次触发叠加一层，满层时触发不会继续叠加层数
		target.components.debuffable:AddDebuff("mukuro_buff_toxinbuff", "mukuro_buff_toxinbuff")
	end

	inst.roll = nil
	inst:DoTaskInTime(0, inst.Remove)
	fx:DoTaskInTime(0.2, fx.Remove)
end

local function OnMiss(inst, owner, target)
	inst:Remove()
end

local function CheckTarget(target)
	return target ~= nil
		and target:IsValid()
		and not target:IsInLimbo()
		and target.entity:IsVisible()
		and (target.sg == nil or
			not (target.sg:HasStateTag("flight") or
				target.sg:HasStateTag("invisible")))
end
local function RestoreDelayPos(inst, pos, rot)
	if inst.Physics ~= nil then
		inst.Physics:Teleport(pos:Get())
	else
		inst.Transform:SetPosition(pos:Get())
	end
	inst.Transform:SetRotation(rot)
end
local function DoUpdate(self, target, pos, rot, force)
	if self.range ~= nil and distsq(self.start, pos) > self.range * self.range then
		if force then
			RestoreDelayPos(self.inst, pos, rot)
		end
		self:Miss(target)
		return true
	elseif not self.homing then
		if target ~= nil and target:IsValid() and not target:IsInLimbo() then
			local range = target:GetPhysicsRadius(0) + self.hitdist
			-- V2C: this is 3D distsq (since combat range checks use 3D distsq as well)
			-- NOTE: used < here, whereas combat uses <=, just to give us tiny bit of room for error =)
			if distsq(pos, target:GetPosition()) < range * range then
				if force then
					RestoreDelayPos(self.inst, pos, rot)
				end
				self:Hit(target)
				return true
			end
		end
	elseif CheckTarget(target) then
		local range = target:GetPhysicsRadius(0) + self.hitdist
		-- V2C: this is 3D distsq (since combat range checks use 3D distsq as well)
		-- NOTE: used < here, whereas combat uses <=, just to give us tiny bit of room for error =)
		if distsq(pos, target:GetPosition()) < range * range then
			if force then
				RestoreDelayPos(self.inst, pos, rot)
			end
			self:Hit(target)
			return true
		else
			local direction = (self.dest - pos):GetNormalized()
			local projectedSpeed = self.speed * TheSim:GetTickTime() * TheSim:GetTimeScale()
			local projected = pos + direction * projectedSpeed
			if direction:Dot(self.dest - projected) < 0 then
				if force then
					RestoreDelayPos(self.inst, pos, rot)
				end
				self:Hit(target)
				return true
			elseif not force then
				self:RotateToTarget(self.dest)
			end
		end
	elseif self.owner == nil or
		not self.owner:IsValid() or
		self.owner.components.combat == nil or
		self.inst.components.weapon == nil or
		self.inst.components.weapon.attackrange == nil then
		-- Lost our target, e.g. bird flew away
		if force then
			RestoreDelayPos(self.inst, pos, rot)
		end
		self:Miss(target)
		return true
	else
		-- We have enough info to make our weapon fly to max distance before "missing"
		local range = self.owner.components.combat.attackrange + self.inst.components.weapon.attackrange
		if distsq(self.owner:GetPosition(), pos) > range * range then
			if force then
				RestoreDelayPos(self.inst, pos, rot)
			end
			self:Miss(target)
			return true
		end
	end
	return false
end

local OFFSET_X, OFFSET_Y = 1.6, 1
local function arrowfn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddSoundEmitter()
	inst.entity:AddNetwork()

	inst.Transform:SetNoFaced()

	inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)	--修改默认渲染，让其能自行转动

	MakeProjectilePhysics(inst)

	inst.AnimState:SetBank("scorpio_arrow")
	inst.AnimState:SetBuild("scorpio_arrow")
	inst.AnimState:PlayAnimation("arrow") --无方向动画，只有贴图朝右，通过计算转向进行变化的结果才不会违和

	inst:AddTag("projectile")	--这是个抛射物
	inst:AddTag("NOCLICK") --该预制物不可被点击

	inst.persists = false

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end


	inst:AddComponent("projectile")
	inst.components.projectile:SetSpeed(45)
	inst.components.projectile:SetHoming(false)
	inst.components.projectile:SetHitDist(1) --判定是否命中的最小距离
	inst.components.projectile.range = 30 --射程，超过这个射程会判定为未命中进入OnMiss
	inst.components.projectile:SetOnPreHitFn(OnPreHit)
	inst.components.projectile:SetOnHitFn(OnHit)
	inst.components.projectile:SetOnMissFn(OnMiss)
	inst.components.projectile:SetLaunchOffset(Vector3(OFFSET_X, OFFSET_Y, 0)) --偏移

	--hook组件的判定
	local old_onupdate = inst.components.projectile.OnUpdate
	inst.components.projectile.OnUpdate = function(self, dt)
		local target = self.target
		if self.homing and target ~= nil and target:IsValid() and not target:IsInLimbo() then
			self.dest = target:GetPosition()
		end

		local pos = self.inst:GetPosition()
		if self.delaypos ~= nil then
			if not self.inst.entity:IsVisible() then
				table.insert(self.delaypos, { pos = pos, rot = self.inst.Transform:GetRotation() })
				if self.homing and CheckTarget(target) then
					self:RotateToTarget(self.dest)
				end
				return
			end

			local rot = self.inst.Transform:GetRotation()
			for i, v in ipairs(self.delaypos) do
				if DoUpdate(self, target, v.pos, v.rot, true) then
					return
				end
			end
			self.delaypos = nil
			RestoreDelayPos(self.inst, pos, rot)
		end
		pos.y = pos.y - OFFSET_Y --这一步改动之后这个预设物在projectile组件中的属性除了速度和伤害以外的值都不能变动，否则会出解决不完的bug
		DoUpdate(self, target, pos)
	end

	return inst
end

local function fn()
	local inst = CreateEntity()
	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)
	MakeInventoryFloatable(inst, "small")

	inst.AnimState:SetBank("mukuro_scorpio_bow") --地上动画，scml文件中的动画集合名
	inst.AnimState:SetBuild("mukuro_scorpio_bow") --地上动画素材包，zip文件名
	inst.AnimState:PlayAnimation("idle")       --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名

	inst:AddTag("weapon")                      --武器
	inst:AddTag("nosteal")                     --不可被偷
	inst:AddTag("mukuro_scorpio_bow")          --物品识别标签

	inst.entity:SetPristine()                  --同步初始化

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("inspectable") --可检查

	inst:AddComponent("inventoryitem") --可放入物品栏
	inst.components.inventoryitem.imagename = "mukuro_scorpio_bow"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_scorpio_bow.xml"
	inst.components.inventoryitem:SetSinks(false)        --落水不消失会浮起来

	inst:AddComponent("equippable")                      --可装备组件
	inst.components.equippable.equipslot = EQUIPSLOTS.HANDS --装备在手部部位
	inst.components.equippable:SetOnEquip(onequip)
	inst.components.equippable:SetOnUnequip(onunequip)

	inst:AddComponent("finiteuses")
	inst.components.finiteuses:SetMaxUses(TUNING.MOD_MUKURO.ZODIAC.scorpio.finiteuses)
	inst.components.finiteuses:SetUses(TUNING.MOD_MUKURO.ZODIAC.scorpio.finiteuses)
	inst.components.finiteuses:SetOnFinished(inst.Remove)	--用完移除


	inst:AddComponent("weapon")                                                   --武器组件
	inst.components.weapon:SetDamage(TUNING.MOD_MUKURO.ZODIAC.scorpio.defaultdamage) --设置默认伤害
	inst.components.weapon:SetRange(TUNING.MOD_MUKURO.ZODIAC.scorpio.defaultrange) --设置默认攻击范围
	--inst.components.weapon:SetProjectileOffset(1)
	inst.components.weapon:SetProjectile("mukuro_scorpio_arrow")                  --攻击时生成抛射物
	--inst.components.weapon:SetOnProjectileLaunch(function(inst, attacker, target) --抛射物投出前触发的函数
	--end)


	--inst.OnSave = function (inst, data)
	--end

	inst.OnLoad = function(inst, data)
		inst:DoTaskInTime(0.5, function() --延迟半秒，确保能获取到玩家
			--载入游戏时，如果上一次退出游戏时装备了该物品，则恢复装备的状态
			local owner = inst.components.inventoryitem.owner

			if owner and inst.components.equippable:IsEquipped() then
				onequip(inst, owner)
			end
		end)
	end

	MakeHauntableLaunch(inst) --可被鬼魂作祟并能够弹起来

	return inst
end

return Prefab("mukuro_scorpio_bow", fn, assets, prefabs),
	Prefab("mukuro_scorpio_arrow", arrowfn, assets, prefabs)
