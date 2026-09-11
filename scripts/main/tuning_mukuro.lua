-- 选人界面三围显示
TUNING.MUKURO_HEALTH = 150
TUNING.MUKURO_HUNGER = 150
TUNING.MUKURO_SANITY = 150

--选人界面初始物品显示
--TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.MUKURO = { "mukuro_michael" }
----加载自设初始物品
--TUNING.STARTING_ITEM_IMAGE_OVERRIDE["mukuro_michael"] = {
--    atlas = "images/inventoryimages/mukuro_michael.xml",
--    image = "mukuro_michael.tex",
--}

--获取配置文件配置数据
GLOBAL.TUNING.MUKUROCONFIG = {
    max_spiritual_energy = GetModConfigData("max_spiritual_energy") or 100,
    space_shake = GetModConfigData("space_shake"),
    modlanguage = GetModConfigData("modlanguage"),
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
        color = { 255 / 255, 105 / 255, 180 / 255, 1 }, --颜色和透明度(背景颜色要去动画里改)
    },
    mukuro_michael = {
        damage = 51,    --常规伤害
        damagespear = 64,--戟形态伤害
        range = 8,      --杖形态攻击和命中范围
        rangespear = 2, --戟形态攻击和命中范围
        skillrange = 12,--技能的施法距离
        skillrangedefault =  8, --技能的默认施法距离
        defaultspeed = 1.2, --常态下增加的移速
        rataibu = {     --“开”技能
            summon_rock = 6,    --召唤陨石单次消耗的灵力
            travel = TUNING.MUKUROCONFIG.max_spiritual_energy * 0.1,    --单次传送消耗的灵力
        },
        seguva = {      --“闭”技能
            pack = 10,          --打包物品单次消耗的灵力
            pause = 1,          --暂停三维消耗的灵力(60/60)
        },
        shifururu = {   --“放”技能
            lastime = TUNING.TOTAL_DAY_TIME * 0.5,    --冷却时间
            otherplayer = 30,  --强化其他玩家单次消耗的灵力
            time = 180,   --强化持续时间(3分钟)
            mukuro_absorb = 0.64,  --放形态六喰伤害减免倍率
            mukuro_atk = 2,     --放形态六喰攻击倍率
            mukuro_speed = 1.35, --放形态六喰移速倍率
            other_atk = 2,      --对其他玩家释放使其获得攻击倍率
            other_speed = 1.2,  --对其他玩家释放使其获得移速倍率
        },
        heresu = {      --“解”技能
            apart = 6,          --分解功能消耗的灵力
            hit_death = TUNING.MUKUROCONFIG.max_spiritual_energy * 0.3, --强制击杀消耗的灵力
            lastime = 50,       --使用强制击杀所需的冷却时间
            apart_cooltime = 5, --使用分解物品功能所需的冷却时间
        }
    },
    mukuro_eloah = {
        absorb = 0.6,   --基础防御百分比
        spaborb = 20,   --位面防御
        recoverreiryouku = 6/60,    --提供的灵力恢复
        dappnerss = 6/60,       --提供的理智恢复
        speed = 1.2,     --增强的移动速度(百分比)
    },
    ANTICRYSTAL_DROP = 0.15, --反灵结晶掉落概率
    CRYSTALS_DELTA = 100,    --灵/反灵 结晶食用后恢复的灵力
}