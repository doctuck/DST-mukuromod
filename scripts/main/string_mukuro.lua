
local ModLanguage = TUNING.MUKUROCONFIG.modlanguage

STRINGS.NAMES.mukuro = ModLanguage and "六喰" or "hoshimiya·mukuro"--人物在游戏里面的名字
STRINGS.NAMES.MUKURO = ModLanguage and "六喰" or "Hoshimiya_Mukuro"--人物实体的名称
STRINGS.CHARACTER_NAMES.mukuro = ModLanguage and "六喰" or "Hoshimiya_Mukuro" -- 人物选人界面的名字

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
STRINGS.CHARACTER_QUOTES.mukuro = ModLanguage and "唔？妾身这是到了何地..." or "Huh? Where am I..."
-- 生存几率显示
STRINGS.CHARACTER_SURVIVABILITY.mukuro = ModLanguage and "别打扰她" or "Easy"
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
    GHOST = "Oh, my god!",
}
STRINGS.CHARACTERS.MUKURO = ModLanguage and require("language/speech_mukuro_zh") or require("language/speech_mukuro_en")    --导入人物台词

STRINGS.UI.CRAFTING_FILTERS.MUKURO_ZODIAC = ModLanguage and "星宫" or "Zodiac items"

STRINGS.NAMES.MUKURO_MICHAEL = ModLanguage and "封解主" or "Michael" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_MICHAEL = ModLanguage and "这是一柄名为“封解主”的优秀武器" or "This is an excellent weapon named \"Michael\"." --检查时的通用台词
STRINGS.RECIPE_DESC.MUKURO_MICHAEL = ModLanguage and "六喰的天使——封解主" or "Mukuro's GuardianAngel——Michael"--配方上的描述，最多两行，共32个中文字符不含"\n"符号
STRINGS.MUKURO_MICHAHEL_UPGRADE = ModLanguage and "力量回来了一些" or "Strength has recovered a bit."   --封解主技能轮盘逐渐解封时的语音
STRINGS.MUKURO_MICHAEL_SKILL = ModLanguage and {
    RATAIBU = "封解主-开",
    SEGUVA = "封解主-闭",
    SHIFURURU = "封解主-放",
    HERESU = "封解主-解",
	UNSHIFURURU = "退出\"放\"",
} or {
    RATAIBU = "Skill-OPEN",
    SEGUVA = "Skill-CLOSE",
    SHIFURURU = "Skill-RELEASE",
    HERESU = "Skill-DECONSTRUCT",
	UNSHIFURURU = "EXIT SKILL-RELEASE",
}
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.MICHAEL_UPGRADE = ModLanguage and {   --封解主升级失败
    GENERIC = "我做不到",
    NOCOMPONENTS = "不可被升级"
} or {
    GENERIC = "I can't do it.",
    NOCOMPONENTS = "This item can't be upgraded."
}

STRINGS.MUKURO_STATE = ModLanguage and {
    PAUSE = "身体状态已暂停",    --闭技能暂停身体状态
    GENERIC = "身体状态已恢复变动", --闭技能解除暂停
    GETSHIFURURU = "完全解放！",  --获得放技能buff
    REMOVESHIFURURU = "收拢自身力量。(“封解主-放”的增幅消失了)", --移除放技能buff
} or {
    PAUSE = "Paused State.",    --闭技能暂停身体状态
    GENERIC = "No Longer Paused State", --闭技能解除暂停
    GETSHIFURURU = "Go all outs!",  --获得放技能buff
    REMOVESHIFURURU = "\"Skill-RELEASE\" buff is gone.", --移除放技能buff
}
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_SHIFURURU_BUFF = ModLanguage and "我感到热血沸腾" or "I felt my blood boiling."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_SHIFURURU_BUFF_LEFT = ModLanguage and "已移除来自六喰的buff" or "The buff from \"mukuro\" has disappeared."

STRINGS.NAMES.MUKURO_MICHAEL_BUNDLE = ModLanguage and "封印的包裹" or "Sealed item" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_MICHAEL_BUNDLE = ModLanguage and "封解主封印的物品存放在里面" or "The items sealed by the \"MICHAEL\" are stored inside." --检查时的通用台词
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CHAI_BUNDLE = {    --动作CHAI_BUNDLE失败通用语音
    GENERIC = ModLanguage and "我做不到" or "I can't do it.",
    NOITEM = ModLanguage and "里面是空的" or "That's empty.",
}


