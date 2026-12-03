--|***************************************|
--|****这个文件包含本mod中的合成台制作配方***|
--|***************************************|



--[[
AddRecipe2(name, ingredients, tech, config, filters)

name -- string 配方名 默认为代码名
ingredients = { -- table 配方需求材料
    Ingredient("log", 1),
    Ingredient(prefabname, amount, atlas, description, image), -- 非原版物品需要手动指明贴图路径
    Ingredient(CHARACTER_INGREDIENT.HEALTH, 20) -- 三维消耗建议为5的倍数（原因和UI同步有关）
}
tech -- 需求科技 必须是TECH表内的值
config = { -- table
    atlas = (atlas and resolvefilepath(atlas)),                         -- 制作栏图标:使用原版图标时可空.
    imagefn = type(image) == "function" and image or nil,               -- 用于变化的图标.
    image = self.imagefn == nil and image or (self.product .. ".tex"),  -- 制作栏图标:使用原版图标时可空.
    builder_tag = builder_tag or nil,                                   -- 配方制作需要角色拥有该标签:可空.        例:"wendy"是仅温蒂显示该配方并可制作.
    station_tag = station_tag or nil,                                   -- 只有具有相应标签的制造站才能显示和制作这个物品.
    product = product or name,                                          -- 实际获得的成品:默认为配方名,当配方名与代码名不同时需求.
    no_deconstruction = no_deconstruction or false,                     -- 为true时该配方无法被魔杖拆解.
    canbuild = canbuild or nil,                                         -- function(inst, builder)end用于判断是否被允许制作这个配方,如果返回false,则返回一个建造动作失败的消息.
    actionstr = actionstr or nil,                                       -- 配方下面执行的提示,默认道具为建造,建筑为放置.
	limitedamount = true,												-- 这是有限库存交易，用于流浪商人限定

    -- 这俩参数只能填"name",需要自定义,不影响原内容
    -- STRINGS.NAMES[string.upper(name)] = "新配方名字"
    -- STRINGS.RECIPE_DESC[string.upper(name)] = "新配方描述"
    nameoverride = nameoverride or nil,                                 -- 制作栏名字,可空,默认为product.
    description = "description" or nil,                                 -- 制作栏描述,可空.默认为product.

    --这部分参数一般来讲用不上,顺手整理一下.
    sg_state= sg_state or buildingstate or nil,                         -- 执行配方时角色的状态或动作,比如说割活木,nil时为dolongaction.
    require_special_event = require_special_event or nil,               -- 需要特殊事件触发,应该是活动限定.
    dropitem = dropitem or false,                                       -- 为true时将成品丢地上.
    allowautopick = allowautopick or false,                             -- 允许拾取产物,不清楚为什么会有这个参数存在,在韦伯制造蜘蛛巢和植物人变异植物配方使用.
    hint_msg = hint_msg or nil,                                         -- 提示该配方在什么地方做或者有什么前提的文本:一般用于科雷年需求,对部分配方单独进行提示
    manufactured = manufactured or nil,                                 -- 该物品需要通过制造站加工而不是通过建造组件,用于万圣节疯狂实验室的各种实验和冬季盛宴的烤箱.

    --非建筑类配方使用.
    nounlock = nounlock or false,                                       -- 为true时第一次成功使用该配方后不永久解锁该配方,常用于移动科技站.
    numtogive = 1,                                                      -- 获得成品数量:可空,默认1.

    --建筑类配方使用.
    placer = prefab.."_placer",                                         -- 放置虚影.
    min_spacing = min_spacing or 3.2,                                   -- 建筑最小建造间距.
    build_distance= build_distance or 1                                 -- 建造时离建造目的地的最大距离.
    build_mode = build_mode or BUILDMODE.LAND,                          -- 建筑放置区域需求:可空,默认为地面.
    testfn = testfn end or nil,                                         -- function(pt, rot)建筑额外的摆放限制.和canbuild差不多,但不会返回消息.
}
filters -- table 制作栏过滤器 默认放入模组栏MODS,具体见官方recipes_filter.lua
--]]--


