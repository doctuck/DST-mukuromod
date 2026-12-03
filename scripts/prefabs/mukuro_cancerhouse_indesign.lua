--室内物品
local assets = {
    Asset("ANIM","anim/mukuro_cancerhouse_exitdoor.zip"),        --出口
    Asset("ANIM","anim/mukuro_cancerhouse_wallpaper.zip"),       --墙壁
    Asset("ANIM","anim/mukuro_cancerhouse_woodfloor.zip"),       --地板
    Asset("ANIM","anim/mukuro_cancerhouse_light.zip"),           --挂灯
    Asset("ANIM", "anim/mukuro_cancerhouse_airconditioner.zip"), --空调
    Asset("ANIM", "anim/mukuro_cancerhouse_sofa.zip")            --沙发
}

local prefabs = {}

--传送门激活时调用的函数
local function OnActivate(inst, doer, migration_data)
    if doer:HasTag("player") then
        local other = inst.components.teleporter.targetTeleporter   --组件的该属性由teleporter:Target设置
        if other ~= nil then
            DeleteCloseEntsWithTag({"WORM_DANGER"}, other, 15)  --移除传送终点半径15码内带有该标签的实体
        else
            return
        end
        if doer._cancercamera ~= nil then
			doer._cancercamera:set_local(true)
			doer._cancercamera:set(false)
		end
		if doer._incancerhouse ~= nil then
    		doer._incancerhouse:set_local(true)
			doer._incancerhouse:set(false)
    	end
        --暂时禁用地图控制
        if doer.components.playercontroller ~= nil then
            doer.components.playercontroller:EnableMapControls(false)
        end

        if doer.components.talker ~= nil then   --暂时禁止开口
            doer.components.talker:ShutUp()
        end
        --物品栏内没有巨蟹座星石就扣除理智（如果有不受理智影响的特殊性则没事）
        if doer.components.sanity ~= nil and not inst.disable_sanity_drain and not (doer.components.inventory and doer.components.inventory:HasItemWithTag("zodiac_cancer", 1)) then
            doer.components.sanity:DoDelta(-TUNING.SANITY_MED)
        end

    end
    --print("激活出口时，玩家的._incancerhouse = " .. tostring(doer._incancerhouse:value()) .. "和" .. tostring(doer._cancercamera:value()))
end

--每次传送完于最近的传送门触发该函数
local function OnDoneTeleporting(inst, obj)
    --让玩家稍微偏移一下，避免出现在不可到达的地方
    if obj ~= nil and obj.Transform then
        local pos = obj:GetPosition()
        local offset = FindWalkableOffset(pos, math.random() * TWOPI, 4, 10)
        if offset ~= nil then
            pos.x = pos.x + offset.x
            pos.z = pos.z + offset.z
        end
        if obj.Physics ~= nil then
            obj.Physics:Teleport(pos.x, pos.y, pos.z)
        elseif obj.Transform ~= nil then
            obj.Transform:SetPosition(pos.x, pos.y, pos.z)
        end
    end

    if obj ~= nil and obj:HasTag("player") then
        if obj._cancercamera ~= nil then
			obj._cancercamera:set_local(false)
			obj._cancercamera:set(true)
		end
    end
end

--作祟时视为激活传送，将实体移除至另一边
local function onhaunted(inst,doer)
	if doer and (doer:HasTag("player") or doer:HasTag("playerghost")) then
		inst.components.teleporter:Activate(doer)
	end
end

--出口
local function exitdoorfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    inst.entity:AddPhysics()
    inst.Physics:ClearCollisionMask()
    inst.Physics:SetSphere(1)

    inst.AnimState:SetBank("mukuro_cancerhouse_exitdoor")
    inst.AnimState:SetBuild("mukuro_cancerhouse_exitdoor")
    inst.AnimState:PlayAnimation("idle")
	
    inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)

	
    inst:AddTag("trader")
	inst:AddTag("mukuro_cancerhouse_exitdoor")  --物品识别标签
    inst:AddTag("antlion_sinkhole_blocker") --不会被蚁狮陷坑破坏
	inst:AddTag("nonpackable")      --无法打包（此标签不影响六喰的封解主打包功能，因此通过其他方式限制该prefab不会被打包）

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")
	
    inst:AddComponent("teleporter")
    inst.components.teleporter.onActivate = OnActivate
    inst.components.teleporter.offset = 3
    inst:ListenForEvent("doneteleporting", OnDoneTeleporting)
	

	inst:AddComponent("hauntable")  --可被作祟
	inst.components.hauntable:SetOnHauntFn(onhaunted)

    --再次检查是否建立了传送
    inst:DoTaskInTime(31/30, function()
        if inst.components.teleporter and inst.components.teleporter.targetTeleporter == nil then
            for k, v in pairs(Ents) do
                if v:HasTag("mukuro_cancerhouse") then
                    --如果找到的传送终点没有传送起点，则将对方的终点设置为自己
                    if v.components.teleporter ~= nil and v.components.targetTeleporter == nil then
                        inst.components.teleporter:Target(v)
                        break   --成功找到了就中断
                    end
                end
            end
        end
    end)

    return inst
