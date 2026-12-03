-- 选人界面三围显示
TUNING.MUKURO_HUNGER = 150
TUNING.MUKURO_SANITY = 100
TUNING.MUKURO_HEALTH = 180

--选人界面初始物品显示
TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.MUKURO = { "mukuro_michael" }
--加载自设初始物品
TUNING.STARTING_ITEM_IMAGE_OVERRIDE["mukuro_michael"] = {
    atlas = "images/inventoryimages/mukuro_michael.xml",
    image = "mukuro_michael.tex",
}


--获取配置文件配置数据
TUNING.MUKUROCONFIG = {
    max_spiritual_energy = GetModConfigData("max_spiritual_energy"),
    space_shake = GetModConfigData("space_shake"),
    modlanguage = GetModConfigData("modlanguage"),
	commanwhell = GetModConfigData("mukuro_spellbook_key"),
}

--配置仅可在本mod中使用的全局常量
TUNING.MOD_MUKURO = {
    badge = {
        animzipname = "mukuro_badge",  --能量槽使用的动画文件包
        badgeid = "mukuro_reiryoku",    --能量槽的识别id
        mukuro_reiryoku = { --六喰的灵力所使用的组件
            max = TUNING.MUKUROCONFIG.max_spiritual_energy,  --根据配置调整最大上限
            accumulate = 10/60,  --默认基础恢复
            fullmoon = 6/60,       --满月恢复
        },
        pos ={ -125, 35, 0 },       --相对位置x,y,z(屏幕上只有x和y,所以z要为0)
        color = { 252 / 255, 39 / 255, 138 / 255, 1 }, --颜色和透明度(背景颜色要去动画里改)
    },
	mukuro_skilltree = {		--技能树

	},
    mukuro_michael = {		--封解主
        damage = 1,    --常规伤害(初始伤害)
        damagespear = 51,--戟形态伤害
        planardamage = 5,--戟形态专有的位面伤害
        range = 6,      --杖形态攻击和命中范围
        rangespear = 2, --戟形态攻击和命中范围
        skillrange = 12,--技能的最大施法距离
        skillrangedefault =  8, --技能的默认施法距离
        defaultspeed = 1.2, --常态下增加的移速
        rataibu = {     --“开”技能
            summon_rock = 6,    --召唤陨石单次消耗的灵力
            travel = TUNING.MUKUROCONFIG.max_spiritual_energy * 0.1,    --单次远传送消耗的灵力
			blink = 8,			--近距离传送消耗的灵力
            portal_left = 15,   --传送门消失的时间
        },
        seguva = {      --“闭”技能
            pack = 10,          --打包物品单次消耗的灵力
            pause = 40/60,          --暂停部分状态持续消耗的灵力
        },
        shifururu = {   --“放”技能
            lastime = 180,    --冷却时间(技能释放时开始计算)
            otherplayer = 30,  --强化其他玩家单次消耗的灵力
            time = 120,   --强化持续时间(2分钟)
            mukuro_absorb = 0.64,  --放形态六喰伤害减免倍率
            mukuro_atk = 2,     --放形态六喰攻击倍率
            mukuro_speed = 1.35, --放形态六喰移速倍率
            other_atk = 2,      --对其他玩家释放使其获得攻击倍率
            other_speed = 1.2,  --对其他玩家释放使其获得移速倍率
        },
        heresu = {      --“解”技能
            apart = 6,          --分解功能消耗的灵力
            hit_death = TUNING.MUKUROCONFIG.max_spiritual_energy * 0.3, --分解生物消耗的灵力
            lastime = 75,       --分解生物所需的冷却时间(技能释放时开始计算)
            reduceHp = 100,     --被分解的生物每秒扣除的血量
            duration = 60,		--被分解生物身上扣血buff持续的时间
            apart_cooltime = 5, --使用分解物品功能所需的冷却时间
        }
    },
    mukuro_eloah = {	--神威灵装·六番
        absorb = 0.85,   --基础防御百分比
        maxcondition = 912,    --灵装的耐久值
        spaborb = 20,   --位面防御
        recoverreiryouku = 6/60,    --提供的灵力恢复
        dappnerss = 6/60,       --提供的理智恢复
        speed = 1.2,     --增强的移动速度(百分比)
        pickchance = 0.35,   --放入灵/反灵结晶时双倍收获的概率
    },
    ANTICRYSTAL_DROP = 0.15, --反灵结晶掉落概率
    CRYSTALS_DELTA = 100,    --灵/反灵 结晶食用后恢复的灵力
	STARDUST = {			--星尘结晶
		workable_mine = 6,	--星尘晶矿可被工作的次数
		refresh_days = 16,				--刷新周期（天）
		count_min = 1,					--每个区域（分组）的目标数量下限
		count_max = 6,					--上限
		points_per_node = 12,			--每个片区一次取多少个候选点
		max_attempts = 40,				--单块矿最多尝试多少次（每次都会换片区重新取坐标）
		clear_radius = 2,				--落点半径范围内不能有任何实体
		structure_radius = 20,			--落点半径范围内不能有建筑/墙
		player_radius = 30,				--落点半径范围内不能有玩家
		debug = false,					--true 时打印每次刷新的结果，正式发布再关
		regions = {--区域表
			{
				name = "Badlands",			--龙蝇荒漠
				task_patterns = { "^Badlands$" },
				exclude_index_patterns = { "^COVE_" },	--排除海洋节点
				exclude_room_patterns = { "Blank", "Empty_Cove" },	--排除掉不想要的房间区域
				count_min = nil,		--按照分区单独设置，为nil或不填时则用统一的count_min
				count_max = nil,		--按照分区单独设置，为nil或不填时则用统一的count_max
			},
			{
				name = "Mosaic",		--陨石区（大概）
				task_patterns = { "^Dig that rock$" },
				room_patterns = { "^Rocky$", "^BGNoise$" },
				exclude_index_patterns = { "^COVE_" },	--排除海洋节点
				exclude_room_patterns = { "Blank", "Empty_Cove" },	--排除掉不想要的房间区域
			},
			{
				name = "MoonIsland_Forest",			--月岛
				task_patterns = { "^MoonIsland_Forest$" },
				exclude_index_patterns = { "^COVE_" },
				exclude_room_patterns = { "Blank", "Empty_Cove" },
			},
		},
	},
    ZODIAC = {              --黄道十二宫系列道具
        aries = {           --白羊徽章
			fueltime = TUNING.AUTOSAVE_INTERVAL * 4,	--耐久，4天
            maxhealth = 50, --可增加的生命上限值
            hitcount = 3,   --需要叠加的攻击次数
            realdamage = 50,    --叠加成功后下一次造成的真实伤害
			drop_chance = 0.33,	--蓝图掉落概率
			drop_chance_turf = 0.9,	--地皮蓝图掉落概率
			turf_template = 45,	 --处于地皮上时提升的玩家温度，达到这个温度才停止
        },
        taurus = {          --金牛宫星石
			summon_beefalodoll = 25,	--召唤皮弗娄牛玩偶·拓尔斯消耗的饥饿值
            radius = 12,    --自动照料的半径
            fertilizer = 12, --每次照料时顺便补充的肥料倍率
            water = 100,    --每次照料时顺便补充的水分(0~100)
            cooldown = 24, 	--自动照料的间隔时长（单位：秒）
			fueltime = TUNING.AUTOSAVE_INTERVAL * 10,	--耐久，10天
        },
        aquarius = {        --宝瓶空间
            sancost = 6,    --存取物品需要花费的理智
            moisval = 10,    --开启时提升的潮湿度
        },
        cancer = {          --巨蟹安全屋
            duration_air = 30, --空调降温所需的时间(单位：秒)
			workablecount = 10,--被工作几次才会移除
			drop_chance = 1,	--蓝图掉落概率
        },
        virgo = {           --室女令牌
            costsan = 25,   --使用室女令牌所需的理智
			finiteuses = 6,	--可使用次数
			drop_chance = 0.2,--蓝图掉落概率
			disappear = 15,		--暗影仆从待机最大时长，不工作15秒就消失
        },
        gemini = {          --双子宫星石
            hshrecover = 0.5,-- 复活玩家时能恢复的三维的百分比
        },
        leo = {             --狮子宫星石
			duration = TUNING.AUTOSAVE_INTERVAL * 8,	--燃料持续时间（8天）
			fuealableprefab = {		--可以修复狮子宫星石的物品
				manrabbit_tail = 0.06,	--兔绒恢复 6%
				coontail = 0.23,		--猫尾恢复 23%
			},
			drop_chance = 0.3,	--蓝图掉落概率
        },
		libra = {			--天秤转化台
			transtime = 40,	--物品转换所需的时间
		},
		scorpio = {			--天蝎长弓
			drop_chance = 0.5,		--蓝图掉落概率
			defaultdamage = 23,		--攻击伤害
			defaultrange = 10,		--攻击范围
			finiteuses = 300,		--武器可攻击次数
			toxintime = 10,			--毒buff持续时间
			toxinbuff_damage = 5,	--毒buff伤害（单层）
			maxcount = 4,			--毒buff最多叠加的层数
			fragiletime = 10,		--易伤buff持续时间
			fragile = 0.1,			--易伤buff减少的防御百分比
		},
		sagittarius = {		--人马宫星石
			maxuse = 6,				--“贤者指引”最大使用次数
			read_sanity = 15,		--阅读消耗的理智
			range = 8,				--生效范围（半径）
			drop_chance = 1,		--”贤者指引“蓝图掉落概率
		},
		capricorn = {		--摩羯宫星石
			duration = TUNING.AUTOSAVE_INTERVAL,	--佩戴时长：1 天
			moi = 2/3,				--游泳时每秒上升的潮湿值
			mul = 0.5,				--疯狂光环转化效率
			drop_chance = 1,		--蓝图掉落概率
		},
		pisces = {			--双鱼宫星石
			finiteuses = 3,			--可使用次数
			timedone = 20,			--传送门可存在的时间
		}
    }

}

--巨蟹安全屋建造材料：月岩*18， 饼干切割机壳*10，木地板*8， 牛毛*15
CONSTRUCTION_PLANS["mukuro_zodiac_cancer"] = {  Ingredient("moonrocknugget", 18),  Ingredient("cookiecuttershell", 10), Ingredient("turf_woodfloor", 8),  Ingredient("beefalowool", 15),   }