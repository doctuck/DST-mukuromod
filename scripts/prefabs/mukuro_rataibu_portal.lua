local ModLanguage = TUNING.MUKUROCONFIG.modlanguage --获取模组使用的语言
local assets =
{
    Asset("ANIM", "anim/mukuro_rataibu_portal.zip"),
    Asset("IMAGE", "images/map_icons/map_rataibu_portal.tex"),
    Asset("ATLAS", "images/map_icons/map_rataibu_portal.xml"),
    Asset("SOUND", "sound/common.fsb"),
}

local prefabs = { "globalmapicon",}

local function GetStatus(inst)
    return inst.sg.currentstate.name ~= "idle" and "OPEN" or nil
end
--每次传送完于最近的传送门触发该函数
local function OnDoneTeleporting(inst, obj)
    inst.AnimState:PlayAnimation("rataibu_portal_loop", true)   --修复传送出来后动画不播放的问题
    if inst.closetask ~= nil then
        inst.closetask:Cancel()
    end
    inst.closetask = inst:DoTaskInTime(1.5, function()
        --不忙了就消失
        if not inst.components.teleporter:IsBusy() and not inst.components.timer:TimerExists(ModLanguage and "距离消失还有:" or "Time Left Until Closing:") then
            inst.sg:GoToState("close")
        end
    end)

    if obj ~= nil and obj:HasTag("player") and math.random() <= 0.2 then
        obj:DoTaskInTime(1, function ()
            obj.components.talker:Say(GetString(obj, "ANNOUNCE_MUKURO_RATAIBU_PORTAL"))
        end)
    end
end

local function OnActivate(inst, doer)
    if doer:HasTag("player") then
        local other = inst.components.teleporter.targetTeleporter   --此组件属性由teleporter:Target设置
        if other ~= nil and other:IsValid() then
            DeleteCloseEntsWithTag({"WORM_DANGER"}, other, 15)  --移除半径15码内带有该标签的实体
        end

        if doer.components.talker ~= nil then   --暂时禁止开口
            doer.components.talker:ShutUp()
        end
        -- 恢复地图控制（某些原因导致的禁用，需要恢复）
        if doer.components.playercontroller ~= nil then
            doer.components.playercontroller:EnableMapControls(true)
        end
        --没有虫洞免疫标签则扣除理智
        --if doer.components.sanity ~= nil and not doer:HasTag("nowormholesanityloss") and not inst.disable_sanity_drain then
        --    doer.components.sanity:DoDelta(-TUNING.SANITY_MED)
        --end

    	if inst.SoundEmitter ~= nil then
        	--触发对应声音
        	inst.SoundEmitter:PlaySound("dontstarve/common/teleportworm/swallow")
		end
    end
end
local function OnActivateByOther(inst, source, doer) --作为接收端时
    if not inst.sg:HasStateTag("open") then
        inst.sg:GoToState("open")
    end
end

--停止监测附近区域
local function StopMapReveal(inst)
    if inst.components.maprevealer ~= nil then
        inst.components.maprevealer:Stop()
    end
    if inst.icon ~= nil then
        inst.icon:Remove()
        inst.icon = nil
    end
end

local function OnSave(inst, data)
    --判断是否关闭理智消耗（虫洞有该属性来消耗理智）
    --if inst.disable_sanity_drain then
    --    data.disable_sanity_drain = true
    --end
end

local function OnLoad(inst, data)
    --if data ~= nil and data.disable_sanity_drain then
    --    inst.disable_sanity_drain = true
    --end
end


local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()     --形态、大小、形状
    inst.entity:AddAnimState()     --动画
    inst.entity:AddSoundEmitter()  --可播放声音
    --inst.entity:AddDynamicShadow() --动态阴影
    inst.entity:AddMiniMapEntity() --有小地图图标
    inst.entity:AddNetwork()       --加入网络

    inst.entity:AddPhysics()       -- no collision, this is just for buffered actions
    inst.Physics:ClearCollisionMask()
    inst.Physics:SetSphere(1)

    inst.MiniMapEntity:SetIcon("map_rataibu_portal.tex")
    inst.MiniMapEntity:SetPriority(5)
    inst.MiniMapEntity:SetCanUseCache(false)
    inst.MiniMapEntity:SetDrawOverFogOfWar(true)

    --inst.DynamicShadow:SetSize(3, 2)   --设置阴影大小

    inst.AnimState:SetBank("mukuro_rataibu_portal")
    inst.AnimState:SetBuild("mukuro_rataibu_portal")
    inst.AnimState:PlayAnimation("rataibu_portal_open")
    inst.AnimState:PushAnimation("rataibu_portal_loop", true)
    inst.AnimState:SetScale(1.2,1.2,1.2)
    inst.AnimState:SetLayer(LAYER_WORLD)
    inst.AnimState:SetSortOrder(0)

    --trader, alltrader (from trader component) added to pristine state for optimization
    --inst:AddTag("trader")
    --inst:AddTag("alltrader")
    inst:AddTag("maprevealer")
    inst:AddTag("portal")
    inst:AddTag("rataibu_portal")
    inst:AddTag("antlion_sinkhole_blocker")     --不会被蚁狮地震破坏

    inst.entity:SetCanSleep(false)      --从不休眠，持续计时
    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:SetStateGraph("SGrataibuportal")

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = GetStatus
    inst.components.inspectable:RecordViews()


    inst:AddComponent("teleporter")
    inst.components.teleporter.onActivate = OnActivate
    inst.components.teleporter.onActivateByOther = OnActivateByOther
    inst.components.teleporter.offset = 0
    inst:ListenForEvent("doneteleporting", OnDoneTeleporting)


    inst:AddComponent("maprevealer")    --地图揭示组件
    
    inst:DoTaskInTime(0, function(inst) --创建全局地图图标代理，实现迷雾揭示的实时更新
        if inst.icon == nil then
            inst.icon = SpawnPrefab("globalmapicon")
            inst.icon.MiniMapEntity:SetIsFogRevealer(true)
            inst.icon:AddTag("fogrevealer")
            inst.icon:TrackEntity(inst)
        end
    end)

    inst:AddComponent("timer")

    --inst:AddComponent("inventory")

    inst:ListenForEvent("mukuro_remove_this", function (inst, data)
		local time = nil	--用来适配“双鱼宫星石”的传送机制
		if data ~= nil and data.time ~= nil then
			time = data.time
		end
        if inst.components.timer then
            if inst.components.timer:TimerExists(ModLanguage and "距离消失还有:" or "Time Left Until Closing:") then
                inst.components.timer:SetTimeLeft(ModLanguage and "距离消失还有:" or "Time Left Until Closing:", time ~= nil and time or TUNING.MOD_MUKURO.mukuro_michael.rataibu.portal_left)
            else
                inst.components.timer:StartTimer(ModLanguage and "距离消失还有:" or "Time Left Until Closing:", time ~= nil and time or TUNING.MOD_MUKURO.mukuro_michael.rataibu.portal_left)
            end
        end
    end)
    inst:ListenForEvent("timerdone", function (inst, data)
        if data and (data.name == "距离消失还有:" or data.name == "Time Left Until Closing:") then
            if not inst.components.teleporter:IsBusy() then
                inst.sg:GoToState("close")
            else
                inst.sg:GoToState("idle")
            end
        end
    end)



    inst.StopMapReveal = StopMapReveal  --放在sg那边调用
    inst.OnSave = OnSave
    inst.OnLoad = OnLoad


    return inst
end

return Prefab("mukuro_rataibu_portal", fn, assets, prefabs)
