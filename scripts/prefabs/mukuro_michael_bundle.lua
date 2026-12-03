local assets =
{
    Asset("ANIM", "anim/mukuro_michael_bundle.zip"),
    Asset("IMAGE", "images/inventoryimages/mukuro_michael_bundle.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_michael_bundle.xml"),
}

local prefabs = { }



-- 服务器端修改表后调用此函数更新同步
local function UpdateDirty(inst)
    inst.tabelnames:set(json.encode(inst.tableprefabnames))
end
-- 设置用于同步给客机的表，然后调用上面的函数同步
local function SetContainerTable(inst, newtable)
    inst.tableprefabnames = newtable
    UpdateDirty(inst)
end

local function AddToContainerTable(inst, key, value)
    if key ~= nil then
        inst.tableprefabnames[key] = value
    else
        table.insert(inst.tableprefabnames, value)
    end
    UpdateDirty(inst)
end

local function RemoveFromContainerTable(inst, key)
    if key ~= nil then
        inst.tableprefabnames[key] = nil
    end
    UpdateDirty(inst)
end

local function onsave(inst, data)

    if inst.containertable and next(inst.containertable) ~= nil then
        data.containertable = inst.containertable
    end
    if inst.tableprefabnames and next(inst.tableprefabnames) ~= nil then
        data.tableprefabnames = inst.tableprefabnames
    end
end

local function onload(inst, data)
    if data and data.containertable then
        inst.containertable = data.containertable
    end
    if data and data.tableprefabnames then
        inst.tableprefabnames = data.tableprefabnames
        UpdateDirty(inst)   --每次加载时同步一下
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    
    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("bundle")
    inst.AnimState:SetBuild("mukuro_michael_bundle")
    inst.AnimState:PlayAnimation("idle_large")

    --inst:AddTag("_container")
    inst:AddTag("mukuro_michael_bundle")


    inst.entity:SetPristine()

    if not TheWorld.ismastersim then    --此行往上，主客机共有环境；此条件内部，客机环境；此条件往下，服务器环境
        --建立本地表
        inst.tabelnames = net_string(inst.GUID, "container.tabelnames","tabledirty")
        inst.client_tableprefabnames = {}

        -- 监听序列化字符串变化，更新本地表
        inst:ListenForEvent("tabledirty", function(inst)
            local str = inst.tabelnames:value()
            if str and str ~= "" then
                inst.client_tableprefabnames = json.decode(str)
            end
        end)

        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.imagename = "mukuro_michael_bundle"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/mukuro_michael_bundle.xml"
    inst.components.inventoryitem:SetSinks(false)   --设置true说明可以落水，掉海里直接消失。

    --存储被打包物品名称
    inst.containertable = {}
    inst.tableprefabnames = {}

    -- 创建网络变量用于同步
    inst.tabelnames = net_string(inst.GUID, "container.tabelnames","tabledirty")
    inst.SetContainerTable = SetContainerTable  --设置并同步表
    inst.AddToContainerTable = AddToContainerTable   --往表里加数据
    inst.RemoveFromContainerTable = RemoveFromContainerTable --将表里某项数据删除


    inst.OnSave = onsave
    inst.OnLoad = onload

    MakeSmallBurnable(inst, TUNING.SMALL_BURNTIME)
    MakeHauntableLaunchAndIgnite(inst)

    return inst
end

return Prefab("mukuro_michael_bundle", fn, assets, prefabs)