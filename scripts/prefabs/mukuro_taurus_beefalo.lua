local assets = {
	Asset("ANIM", "anim/firefighter_placement.zip"),
	Asset("ANIM", "anim/mukuro_taurus_beefalo.zip")
}


local HORTICULTURE_ONEOF_TAGS = { "plant", "lichen", "oceanvine", "mushroom_farm", "kelp" }
local HORTICULTURE_CANT_TAGS = { "player", "FX", "leif", "pickable", "stump", "withered", "barren", "INLIMBO","silviculture", "tree", "winter_tree" }


--范围显示
local function rangefn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()

	inst:AddTag("CLASSIFIED")
	inst:AddTag("NOCLICK")
    inst:AddTag("FX")

	--此处用灭火器的动画指示圈显示
    inst.AnimState:SetBank("firefighter_placement")
    inst.AnimState:SetBuild("firefighter_placement")
    inst.AnimState:PlayAnimation("idle")
    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
    inst.AnimState:SetLayer(LAYER_BACKGROUND)
    inst.AnimState:SetLightOverride(1)
	inst.AnimState:SetAddColour(130/255, 51/255, 202/255, 0.8)

    inst.Transform:SetScale(1.4,1.4,1.4)

    inst.persists = false

	inst:Hide()

    return inst
end




local function TendNearbyPlants(inst)
	if TheWorld.state.isnight and not TheWorld.state.isfullmoon then return end	--夜间不工作

	local x, y, z = inst.Transform:GetWorldPosition()
	local ents = TheSim:FindEntities(x, y, z, TUNING.MOD_MUKURO.ZODIAC.taurus.radius, nil, HORTICULTURE_CANT_TAGS, HORTICULTURE_ONEOF_TAGS)
	local farming_manager = TheWorld.components.farming_manager

	if farming_manager == nil or next(ents) == nil then
		return
	end

	local fertilizers_tiles, result, tento_plants = {}, false, 0

	for _, ent in ipairs(ents) do
		if ent.components.farmplanttendable ~= nil then
			result = ent.components.farmplanttendable:TendTo() -- 照料植物

			--强制减少植物 1 点压力
			local stress = ent.components.farmplantstress
			if stress ~= nil then
				for stressor, _ in pairs(stress.stressors) do
					stress:SetStressed(stressor, false, inst)
				end
				if stress.stress_points > 0 then
					stress.stress_points = math.max(0, stress.stress_points - 1)
				end
			end
			--对话照料成功则补水施肥
			if result == true then
				local ex, ey, ez = ent.Transform:GetWorldPosition()      --获取植物位置
				local tile_x, tile_y = TheWorld.Map:GetTileCoordsAtPoint(ex, ey, ez) --获取植物的地皮区块
				local tiles_key = tostring(tile_x) .. "," .. tostring(tile_y)

				if not fertilizers_tiles[tiles_key] then
					-- 补充三种肥料
					local nutrient_consumption = ent.plant_def and ent.plant_def.nutrient_consumption
					local addnum = TUNING.MOD_MUKURO.ZODIAC.taurus.fertilizer

					if nutrient_consumption ~= nil then
						farming_manager:AddTileNutrients(tile_x, tile_y, nutrient_consumption[1] * addnum,
							nutrient_consumption[2] * addnum, nutrient_consumption[3] * addnum)
					end
					farming_manager:AddSoilMoistureAtPoint(ex, ey, ez, TUNING.MOD_MUKURO.ZODIAC.taurus.water) --补充土壤水分

					fertilizers_tiles[tiles_key] = true
				end
				tento_plants = tento_plants + 1
			end
		end
	end
	if tento_plants > 0 then
		inst.AnimState:PlayAnimation("tento")
		inst.AnimState:PushAnimation("idle")
	end
end

local function check_farm(inst)
	local pos = inst:GetPosition()
	local ents = TheSim:FindEntities(pos.x, pos.y, pos.z, TUNING.MOD_MUKURO.ZODIAC.taurus.radius, nil, HORTICULTURE_CANT_TAGS, HORTICULTURE_ONEOF_TAGS)

	return next(ents) ~= nil