--封解主的合成配方
--CHARACTER_INGREDIENT.MUKURO_REIRYOKU = "decrease_mukuro_reiryoku"
AddRecipe2("mukuro_michael",      --配方ID
    --材料：灵力50、金块*20、沙之石*8、月岩*12
    {
        Ingredient("decrease_mukuro_reiryoku", 50, "images/inventoryimages/decrease_mukuro_reiryoku.xml"),
        Ingredient("goldnugget", 20),
        Ingredient("townportaltalisman",8),
        Ingredient("moonrocknugget",12)
    },
    TECH.NONE,              --无需科技等级
    {
        atlas = "images/inventoryimages/mukuro_michael.xml",
        image = "mukuro_michael.tex",
        builder_tag = "mukuro", --限制建造者为六喰
        product = "mukuro_michael",    --产物：封解主
        no_deconstruction = true    --不可拆解
    },
    { "CHARACTER" }              --配方属于角色页面

)
--神威灵装·六番的合成配方
AddRecipe2("mukuro_eloah",      --配方ID
    --材料：灵力*10、月亮碎片*20、月树花*3、蜘蛛丝*40
    {
        Ingredient("decrease_mukuro_reiryoku", 10, "images/inventoryimages/decrease_mukuro_reiryoku.xml"),
        Ingredient("moonglass", 20),
        Ingredient("moon_tree_blossom", 3),
        Ingredient("silk", 40)
    },
    TECH.MAGIC_TWO,     --魔法一本
    {
        atlas = "images/inventoryimages/mukuro_eloah.xml",
        image = "mukuro_eloah.tex",
        builder_tag = "mukuro",          --限制建造者为六喰
        product = "mukuro_eloah",        --产物：神威灵装·六番
        numtogive = 1,                   --产出数量：1
        no_deconstruction = false        --可拆解
    },
    { "CHARACTER", "CLOTHING", "MAGIC" }              --配方属于角色页面，服装界面，魔法界面
)


--============================================================
--黄岛十二宫系列物品合成

--添加专用过滤页面
AddRecipeFilter({
	name = "MUKURO_ZODIAC",	--筛选器ID
	atlas = "images/mukuro_slots/filter_slot.xml",
    image = "filter_slot.tex"
},26)	--排序