STRINGS.NAMES.MUKURO_ELOAH = ModLanguage and "神威灵装·六番" or "Spirit_Gear·eloah" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ELOAH = ModLanguage and "神威灵装·六番" or "Sixth Spirit Gear" --检查时的通用台词
STRINGS.RECIPE_DESC.MUKURO_ELOAH = ModLanguage and "星宫六喰的精灵灵装" or "Hoshimiya_Mukuro's Spirit Gear."  --配方上的描述，最多两行，共32个中文字符不含"\n"符号
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CHANGE_ELOAH_MODE = {    --动作CHANGE_ELOAH_MODE失败通用语音
    GENERIC = ModLanguage and "我做不到" or "I can't do it.",
    FULLCONDITION = ModLanguage and "完好无损" or "No need to fix it now.",
}

STRINGS.NAMES.MUKURO_RATAIBU_PORTAL = ModLanguage and "临时传送门" or "portal by Hoshimiya_Mukuro."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_RATAIBU_PORTAL = ModLanguage and "临时传送门" or "portal by Hoshimiya_Mukuro."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_MUKURO_RATAIBU_PORTAL = ModLanguage and "不错的一次体验" or "A pretty good experience"  --用于在玩家使用了六喰开启的传送门之后说的话。

STRINGS.NAMES.MUKURO_TIPHERETH = ModLanguage and "灵结晶(美丽)" or "elf's crystal" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_TIPHERETH = ModLanguage and "充满未知能量的结晶体,美丽而明亮" or "The crystal full of unknown energy, beautiful and bright." --检查时的通用台词
STRINGS.NAMES.MUKURO_KAITUL= ModLanguage and "反灵结晶(丑恶)" or "elf's anti-crystal" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_KAITUL = ModLanguage and "充满未知能量的结晶体,令人心生明畏" or "The crystal full of unknown energy, but is repulsive." --检查时的通用台词

STRINGS.NAMES.MUKUROFOOD_TAROYOKAN = ModLanguage and "芋羊羹" or "YuYangGeng" --游戏里或配方上的名字
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKUROFOOD_TAROYOKAN = ModLanguage and  "凝胶状甜点，口感软糯细腻" or "Gel-like dessert with a soft and smooth texture."--食物描述


STRINGS.NAMES.MUKURO_STARDUST = ModLanguage and "星尘结晶" or "stardust crystal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_STARDUST = ModLanguage and "纯粹的矿石，来自太空" or "This is some kind of pure ore from Universe."

STRINGS.NAMES.MUKURO_STARDUST_ORE = ModLanguage and "星尘晶矿" or "stardust crystal mine"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_STARDUST_ORE = ModLanguage and "一些星空的石头" or "Some starry sky stones."

STRINGS.NAMES.MUKURO_ZODIAC_ARIES = ModLanguage and "白羊宫星石" or "Zodiac_AriesGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_ARIES = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_ARIES = ModLanguage and "再努力一点，也许能更强" or "Try a little harder, maybe you can be stronger."
STRINGS.NAMES.TURF_FIRE_ARIES = ModLanguage and "火象羊地板" or "Fire Aries Flooring."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TURF_FIRE_ARIES = ModLanguage and "一些地皮。" or "Some turf."
STRINGS.RECIPE_DESC.TURF_FIRE_ARIES = ModLanguage and "防火保暖的地板" or "fireproof and warm floor."

STRINGS.NAMES.MUKURO_ZODIAC_TAURUS = ModLanguage and "金牛宫星石" or "Zodiac_TaurusGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_TAURUS = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_TAURUS = ModLanguage and "获得了勤劳的牛……玩偶?" or "Got a hardworking beefalo… doll?"
STRINGS.NAMES.MUKURO_TAURUS_BEEFALO = ModLanguage and "拓尔斯" or "turs"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_TAURUS_BEEFALO = ModLanguage and "拓尔斯" or "turs"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.SUMMON_TAURUS_BEEFALO = {
	GENERIC = ModLanguage and "我做不到" or "I can't do it.",
	ISHUNGRY = ModLanguage and "我没力气做这事。" or "I'm so hungry that I can't get this done.",
	CAVELESS = ModLanguage and "无法在洞穴使用" or "You can't use this action in the cave.",
	NOFARM = ModLanguage and "附近没有找到庄稼，不用召唤" or "No crops found nearby, no need to summon."
}

STRINGS.NAMES.MUKURO_ZODIAC_GEMINI = ModLanguage and "双子宫星石" or "Zodiac_GeminiGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_GEMINI = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_GEMINI = ModLanguage and "给复活点上供" or "Make an offering to the resurrected statue."
STRINGS.NAMES.MUKURO_GEMINISTATUE_SKETCH = ModLanguage and "双子乌鸦雕塑草图" or "Gemini Crow Sculpture Sketch"
STRINGS.NAMES.MUKURO_GEMINISTATUE = ModLanguage and "双子乌鸦雕塑" or "Gemini Crow Sculpture"
STRINGS.RECIPE_DESC.MUKURO_GEMINISTATUE = ModLanguage and "泉水复活点" or "can let you respawn here."

