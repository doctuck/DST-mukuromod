local assets = {
    Asset("ANIM", "anim/mukuro_stardust.zip"),
    Asset("IMAGE", "images/inventoryimages/mukuro_stardust.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_stardust.xml"),
}

local prefabs = {}

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()              --添加变化(大小、位置、形状等)
    inst.entity:AddAnimState()              --添加动画状态
    --inst.entity:AddSoundEmitter()           --添加声音组件
	inst.entity:AddPhysics()				--添加物理
    inst.entity:AddNetwork()                --加入服务器

    MakeInventoryPhysics(inst)              --可物理模拟（如果没有这个，则无法进行相关action）
    MakeInventoryFloatable(inst, "small")   --可漂浮

    inst.AnimState:SetBank("mukuro_stardust")  --地上动画，scml文件中的动画集合名
    inst.AnimState:SetBuild("mukuro_stardust") --地上动画素材包，zip文件名
    inst.AnimState:PlayAnimation("idle")    --默认播放的动画，需要指定scml文件里的动画集合下的具体动画名
	--inst.AnimState:SetScale(1, 1, 1)		--贴图缩放

    inst:AddTag("mukuro_stardust")  --物品识别标签

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")   --可检查

    inst:AddComponent("inventoryitem") --可放入背包
    inst.components.inventoryitem.imagename = "mukuro_stardust"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_stardust.xml"
    inst.components.inventoryitem:SetSinks(false)

    inst:AddComponent("stackable")      --可堆叠
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_PELLET    --120


    MakeHauntableLaunch(inst) --可被鬼魂作祟并能够弹起来
    return inst
end

return Prefab("mukuro_stardust", fn, assets, prefabs)