local unpack = unpack or table.unpack --为已经废弃的unpack函数做兼容

local function MakeBluePrint(prefabname)
	local blurprintasset = {
		Asset("ANIM", "anim/mukuro_blueprint_rare.zip")
	}
	local function blueprintfn()
	    local inst = CreateEntity()
	    inst.entity:AddTransform()                --添加变化(大小、位置、形状等)
	    inst.entity:AddAnimState()                --添加动画状态
	    inst.entity:AddNetwork()                  --加入服务器

	    MakeInventoryPhysics(inst)                --可物理模拟（如果没有这个，则无法进行相关action）
	    MakeInventoryFloatable(inst, "small", 0.1, 0.70)  --可漂浮

	    inst.AnimState:SetBank("mukuro_blueprint_rare")
	    inst.AnimState:SetBuild("mukuro_blueprint_rare")
	    inst.AnimState:PlayAnimation("idle")

	    inst:AddTag("_named")

	    inst.entity:SetPristine()
	    if not TheWorld.ismastersim then
	        return inst
	    end

	    inst:RemoveTag("_named")

	    -- 添加蓝图所需组件
	    inst:AddComponent("inspectable")

	    inst:AddComponent("inventoryitem")
	    inst.components.inventoryitem.imagename = "mukuro_blueprint_rare"
	    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_blueprint_rare.xml"

	    inst:AddComponent("erasablepaper")
	    inst:AddComponent("named")
	    inst:AddComponent("teacher")
	    inst.components.teacher.onteach = function(inst, learner)
	        learner:PushEvent("learnrecipe", { teacher = inst, recipe = inst.components.teacher.recipe })
	    end


	    inst:AddComponent("fuel")
	    inst.components.fuel.fuelvalue = TUNING.SMALL_FUEL

	    -- 绑定指定配方
	    local r = GetValidRecipe(prefabname)
	    if r then
	        inst.recipetouse = r.name
	        inst.components.teacher:SetRecipe(r.name)
	        inst.components.named:SetName(STRINGS.NAMES[string.upper(prefabname)] .. STRINGS.NAMES.BLUEPRINT)
	    else
	        inst.recipetouse = "unknown"
	        inst.components.teacher:SetRecipe("unknown")
	        inst.components.named:SetName("Unknown Blueprint")
	    end

	    MakeSmallBurnable(inst, TUNING.SMALL_BURNTIME)  --可燃烧的
	    MakeSmallPropagator(inst)                       --燃烧可传播
	    MakeHauntableLaunch(inst)                       --可被鬼魂作祟

	    return inst
	end
	return Prefab(prefabname .. "_blueprint", blueprintfn, blurprintasset)
end


local function MakeBook(name, def)
	local assets = {
        Asset("ANIM", "anim/mukuro_books.zip"),
    }
	local prefabs = {}
    if def.deps ~= nil then
        for i, v in ipairs(def.deps) do
            table.insert(prefabs, v)
        end
    end
	
	if def.imagename then
		table.insert(assets, Asset("IMAGE", "images/inventoryimages/" .. def.imagename .. ".tex"))
        table.insert(assets, Asset("ATLAS", "images/inventoryimages/" .. def.imagename .. ".xml"))
	end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        MakeInventoryPhysics(inst)

        inst.AnimState:SetBank(def.animbank)
        inst.AnimState:SetBuild("mukuro_books")
        inst.AnimState:PlayAnimation("idle")
        inst.scrapbook_anim = name

        MakeInventoryFloatable(inst, "med", nil, 0.75)

        inst:AddTag("book")
		inst:AddTag("mukuro_book")		--标记为本模组的书籍
        inst:AddTag("bookcabinet_item")	--书柜物品（可放入书架）

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        -----------------------------------

        inst.def = def
        inst.swap_build = "swap_books"
        inst.swap_prefix = name

        inst:AddComponent("inspectable")
        inst:AddComponent("book")
        inst.components.book:SetOnRead(def.fn)
        inst.components.book:SetOnPeruse(def.fn)	--所有人阅读效果一致
        inst.components.book:SetReadSanity(def.read_sanity)
        inst.components.book:SetPeruseSanity(def.read_sanity)	--所有人阅读扣san一致

        inst:AddComponent("inventoryitem")
		inst.components.inventoryitem.imagename = def.imagename
    	inst.components.inventoryitem.atlasname = "images/inventoryimages/" .. def.imagename ..".xml"

        inst:AddComponent("finiteuses")
        inst.components.finiteuses:SetMaxUses(def.uses)
        inst.components.finiteuses:SetUses(def.uses)
        inst.components.finiteuses:SetOnFinished(inst.Remove)

        inst:AddComponent("fuel")		--本身是燃料
        inst.components.fuel.fuelvalue = TUNING.MED_FUEL

        MakeSmallBurnable(inst, TUNING.MED_BURNTIME)
        MakeSmallPropagator(inst)
        MakeHauntableLaunch(inst)


        return inst
    end

    return Prefab("mukuro_" .. name, fn, assets, prefabs)
end

local ret = { }
for i, v in pairs(require("util/mukuro_booklists")) do
	--print("i = " .. tostring(i).. ", v = " .. tostring(v.imagename))
    table.insert(ret, MakeBook(i,v))
end
table.insert(ret, MakeBluePrint("mukuro_book_sagittarius"))

return unpack(ret)