STRINGS.NAMES.MUKURO_ZODIAC_CANCER = ModLanguage and "巨蟹宫星石" or "Zodiac_CancerGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_CANCER = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_CANCER = ModLanguage and "建造一间小屋" or "Build a small cabin."
STRINGS.NAMES.MUKURO_CANCERHOUSE = ModLanguage and "巨蟹安全屋" or "Zodiac_Cancer House"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_CANCERHOUSE = ModLanguage and "星宫碎片的神奇力量，内含一方天地" or "The magical power of the Star Palace fragment contains a whole little world."
STRINGS.NAMES.MUKURO_CANCERHOUSE_EXITDOOR = ModLanguage and "房间" or "The House"
STRINGS.NAMES.MUKURO_CANCERHOUSE_WALLPHOTO = ModLanguage and "星石展示架" or "Star-Stone Display Stand"
STRINGS.NAMES.MUKURO_CANCERHOUSE_AIRCONDITIONER = ModLanguage and "空调" or "air conditioner"
STRINGS.NAMES.MUKURO_CANCERHOUSE_SOFA = ModLanguage and "沙发" or "sofa"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.MUKURO_SIT_SOFA = {    --动作MUKURO_SIT_SOFA失败通用语音
    GENERIC = ModLanguage and "我做不到" or "I can't do it.",
    OCCUPIED = ModLanguage and "有人抢先了…" or "Someone got there first...",		--被占用
	HASSLEEP = ModLanguage and "嘘……还是不打扰睡着的人比较好" or "Shh… it's better not to disturb someone who's asleep",	--有人睡在上面时
}
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.MUKURO_SLEEP_SOFA = {
	GENERIC = ModLanguage and "我做不到" or "I can't do it.",
	OCCUPIED = ModLanguage and "现在不能睡觉." or "I can't sleep right now.",		--被占用
	HASSLEEP = ModLanguage and "嘘……还是不打扰睡着的人比较好" or "Shh… it's better not to disturb someone who's asleep",	--有人睡在上面时
}


STRINGS.NAMES.MUKURO_ZODIAC_LEO = ModLanguage and "狮子宫星石" or "Zodiac_LeoGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_LEO = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_LEO = ModLanguage and "无需恐惧狮子的威严\n\"狐假虎威\"罢了" or "No need to fear the lion's majesty."

STRINGS.NAMES.MUKURO_ZODIAC_VIRGO = ModLanguage and "室女宫星石" or "Zodiac_VirgoGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_TAURUS = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_VIRGO = ModLanguage and "一起工作吧" or "Let's work together."

STRINGS.NAMES.MUKURO_ZODIAC_LIBRA = ModLanguage and "天秤宫星石" or "Zodiac_LibraGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_LIBRA = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_LIBRA = ModLanguage and "也许有位奇怪的商人很需要这个" or "Maybe there's a strange merchant who really needs this."
STRINGS.NAMES.MUKURO_LIBRA = ModLanguage and "天秤转化台" or "Libra Conversion Base Station"
STRINGS.RECIPE_DESC.MUKURO_LIBRA = ModLanguage and "也许能置换出你想要的东西？" or "Perhaps it can be exchanged for something you desire?"
STRINGS.NAMES.MUKURO_LIBRA_BLUEPRINT = ModLanguage and "天秤转化台蓝图" or "Libra Conversion Base Station BluePrint"
STRINGS.RECIPE_DESC.MUKURO_LIBRA_BLUEPRINT = ModLanguage and "记载了一台转化机的制作方法" or "It records a method for making a converter."
STRINGS.MUKURO_LIBRA_TIMELEFT = ModLanguage and "剩余转化时间：" or "Conversion Time:"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_LIBRA = {
	GENERIC = ModLanguage and "投入一些东西，然后得到一些东西" or "Put in something, then get something out.",
	EMPTY = ModLanguage and "投入一些东西，然后得到一些东西" or "Put in something, then get something out.",
	QUICKLY = ModLanguage and "快要好了，我会得到什么？" or "Almost done, what am I going to get?",
	LONGTIME = ModLanguage and "心急吃不了热豆腐" or "Haste makes waste.",
	CONVERING = ModLanguage and "它开始运作了。" or "It's starting to work.",
	DONE = ModLanguage and "已经好了，让我看看是什么……" or "Its operation is over, let me see what I got…"
}
STRINGS.MUKURO_LIBRA_FAIL = {
	NOITEM_1 = ModLanguage and "需要放入材料在第一个物品栏" or "need some materials in slot 1.",
	NOITEM_2 = ModLanguage and "需要星尘结晶在第二个物品栏" or "need some stardust_crystal in slot 2.",
	HASITEM_3 = ModLanguage and "有东西未取出" or "There's still some product that hasn't been taken out.",
	CANT_ANY_LIST = ModLanguage and "这件物品无法被转化" or "This item can't be transformed.",
}

