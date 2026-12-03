local MakePlayerCharacter = require "prefabs/player_common" --固定语句

local asset = {
    Asset("SCRIPT", "scripts/prefabs/player_common.lua"), --固定语句
    Asset("ANIM", "anim/mukuro.zip"),                    --人物动画
    Asset("SOUND", "sound/wendy.fsb"),                    --使用温蒂的音效
}


local prefabs = {"mukuro_tiphereth" } --加载引用其他预设物
local start_inv = {"mukuro_michael" }    --加载初始物品


--这个函数将在服务器和客户端都会执行
local function common_postinit(inst)
    inst.MiniMapEntity:SetIcon("map_mukuro.tex")--小地图显示
    inst:AddTag("mukuro")						--增加人物标签
    inst:AddTag("reader")						--可读书
	inst:AddTag("doctuckos_mod_elf")			--模组的精灵分类标签，用于自己的模组人物联动识别
    --inst:AddTag("bookbuilder")	--可制作书
    inst:AddTag("nowormholesanityloss")	--跳虫洞不扣理智
end

--复活时事件
local function OnBecamehuman(inst, data)
    -- 设置人物的额外移速（1表示1倍于wilson或1倍于基础速度）
    inst.components.locomotor:SetExternalSpeedMultiplier(inst, "mukuro_speed", 1.0)
    --如果从灵结晶复活，则除饥饿值外完全恢复（包括缺少的生命上限）
    if data ~= nil and data.data == "bycrystal" then
		if inst.components.health:GetPenaltyPercent() > 0 then
			inst.components.health:DeltaPenalty(-inst.components.health:GetPenaltyPercent())
		end
        inst.components.health:SetPercent(1)
        --inst.components.hunger:SetPercent(1)
        inst.components.mukuro_reiryoku:DoDelta(TUNING.MUKUROCONFIG.max_spiritual_energy)
        inst:DoTaskInTime(3, function() inst.components.sanity:DoDelta(TUNING.MUKURO_SANITY) end)
    end

	inst:DoTaskInTime(2.8, function ()
		if inst._mukuro_seguva ~= nil and inst._mukuro_seguva:value() then
			inst:PushEvent("pause_mukuro_state",{seguva = true})
		end
	end)

end
--死亡时的事件
local function OnBecameghost(inst)
    -- 变成鬼魂的时候移除速度修正
    inst.components.locomotor:SetExternalSpeedMultiplier(inst, "mukuro_speed", 1.1)
    inst.components.talker:Say(STRINGS.CHARACTERS.MUKURO.ANNOUNCE_BECOMEGHOST)
    
    if inst.deathdropprefab ~= nil then --生成提前预设好的掉落物
        local skel = SpawnPrefab(inst.deathdropprefab)
        local x, y, z = inst.Transform:GetWorldPosition()
        skel.Transform:SetPosition(x, y, z)
    end
end


--每次人物重载或者生成时（控制台生成的不会触发？）
local function onload(inst, data)
    local savedata_this = inst.components.mukuro_savemoddata
    --首次进入游戏触发空间震（根据模组配置决定）
    --从组件中读取数据判断是不是首次（挂载在哪个外部变量上不重要，重要的是可控）
    if savedata_this and savedata_this.array_data.nofirst ~= true then
        --首次生成时触发空间震(延迟1秒，让人物位置能顺利读取)
        inst:DoTaskInTime(1, function()
            if TUNING.MUKUROCONFIG.space_shake == 1 then
                local x, y, z = inst.Transform:GetWorldPosition()
                local sinkhole = SpawnPrefab("antlion_sinkhole") --生成蚁狮地陷坑洞
                sinkhole.Transform:SetPosition(x, 0, z)
                sinkhole:PushEvent("spawnbymukuro")
            end
        end)
        savedata_this.array_data.nofirst = true
    end

    -- 复活时
    inst:ListenForEvent("ms_respawnedfromghost", OnBecamehuman)
    inst:ListenForEvent("respwanbycrystal", OnBecamehuman)
    -- 死亡时
    inst:ListenForEvent("ms_becameghost", OnBecameghost)
end

-- 这里的的函数只在主机执行  一般组件之类的都写在这里。(单人时主机也是服务端，多人时以下代码和同世界内的其他玩家无关)
local function master_postinit(inst)
    inst.soundsname = "wendy" --人物音效，使用温蒂的
    inst:AddTag("mukuro")    --增加人物标签
    --inst:AddTag("deergemresistance")			--免疫宝石鹿法阵效果
    inst:AddTag("reader")   --可读书
    --inst:AddTag("bookbuilder")  --可制作书
    inst:AddTag("nowormholesanityloss") --跳虫洞不扣理智

    -- 三维
    inst.components.health:SetMaxHealth(TUNING.MUKURO_HEALTH)                       --生命
    inst.components.hunger:SetMax(TUNING.MUKURO_HUNGER)                             --饥饿
    inst.components.sanity:SetMax(TUNING.MUKURO_SANITY)                             --理智
    --其他杂项
    inst.components.combat.damagemultiplier = 1.0                                   --伤害系数 (此条目设定好后难以改变)
    --inst.components.combat:SetRange(10, 10)                                        --设置基础攻击范围和命中范围
    inst.components.health.absorb = 0                                                --防御系数,absorb = 1时抵抗百分之百的伤害，即免疫，为负数则表示所受伤害增加。
    inst.components.hunger.hungerrate = TUNING.WILSON_HUNGER_RATE                    --饥饿速度，每天(1.0*75)
    inst.components.foodaffinity:AddPrefabAffinity("mukurofood_taroyokan", TUNING.AFFINITY_15_CALORIES_HUGE)        --最喜欢的食物是芋羊羹
    --inst.components.temperature.mintemp = -10                                         --设置最低温度为-10
    --inst.components.temperature.overheattemp = 60                                    --炎热抗性，默认是70
    inst.skeleton_prefab = nil                                                       --死亡不掉落骨架
    inst.deathdropprefab = "mukuro_tiphereth"                                         --死亡掉落灵结晶
    --inst.components.builder.science_bonus = 1                                        --自带科技一本
    --inst.components.builder.magic_bonus = 2                                          --自带魔法一本
    --inst.components.damagetypebonus:AddBonus('lunar_aligned', inst, 1.1, 'mukuro_shadowbonus')--对月亮阵营生物伤害增加10%
	--inst.components.damagetyperesist:AddResist('shadow_aligned', inst, 0.9, 'mukuro_lunarresist')--受到暗影阵营生物伤害减少10%
    --inst.components.damagetyperesist:AddResist('explosive', inst, 0, 'mukuro_explosiveresist')--受到爆炸物伤害减少100%

    inst:AddComponent("reader")     --阅读者组件（能阅读一般的书，老麦的暗影秘典依然不能读）


    --免疫查理
    if inst.components.grue then
        inst.components.grue:AddImmunity("mukuro")
    end

    --免疫猴子诅咒
    if inst.components.cursable then
        inst.components.cursable.IsCursable = function(...)
            return false
        end
        inst.components.cursable.ApplyCurse = function(...)
        end
    end

    inst.OnLoad = onload
    inst.OnNewSpawn = onload
end

require("skins_data/mukuro_skins") --皮肤配置

return MakePlayerCharacter("mukuro", prefabs, asset, common_postinit, master_postinit, start_inv)