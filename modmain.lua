GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end }) --GLOBAL相关照抄

local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING

GLOBAL.MUKURO_API = env      --皮肤API

PrefabFiles = {				--预制物（命名绝对不能大写）
    "mukuro",					--六喰
    "mukuro_michael",			--天使·封解主
    "mukuro_buff",				--buff
    "mukuro_michael_bundle",	--封印的包裹
    "mukuro_rataibu_portal",	--“开”技能的传送门
    "mukuro_eloah",				--神威灵装·六番
    "mukuro_crystals",			--六喰的灵结晶
    "mukuro_michael_fx",		--法杖攻击时的特效
    "mukuro_foods",				--六喰模组料理
	"mukuro_stardust",			--星尘结晶
	"mukuro_stardust_ore",		--星尘晶矿
	"mukuro_books",				--模组书籍
    "mukuro_zodiac",			--黄道十二宫系列
    "mukuro_cancerhouse",
    "mukuro_cancerhouse_indesign",
    "mukuro_gemini_statue",
	"mukuro_libra",
	"mukuro_scorpio_bow",
	"mukuro_toxinfx",
	"mukuro_aquarius",
	"mukuro_taurus_beefalo",
}

Assets = {		--需要参与合成的，或者要先加载的贴图和动画才放这里
    Asset("ANIM", "anim/mukuro.zip"),               --人物动画
    Asset("ANIM", "anim/ghost_mukuro_build.zip"),   --幽灵动画

    Asset("IMAGE", "images/names_gold_mukuro.tex"), --人物英文名字
    Asset("ATLAS", "images/names_gold_mukuro.xml"),

    Asset("IMAGE", "images/names_mukuro.tex"), --人物中文名字
    Asset("ATLAS", "images/names_mukuro.xml"),

    Asset("IMAGE", "images/saveslot_portraits/mukuro.tex"), --存档图片
    Asset("ATLAS", "images/saveslot_portraits/mukuro.xml"),

    Asset("IMAGE", "images/selectscreen_portraits/mukuro.tex"), --选人界面图片
    Asset("ATLAS", "images/selectscreen_portraits/mukuro.xml"),

    Asset("IMAGE", "images/selectscreen_portraits/mukuro_silho.tex"), -- 选人未解锁界面
    Asset("ATLAS", "images/selectscreen_portraits/mukuro_silho.xml"),

    Asset("IMAGE", "images/map_icons/map_mukuro.tex"), --地图图标
    Asset("ATLAS", "images/map_icons/map_mukuro.xml"),

    Asset("IMAGE", "images/avatars/avatar_mukuro.tex"), --人物在配方栏的头像
    Asset("ATLAS", "images/avatars/avatar_mukuro.xml"),

    Asset("IMAGE", "images/avatars/avatar_ghost_mukuro.tex"), --幽灵头像
    Asset("ATLAS", "images/avatars/avatar_ghost_mukuro.xml"),

    Asset("IMAGE", "images/avatars/self_inspect_mukuro.tex"), --自检头像
    Asset("ATLAS", "images/avatars/self_inspect_mukuro.xml"),

    Asset("IMAGE", "bigportraits/mukuro_none.tex"), --人物大图（椭圆）
    Asset("ATLAS", "bigportraits/mukuro_none.xml"),

    Asset("ANIM", "anim/mukuro_badge.zip"),                                --六喰的新增属性——灵力值
    Asset("ATLAS", "images/inventoryimages/decrease_mukuro_reiryoku.xml"), --灵力值的制作栏图标
    Asset("IMAGE", "images/inventoryimages/decrease_mukuro_reiryoku.tex"),

    Asset("ANIM", "anim/mukuro_extra.zip"),    --额外人物动画包

    Asset("ANIM", "anim/mukuro_michael.zip"), --封解主
    Asset("IMAGE", "images/inventoryimages/mukuro_michael.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_michael.xml"),

    Asset("ANIM", "anim/mukuro_rataibu_portal.zip"), --传送门
    Asset("IMAGE", "images/map_icons/map_rataibu_portal.tex"),
    Asset("ATLAS", "images/map_icons/map_rataibu_portal.xml"),

    Asset("IMAGE", "images/mukuro_slots/mukuro_slots.tex"), --容器贴图
    Asset("ATLAS", "images/mukuro_slots/mukuro_slots.xml"),
	Asset("IMAGE", "images/mukuro_slots/filter_slot.tex"), --配方分类过滤器贴图
    Asset("ATLAS", "images/mukuro_slots/filter_slot.xml"),

    Asset("ANIM", "anim/mukuro_foods.zip"),					--模组食物
    Asset("IMAGE", "images/inventoryimages/mukurofood_taroyokan.tex"), --料理：芋羊羹
    Asset("ATLAS", "images/inventoryimages/mukurofood_taroyokan.xml"),

	Asset("IMAGE", "images/inventoryimages/mukuro_blueprint_rare.tex"),	--模组蓝图通用贴图
    Asset("ATLAS", "images/inventoryimages/mukuro_blueprint_rare.xml"),

	Asset("IMAGE", "images/inventoryimages/mukuro_zodiac.tex"),			--黄道十二宫系列道具
    Asset("ATLAS", "images/inventoryimages/mukuro_zodiac.xml"),
    Asset("IMAGE", "images/inventoryimages/mukuro_geministatue.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_geministatue.xml"),

    Asset("ANIM", "anim/mukuro_stardust.zip"),              --星尘结晶
    Asset("IMAGE", "images/inventoryimages/mukuro_stardust.tex"),
    Asset("ATLAS", "images/inventoryimages/mukuro_stardust.xml"),
	
}

