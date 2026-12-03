--这里是物品相互转换的列表（原本想根据组件或标签划分，但随机性还是很大，无奈之下只能手动分类了）
--1、涉及到人物专属物品时，若其他玩家能无条件使用则加入，否则不参与转换
--2、不参与转换的：活动物品、无法放入物品栏的、生物（如鸟、兔子、鼹鼠等）、建筑、
--3、模组物品不在任何列表中

return {
	--基础物资：采下的草、树枝、燧石、木头、石头、浆果、多汁浆果、桦栗果、骨头碎片、公牛海带、蝴蝶翅膀、仙人掌肉
	basic_materials = { "cutgrass", "twigs", "flint", "log", "rocks", "berries", "berries_juicy", "acorn", "boneshard",
		"bullkelp_beachedroot", "butterflywings", "cactus_meat",
		--仙人掌花、木炭、采下的芦苇、苔藓、浮木桩、蕨叶、灰烬、采摘的蓝蘑菇、采摘的红蘑菇、采摘的绿蘑菇、晶洞果、格罗姆黏液、
		"cactus_flower", "charcoal", "cutreeds", "cutlichen", "driftwood_log", "foliage", "ash", "blue_cap",
		"red_cap", "green_cap", "ancientfruit_gem", "glommerfuel",
		--夜莓、牛毛、捕鸟陷阱、黑旗、黄油、饼干切割机壳、金块、鹿角（三种形态）、
		"ancientfruit_nightvision", "beefalowool", "birdtrap", "blackflag", "butter", "cookiecuttershell", "goldnugget",
		"deer_antler1", "deer_antler2", "deer_antler3",
		--绝望石、海星陷阱、黄色羽毛、黑色羽毛、红色羽毛、蓝色羽毛、无花果、化石碎片、礼物包装、
		"dreadstone", "dug_trap_starfish", "feather_canary", "feather_crow", "feather_robin", "feather_robin_winter",
		"fig", "fossil_piece", "giftwrap",
		--鸟粪、蜂蜜、冰、海带叶、荧光果、活木头、曼德拉草、大理石、空瓶子、月亮蘑菇、月树花、月娥翅膀、月亮碎片、
		"guano", "honey", "ice", "kelp", "lightbulb", "livinglog", "mandrake", "marble", "messagebottleempty", "moon_cap",
		"moon_tree_blossom", "moonbutterflywings", "moonglass",
		--月岩、硝石、棕榈松果树鳞片、花瓣、深色花瓣、粪肥、尘土块、石果、成熟石果、腐烂鸟蛋、盐晶、种子、
		"moonrocknugget", "nitre", "palmcone_scale", "petals", "petals_evil", "poop", "refined_dust",
		"rock_avocado_fruit", "rock_avocado_fruit_ripe", "rottenegg", "saltrock", "seeds",
		--低音贝壳钟、中音贝壳钟、高音贝壳钟、外壳碎片、雪球、变质的鱼、变质的小鱼块、腐烂物、
		"singingshell_octave3", "singingshell_octave4", "singingshell_octave5", "slurtle_shellpieces", "snowball_item",
		"spoiled_fish", "spoiled_fish_small", "spoiled_food",
		--多肉植物、高脚鸟蛋、潮湿黏糊、发光浆果、小发光浆果、
		"succulent_picked", "tallbirdegg", "wetgoop", "wormlight", "wormlight_lesser"
	},


	--二级物资(多半需要合成)：气球、扑腾绷带、藤壶、惊喜种子、沐浴球、毛皮铺盖、草席卷、养蜂地雷、蜂蜡、
	exce_materials = { "balloon", "bandage_butterflywings", "barnacle", "ancienttree_seed", "bathbomb",
		"bedroll_furry", "bedroll_straw", "beemine", "beeswax",
		--防腐喷雾、蓝宝石、红宝石、绿宝石、黄宝石、紫宝石、橙宝石、彩虹宝石、蓝色月眼、木板、绿色月眼、注能月亮碎片、
		"beeswax_spray", "bluegem", "redgem", "greengem", "yellowgem", "purplegem", "orangegem", "opalpreciousgem",
		"bluemooneye", "boards", "greenmooneye", "moonglass_charged",
		--船补丁、海带补丁、捆绑包装、炮弹、月光玻璃锯片、鱼食、指南针、堆肥、烹饪指南、小包干燥剂、大包干燥剂、
		"boatpatch", "boatpatch_kelp", "bundlewrap", "cannonball_rock_item", "carpentry_blade_moonglass", "chum",
		"compass", "compost", "cookbook", "desiccant", "desiccantboosted",
		--石砖、码头桩、麻刺节点、便便桶、个人漂浮装置、恶液罐、火药、带孔月岩、牛角、
		"cutstone", "dock_woodposts_item", "fence_electric_item", "fertilizer", "flotationcushion", "gelblob_bottle",
		"gunpowder", "moonrockcrater", "horn",
		--避火膏、暖石、一包谢意、贝壳钟包、搬运海螺、泻根糖浆、月岩雕像、橙色月眼、
		"healingsalve_fumarole", "heatrock", "hermit_bundle", "hermit_bundle_shells",
		"hermitcrab_shell", "ipecacsyrup", "moonrockidol", "orangemooneye",
		--树精守卫雕像、羽毛帆布、甲板照明灯、避雷导线、敌对信号弹、旋转的风扇、船长的三角帽、信号弹、
		"leif_idol", "malbatross_feathered_weave", "mastupgrade_lamp_item",
		"mastupgrade_lightningrod_item", "megaflare", "minifan", "monkey_mediumhat", "miniflare",
		--静电约束仪器、嗡嗡肥料、小痒痒、传送门用具、铥矿徽章、防滑粉、防滑颗粒、
		"moonstorm_static_catcher", "mosquitofertilizer", "mosquitomusk", "multiplayer_portal_moonrock_constr_plans",
		"nightmare_timepiece", "nonslipgrit", "nonslipgritboosted",
		--莎草纸、帐篷卷、紫色月眼、唱片、红色月眼、绳子、鞍具、闪亮鞍具、梦魇鞍具、战争鞍具、催长剂起子、
		"papyrus", "portabletent_item", "purplemooneye", "record", "redmooneye", "rope", "saddle_basic",
		"saddle_race", "saddle_shadow", "saddle_war", "soil_amender",
		--铥矿、电子元件、煤炭、陷阱、荆棘陷阱、犬牙陷阱、树果酱、传送宝珠碎片、
		"thulecite", "transistor", "trap_fumarole", "trap", "trap_bramble",
		"trap_teeth", "treegrowthsolution", "vault_orb_refined",
		--废料、蜡纸、黄色月眼、
		"wagpunk_bits", "waxpaper", "yellowmooneye"
	},


	--治疗物品：蜂蜜药膏、治疗药膏、黏糊糊的药膏、强心针、告密的心、治疗黏团、犁地草膏、
	reviel_item = {"bandage", "healingsalve", "healingsalve_acid", "lifeinjector", "reviver", "spider_healer_item", "tillweedsalve"},


	--各种xx套装：古董船套装、恶液储存箱套件、隐士迁居套装、桅杆套装、飞翼风帆套装、码头套装、海洋拖网捕鱼器套装
	platekit = { "boat_ancient_item", "gelblob_storage_kit", "hermitcrab_relocation_kit", "mast_item",
		"mast_malbatross_item", "dock_kit", "ocean_trawler_kit",
		--帝王蟹保险杠套装、海带保险杠套装、贝壳保险杠套装、大炮套装、草筏套装、船套装、自动航行仪套装、转向舵套装、
		"boat_bumper_crabking_kit", "boat_bumper_kelp_kit", "boat_bumper_shell_kit", "boat_cannon_kit", "boat_grass_item",
		"boat_item", "boat_magnet_kit", "boat_rotator_kit",
		--洞穴探险者的桥梁套件、方向舵套装、戍卫塔套装、
		"rope_bridge_kit", "steeringwheel_item", "vault_pillar_guard_constr_plans"
	},


	--三级物资(月后影后物品)：冰眼结晶器套装、弹性空间制造器、幻灵捕获机、纯粹恐惧、亮茄修补套件、辉煌铁匠铺套装、纯粹辉煌、
	rare_materials = { "deerclopseyeball_sentryward_kit", "chestupgrade_stacksize", "gestalt_cage", "horrorfuel",
		"lunarplant_kit", "lunar_forge_kit", "purebrilliance",
		--火花柜、暗影术基座套装、虚空面具/暗域先驱、附身暗影心房、暗影碎布、虚空修补套件、
		"security_pulse_cage", "shadow_forge_kit", "shadow_thrall_parasitehat", "shadowheart_infused", "voidcloth","voidcloth_kit",
		--枯萎喉头、枯萎钳爪、枯萎内脏
		"atrium_ritual_organ_bat", "atrium_ritual_organ_rocky", "atrium_ritual_organ_worm"
	},


	--装饰品：艺术？、餐桌花瓶、餐桌灯、空画框、愉快画像、木门、木栅栏、灯笼裤、
	decorations = { "decor_centerpiece", "decor_flowervase", "decor_lamp", "decor_pictureframe", "decor_portraitframe",
		"fence_gate_item", "fence_item", "hermithouse_laundry_shorts",
		--长筒袜、风铃、小木牌、仿制圣殿碗、仿制圣殿花盆、仿制圣殿花瓶、绝望石墙、草墙、
		"hermithouse_laundry_socks", "hermithouse_ornament", "minisign_item", "vaultrelic_bowl", "vaultrelic_planter",
		"vaultrelic_vase", "wall_dreadstone_item", "wall_hay_item",
		--月岩墙、铥墙、废料墙、石墙、木墙、
		"wall_moonrock_item", "wall_ruins_item", "wall_scrap_item", "wall_stone_item", "wall_wood_item"
	},


	--各种浮漂鱼饵：木球浮漂、黄羽浮漂、黑羽浮漂、鹅羽浮漂、邪天翁浮漂、
	fishbobber = { "oceanfishingbobber_ball", "oceanfishingbobber_canary", "oceanfishingbobber_crow",
		"oceanfishingbobber_goose", "oceanfishingbobber_malbatross",
		--硬物浮漂、红羽浮漂、蔚蓝羽浮漂、麻醉鱼饵、重量级鱼饵、
		"oceanfishingbobber_oval", "oceanfishingbobber_robin", "oceanfishingbobber_robin_winter",
		"oceanfishinglure_hermit_drowsy", "oceanfishinglure_hermit_heavy",
		--雨天鱼饵、雪天鱼饵、夜间旋转亮片、黄昏旋转亮片、日出旋转亮片、
		"oceanfishinglure_hermit_rain", "oceanfishinglure_hermit_snow", "oceanfishinglure_spinner_blue",
		"oceanfishinglure_spinner_green", "oceanfishinglure_spinner_red",
		--夜间匙型假饵、黄昏匙型假饵、日出匙型假饵、
		"oceanfishinglure_spoon_blue", "oceanfishinglure_spoon_green", "oceanfishinglure_spoon_red"
	},


	--生肉类：鳗鱼、鸟腿、鸟蛋、生鱼肉、小鱼块、蛙腿、肉、怪物肉、泥鱼、斑鱼、
	raw_foods = { "eel", "drumstick", "bird_egg", "fishmeat", "fishmeat_small", "froglegs", "meat", "monstermeat",
		"oceanfish_medium_1_inv", "oceanfish_medium_2_inv",
		--浮夸狮子鱼、黑鲶鱼、玉米鳕鱼、花锦鲤、金锦鲤、冰鲷鱼、
		"oceanfish_medium_3_inv", "oceanfish_medium_4_inv", "oceanfish_medium_5_inv", "oceanfish_medium_6_inv",
		"oceanfish_medium_7_inv", "oceanfish_medium_8_inv",
		--甜味鱼、小孔雀鱼、针鼻喷墨鱼、小饵鱼、三文鱼苗、爆米花鱼、落叶比目鱼、
		"oceanfish_medium_9_inv", "oceanfish_small_1_inv", "oceanfish_small_2_inv", "oceanfish_small_3_inv",
		"oceanfish_small_4_inv", "oceanfish_small_5_inv", "oceanfish_small_6_inv",
		--花朵金枪鱼、炽热太阳鱼、口水鱼、活鳗鱼、淡水鱼、小肉、死龙虾、
		"oceanfish_small_7_inv", "oceanfish_small_8_inv", "oceanfish_small_9_inv", "pondeel", "pondfish", "smallmeat",
		"wobster_sheller_dead"
	},


	--烤食和晾干的食物：熟夜莓、烤芦笋、熟藤壶、炭烤鼻孔、熟蝙蝠翅膀、烤浆果、烤多汁浆果、
	cooked_food = { "ancientfruit_nightvision_cooked", "asparagus_cooked", "barnacle_cooked", "batnose_cooked",
		"batwing_cooked", "berries_cooked", "berries_juicy_cooked",
		--烤桦栗果、熟鸟蛋、熟蓝蘑菇、熟仙人掌肉、烤胡萝卜、熟香蕉、熟曼德拉草、熟肉、熟怪物肉、
		"acorn_cooked", "bird_egg_cooked", "blue_cap_cooked", "cactus_meat_cooked", "carrot_cooked", "cave_banana_cooked",
		"cookedmandrake", "cookedmeat", "cookedmonstermeat",
		--熟小肉、爆米花、熟火龙果、炸鸟腿、超臭榴莲、熟鳗鱼、烤茄子、熟无花果、鱼排、鱼肉干、
		"cookedsmallmeat", "corn_cooked", "dragonfruit_cooked", "drumstick_cooked", "durian_cooked", "eel_cooked",
		"eggplant_cooked", "fig_cooked", "fishmeat_cooked", "fishmeat_dried",
		--熟小鱼块、小鱼干、鱼肉玉米卷、干蕨叶、干必忘我、熟蛙腿、烤大蒜、熟绿蘑菇、熟海带叶、
		"fishmeat_small_cooked", "fishmeat_small_dried", "fishtacos", "foliage_dried", "forgetmelots_dried",
		"froglegs_cooked", "garlic_cooked", "green_cap_cooked", "kelp_cooked",
		--干海带叶、肉干、熟火腺、怪物肉干、熟月亮蘑菇、干月树花、烤洋葱、烤辣椒、干花瓣、
		"kelp_dried", "meat_dried", "mitegland_cooked", "monstermeat_dried", "moon_cap_cooked", "moon_tree_blossom_dried",
		"onion_cooked", "pepper_cooked", "petals_dried",
		--干深色花瓣、熟叶肉、切片熟石榴、烤土豆、烤南瓜、熟红蘑菇、熟石果、烤种子、
		"petals_evil_dried", "plantmeat_cooked", "pomegranate_cooked", "potato_cooked", "pumpkin_cooked",
		"red_cap_cooked", "rock_avocado_fruit_ripe_cooked", "seeds_cooked",
		--小肉干、干多肉、煎高脚鸟蛋、干犁地草、烤番茄、烤西瓜、美味的龙虾、干火荨麻叶、
		"smallmeat_dried", "succulent_picked_dried", "tallbirdegg_cooked", "tillweed_dried", "tomato_cooked",
		"watermelon_cooked", "wobster_sheller_dead_cooked", "firenettles_dried",
	},


	--成品料理类(包含大厨特色菜,不含调味料理)：芦笋汤、培根煎蛋、香蕉奶昔、香蕉冻、藤壶皮塔饼、酿鱼头、藤壶握寿司、藤壶中细面、蒸树枝、
	cookpot_foods = { "asparagussoup", "baconeggs", "bananajuice", "bananapop", "barnaclepita", "barnaclestuffedfishhead",
		"barnaclesushi", "barnaclinguine", "beefalofeed",
		--皮弗娄牛零食、骨头汤、炖肉汤、炖兔子、蝴蝶松饼、加州卷、酸橘汁腌鱼、辣龙椒沙拉、火龙果派、琥珀美食、无花果意面、无花果烤串、
		"beefalotreat", "bonesoup", "bonestew", "bunnystew", "butterflymuffin", "californiaroll", "ceviche",
		"dragonchilisalad", "dragonpie", "dustmeringue", "figatoni", "figkabab",
		--炸鱼排、花沙拉、鲜果可丽饼、蓝带鱼排、蛙腿三明治、无花果蛙腿三明治、冰香蕉冻唇蜜、水果圣代、芦笋冷汤、发光浆果慕斯、
		"fishsticks", "flowersalad", "freshfruitcrepes", "frogfishbowl", "frogglebunwich", "frognewton",
		"frozenbananadaiquiri", "fruitmedley", "gazpacho", "glowberrymousse",
		--鳄梨酱、火荨麻茶、蕨叶茶、必忘我茶、月树花茶、花瓣茶、果酱、
		"guacamole", "hermitcrabtea_firenettles", "hermitcrabtea_foliage", "hermitcrabtea_forgetmelots",
		"hermitcrabtea_moon_tree_blossom", "hermitcrabtea_petals", "jammypreserves",
		--深色花瓣茶、多肉茶、犁地草茶、蜜汁火腿、蜜汁卤肉、辣椒炖肉、冰淇淋、彩虹糖豆、普通煎蛋、肉串、
		"hermitcrabtea_petals_evil", "hermitcrabtea_succulent_picked", "hermitcrabtea_tillweed", "honeyham",
		"honeynuggets", "hotchili", "icecream", "jellybean", "justeggs", "kabobs",
		--无花果酿象鼻、土豆饼、叶肉糕、素食堡、果冻沙拉、龙虾汤、龙虾正餐、曼德拉草汤、奶油土豆泥、肉丸、牛肉绿叶菜、
		"koalefig_trunk", "latkes", "leafloaf", "leafymeatburger", "leafymeatsouffle", "lobsterbisque", "lobsterdinner",
		"mandrakesoup", "mashedpotatoes", "meatballs", "meatysalad",
		--怪物千层饼、怪物鞑靼、海鲜杂烩、恐怖国王饼、爆炒填馅辣椒、波兰水饺、蓬松土豆蛋奶酥、花式回旋块茎、粉末蛋糕、南瓜饼干、蔬菜杂烩、生鲜萨尔萨酱、
		"monsterlasagna", "monstertartare", "moqueca", "nightmarepie", "pepperpopper", "perogies", "potatosouffle",
		"potatotornado", "powcake", "pumpkincookie", "ratatouille", "salsa",
		--海鲜浓汤、酿液帽、蘑菇蛋糕、酿茄子、海鲜牛排、舒缓茶、太妃糖、苏格兰高鸟蛋、什锦干果、象鼻排、火鸡正餐、鳗鱼料理、早餐锅、
		"seafoodgumbo", "shroombait", "shroomcake", "stuffedeggplant", "surfnturf", "sweettea", "taffy", "talleggs",
		"trailmix", "trunk_cooked", "turkeydinner", "unagi", "veggieomlet",
		--蔬菜鸡尾酒、伏特羊角冻、华夫饼、西瓜冰棍、芋羊羹
		"vegstinger", "voltgoatjelly", "waffles", "watermelonicle", "mukurofood_taroyokan"
	},


	--工具类：斧头、刷子、捕虫网、步行手杖、园艺锄、耕地机、羽毛扇、羽毛笔、淡水钓竿、烧灼园艺锄、炽热斧、炎头锤、
	tools = { "axe", "brush", "bugnet", "cane", "farm_hoe", "farm_plow_item", "featherfan", "featherpencil", "fishingrod",
		"fumarole_farm_hoe", "fumaroleaxe", "fumarolehammer",
		--烈焰鹤嘴锄、呲啦铲、黄金园艺锄、黄金斧头、黄金鹤嘴锄、黄金干草叉、黄金铲子、锤子、提灯、月光玻璃斧、鹤嘴锄、
		"fumarolepickaxe", "fumaroleshovel", "golden_farm_hoe", "goldenaxe", "goldenpickaxe", "goldenpitchfork",
		"goldenshovel", "hammer", "lantern", "moonglassaxe", "pickaxe",
		--多用斧镐、桨、浮木桨、战桨、海钓竿、独奏乐器、排箫、幸运扇、干草叉、耕作先驱帽、铲子、
		"multitool_axe_pickaxe", "oar", "oar_driftwood", "oar_monkey", "oceanfishingrod", "onemanband", "panflute",
		"perdfan", "pitchfork", "plantregistryhat", "shovel",
		--高级耕作先驱帽、弹簧秤、鸟嘴壶、南瓜灯、挖洞兔号角、剃刀、清洁扫把、鞍角、针线包、天气风向标、
		"nutrientsgoggleshat", "pocket_scale", "premiumwateringcan", "pumpkin_lantern", "rabbitkinghorn", "razor",
		"reskin_tool", "saddlehorn", "sewing_kit", "staff_tornado",
		--铥矿捕虫网、火炬、刺耳三叉戟、雨伞、浇水壶、暗影香炉、
		"thulecitebugnet", "torch", "trident", "umbrella", "wateringcan", "thurible", 
	},


	--普通战利品类：洞穴蝙蝠翅膀、裸露鼻孔、胡须、出逃腿靴、猫尾、毛丛、齿轮、格罗姆翅膀、一角鲸的角、带电的羊奶、麋鹿鹅羽毛、蜜脾、
	drop_common = { "batwing", "batnose", "beardhair", "bootleg", "coontail", "furtuft", "gears", "glommerwings",
		"gnarwail_horn", "goatmilk", "goose_feather", "honeycomb",
		--犬牙、岩浆虫卵、伏特羊角、食人花种子、邪天翁羽毛、兔绒、乳白物、火腺、海盗头巾、蚊子血囊、
		"houndstooth", "lavae_egg", "lightninggoathorn", "lureplantbulb", "malbatross_feather", "manrabbit_tail",
		"milkywhites", "mitegland", "monkey_smallhat", "mosquitosack",
		--噩梦燃料、脓鼻涕、猪皮、叶肉、蜂王浆、蜘蛛丝、啜食者皮、蛞蝓龟黏液、蜘蛛卵、蜘蛛腺、钢丝棉、针刺、
		"nightmarefuel", "phlegm", "pigskin", "plantmeat", "royal_jelly", "silk", "slurper_pelt", "slurtleslime",
		"spidereggsack", "spidergland", "steelwool", "stinger",
		--铥矿碎片、沙之石、象鼻、冬象鼻、宝珠碎片、种壳、
		"thulecite_pieces", "townportaltalisman", "trunk_summer", "trunk_winter", "vault_orb_fragment", "waterplant_bomb",
		--诅咒饰品、星尘结晶、
		"cursed_monkey_token", "mukuro_stardust"
	},


	--高级战利品类（非装备）：启迪碎片、熊皮、核化液、独眼巨鹿眼球、鳞片、亮茄外壳、邪天翁喙、守护者之角、暗影心房、
	drop_reward = { "alterguardianhatshard", "bearger_fur", "coolant", "deerclops_eyeball", "dragon_scales",
		"lunarplant_husk", "malbatross_beak", "minotaurhorn", "shadowheart",
		--蘑菇皮、触手皮、海象牙、
		"shroom_skin", "tentaclespots", "walrus_tusk"
	},


	--护符类：重生护符、寒冰护符、建造护符、懒人护符、梦魇护符、魔光护符、
	amulet = { "amulet", "blueamulet", "greenamulet", "orangeamulet", "purpleamulet", "yellowamulet"},


	--地皮：远古石刻、胡须地毯、地毯地板、茂盛地毯、鸟粪地皮、棋盘地板、砖地板、黄金地板、落叶林地皮、
	turf = { "turf_archive", "turf_beard_rug", "turf_carpetfloor", "turf_carpetfloor2", "turf_cave", "turf_checkerfloor",
		"turf_cotl_brick", "turf_cotl_gold", "turf_deciduous",
		--沙漠地皮、龙鳞地板、森林地皮、真菌地皮、真菌地皮(绿)、变异真菌地皮、真菌地皮(红)、长草地皮、沼泽地皮、月球环形山地皮、
		"turf_desertdirt", "turf_dragonfly", "turf_forest", "turf_fungus", "turf_fungus_green", "turf_fungus_moon",
		"turf_fungus_red", "turf_grass", "turf_marsh", "turf_meteor",
		--月亮码头海滩地皮、蓝色马赛克地板、灰色马赛克地板、红色马赛克地板、泥泞地皮、岩石海滩地皮、卵石路、岩石地皮、远古地面、
		"turf_monkey_ground", "turf_mosaic_blue", "turf_mosaic_grey", "turf_mosaic_red", "turf_mud", "turf_pebblebeach",
		"turf_road", "turf_rocky", "turf_ruinsbrick",
		--仿远古地面、远古瓷砖、仿远古瓷砖、远古砖雕、仿远古砖雕、热带草原地皮、贝壳海滩地皮、黏滑地皮、洞穴岩石地皮、
		"turf_ruinsbrick_glow", "turf_ruinstiles", "turf_ruinstiles_glow", "turf_ruinstrim", "turf_ruinstrim_glow",
		"turf_savanna", "turf_shellbeach", "turf_sinkhole", "turf_underrock",
		--远古圣殿石刻、洞穴喷气孔地皮、木地板、火象羊地板
		"turf_vault", "turf_vent", "turf_woodfloor", "turf_fire_aries"
	},


	--可种植物与农作物:胡萝卜、芦笋、芦笋种子、胡萝卜种子、玉米、玉米种子、火龙果、火龙果种子、榴莲、榴莲种子、香蕉、
	farm_seed = { "carrot", "asparagus", "asparagus_seeds", "carrot_seeds", "corn", "corn_seeds", "dragonfruit",
		"dragonfruit_seeds", "durian", "durian_seeds", "cave_banana",
		--香蕉丛、浆果丛、另一种浆果丛、多汁浆果丛、草丛、尖刺灌木、猴尾草、石果灌木丛、树苗、
		"dug_bananabush", "dug_berrybush", "dug_berrybush2", "dug_berrybush_juicy", "dug_grass", "dug_marsh_bush",
		"dug_monkeytail", "dug_rock_avocado_bush", "dug_sapling",
		--树苗(月树)、茄子、茄子种子、火荨麻叶、必忘我、大蒜、大蒜种子、大理石豌豆、洋葱、洋葱种子、棕榈松果树芽、辣椒、
		"dug_sapling_moon", "eggplant", "eggplant_seeds", "firenettles", "forgetmelots", "garlic", "garlic_seeds",
		"marblebean", "onion", "onion_seeds", "palmcone_seed", "pepper",
		--辣椒种子、松果、石榴、石榴种子、土豆、土豆种子、南瓜、南瓜种子、发芽的石果、红色孢子、
		"pepper_seeds", "pinecone", "pomegranate", "pomegranate_seeds", "potato", "potato_seeds", "pumpkin",
		"pumpkin_seeds", "rock_avocado_fruit_sprout", "spore_medium",
		-- 绿色孢子、蓝色孢子、犁地草、番茄、番茄种子、巨石枝种子、多枝熟种、西瓜、西瓜种子、海芽插穗、
		"spore_small", "spore_tall", "tillweed", "tomato", "tomato_seeds", "tree_rock_seed", "twiggy_nut", "watermelon",
		"watermelon_seeds", "waterplant_planter"
	},


	--各种玩具:沙滩玩具、红眼冠、熔化的弹珠、假卡祖笛、戈尔迪之结、地精爷爷、迷你火箭、烂电线、杯子和球、硬化橡胶塞、不搭的纽扣、
	toys = { "antliontrinket", "cotl_trinket", "trinket_1", "trinket_2", "trinket_3", "trinket_4", "trinket_5",
		"trinket_6", "trinket_7", "trinket_8", "trinket_9",
		--二手假牙、机器人玩偶、干瘪的触手、地精奶奶、漏水的茶杯、白色主教、黑色主教、弯曲的叉子、玩具木马、失衡陀螺、痒痒挠、破搅拌器、
		"trinket_10", "trinket_11", "trinket_12", "trinket_13", "trinket_14", "trinket_15", "trinket_16", "trinket_17",
		"trinket_18", "trinket_19", "trinket_20", "trinket_21",
		--磨损的纱线、鞋拔子、幸运猫扎尔、臭气制造器、土豆杯、钢丝衣架、白色战车、黑色战车、白色骑士、黑色骑士、立方氧化锆球、蜘蛛指环、
		"trinket_22", "trinket_23", "trinket_24", "trinket_25", "trinket_26", "trinket_27", "trinket_28", "trinket_29",
		"trinket_30", "trinket_31", "trinket_32", "trinket_33",
		--猴爪、空的长生不老药、人造尖牙、断桩、双筒望远镜、单只手套、蜗牛秤、黏液罐、玩具眼镜蛇、鳄鱼玩具、破碎的玻璃罐、奇怪的收音机、
		"trinket_34", "trinket_35", "trinket_36", "trinket_37", "trinket_38", "trinket_39", "trinket_40", "trinket_41",
		"trinket_42", "trinket_43", "trinket_44", "trinket_45",
		--损坏的吹风机
		"trinket_46",
	},


	--各种草图：锚雕塑草图、蚁狮雕塑草图、装甲熊獾雕塑草图、熊獾雕塑草图、皮弗娄牛雕塑草图、
	sketch = { "chesspiece_anchor_sketch", "chesspiece_antlion_sketch", "chesspiece_bearger_mutated_sketch",
		"chesspiece_bearger_sketch", "chesspiece_beefalo_sketch",
		--蜂王雕塑草图、主教雕塑草图、月娥雕塑草图、胡萝卜鼠雕塑草图、浣猫雕塑草图、猎犬雕塑草图、
		"chesspiece_beequeen_sketch", "chesspiece_bishop_sketch", "chesspiece_butterfly_sketch",
		"chesspiece_carrat_sketch", "chesspiece_catcoon_sketch", "chesspiece_clayhound_sketch",
		--黏土座狼雕塑草图、帝王蟹雕塑草图、拾荒疯猪雕塑草图、梦魇疯猪雕塑草图、晶体独眼巨鹿雕塑草图、
		"chesspiece_claywarg_sketch", "chesspiece_crabking_sketch", "chesspiece_daywalker2_sketch",
		"chesspiece_daywalker_sketch", "chesspiece_deerclops_mutated_sketch",
		--独眼巨鹿雕塑草图、龙蝇雕塑草图、恐怖之眼雕塑草图、国王雕塑草图、天体英雄雕塑草图、
		"chesspiece_deerclops_sketch", "chesspiece_dragonfly_sketch", "chesspiece_eyeofterror_sketch",
		"chesspiece_formal_sketch", "chesspiece_guardianphase3_sketch",
		--小浣猫雕塑草图、克劳斯雕塑草图、骑士雕塑草图、邪天翁雕塑草图、兔人雕塑草图、远古守护者雕塑草图、
		"chesspiece_kitcoon_sketch", "chesspiece_klaus_sketch", "chesspiece_knight_sketch",
		"chesspiece_malbatross_sketch", "chesspiece_manrabbit_sketch", "chesspiece_minotaur_sketch",
		--“月亮” 雕塑草图、麋鹿鹅雕塑草图、女王雕塑草图、卒子雕塑草图、战车雕塑草图、大霜鲨雕塑草图、
		"chesspiece_moon_sketch", "chesspiece_moosegoose_sketch", "chesspiece_muse_sketch", "chesspiece_pawn_sketch",
		"chesspiece_rook_sketch", "chesspiece_sharkboi_sketch",
		--远古织影者雕塑草图、毒菌蟾蜍雕塑草图、双子魔眼雕塑草图、远古戍卫塔雕像草图、天体后裔雕塑草图、
		"chesspiece_stalker_sketch", "chesspiece_toadstool_sketch", "chesspiece_twinsofterror_sketch",
		"chesspiece_vault_pillar_guard_sketch", "chesspiece_wagboss_lunar_sketch",
		--战争瓦器人雕塑草图、附身座狼雕塑草图、巨大洞穴蠕虫雕塑草图、
		"chesspiece_wagboss_robot_sketch", "chesspiece_warg_mutated_sketch", "chesspiece_wormboss_sketch",
		--双子乌鸦雕塑草图
		"mukuro_geministatue_sketch"
	},


	--舞台道具装备：铁匠服、玩偶服、小丑服、国王服、镜子服、公主服、女王服、
	stage_equipment = { "costume_blacksmith_body", "costume_doll_body", "costume_fool_body", "costume_king_body",
		"costume_mirror_body", "costume_princess_body", "costume_queen_body",
		--树木服、铁匠面具、开裂玩偶面具、玩偶面具、破碎玩偶面具、小丑面具、蠢人面具、国王面具、镜子面具、
		"costume_tree_body", "mask_blacksmithhat", "mask_dollbrokenhat", "mask_dollhat", "mask_dollrepairedhat",
		"mask_foolhat", "mask_halfwithat", "mask_kinghat", "mask_mirrorhat",
		--公主面具、女王面具、贤者面具、马屁精面具、树木面具
		"mask_princesshat", "mask_queenhat", "mask_sagehat", "mask_toadyhat", "mask_treehat"
	},


	--各种魔杖：火魔杖、拆解魔杖、冰魔杖、闪冻魔杖、深冻魔杖、唤月者魔杖、懒人魔杖、传送魔杖、唤星者魔杖、
	magic_staff = { "firestaff", "greenstaff", "icestaff", "icestaff2", "icestaff3", "opalstaff", "orangestaff", "telestaff", "yellowstaff"},


	--月前和暗影前头盔护甲(包含角色专属装备)：荆棘外壳、胡萝卜外套、暗夜甲、鳞甲、草甲、大理石甲、铥矿甲、饥饿腰带、蜗壳护甲、
	front_equipment = { "armor_bramble", "armor_carrotlure", "armor_sanity", "armordragonfly", "armorgrass", "armormarble", "armorruins", "armorslurper", "armorsnurtleshell",
		--木甲、气球帽、派对气球、迅捷气球、充气背心、牛奶帽、熊皮背心、牛角帽、养蜂帽、
		"armorwood", "balloonhat", "balloonparty", "balloonspeed", "balloonvest", "batnosehat", "beargervest", "beefalohat", "beehat", 
		--蓝蘑菇帽、灌木丛帽、猫帽、饼干切割机帽子、沙漠护目镜、绝望石头盔、
		"blue_mushroomhat", "bushhat", "catcoonhat", "cookiecutterhat", "deserthat", "dreadstonehat",
		--兔耳罩、眼球伞、眼面具、羽毛帽、花环、橄榄球头盔、时髦的护目镜、花伞、骨头头盔、
		"earmuffshat", "eyebrellahat", "eyemaskhat", "featherhat", "flowerhat", "footballhat", "goggleshat", "grass_umbrella", "skeletonhat",
		--绿蘑菇帽、花衬衫、蜂王冠、冰帽、检查专用镜、海花环、月亮蘑菇帽、星象护目镜、
		"green_mushroomhat", "hawaiianshirt", "hivehat", "icehat", "inspectacleshat", "kelphat", "moon_mushroomhat", "moonstorm_goggleshat",
		--远见者面具、鞘翅面具、工匠面具、矿工帽、鼹鼠帽、铥矿皇冠、拾荒尖帽、
		"mask_ancient_architecthat", "mask_ancient_handmaidhat", "mask_ancient_masonhat", "minerhat", "molehat", "ruinshat", "scraphat",
		--洞穴花环、雨衣、雨帽、红蘑菇帽、清凉夏装、蜘蛛帽、草帽、犬牙背心、
		"rabbithat", "raincoat", "rainhat", "red_mushroomhat", "reflectivevest", "spiderhat", "strawhat", "sweatervest",
		--背壳头盔、透气背心、松软背心、贝雷帽、西瓜帽、统帅头盔、
		"slurtlehat", "trunkvest_summer", "trunkvest_winter", "walrushat", "watermelonhat", "wathgrithr_improvedhat",
		--战斗头盔、冬帽、硬木帽、嶙峋甲壳、蝙蝠帽、
		"wathgrithrhat",  "winterhat", "woodcarvedhat", "armor_rocky", "bat_bosscorpsehat",
	},

	--月前影前的武器：蝙蝠棒、火焰吹箭、吹箭、催眠吹箭、雷电吹箭、回旋镖、公牛海带茎、木头短剑、栅栏击剑、
	aupport_equipment = {"batbat", "blowdart_fire", "blowdart_lava", "blowdart_sleep", "blowdart_yellow", "boomerang", "bullkelp_root", "cutless", "fence_rotator", 
		--玻璃刀、火腿棒、晨星锤、暗夜剑、铥矿棒、恐怖盾牌、兎王棍、奔雷矛、长矛、战斗长矛、
	"glasscutter", "hambat", "nightstick", "nightsword", "ruins_bat", "shieldofterror", "rabbitkingspear", "spear_wathgrithr_lightning", "spear", "spear_wathgrithr",
		--触手尖刺、三尾猫鞭、
	"tentaclespike", "whip"},


	--月后影后装备:亮茄盔甲、W.A.R.B.I.S盔甲、亮茄炸弹、虚空长袍、绝望石盔甲、骨头盔甲、嚎弹炮、亮茄头盔、
	lunar_shadow_equipment = { "armor_lunarplant", "armorwagpunk", "bomb_lunarplant", "armor_voidcloth",
		"armordreadstone", "armorskeleton", "houndstooth_blowpipe", "lunarplanthat",
		--暗影槌、亮茄粉碎者、亮茄锄铲、亮茄魔杖、亮茄剑、阴郁回旋镖、暗影收割者、暗影伞、
		"shadow_battleaxe", "pickaxe_lunarplant", "shovel_lunarplant", "staff_lunarplant", "sword_lunarplant",
		"voidcloth_boomerang", "voidcloth_scythe", "voidcloth_umbrella",
		--虚空风帽、W.A.R.B.I.S头戴齿轮、国王魔杖、女王火炬、女王面容
		"voidclothhat", "wagpunkhat", "king_cane", "queen_torch","mask_charlie_bosshat"
	},

}