end



local function fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()			--可发生变化(大小、位置、形状等)
	inst.entity:AddAnimState()			--可播放动画
	inst.entity:AddSoundEmitter()		--可发出声音
	--inst.entity:AddLight()			--拥有光源
	inst.entity:AddPhysics()			--拥有物理碰撞
	inst.entity:AddNetwork()			--加入服务器

    inst.Physics:SetMass(75)
    inst.Physics:SetFriction(0.6)
    inst.Physics:SetDamping(20)
    inst.Physics:SetCollisionGroup(COLLISION.CHARACTERS)
	inst.Physics:SetCollisionMask(
		COLLISION.WORLD,
		COLLISION.OBSTACLES,
		COLLISION.CHARACTERS
	)
    inst.Physics:SetCapsule(0.5, 1)


	inst.AnimState:SetBank("taurus_beefalo")				--地上动画，scml文件中的动画集合名
	inst.AnimState:SetBuild("mukuro_taurus_beefalo")		--地上动画素材包，zip文件名
	inst.AnimState:PlayAnimation("idle")					--默认播放的动画，需要指定scml文件里的动画集合下的具体动画名

	--inst.Light:SetFalloff(0.8)					--光源衰减，取值(0.05~1)，衰减越高，光线传播距离越短小
	--inst.Light:SetIntensity(0.9)				--光源强度，取值(0~1)
	--inst.Light:SetRadius(0.6 * TUNING.MOD_MUKURO.ZODIAC.taurus.radius) --光源半径,0.6个单位=1码
	--inst.Light:SetColour(223 / 255, 208 / 255, 69 / 255)
	--inst.Light:Enable(false)					--初始关闭

	inst:AddTag("companion")				--伙伴
	inst:AddTag("mukuro_taurus_beefalo")	--识别标签
	--inst:AddTag("daylight")					--是日光

	inst.entity:SetCanSleep(false)			--永不睡眠
	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
    	local indicator

    	local function EnsureIndicator()
    	    if indicator == nil or not indicator:IsValid() then
    	        indicator = SpawnPrefab("mukuro_taurus_range")
    	        if indicator ~= nil then
    	            indicator.entity:SetParent(inst.entity)
    	            indicator.Transform:SetPosition(0, 0, 0)
    	        end
    	    end
    	    return indicator
    	end
		
    	inst:ListenForEvent("mouseover", function()
    	    local ind = EnsureIndicator()
    	    if ind ~= nil then ind:Show() end
    	end)
    	inst:ListenForEvent("mouseout", function()
    	    if indicator ~= nil and indicator:IsValid() then indicator:Hide() end
    	end)
    	inst:ListenForEvent("onremove", function()
    	    if indicator ~= nil and indicator:IsValid() then indicator:Remove() end
    	    indicator = nil
    	end)
		return inst
	end

	inst:AddComponent("inspectable")

	inst:AddComponent("fueled")			--可被补充燃料的
    inst.components.fueled.fueltype = FUELTYPE.MAGIC    --此类型意为无法被补充燃料(可以用模组准备的材料作为燃料补充)
    inst.components.fueled:InitializeFuelLevel(TUNING.MOD_MUKURO.ZODIAC.taurus.fueltime) --设置最大持续时间，且设置初始获得时为满燃料状态
    inst.components.fueled:SetDepletedFn(inst.Remove)       --燃料消耗完时的回调函数

	inst.check_farm = check_farm

	--召唤出来就开始产生消耗
	inst:DoTaskInTime(0,function ()
		inst.components.fueled:StartConsuming()
	end)

	--每隔一段时间进行一次照料
	inst.tendplants = inst:DoPeriodicTask(TUNING.MOD_MUKURO.ZODIAC.taurus.cooldown, function()
		--check_day(inst)
		TendNearbyPlants(inst)
	end)

	return inst
end

return Prefab("mukuro_taurus_beefalo", fn, assets),
	Prefab("mukuro_taurus_range", rangefn, assets)