modimport("scripts/main/tuning_mukuro") --常量加载
modimport("scripts/main/string_mukuro") --常量加载
modimport("scripts/tiles/fire_aries")	--注册地皮

--修复人物大图显示,使用人物默认皮肤
GLOBAL.PREFAB_SKINS["mukuro"] = { "mukuro_none" }

--注册小地图图标
AddMinimapAtlas("images/map_icons/map_mukuro.xml")				--六喰自己
AddMinimapAtlas("images/map_icons/map_rataibu_portal.xml")		--传送门
AddMinimapAtlas("images/inventoryimages/mukuro_michael.xml")	--封解主
AddMinimapAtlas("images/map_icons/map_mukuro_cancerhouse.xml")	--巨蟹安全屋
AddMinimapAtlas("images/inventoryimages/mukuro_libra.xml")		--天秤转化台
AddMinimapAtlas("images/map_icons/map_mukuro_stardust_ore.xml")	--星尘晶矿


AddModCharacter("mukuro", "FEMALE")                             --注册角色，性别为女

AddReplicableComponent("mukuro_reiryoku")                       --注册组件副本
AddReplicableComponent("mukuro_upgrade")                        --注册组件副本


modimport("scripts/widgets/mukuro_containers")                  --注册和星宫六喰有关的容器

modimport("scripts/stategraphs/SGwilsonmukuro.lua")             --人物状态机更改
modimport("scripts/stategraphs/SGwilsonmukuro_client.lua")
modimport("scripts/stategraphs/SGwilsonghostmukuro.lua")
modimport("scripts/stategraphs/SGwilsonghostmukuro_client.lua")
modimport("scripts/stategraphs/SGrataibuportal.lua")            --传送门的状态机
modimport("scripts/stategraphs/SGairconditioner.lua")           --空调的状态机

modimport("scripts/main/hook_mukuro")          --加载hook相关内容
modimport("scripts/main/mukuro_hook_container")
modimport("scripts/main/mukuro_hook_house")
modimport("scripts/main/mukuro_hook_prefabs")

modimport("scripts/main/actions_mukuro") --加载动作和RPC相关内容
modimport("scripts/main/recipe_mukuro")  --加载配方相关内容


modimport("scripts/util/mukuro_skins.lua") --导入皮肤调用器



--新版本官方改了动作失败语音文本的回调逻辑，必须要手动给每个角色补充
if not rawget(_G, "_MUKURO_ACTIONFAIL_HOOKED") then
    rawset(_G, "_MUKURO_ACTIONFAIL_HOOKED", true)
	local _G_GetActionFailString = rawget(_G, "GetActionFailString")
	local function MergeActionFail(target_tbl, source_actionfail)
	    if type(target_tbl) ~= "table" or type(source_actionfail) ~= "table" then
	        return
	    end
	    if type(target_tbl.ACTIONFAIL) ~= "table" then
	        target_tbl.ACTIONFAIL = {}
	    end
	    for action_id, fail_def in pairs(source_actionfail) do
	        if target_tbl.ACTIONFAIL[action_id] == nil then
	            target_tbl.ACTIONFAIL[action_id] = fail_def
	        end
	    end
	end

	local function NewGetActionFailString(inst, action, reason)
	    local character = type(inst) == "string" and inst or (inst ~= nil and inst.prefab or nil)

	    if type(inst) ~= "string" and inst.components ~= nil and inst.components.talker ~= nil
	        and inst.components.talker.speechproxy ~= nil then
	        character = inst.components.talker.speechproxy
	    end

	    if character ~= nil then
	        local char_tbl = STRINGS.CHARACTERS[string.upper(character)]
	        local generic = STRINGS.CHARACTERS.GENERIC
	        if type(char_tbl) == "table" and type(generic) == "table" then
	            MergeActionFail(char_tbl, generic.ACTIONFAIL)
	        end
	    end

	    -- 原样交给官方实现
	    return _G_GetActionFailString(inst, action, reason)
	end

	rawset(_G, "GetActionFailString", NewGetActionFailString)
end