--白羊宫星石
AddRecipe2("mukuro_zodiac_aries",
	{	--10星尘结晶、12月亮碎片
		Ingredient("mukuro_stardust", 10, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("moonglass", 12)
	},
	TECH.LOST,	--击杀麋鹿鹅获得蓝图
	{
		image = "zodiac_aries.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_aries",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)
--火象羊地皮
AddRecipe2("turf_fire_aries",
    {
        Ingredient("mukuro_zodiac_aries", 1, "images/inventoryimages/mukuro_zodiac.xml", nil, "zodiac_aries.tex"),
        Ingredient("firenettles", 2),
    },
    TECH.LOST,	--击杀钢羊获得蓝图
    {
        product  = "turf_fire_aries",
        numtogive = 4,
        image    = "turf_fire_aries.tex",
        atlas    = "images/inventoryimages/turf_fire_aries.xml",
    },
    { "MUKURO_ZODIAC" }  -- 星宫系列专用过滤器
)

--金牛宫星石
AddRecipe2("mukuro_zodiac_taurus",
	{	--10星尘结晶、4花朵金枪鱼、1牛角
		Ingredient("mukuro_stardust", 10, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("oceanfish_small_7_inv", 4),
		Ingredient("horn", 1)
	},
	TECH.NONE,
	{
		image = "zodiac_taurus.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_taurus",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--双子宫星石
AddRecipe2("mukuro_zodiac_gemini",
	{	--4星尘结晶、2叶肉
		Ingredient("mukuro_stardust", 4, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("plantmeat", 2)
	},
	TECH.NONE,
	{
		image = "zodiac_gemini.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_gemini",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--双子乌鸦雕塑的配方
AddRecipe2("mukuro_geministatue_builder",
    {
        Ingredient(TECH_INGREDIENT.SCULPTING, 2),   --2级雕刻石块（大理石、石砖什么的都算）
        Ingredient("mukuro_stardust", 3, "images/inventoryimages/mukuro_stardust.xml")       --三个星尘结晶
    },
    TECH.LOST,	--全玩家合计每杀够100只青蛙给予一张雕塑草图
    {
        nounlock = true,		--表示不能在其他地方制作，必须在制造站旁才行
        actionstr = "SCULPTING",
        image = "mukuro_geministatue.tex",
        atlas = "images/inventoryimages/mukuro_geministatue.xml",
        product = "mukuro_geministatue",
		description = "mukuro_geministatue"
    }	--雕塑会自动分类在陶轮的制作栏
)

--巨蟹宫星石
AddRecipe2("mukuro_zodiac_cancer",
	{	--16星尘结晶、18月岩
		Ingredient("mukuro_stardust", 16, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("moonrocknugget", 18)
	},
	TECH.LOST,	--全服合计击杀20只火药猴给蓝图
	{
		image = "zodiac_cancer.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_cancer",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--狮子宫星石
AddRecipe2("mukuro_zodiac_leo",
	{	--14星尘结晶、4猫尾
		Ingredient("mukuro_stardust", 14, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("coontail", 4)
	},
	TECH.LOST,	--击杀座狼或附身座狼给蓝图
	{
		image = "zodiac_leo.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_leo",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--室女宫星石
AddRecipe2("mukuro_zodiac_virgo",
	{	--10星尘结晶、1黄金斧头、1黄金鹤嘴锄、1黄金铲子
		Ingredient("mukuro_stardust", 10, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("goldenaxe", 1),
		Ingredient("goldenpickaxe", 1),
		Ingredient("goldenshovel", 1),
	},
	TECH.LOST,	--杀洞穴蠕虫給蓝图
	{
		image = "zodiac_virgo.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_virgo",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--天秤宫星石
AddRecipe2("mukuro_zodiac_libra",
	{	--12星尘结晶、2骨头碎片、4啜食者皮
		Ingredient("mukuro_stardust", 12, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("boneshard", 2),
		Ingredient("slurper_pelt", 4)
	},
	TECH.NONE,
	{
		image = "zodiac_libra.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_libra",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--天秤星石换取天秤转化台蓝图
AddRecipe2("mukuro_wanderingtradershop_librabluprint",
	{	--二个天秤星石得到蓝图
		Ingredient("mukuro_zodiac_libra", 2, "images/inventoryimages/mukuro_zodiac.xml", nil, "zodiac_libra.tex")
	},
	TECH.LOST,		--与流浪商人交易获得蓝图
	{
		product = "mukuro_libra_blueprint",
		image = "mukuro_blueprint_rare.tex",
		atlas = "images/inventoryimages/mukuro_blueprint_rare.xml",
		limitedamount = true,
        nounlock = true,
        actionstr = "WANDERINGTRADERSHOP",
        sg_state = "give",
		description = "mukuro_libra_blueprint",
	}
)

--天秤转换台
AddRecipe2("mukuro_libra",
	{	--材料为：星尘结晶*16、弹簧秤*1
		Ingredient("mukuro_stardust", 16, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("pocket_scale", 1)
	},
	TECH.LOST,
	{
		placer="mukuro_libra_placer",
		min_spacing = 2,
		image = "mukuro_libra.tex",
		atlas = "images/inventoryimages/mukuro_libra.xml",
		no_deconstruction = false
	},
	{ "MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--天蝎宫星石
AddRecipe2("mukuro_zodiac_scorpio",
	{	--10星尘结晶、6蜂刺
		Ingredient("mukuro_stardust", 10, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("stinger", 6)
	},
	TECH.LOST,		--击杀蜂后给予蓝图
	{
		image = "zodiac_scorpio.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_scorpio",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--天蝎长弓
AddRecipe2("mukuro_scorpio_bow",
	{	--4活木、10铥矿、2绳子
		Ingredient("livinglog", 4),
		Ingredient("thulecite", 10),
		Ingredient("rope", 2)
	},
	TECH.ANCIENT_TWO,	--远古科技站制作
	{
		nounlock = true,
		image = "mukuro_scorpio_bow.tex",
		atlas = "images/inventoryimages/mukuro_scorpio_bow.xml",
		product = "mukuro_scorpio_bow",
	}
)

--人马宫星石
AddRecipe2("mukuro_zodiac_sagittarius",
	{	--3星尘结晶、15胡须
		Ingredient("mukuro_stardust", 3, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("beardhair", 15)
	},
	TECH.LOST,		--与流浪商人交易获得
	{
		image = "zodiac_sagittarius.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_sagittarius",
		limitedamount = true,
        nounlock = true,
        actionstr = "WANDERINGTRADERSHOP",
        sg_state = "give",
		description = "mukuro_zodiac_sagittarius",
	}
)

--贤者指引
AddRecipe2("mukuro_book_sagittarius",
	{	--12星尘结晶、1指南针
		Ingredient("mukuro_stardust", 12, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("compass", 1)
	},
	TECH.LOST,	--击杀熊灌获得蓝图
	{
		image = "mukuro_book_sagittarius.tex",
		atlas = "images/inventoryimages/mukuro_book_sagittarius.xml",
		product = "mukuro_book_sagittarius",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)


--摩羯宫星石
AddRecipe2("mukuro_zodiac_capricorn",
	{	--4星尘结晶、1无眼鹿鹿角
		Ingredient("mukuro_stardust", 4, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("deer_antler1", 1),
	},
	TECH.LOST,		--击杀独眼巨鹿获得蓝图
	{
		image = "zodiac_capricorn.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_capricorn",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--宝瓶宫星石
AddRecipe2("mukuro_zodiac_aquarius",
	{	--3星尘结晶、20金块
		Ingredient("mukuro_stardust", 3, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("goldnugget", 20),
	},
	TECH.LOST,		--与流浪商人交易获得
	{
		image = "zodiac_aquarius.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_aquarius",
		limitedamount = true,
        nounlock = true,
        actionstr = "WANDERINGTRADERSHOP",
        sg_state = "give",
		description = "mukuro_zodiac_aquarius",
	}
)


--宝瓶
AddRecipe2("mukuro_aquarius",
	{	--材料为：星尘结晶*30、大理石*10
		Ingredient("mukuro_stardust", 30, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("marble", 10)
	},
	TECH.NONE,
	{
		placer="mukuro_aquarius_placer",
		min_spacing = 1,
		image = "mukuro_aquarius.tex",
		atlas = "images/inventoryimages/mukuro_aquarius.xml",
		no_deconstruction = false
	},
	{ "MUKURO_ZODIAC"}	--星宫系列专用过滤器
)

--双鱼宫星石蓝图
AddRecipe2("mukuro_zodiac_pisces_blueprint",
	{	--2空瓶子、8外壳碎片
		Ingredient("messagebottleempty", 2),
		Ingredient("slurtle_shellpieces", 8)
	},
	TECH.HERMITCRABSHOP_ONE,	--寄居蟹1级好感度商店购买
	{
		image = "mukuro_blueprint_rare.tex",
		atlas = "images/inventoryimages/mukuro_blueprint_rare.xml",
		product = "mukuro_zodiac_pisces_blueprint",
        nounlock = true,
        actionstr = "HERMITCRABSHOP",
        sg_state = "give",
		description = "mukuro_zodiac_pisces",
		hint_msg = "NEEDSHERMITCRABSHOP_L1",
	}
)

--双鱼宫星石
AddRecipe2("mukuro_zodiac_pisces",
	{	--12星尘结晶、4冰鲷鱼
		Ingredient("mukuro_stardust", 12, "images/inventoryimages/mukuro_stardust.xml"),
		Ingredient("oceanfish_medium_8_inv", 4),
	},
	TECH.LOST,	--找寄居蟹隐士买蓝图解锁
	{
		image = "zodiac_pisces.tex",
		atlas = "images/inventoryimages/mukuro_zodiac.xml",
		product = "mukuro_zodiac_pisces",
	},
	{"MUKURO_ZODIAC"}	--星宫系列专用过滤器
)





--配方分解(注意：自己写的分解配方，物品名不能和自己写的合成配方ID一致,且分解配方的配方ID必须为实际被分解的物品名.)
-- 默认情况下，如果制作配方中标记了可分解，若希望分解后的产物与制作产物一致，则不需要额外写分解配方
--AddDeconstructRecipe("axe", {Ingredient("twigs", 2)}) --分解斧头得到两个树枝