end

local function wallpaperfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    --inst.entity:AddSoundEmitter()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    inst:AddTag("NOCLICK")
	inst:AddTag("NOBLOCK")
    inst:AddTag("antlion_sinkhole_blocker")
	

    inst.AnimState:SetBank("mukuro_cancerhouse_wallpaper")
    inst.AnimState:SetBuild("mukuro_cancerhouse_wallpaper")
    inst.AnimState:PlayAnimation("idle")
                                                  
    inst.AnimState:SetLayer(LAYER_BELOW_GROUND )
    inst.AnimState:SetSortOrder(1)
	
	inst.Transform:SetScale(1.8, 1.95, 1)
	
    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    return inst
end

local function woodfloorfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    inst:AddTag("NOCLICK")
	inst:AddTag("NOBLOCK")
    inst:AddTag("antlion_sinkhole_blocker")
    inst:AddTag("mukuro_cancerhouse_woodfloor")

    inst.AnimState:SetBank("mukuro_cancerhouse_woodfloor")
    inst.AnimState:SetBuild("mukuro_cancerhouse_woodfloor")
    inst.AnimState:PlayAnimation("idle")

	inst.Transform:SetScale(2.9, 3, 4.3)
	
    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)  --方向
    inst.AnimState:SetLayer(LAYER_BELOW_GROUND)       --图层层级
    inst.AnimState:SetSortOrder(0)    --相同图层时的排序
	
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end


    return inst
end



local function ChangeLight(inst)
    if TheWorld:HasTag("cave") or not TheWorld.state.isday then  --洞穴一直发光，地上非白天发光
        if not inst.Light:IsEnabled() then
            inst.Light:Enable(true)
        end
    else
        if inst.Light:IsEnabled() then
            inst.Light:Enable(false)
        end
    end
end

local function lightfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    inst:AddTag("NOCLICK")
	inst:AddTag("FX")

    inst.Light:SetFalloff(0.7)
    inst.Light:SetIntensity(0.9)
    inst.Light:SetRadius(12)
    inst.Light:Enable(true)
    inst.Light:SetColour(1, 1, 1)

    inst.AnimState:SetBank("mukuro_cancerhouse_light")
    inst.AnimState:SetBuild("mukuro_cancerhouse_light")
    inst.AnimState:PlayAnimation("idle")

    inst.AnimState:SetScale(1.5, 1.5, 1.5)
                                                  
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoPeriodicTask(0.5, ChangeLight)

    return inst
end


local function OnBuild(inst)
	local x,y,z = inst.Transform:GetWorldPosition()
	TheWorld.Map:CreatMukuroHouse(x, z, inst)   --调用地图的自定义方法创建房屋
end

local function OnRemove(inst)
	TheWorld.Map:RemoveMukuroHouse(inst)
end

local function tilefn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()


    inst:AddTag("NOCLICK")
	
    inst:AddTag("NOBLOCK")
    inst:AddTag("antlion_sinkhole_blocker")
	inst:AddTag("mukuro_cancerhouse_centerpoint")

	inst:DoTaskInTime(0, OnBuild)
	inst:ListenForEvent("onremove", OnRemove)
	
    if not TheWorld.ismastersim then
        return inst
    end
	
    return inst
end


local function onitemget(inst, data)
    if data == nil then return end
    local tag = tostring(data.item.prefab)
    local symbolname = tag:match("^mukuro_(.+)$")
    inst.AnimState:ClearOverrideSymbol(symbolname)
    inst.AnimState:OverrideSymbol(symbolname, data.item.AnimState:GetBuild(), symbolname)
end
local function onitemlose(inst, data)
    if data == nil then return end
    local tag = tostring(data.prev_item.prefab)
    local symbolname = tag:match("^mukuro_(.+)$")
    inst.AnimState:ClearOverrideSymbol(symbolname)
    inst.AnimState:OverrideSymbol(symbolname, inst.AnimState:GetBuild(), symbolname)
