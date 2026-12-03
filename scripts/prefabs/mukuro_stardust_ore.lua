local assets = {
    Asset("ANIM", "anim/mukuro_stardust_ore.zip"),
    Asset("IMAGE", "images/map_icons/map_mukuro_stardust_ore.tex"),
    Asset("ATLAS", "images/map_icons/map_mukuro_stardust_ore.xml"),
}

local prefabs = {"collapse_small", "rock_break_fx", "spooked_spider_rock_fx" }

SetSharedLootTable( "mukuro_stardust_ore",
{	--固定掉落1个星尘结晶,35%概率额外掉落1个星尘结晶，15%概率额外再掉落1个星尘结晶，50%额外掉落1个硝石，45%概率掉落1个石头
    {"mukuro_stardust",	1.00},
	{"mukuro_stardust",	0.35},
    {"mukuro_stardust",	0.15},
	{"rocks",			0.45},
	{"nitre",			0.50},
})


local function OnWork(inst, worker, workleft)
    if workleft <= 0 then
        local pt = inst:GetPosition()
        SpawnPrefab("rock_break_fx").Transform:SetPosition(pt.x, pt.y, pt.z)
        inst.components.lootdropper:DropLoot(pt)

        if inst.showCloudFXwhenRemoved then
            local fx = SpawnPrefab("collapse_small")
            fx.Transform:SetPosition(pt.x, pt.y, pt.z)
        end

		if not inst.doNotRemoveOnWorkDone then
	        inst:Remove()
		end
    else
		local anim = (workleft < TUNING.MOD_MUKURO.STARDUST.workable_mine / 3 and "low") or
            (workleft < TUNING.MOD_MUKURO.STARDUST.workable_mine * 2 / 3 and "med") or
            "full"

		if worker.components.spooked and
			not inst.AnimState:IsCurrentAnimation(anim) and
			anim ~= "full"
		then
			--higher chance on initial break
			local spookmult = anim == "med" and TUNING.MINE_SPOOKED_MULT_HIGH or TUNING.MINE_SPOOKED_MULT_LOW
			worker.components.spooked:TryCustomSpook(inst, "spooked_spider_rock_fx", spookmult)
		end

		inst.AnimState:PlayAnimation(anim)
    end
end

local function fn()
	local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    MakeObstaclePhysics(inst, 1)

    inst.MiniMapEntity:SetIcon("map_mukuro_stardust_ore.tex")

    inst.AnimState:SetBank("mukuro_stardust_ore")
    inst.AnimState:SetBuild("mukuro_stardust_ore")
    inst.AnimState:PlayAnimation("full")


    inst:AddTag("boulder")
    inst:AddTag("mukuro_stardust_ore")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end
	
	inst:AddComponent("inspectable")

    inst:AddComponent("lootdropper")
	inst.components.lootdropper:SetChanceLootTable("mukuro_stardust_ore")

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.MINE)
    inst.components.workable:SetWorkLeft(TUNING.MOD_MUKURO.STARDUST.workable_mine)
    inst.components.workable:SetOnWorkCallback(OnWork)


    MakeHauntableWork(inst)

    return inst
end

return Prefab("mukuro_stardust_ore", fn, assets, prefabs)