STRINGS.NAMES.MUKURO_ZODIAC_SCORPIO = ModLanguage and "天蝎宫星石" or "Zodiac_ScorpioGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_SCORPIO = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_SCORPIO = ModLanguage and "用于修补\"天蝎长弓\"" or "Used to repair the 'Scorpio Bow'"
STRINGS.NAMES.MUKURO_SCORPIO_BOW = ModLanguage and "天蝎长弓" or "Scorpio Bow"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_SCORPIO_BOW = ModLanguage and "你不会知道我下一箭有多少伤害" or "How do you know if you don't try?"
STRINGS.RECIPE_DESC.MUKURO_SCORPIO_BOW = ModLanguage and "造成大量伤害" or "Can cause a lot of damage."
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.REPAIR_SCORPIO_BOW = {	--修弓失败的动作语音
	NULLREPAIR = ModLanguage and "它现在不需要修" or "No need to fix it for now",
	GENERIC = ModLanguage and "我做不到" or "I can't do it.",
}

STRINGS.NAMES.MUKURO_ZODIAC_SAGITTARIUS = ModLanguage and "人马宫星石" or "Zodiac_SagittariusGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_SAGITTARIUS = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_SAGITTARIUS = ModLanguage and "用于修补《贤者指引》" or "Used to patch \"The Sage's Guide\""
STRINGS.NAMES.MUKURO_BOOK_SAGITTARIUS = ModLanguage and "贤者指引" or "The Sage's Guide"
STRINGS.RECIPE_DESC.MUKURO_BOOK_SAGITTARIUS = ModLanguage and "一部充满大智慧的巨著" or "A tome filled with great wisdom"

STRINGS.NAMES.MUKURO_ZODIAC_CAPRICORN = ModLanguage and "摩羯宫星石" or "Zodiac_CapricornGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_CAPRICORN = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_CAPRICORN = ModLanguage and "入水，更好地适应这片大地" or "Dive in water and better adapt to this land"

STRINGS.NAMES.MUKURO_ZODIAC_AQUARIUS = ModLanguage and "宝瓶宫星石" or "Zodiac_AquariusGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_AQUARIUS = ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_AQUARIUS = ModLanguage and "宝库的密钥" or "The treasure vault's key"
STRINGS.NAMES.MUKURO_AQUARIUS = ModLanguage and "宝瓶" or "Aquarius"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_AQUARIUS = ModLanguage and "一个瓶子，内藏乾坤" or "A bottle that holds a whole world inside."
STRINGS.RECIPE_DESC.MUKURO_AQUARIUS = ModLanguage and "一个瓶子，内藏乾坤\n(每个世界只能有一个)" or "A bottle that holds a whole world inside.\n(Only one per world)"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.OPEN_AQUARIUS = {	--宝瓶空间开启失败
	GENERIC = ModLanguage and "我做不到." or "I can't do it.",
	NOSPACE = ModLanguage and "当前世界没有建造的宝瓶" or "There’s currently no built-up Aquarius in the world.",
}

STRINGS.NAMES.MUKURO_ZODIAC_PISCES = ModLanguage and "双鱼宫星石" or "Zodiac_PiscesGem"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUKURO_ZODIAC_PISCES =  ModLanguage and "从星空中掉落的某种碎片，似乎与星宫有关。" or "Some kind of fragment that fell from the starry sky,\nseems to be related to the Star Palace."
STRINGS.RECIPE_DESC.MUKURO_ZODIAC_PISCES = ModLanguage and "记录，回归。" or "Record the coordinates, then go home."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_MUKURO_PISCES_PORTAL = ModLanguage and "很好，至少还能回去" or "Great, at least We can go back."
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.TELEPORT_PISCES = {	--坐标记录失败的
	GENERIC = ModLanguage and "我做不到" or "I can't do it.",
	NOPOS = ModLanguage and "此处坐标无法被记录" or "The coordinates here can't be recorded."
}
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.SPAWN_PISCES_PORTAL = {	--传送门生成失败的动作语音
	GENERIC = ModLanguage and "我做不到" or "I can't do it.",
	NOUSES = ModLanguage and "它耗尽了" or "It's all used up.",
	NO_LOCATION = ModLanguage and "无记录坐标" or "No recorded coordinates.",
	ABNORMAL = ModLanguage and "世界…拒绝了我…" or "World Sharding Exception."
}