end
local function wallphotofn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddPhysics()

    --MakeInventoryPhysics(inst, 0.5, 0.1)

	inst:AddTag("NOBLOCK")
    inst:AddTag("antlion_sinkhole_blocker")
	
    inst.AnimState:SetBank("mukuro_cancerhouse_wallphoto")
    inst.AnimState:SetBuild("mukuro_cancerhouse_wallpaper")
    inst.AnimState:PlayAnimation("idle")
    inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)       --图层层级
    inst.AnimState:SetSortOrder(2)    --相同图层时的排序
                                                  
    inst.Transform:SetScale(1.8, 1.95, 1)

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("container")
    inst.components.container:WidgetSetup("mukuro_cancerhouse_wallphoto")
    inst:ListenForEvent("itemget", onitemget) -- data = { slot = in_slot, item = item, src_pos = src_pos }
    inst:ListenForEvent("itemlose", onitemlose)

    return inst
end


local function airconditionerfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddPhysics()

    MakeObstaclePhysics(inst, 0.6)

    inst:AddTag("NOBLOCK")
    inst:AddTag("structure")
    inst:AddTag("antlion_sinkhole_blocker")
    inst:AddTag("mukuro_cancerhouse_airconditioner")

    inst.AnimState:SetBank("aircondition")
    inst.AnimState:SetBuild("mukuro_cancerhouse_airconditioner")
    inst.AnimState:PlayAnimation("close")

    inst.Transform:SetScale(2, 2, 2)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end
    
    inst:SetStateGraph("SGairconditioner")


    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.MAGIC    --此类型意为无法被补充燃料(可以用模组准备的材料作为燃料补充)
    inst.components.fueled:InitializeFuelLevel(TUNING.AUTOSAVE_INTERVAL) --持续时间1天，且初始获得时为满燃料状态
    inst.components.fueled:SetDepletedFn(function()         --燃料耗尽时的回调函数
        inst.sg:GoToState("close")
    end)

    inst:AddComponent("mukuro_savemoddata")     --用于绑定动作

    inst:ListenForEvent("cancerhouse_airconditioner_open", function()
        inst:AddTag("isopen")
        inst.sg:GoToState("open")
    end)
    inst:ListenForEvent("cancerhouse_airconditioner_close", function()
        inst:RemoveTag("isopen")
        inst.sg:GoToState("close")
    end)

    return inst
end


local function sofafn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddPhysics()

    MakeObstaclePhysics(inst, 1.5)

    inst.AnimState:SetBank("mukuro_cancerhouse_sofa")
    inst.AnimState:SetBuild("mukuro_cancerhouse_sofa")
    inst.AnimState:PlayAnimation("idle")
    inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)     --图层层级
    inst.AnimState:SetSortOrder(0)              --相同图层时的排序

    --inst.Transform:SetScale(2, 2, 2)

    inst:AddTag("mukuro_cancerhouse_sofa")  --物品识别标签

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    --inst:AddComponent("sittable") --可就坐组件(不需要)
    inst:AddComponent("mukuro_savemoddata")     --用于绑定动作

    return inst
end

    
local function airwallfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    inst:AddTag("blocker")
    inst:AddTag("NOCLICK")
    inst:AddTag("notarget")
    inst:AddTag("birdblocker")
    inst:AddTag("wall")
    inst:AddTag("NOBLOCK")

    local phys = inst.entity:AddPhysics()
    phys:SetMass(0)
    phys:SetCollisionGroup(COLLISION.WORLD)
    phys:ClearCollisionMask()
    for k, v in pairs(COLLISION) do
        if k ~= "SANITY" then
            phys:CollidesWith(v)
        end
    end
    phys:SetCapsule(0.5, 2)
    inst.Physics:SetDontRemoveOnSleep(true)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end
		
    return inst
end



return Prefab("mukuro_cancerhouse_exitdoor", exitdoorfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_wallpaper", wallpaperfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_woodfloor", woodfloorfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_light", lightfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_centerpoint", tilefn, assets, prefabs),
       Prefab("mukuro_cancerhouse_airwall", airwallfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_wallphoto", wallphotofn, assets, prefabs),
       Prefab("mukuro_cancerhouse_airconditioner", airconditionerfn, assets, prefabs),
       Prefab("mukuro_cancerhouse_sofa", sofafn, assets, prefabs)