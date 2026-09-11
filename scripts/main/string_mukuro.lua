
local ModLanguage = TUNING.MUKUROCONFIG.modlanguage

STRINGS.NAMES.mukuro = "六喰" --人物在游戏里面的名字
STRINGS.NAMES.MUKURO = "六喰" --人物实体的名称
STRINGS.CHARACTER_NAMES.mukuro = "六喰" -- 人物选人界面的名字

-- 人物列表选择界面，右侧，人物下面的稍大号字体的说明，一般是职业
STRINGS.CHARACTER_TITLES.mukuro = ModLanguage and "精灵" or "Elf"
-- 人物列表选择界面，右侧，人物下面的稍大号字体下面的小号字说明，一般是人物特性
STRINGS.CHARACTER_DESCRIPTIONS.mukuro = ModLanguage and [[
    *邻界的精灵，曾封锁自己的内心
    *能操控空间
    *害怕头发受损
]] or [[
    *Elves of the Nearby World.
    *Can control space.
    *Cherish hair.
]]
-- 点击人物，进到人物详情页，人物下面的台词
STRINGS.CHARACTER_QUOTES.mukuro = "六儿，来到地面了..."
--生存几率显示
STRINGS.CHARACTER_SURVIVABILITY.mukuro = "别打扰她"
-- 世界内检查界面显示的名字（审视自我）
STRINGS.SKIN_NAMES.mukuro_none = ModLanguage and "星宫·六喰" or "Hoshimiya_Mukuro"
-- 人物语言反馈，这里填写的都是其他玩家描述六喰的语音（如果其他玩家没有写“对玩家通用”的语音，则会调用此处）
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO = ModLanguage and {
    GENERIC = "来自其他世界的朋友，%s", --游戏中被点击时
    ATTACKER = "呵，未被封印的精灵", --若六喰攻击其他玩家，被检查时其他人会说这句
    MURDERER = "精灵，你做了什么？", --若六喰击杀了其他玩家，被检查时其他人会说这句
    REVIVER = "是你那个天使的能力之一？", --若六喰复活了其他玩家，被检查时其他人会说这句
    FIRESTARTER = "从哪来的火？", --若六喰火烧其他玩家，被检查时其他人会说这句
    GHOST = "哦，天哪" --游戏中变成幽灵状态时，其他玩家检查时会说这句
} or {
    GENERIC = "A friend from another world, %s",
    ATTACKER = "Hah, an unsealed Elf",
    MURDERER = "Elf, what have you done?",
    REVIVER = "Is that one of your angel's abilities?",
    FIRESTARTER = "Where did that fire come from?",
    GHOST = "Oh, my gosh",
}
STRINGS.CHARACTERS.MUKURO = ModLanguage and require("language/speech_mukuro_zh") or require("language/speech_mukuro_en")    --导入人物台词

STRINGS.NAMES.MUKURO_MICHAEL = ModLanguage and "封解主" or "Michael" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_MICHAEL = ModLanguage and "呼姆…封解主~" or "Michael~!" --检查时的通用台词
STRINGS.RECIPE_DESC.MUKURO_MICHAEL = ModLanguage and "六喰的天使——封解主" or "Mukuro's GuardianAngel——Michael"--配方上的描述，最多两行，共32个中文字符不含"\n"符号
STRINGS.MUKURO_MICHAEL_SKILL = ModLanguage and {
    RATAIBU = "封解主-开",
    SEGUVA = "封解主-闭",
    SHIFURURU = "封解主-放",
    HERESU = "封解主-解",
} or {
    RATAIBU = "Skill-OPEN",
    SEGUVA = "Skill-CLOSE",
    SHIFURURU = "Skill-RLEASE",
    HERESU = "Skill-DECONSTRUCT",
}
STRINGS.MUKURO_STATE = {
    PAUSE = ModLanguage and "身体状态已暂停" or "Paused State.",
    GENERIC = ModLanguage and "身体状态已恢复变动" or "No Longer Paused State",
}

STRINGS.NAMES.MUKURO_MICHAEL_BUNDLE = ModLanguage and "封印的包裹" or "Sealed item" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_MICHAEL_BUNDLE = ModLanguage and "封解主封印的物品存放在里面" or "The items sealed by the \"MICHAEL\" are stored inside." --检查时的通用台词
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CHAI_BUNDLE = {    --动作CHAI_BUNDLE失败通用语音
    GENERIC = ModLanguage and "我做不到" or "I can't do it.",
    NOITEM = ModLanguage and "里面是空的" or "That's empty.",
}


STRINGS.NAMES.MUKURO_ELOAH = ModLanguage and "神威灵装·六番" or "Spirit_Gear·eloah"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ELOAH = ModLanguage and "神威灵装·六番" or "Spirit_Gear·eloah"
STRINGS.RECIPE_DESC.MUKURO_ELOAH = ModLanguage and "六喰的经典灵装。" or "Elf's Spirit Gear"