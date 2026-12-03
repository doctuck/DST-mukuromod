--By machine translation
return {
    ACTIONFAIL =    --动作失败台词
    {
        GENERIC =    --通用，未知动作失败
        {
            ITEMMIMIC = "Hmm... this doesn't seem right...",              --物品模拟
        },
        ACTIVATE =     --激活某东西
        {
            LOCKED_GATE = "Need a key",           --远古大门缺少钥匙
            HOSTBUSY = "I'll come back when it's free",                   --被激活的对象或服务器处于繁忙
            EMPTY_CATCOONDEN = "There's nothing inside",                  --洗劫浣猫的空心树桩失败
            MANNEQUIN_EQUIPSWAPFAILED = "It doesn't fit",                 --给假人穿戴不适合的装备时
            PILLOWFIGHT_NO_HANDPILLOW = "Hmm... can't play pillow fight", --玩枕头大战但是手里没有枕头(兔人之年活动)
        },
        ATTUNE =    --不舒服
        {
            NOHEALTH = "It hurts...",             --制造肉雕像、告密的心等各种原因导致血量大幅减少
        },
        BATHBOMB =    --沐浴球相关的
        {
            GLASSED = "Covered in glass...",      --想把沐浴球扔到结晶状态的温泉上时
            ALREADY_BOMBED = "Someone already did that.",                 --想把沐浴球扔到沸腾中的温泉上时
        },
        BUILD =   --构建
        {
            MOUNTED = "I need to get down first.",     --骑乘状态构建失败
            HASPET = "I can only have one...",    --雇佣宠物失败(已经有一个宠物了)
            TICOON = "More isn't always better...",    --构建大虎失败(浣猫之年, 只能雇佣一只大虎)
            BUSY_STATION = "Wait a moment...",    --(暂无注释)
        },
        CHANGEIN =   --换装
        {
            GENERIC = "Can't change clothes now", --换装失败
            BURNING = "It's on fire! Who did this?",   --换装失败-着火了
            INUSE = "I'll wait",                  --衣橱有人占用
        },
        COMPARE_WEIGHABLE =    --称重
        {
            FISH_TOO_SMALL = "It's too small",    --称的物体太小
            OVERSIZEDVEGGIES_TOO_SMALL = "It's not heavy enough",         --没达到重量要求
        },
        CONSTRUCT =    --建筑相关
        {
            INUSE = "Wait a moment...",           --建筑正在被使用
            NOTALLOWED = "Wrong place",           --建筑不允许放置
            EMPTY = "What can I put?",            --没有东西用来建造
            MISMATCH = "Wrong method",            --升级套件错误（好像用不到）
            NOTREADY = "Wait a moment...",        --建筑正在搭建的过程中
        },
        COOK =    --烹饪
        {
            GENERIC = "I can't do it",            --烹饪开锅失败
            INUSE = "Let others go first...",     --烹饪开锅失败, 因为其他人正在使用
            TOOFAR = "Can't reach that pot",      --距离太远导致开锅失败
        },
        DEPLOY =     --部署
        {
            HERMITCRAB_RELOCATE = "Try another way",   --安放“珍珠”的家
        },
        DISMANTLE =   --拆解（分解法杖动作？）
        {
            COOKING = "I can't do that",          --烹饪中
            INUSE = "I can wait.",                --有人占用
            NOTEMPTY = "Clean it first",          --(暂无注释)
        },
        DRAW =
        {
            NOIMAGE = "I'll have to ask Miss Nia to draw it",               --画图缺乏图像
        },
        FILL_OCEAN =     --给水壶装海水时
        {
            UNSUITABLE_FOR_PLANTS = "Plants don't seem to like this water", --水壶一般情况下似乎也没法装海水
        },
        FISH_OCEAN =    --海里钓鱼
        {
            TOODEEP = "This rod isn't for sea fishing",  --用非海钓竿在海里钓鱼时
        },
        OCEAN_FISHING_POND =   --池塘钓鱼
        {
            WRONGGEAR = "This rod isn't for pond fishing",                  --用非淡水钓竿在池塘钓鱼时
        },
        GIVE =     --给予
        {
            GENERIC = "I can't do that...",         --给予动作失败(比如把胡萝卜给兔洞过多时)
            DEAD = "It doesn't want this",          --给予(目标死亡)
            SLEEPING = "It's sleeping...",          --给予(目标睡觉)
            BUSY = "Can't take things while busy",  --给予(目标正忙)
            ABIGAILHEART = "You don't want it...",  --给阿比盖尔 救赎之心 失败
            GHOSTHEART = "It doesn't seem to work...",   --给鬼魂 救赎之心 失败
            NOTGEM = "Hmm? You want a gem?",        --给的不是宝石
            WRONGGEM = "Maybe I should try another",     --给错了宝石
            NOTSTAFF = "Hmm, what do you seek?",    --给月石祭坛的物品不是法杖
            MUSHROOMFARM_NEEDSSHROOM = "Need a mushroom",                   --蘑菇农场需要蘑菇
            MUSHROOMFARM_NEEDSLOG = "Need some strange wood",               --蘑菇农场需要活木
            SLOTFULL = "I can start now",           --已经放了材料后, 想再给雕刻台一个材料
            FOODFULL = "Enough...",                 --(暂无注释)
            NOTDISH = "I should give something more suitable",              --用不合适的食物供奉神龛
            DUPLICATE = "Already recorded",         --给雕刻桌已经学习过的图纸
            NOTSCULPTABLE = "I don't think so...",  --给陶艺圆盘的东西不对
            CANTSHADOWREVIVE = "It's not ready yet",     --中庭仍在CD
            WRONGSHADOWFORM = "Hmm, I did something strange",               --乱搭骨架
            NOMOON = "Even with it, I can't return to the sky",             --在洞穴里试图消耗月岩雕像使用天体传送门
            PIGKINGGAME_MESSY = "Not enough space, I can't perform",        --猪王旁边有建筑, 不能开始抢元宝
            PIGKINGGAME_DANGER = "Who dares to disturb me?!",               --危险, 不能开始抢元宝
            PIGKINGGAME_TOOLATE = "Too late, I need to go watch the stars", --不是白天, 不能开始抢元宝
            NOGENERATORSKILL = "I don't know this skill",                   --没有发电机技能
            MUSHROOMFARM_NOMOONALLOWED = "Not the right time",              --蘑菇农场处于不适合种植蘑菇阶段
            CARNIVALGAME_INVALID_ITEM = "Hmm, what do you seek?",           --鸦年华游戏, 给予无效物品(鸦年华)
            CARNIVALGAME_ALREADY_PLAYING = "Hmm? Looks interesting.",       --鸦年华游戏已经开始了, 别人正在游玩(鸦年华)
            TERRARIUM_COOLDOWN = "Wait for the tree to grow",               --给礼物树挂东西(冬季盛宴)
            QUEENBUSY = "You want to refuse me?",   --猴子女王正在忙碌, 无法给予香蕉
        },
        GIVE_TACKLESKETCH =   --给予广告(广告的功能和稀有蓝图差不多)
        {
            DUPLICATE = "I've seen this",           --给予重复的广告
        },
        GIVETOPLAYER =    --给予玩家物品
        {
            DEAD = "A departed soul cannot accept gifts",                   --给死去的玩家物品
            FULL = "Not enough pocket space",       --被给予的玩家物品栏满了
            SLEEPING = "I'll quietly put it beside them",                   --给于正在睡觉的玩家物品
            BUSY = "Wait for the right time.",      --给于正在忙碌的玩家物品
        },
        GIVEALLTOPLAYER =      --给予玩家一组物品
        {
            FULL = "Not enough pocket space",       --被给予的玩家物品栏满了
            DEAD = "A departed soul cannot accept gifts",                   --给死去的玩家物品
            SLEEPING = "I'll quietly put it beside them",                   --给于正在睡觉的玩家物品
            BUSY = "Wait for the right time.",      --给于正在忙碌的玩家物品
        },
        HARVEST =      --收集wx78的无人机中的信息
        {
            DOER_ISNT_MODULE_OWNER = "I can't do it...", --不是wx78
        },
        HEAL =     --鱼人的治疗物品
        {
            NOT_MERM = "I don't need it",           --目标不是鱼人
        },
        HITCHUP = --栓牛
        {
            NEEDBEEF = "Need to find a beefalo",    --没有牛
            NEEDBEEF_CLOSER = "I can send it over with my spear",           --牛离得太远了
            BEEF_HITCHED = "No need to repeat",     --已经栓好了, 不用再重复
            INMOOD = "If you don't behave, I'll seal you away",             --牛在抵抗, 不想被栓住
        },
        LOWER_SAIL_FAIL = --降帆失败
        {
            "Wrong method",
            "I need to learn this later",
            "Try again",
        },
        MARK =     --戴面具
        {
            ALREADY_MARKED = "I've chosen already",           --已经佩戴好了
            NOT_PARTICIPANT = "I'll take the next round",     --
        },
        MOUNT =--骑乘
        {
            TARGETINCOMBAT = "Angry mood", --牛生气了, 无法骑乘 （或者坐骑牛处于战斗状态且没有装备战鞍）
            INUSE = "Someone's on it",     --已经有人在骑乘（两个玩家一般情况下无法骑乘同一头皮弗娄牛）
            SLEEPING = "Shouldn't disturb anyone sleeping",   --皮弗娄牛睡觉中, 无法骑乘
        },
        OPEN_CRAFTING =               --打开制作栏
        {
            PROFESSIONALCHEF = "I'm not a professional chef", --打开沃利的制作栏(不清楚指的是哪个)
            SHADOWMAGIC = "Better not",    --打开暗影魔法栏失败
        },
        PICK = --挑挑拣拣
        {
            NOTHING_INSIDE = "There's nothing...",
            STUCK = "Stuck, let me use my spear to help",
        },
        PICKUP =--拾取
        {
            RESTRICTION = "No... I don't want that...", --捡起错误的武器(熔炉模式)
            INUSE = "Someone got there before me.",     --捡起已经打开的容器(熔炉模式)
            NOTMINE_YOTC =
            {
                "It... doesn't seem to like me.",                  --(暂无注释)
                "It's not mine, I can't take it.",                 --(暂无注释)
            },
            FULL_OF_CURSES = "A cursed item, better dismantle it", --没捡起受诅咒物品
        },
        PLANTREGISTRY_RESEARCH_FAIL = --植物登记失败
        {
            GENERIC = "I already know this",
            FERTILIZER = "I already know this",
        },
        POUR_WATER =     --把水倒掉
        {
            OUT_OF_WATER = "No water left", --水壶没水
        },
        POUR_WATER_GROUNDTILE =    --水倒在地板上
        {
            OUT_OF_WATER = "No water left",
        },
        REPAIR =         --修复
        {
            WRONGPIECE = "Hmm... should try a different way",         --化石骨架拼接错误
        },
        REPLATE =      --填充
        {
            MISMATCH = "This dish doesn't belong in this container.", --换盘子换错了 比如用碗换碟子(暴食)
            SAMEDISH = "I've already plated it.",  --换盘子已经换了(暴食)
        },
        ROW_FAIL =     --划浆方式错误
        {
            BAD_TIMING0 = "Bad timing!",
            BAD_TIMING1 = "Rowing is hard...",
            BAD_TIMING2 = "My spear can take me anywhere",
        },
        RUMMAGE =     --翻找
        {
            GENERIC = "I can't do it",     --打开箱子失败
            INUSE = "I should wait",       --打开箱子 正在使用
            NOTMASTERCHEF = "It doesn't belong to me.",            --翻找大厨沃利的箱子
            NOTAMERM = "There's always a way to get it out",       --鱼人部落附近随机刷新的箱子
            NOTSOULJARHANDLER = "Hmm?",    --翻沃托克斯箱子时
            RESTRICTED = "I don't care",   --没有权限
        },
        SADDLE =       --上鞍
        {
            TARGETINCOMBAT = "It needs to calm down",              --给战斗状态的牛上鞍
        },
        SHAVE =       --剃牛毛
        {
            AWAKEBEEFALO = "Better come at night",                 --给醒着的牛刮毛
            GENERIC = "Can't just cut hair randomly",              --刮牛毛失败
            NOBITS = "No hair left...",    --给没毛的牛刮毛
            SOMEONEELSESBEEFALO = "Someone else is better suited", --给其他玩家的牛刮毛失败
        },
        START_CARRAT_RACE =
        {
            NO_RACERS = "I need to find some carrats...",    --(暂无注释)
        },
        STORE =       --存东西
        {
            GENERIC = "Can't fit any more.",                 --存放东西失败
            NOTALLOWED = "Can't put things here",            --容器限制导致东西放不进去
            INUSE = "It's occupied again...",                --别人正在用箱子
            NOTMASTERCHEF = "It doesn't belong to me.",      --沃利存东西的?
            NOTSOULJARHANDLER = "It can't hold what I have", --沃托克斯箱子
            RESTRICTED = "I can't do that...",               --没有权限
        },
        TEACH =    --学习蓝图
        {
            --Recipes/Teacher
            KNOWN = "I already know this.",   --学习已经知道的蓝图
            CANTLEARN = "Hmm... this knowledge is too profound", --学习无法学习的蓝图
            WRONGWORLD = "It doesn't belong to this world",      --学习另外一个世界的地图
            --Likely trying to read messagebottle treasure map in caves
            MESSAGEBOTTLEMANAGER_NOT_FOUND = "No point reading it here", --尝试在洞穴中读漂流瓶里的信
            -- Likely trying to read stash map  in world without stash(可能是尝试在没有沉底宝箱的世界中读取沉底宝箱地图)
            STASH_MAP_NOT_FOUND = "There's nothing on the map",
        },
        UNLOCK = --开锁
        {
            WRONGKEY = "I can't do it with bare hands",
        },
        USEITEMON = --对物品使用另一物品
        {
            GENERIC = "What's the use? I don't understand.",

            --construction is PREFABNAME_REASON
            --BEEF_BELL_INVALID_TARGET = "I couldn't possibly!",
            --BEEF_BELL_ALREADY_USED = "This beefalo already belongs to someone else.",
            --BEEF_BELL_HAS_BEEF_ALREADY = "I don't need a whole herd.",

            --NOT_MINE = "This belongs to someone else.",

            CANNOT_FIX_DRONE = "Your life is ending, I can't do anything", --试图对黄莺使用陀螺传导核心
        },
        USEKLAUSSACKKEY =     --使用钥匙开赃物袋
        {
            WRONGKEY = "Try using my spear.",  --开赃物袋使用错误的钥匙
            KLAUS = "Unreasonable, try my spear.",                --克劳斯钥匙
            QUAGMIRE_WRONGKEY = "There should be another key",    --(暂无注释)
        },
        WRAPBUNDLE =     --使用打包纸
        {
            EMPTY = "Wrap air? I don't understand.",              --打包纸是空的
        },
        WRITE =
        {
            GENERIC = "Can't write, why?",              --写字失败
            INUSE = "Someone is writing.",              --写字 正在使用中
        },
        CARVEPUMPKIN =        --雕刻南瓜
        {
            INUSE = "Watching others work is also fun", --被占用时
            BURNING = "Again with the fire...",         --被火烧着时
        },
        DECORATESNOWMAN =    --装饰雪人
        {
            INUSE = "Someone's doing it",               --被占用时
            HASHAT = "Already decorated",               --已经被装饰过了
            STACKEDTOOHIGH = "It's too tall! ",         --堆得太高, 放不上去
            MELTING = "The snowman is melting...",      --快融化了, 无法放装饰
        },
        MICHAEL_RATAIBU_TP =       --动作MICHAEL_RATAIBU_TP
        {
            GENERIC = "Can't teleport",
            UNSAFE = "There Unsafe",
            NOREIRYOKU = "Not enough spirit energy",
        },
        CASTAOE = {     --施法
            GENERIC = "I can't do it.",
            NOREIRYOKU = "Not enough spirit energy.",
            NOITEM = "Nothing at all.",
            COOLDOWN = "Please wait a little longer",
            NOELOAH = "I should put on \"Spirit_Gear·eloah\" first",
        },
		CHARGE_FROM =	--尝试用避雷针充电
        {
            NOT_ENOUGH_CHARGE = "I can't use the electricity from this.",
            CHARGE_FULL = "It is surprisingly effective!",
        },
        CHAI_BUNDLE = { --动作CHAI_BUNDLE失败语音
            GENERIC = "I can't do it",
            NOITEM = "It's empty inside",
        },
    },
    ANNOUNCE_CANNOT_BUILD = --无法制作
    {
        NO_INGREDIENTS = "Not enough materials", --缺少材料
        NO_TECH = "Need a better workbench", --没有对应科技
        NO_STATION = "I can't do this right now", --没有停下来(人物要停下来才能制作东西)
    },
	ANNOUNCE_MUKURO_RATAIBU_PORTAL = "I go wherever I want",	--封解主传送出来时的语音
    ACTIONFAIL_GENERIC = "There's always something elf can't do", --动作失败的通用语音
    ANNOUNCE_BOAT_LEAK = "The boat is leaking", --船漏水
    ANNOUNCE_BOAT_SINK = "Time to use my spear to leave", --船即将沉没
    ANNOUNCE_DIG_DISEASE_WARNING = "...", --挖起生病的植物
    ANNOUNCE_PICK_DISEASE_WARNING = "This plant is sick", --采集生病的植物
    ANNOUNCE_MOUNT_LOWHEALTH = "The beefalo can't hold on", --牛血量过低
    ANNOUNCE_BEES = "I shouldn't have provoked the bees", --被蜜蜂蛰
    ANNOUNCE_BOOMERANG = "Hmmph", --被回旋镖打中
    ANNOUNCE_CHARLIE = "Who's there?! ", --查理即将攻击
    ANNOUNCE_CHARLIE_ATTACK = "Hiss~!", --被查理攻击
    ANNOUNCE_COLD = "I'm so cold!", --过冷
    ANNOUNCE_HOT = "I'm so hot!", --过热
    ANNOUNCE_CRAFTING_FAIL = "Not enough materials", --缺少素材制作失败
    ANNOUNCE_DEERCLOPS = "The enemy I face is dangerous", --boss来袭
    ANNOUNCE_CAVEIN = "Earthquake", --地震了（洞穴中）
    ANNOUNCE_PREFALLINVOID = "Oh no!", --跌落虚空

    ANNOUNCE_ANTLION_SINKHOLE = --蚁狮地震
    {
        "Tremors from underground",
        "The ground is collapsing, none of my business.",
        "Another spacequake?",
    },
    ANNOUNCE_ANTLION_TRIBUTE = --给蚁狮上供
    {
        "A gift...",
        "Please accept this offering",
        "Hmph, as long as you're happy",
    },
    ANNOUNCE_SACREDCHEST_YES  = "It accepts me",              --远古宝箱物品正确给出蓝图
    ANNOUNCE_SACREDCHEST_NO = "Try again.",                 --远古宝箱给予物品错误
    ANNOUNCE_DUSK = "The setting sun is beautiful, but twilight is near.", --进入黄昏
    ANNOUNCE_EAT =
    {
        GENERIC = "Delicious",              --吃东西
        PAINFUL = "This isn't food.",       --吃到会扣除生命值的食物
        SPOILED = "Ugh, tastes terrible...", --吃腐烂食物
        STALE = "Hmm…I don't really feel like eating food that's not fresh.", --吃黄色即将变红的食物
        INVALID = "Why would I eat this?",  --拒吃
        YUCKY = "My stomach feels bad",     --吃红色快要腐烂的食物
        PREPARED = "Very tasty food"        --吃到带有"好东西"标签的食物(似乎只有沃利能够触发这句语音)
    },
    ANNOUNCE_ENCUMBERED = --搬运雕像、可疑的大理石等重物
    {
        "I can do it! ",
        "Such heavy load, limited by human strength",
        "Compared to a meteor, which is heavier?",
        "...huff...",
        "I don't want to carry this, let me use my spear",
        "I don't want to carry this, let me use my spear",
        "Take a rest",
        "Don't worry... I can do it...",
        "...",
    },
    ANNOUNCE_ATRIUM_DESTABILIZING =
    {
        "Who's coming out?",            --中庭击杀boss后即将刷新
        "Something is about to lose control", --中庭震动
        "It's not safe here",           --中庭击杀boss后即将刷新
    },

    ANNOUNCE_RUINS_RESET = "They're back...",         --地下重置
    ANNOUNCE_SNARED = "Trying to trap me?",      --被远古织影者的骨笼困住
    ANNOUNCE_SNARED_IVY = "Don't mess around",       --被刺针旋花的缠绕根须困住
    ANNOUNCE_REPELLED = "That's a territory? No...", --织影者保护状态
    ANNOUNCE_ENTER_DARK = "Empty as space",          --进入黑暗
    ANNOUNCE_ENTER_LIGHT = "Light, how dazzling",     --进入光源
    ANNOUNCE_HOUNDS = "Hounds are coming",       --猎犬将至
    ANNOUNCE_WORMS = "Something underground is approaching", --蠕虫袭击
    ANNOUNCE_WORMS_BOSS = "Something huge underground", --巨大洞穴蠕虫袭击
    ANNOUNCE_ACIDBATS = "Bats are coming",         --洞穴世界酸雨时, 蝙蝠袭击
    ANNOUNCE_HUNGRY = "Hmm...I'm hungry...",        --饥饿度低于33.3%
    ANNOUNCE_HUNT_BEAST_NEARBY = "Very close",              --即将找到野兽
    ANNOUNCE_HUNT_LOST_TRAIL = "The trail is lost...",    --猎物（大象脚印丢失）
    ANNOUNCE_HUNT_LOST_TRAIL_SPRING = "The trail is lost...",    --大猎物丢失踪迹
    ANNOUNCE_HUNT_START_FORK = "Continuing might be dangerous", --脚印分支, 说明是座狼或钢羊分支
    ANNOUNCE_HUNT_SUCCESSFUL_FORK = "Hunt successful.",        --座狼或钢羊战斗胜利
    ANNOUNCE_HUNT_WRONG_FORK = "Something seems to be watching me", --差点发现座狼或钢羊
    ANNOUNCE_HUNT_AVOID_FORK = "A safe creature",         --脚印分支, 普通分支
    ANNOUNCE_INV_FULL = "It's full.",              --身上的物品满了
    ANNOUNCE_KNOCKEDOUT = "Hmm? Good morning~",      --从催眠中醒来
    --ANNOUNCE_LOWRESEARCH = "学到了东西",		--(这条似乎已经是废案)
    ANNOUNCE_MOSQUITOS  = "Annoying mosquitoes",     --被蚊子咬
    ANNOUNCE_NOWARDROBEONFIRE = "It's on fire",            --橱柜着火
    ANNOUNCE_NODANGERGIFT = "No time to open gifts, danger around.", --周围有危险的情况下打开礼物
    ANNOUNCE_NOMOUNTEDGIFT = "Maybe I should get down first...", --骑牛的时候打开礼物
    ANNOUNCE_NODANGERSLEEP = "Someone doesn't want me to sleep", --危险, 不能睡觉
    ANNOUNCE_NODAYSLEEP = "Sleeping in daytime",     --白天睡帐篷
    ANNOUNCE_NODAYSLEEP_CAVE = "Hmm...",                  --洞穴里白天睡帐篷
    ANNOUNCE_NOHUNGERSLEEP = "Can't sleep hungry",      --饿了无法睡觉
    ANNOUNCE_NOSLEEPONFIRE = "It's on fire, can't sleep", --营帐着火无法睡觉
    ANNOUNCE_NODANGERSIESTA = "Someone doesn't want me to sleep", --危险, 不能午睡
    ANNOUNCE_NONIGHTSIESTA = "Maybe this place is better for a nap,But not right now", --夜晚试图睡凉棚
    ANNOUNCE_NONIGHTSIESTA_CAVE = "Just a little rest... no, it's too dangerous.",		--在洞穴里夜晚试图睡凉棚
    ANNOUNCE_NOHUNGERSIESTA = "Can't nap hungry",        --饱度不足无法午睡
    ANNOUNCE_PECKED = "Even an animal, unforgivable", --被小高鸟啄
    ANNOUNCE_QUAKE = "Earthquake or spacequake?", --地震
    ANNOUNCE_RESEARCH = "I now know more about this world.", --(暂无注释)
    ANNOUNCE_SHELTER = "Temporarily under the tree to avoid rain", --下雨天躲树下
    ANNOUNCE_THORNS = "Just a small scratch",    --玫瑰、仙人掌、荆棘扎手
    ANNOUNCE_BURNT = "At least my hair isn't burnt", --扑灭刚点燃的物品
    ANNOUNCE_TORCH_OUT = "The torch burned out",    --火把用完了
    ANNOUNCE_THURIBLE_OUT = "The furnace is out",      --暗影香炉燃尽
    ANNOUNCE_FAN_OUT = "The wind stopped",        --小风车停了
    ANNOUNCE_COMPASS_OUT = "The compass is broken",   --指南针用完了
    ANNOUNCE_TRAP_WENT_OFF = "Who set up this ambush?", --触发陷阱（例如冬季陷阱）
    ANNOUNCE_UNIMPLEMENTED = "I don't think it's finished yet", --(暂无注释)
    ANNOUNCE_WORMHOLE = "Not as good as my spear.", --跳虫洞出来时
    --ANNOUNCE_WORMHOLE_SAMESPOT = "only_used_by_winona",
    --ANNOUNCE_TOWNPORTALTELEPORT = "",      --豪华传送
    ANNOUNCE_CANFIX = "There's still a chance to repair", --发现墙壁可以修理
    ANNOUNCE_ACCOMPLISHMENT = "I will try harder",       --获得成就(似乎是没被调用的废案)
    ANNOUNCE_ACCOMPLISHMENT_DONE = "One day, this too will be forgotten.", --检查已获得成就(似乎是没被调用的废案)
    ANNOUNCE_INSUFFICIENTFERTILIZER = "It needs more fertilizer.", --土地肥力不足
    ANNOUNCE_TOOL_SLIP = "Slipped",     --工具脱手滑出
    ANNOUNCE_LIGHTNING_DAMAGE_AVOIDED = "Lightning in the night sky", --闪电
    ANNOUNCE_TOADESCAPING = "Escaping",                --蟾蜍正在逃跑
    ANNOUNCE_TOADESCAPED = "Escaped",                 --蟾蜍逃走了
    ANNOUNCE_DAMP = "Got wet",                 --潮湿（1级）
    ANNOUNCE_WET = "A bit wet",               --潮湿（2级）
    ANNOUNCE_WETTER = "My hair is heavy and wet.", --潮湿（3级）
    ANNOUNCE_SOAKED = "Soaked through",          --潮湿（4级）
    ANNOUNCE_WASHED_ASHORE = "That was close...",       --被冲上岸(落水后到岸上)
    ANNOUNCE_DESPAWN = "Where am I going...",     --使用月岩雕像换人
    ANNOUNCE_BECOMEGHOST = "Have I... done wrong again...", --变成鬼魂
    ANNOUNCE_GHOSTDRAIN = "What's that sound...",    --队友死亡掉san
    ANNOUNCE_PETRIFED_TREES = "What's moving... the trees?", --石化树发出动静时
    ANNOUNCE_KLAUS_ENRAGE = "Angry mood.",             --克劳斯被激怒（杀死了鹿）
    ANNOUNCE_KLAUS_UNCHAINED = "Its chains are broken.",  --克劳斯-未上锁的（克劳斯即将复活进入二阶段）
    ANNOUNCE_KLAUS_CALLFORHELP = "You're also here to disturb me?", --克劳斯召唤小偷
    ANNOUNCE_MOONALTAR_MINE=    --在月岛挖掘天体祭坛的三个零件
    {
        GLASS_MED = "There's something inside.",     --开始挖掘月岛的特殊月岩矿(天体祭坛底座)
        GLASS_LOW = "Almost dug out",           --即将挖掘出
        GLASS_REVEAL = "Phew, success",         --挖掘结束
        IDOL_MED = "There's something inside.", --开始挖掘月岛的特殊月岩矿(天体祭坛雕像)
        IDOL_LOW = "Almost dug out",            --即将挖掘出
        IDOL_REVEAL = "Phew, success",          --挖掘结束
        SEED_MED = "There's something inside.", --开始挖掘月岛的特殊月岩矿(天体祭坛宝球)
        SEED_LOW = "Almost dug out",            --即将挖掘出
        SEED_REVEAL = "Phew, success",          --挖掘结束
    },

    --hallowed nights(万圣夜活动)
    ANNOUNCE_SPOOKED = "Ahh!! ", --被吓到(万圣夜活动)
    ANNOUNCE_BRAVERY_POTION = "Endless courage", --喝下恐惧实验产出的药剂(疯狂科学家实验室)
    ANNOUNCE_MOONPOTION_FAILED = "Experiment failed", --月亮实验失败(疯狂科学家实验室)

    --winter's feast(冬季盛宴)
    ANNOUNCE_EATING_NOT_FEASTING = "Very memorable scene",        --周围有人在吃冬季盛宴食物, 但自己没在吃
    ANNOUNCE_WINTERS_FEAST_BUFF = "This feeling, so warm",       --吃冬季盛宴食物获得buff
    ANNOUNCE_IS_FEASTING = "Somewhat unreal...",          --吃冬季盛宴食物时
    ANNOUNCE_WINTERS_FEAST_BUFF_OVER = "The end is for the next beginning", --冬季盛宴食物buff结束

    --lavaarena event(熔炉模式)
    ANNOUNCE_REVIVING_CORPSE = "Come back to life, please...", --复活玩家尸体(熔炉)
    ANNOUNCE_REVIVED_OTHER_CORPSE = "Come back to life, please...", --复活其他尸体(熔炉)
    ANNOUNCE_REVIVED_FROM_CORPSE = "Thank you...",        --被复活(熔炉)

    ANNOUNCE_FLARE_SEEN = "A signal from whom?", --(暂无注释)
    ANNOUNCE_OCEAN_SILHOUETTE_INCOMING = "Trouble is coming.",  --(暂无注释)

    --quagmire event(暴食模式)
    QUAGMIRE_ANNOUNCE_NOTRECIPE = "These can't be used for cooking.", --(暂无注释)
    QUAGMIRE_ANNOUNCE_MEALBURNT = "Seems a bit burnt...",  --(暂无注释)
    QUAGMIRE_ANNOUNCE_LOSE = "Failed",                --(暂无注释)
    QUAGMIRE_ANNOUNCE_WIN = "Time to go",            --(暂无注释)

    ANNOUNCE_ROYALTY = { "A very nice hat", },  --对持有锋王冠的玩家
    ANNOUNCE_ROYALTY_JOKER = { "You look very happy", }, --对持有蜂王冠(小丑皮肤)的玩家

    --吃厨师沃利给的食物获得对应buff
    ANNOUNCE_ATTACH_BUFF_ELECTRICATTACK = "My spirit power will gain special strength", --获得电附魔的攻击buff
    ANNOUNCE_ATTACH_BUFF_ATTACK = "My strength will be greater",                --攻击力提升的buff
    ANNOUNCE_ATTACH_BUFF_PLAYERABSORPTION = "Temporarily won't feel pain.",               --获得伤害减免的buff
    ANNOUNCE_ATTACH_BUFF_WORKEFFECTIVENESS = "Work becomes easier",     --获得工作效率提高的buff
    ANNOUNCE_ATTACH_BUFF_MOISTUREIMMUNITY = "Now, rain won't make me wet",                --清空潮湿度并获得保持一段时间干燥的buff
    ANNOUNCE_ATTACH_BUFF_SLEEPRESISTANCE = "More useful than coffee.",                   --获得免疫催眠的buff
    ANNOUNCE_DETACH_BUFF_ELECTRICATTACK = "Back to normal",     --电附魔buff消失
    ANNOUNCE_DETACH_BUFF_ATTACK = "Hmm? Restored.",     --攻击提升的buff消失
    ANNOUNCE_DETACH_BUFF_PLAYERABSORPTION = "Damage reduction is gone",                   --伤害减免的buff消失
    ANNOUNCE_DETACH_BUFF_WORKEFFECTIVENESS = "Too much work, I'm a bit tired",             --工作效率提高的buff消失
    ANNOUNCE_DETACH_BUFF_MOISTUREIMMUNITY = "Back to normal",     --干燥buff消失
    ANNOUNCE_DETACH_BUFF_SLEEPRESISTANCE = "I'm a bit sleepy",   --免疫催眠的buff消失

    --钓鱼时的语音
    ANNOUNCE_OCEANFISHING_LINESNAP = "Ah... the fish got away...", --鱼咬钩但是线断了
    ANNOUNCE_OCEANFISHING_LINETOOLOOSE = "Line is too loose.", --鱼咬钩后试图逃脱
    ANNOUNCE_OCEANFISHING_GOTAWAY = "No fish for dinner today...", --因为钓鱼技术导致鱼咬钩后依然逃脱
    ANNOUNCE_OCEANFISHING_BADCAST = "How to use this rod?", --海钓投竿失败
    ANNOUNCE_OCEANFISHING_IDLE_QUOTE = --等待鱼上钩
    {
        "Fishing needs patience",
        "It'll be done soon",
        "Hmm, waiting is a bit tiring",
        "Is my fishing method correct?",
    },

    --称重结果
    ANNOUNCE_WEIGHT = "Weight: {weight}",       --不够重
    ANNOUNCE_WEIGHT_HEAVY = "Weight: {weight}\nHeavy enough", --足够重

    ANNOUNCE_WINCH_CLAW_MISS = "Hmm? Just missed it...", --夹夹绞盘没夹上来东西
    ANNOUNCE_WINCH_CLAW_NO_ITEM = "There seems to be nothing down there", --夹夹绞盘对空处释放

    ANNOUNCE_READ_BOOK =   --读书相关
    {
        "There is gold in books",
    },

    ANNOUNCE_WEAK_RAT = "This carrat doesn't look very healthy...", --(胡萝卜鼠之年)
    ANNOUNCE_CARRAT_START_RACE = "The race starts, go! ",           --比赛开始(胡萝卜鼠之年)

    ANNOUNCE_POCKETWATCH_PORTAL = "Not as good as my spear",         --被旺达使用裂缝表传送出来后

    ANNOUNCE_ARCHIVE_NEW_KNOWLEDGE = "This is new knowledge",           --(暂无注释)
    ANNOUNCE_ARCHIVE_OLD_KNOWLEDGE = "I've learned this",               --(暂无注释)
    ANNOUNCE_ARCHIVE_NO_POWER = "It needs more energy, can spirit power work?", --(暂无注释)

    ANNOUNCE_PLANT_RESEARCHED =            --植物成长阶段, 首次观察到此阶段
    {
        "I've learned more about this plant",
    },
    ANNOUNCE_PLANT_RANDOMSEED = "I wonder what it will grow into", --检查种下的普通种子
    ANNOUNCE_FERTILIZER_RESEARCHED = "The knowledge inside... so profound",

    ANNOUNCE_FIRENETTLE_TOXIN = --被火荨麻击中后, 持续一段时间升温
    {
        "It feels like I'm on fire...",
        "I feel a bit hot inside",
    },
    ANNOUNCE_FIRENETTLE_TOXIN_DONE = "Next time I'll be careful around fire nettles", --被火荨麻击中一段时间后, 效果结束

    ANNOUNCE_TALK_TO_PLANTS =                  --与植物对话
    {
        "Grow well",
        "Good growth",
        "I'm learning about care",
        "Want to chat?",
        "Today, I met...",
    },
    ANNOUNCE_KITCOON_HIDEANDSEEK_JOIN = "A game of hide and seek", --(浣猫之年, 躲猫猫游戏)
    --(躲猫猫的其他语句懒得写了)

    --盒中泰拉
    ANNOUNCE_EYEOFTERROR_ARRIVE = "What's coming?", --激活盒中泰拉, 恐怖之眼或双子魔眼出现在身旁时
    ANNOUNCE_EYEOFTERROR_FLYBACK = "It's back again", --恐怖之眼或双子魔眼再次回来时
    ANNOUNCE_EYEOFTERROR_FLYAWAY = "That eye left", --恐怖之眼或双子魔眼离开时

    --海盗猴相关
    ANNOUNCE_CANT_ESCAPE_CURSE = "Stuck with it, troublesome...",         --无法抛弃诅咒饰品
    ANNOUNCE_MONKEY_CURSE_1 = "Seems like something bad is going to happen", --身上诅咒饰品较多时
    ANNOUNCE_MONKEY_CURSE_CHANGE = "Transformation magic? But not the seven sins...", --变成芜猴时
    ANNOUNCE_MONKEY_CURSE_CHANGEBACK = "Hmm? I'm back to normal",               --从芜猴变回来时
    ANNOUNCE_PIRATES_ARRIVE = "The horn from the sea, what does it mean?", --听到海盗猴的号角声

    ANNOUNCE_OFF_SCRIPT = "Is that how the script goes?...",

    ANNOUNCE_COZY_SLEEP = "I slept very soundly", --舒适的睡眠过后

    ANNOUNCE_TOOL_TOOWEAK = "I need a better tool.",                   --使用工具错误, 比如没使用多用斧稿挖掘绝望石柱
    ANNOUNCE_WEAPON_TOOWEAK = "I need a more suitable weapon.",          --使用武器错误, 需要更强的武器

    ANNOUNCE_LUNAR_RIFT_MAX = "Those lights give off an unsettling aura", --月亮裂隙循环, 裂隙即将生成
    ANNOUNCE_SHADOW_RIFT_MAX = "Those lights have an ominous aura",       --暗影裂隙循环,裂隙即将生成

    ANNOUNCE_SCRAPBOOK_FULL = "The scrapbook is full",                   --图鉴填满了
    ANNOUNCE_CHAIR_ON_FIRE = "It's burning...", --(暂无注释)

    ANNOUNCE_HEALINGSALVE_ACIDBUFF_DONE = "This rain is acidic, need to find shelter.", --下酸雨

    ANNOUNCE_OTTERBOAT_OUTOFSHALLOWS = "Deep sea is still too dangerous",         --试图将水獭窝的海带船划出浅海区域
    ANNOUNCE_OTTERBOAT_DENBROKEN = "Time to leave...",     --拆除水獭窝导致海带船漏水

    --ANNOUNCE_GATHER_MERM = ""   --沃特点击高级食堂海带盘可以召集鱼人, 并触发此语音

    ANNOUNCE_EXIT_GELBLOB = "My hair is so sticky... damn!",     --被恶液吐出来
    ANNOUNCE_SHADOWTHRALL_STEALTH = "Who's ambushing me?",               --被隐形的墨荒偷袭
    ANNOUNCE_RABBITKING_AGGRESSIVE = "Something underground is digging angrily", --暴戾兔王出现
    ANNOUNCE_RABBITKING_PASSIVE = "Something underground is coming out", --和善兔王出现
    ANNOUNCE_RABBITKING_LUCKY = "Hmm? An interesting little rabbit", --机缘兔子出现
    ANNOUNCE_RABBITKING_LUCKYCAUGHT = "Got you",   --抓到机缘兔子
    ANNOUNCE_RABBITKINGHORN_BADSPAWNPOINT = "Wrong place",    --放置兔洞的位置不对
    ANNOUNCE_LUNARGUARDIAN_INCOMING = "It's back again!",                  --天体仇灵从天而降入场的时候
    ANNOUNCE_FLOATER_HELD = "Good thing I had this prepared, phew...", --落水后使用个人漂浮装置浮起来
    ANNOUNCE_FLOATER_LETGO = "I have no strength left...",        --漂浮起来后, 放弃挣扎
    ANNOUNCE_FLOAT_SWIM_TIRED = "I'm a bit tired",                   --依靠个人漂浮装置游泳, 累了歇息
    ANNOUNCE_LUNARHAIL_BIRD_SOUNDS = "What's happening in the sky?",      --听到下月雹雨的声音
    ANNOUNCE_LUNARHAIL_BIRD_CORPSES = "Unable to fly, I know what that means...", --下月雹雨(玻璃雨), 鸟儿死亡
    ANOUNCE_MUTATED_BIRD_ATTACK = "Be careful of those birds! ",       --亮喙鸟袭击
    ANNOUNCE_VAULT_TELEPORTER_DOES_NOTHING = "Seems it still can't function",     --圣殿路标无法通行
    ANNOUNCE_LIGHTSOUT_SHADOWHAND = "Whose prank is this?",              --暗影之手偷火(待确认)

    --和温蒂野餐盒有关的, 但不知道具体是什么
    --ANNOUNCE_ELIXIR_BOOSTED = "It's like a BOO-ster Shot.",
    --ANNOUNCE_ELIXIR_GHOSTVISION = "I feel fright headed.",
    --ANNOUNCE_ELIXIR_PLAYER_SPEED = "I think I could lift a horse.",
    --ANNOUNCE_ELIXIR_TOO_SUPER = "This one seems a little strong.",

    BATTLECRY = --战斗时
    {
        GENERIC = "I do not fear battle", --战斗
        PIG = "You shouldn't disturb me", --战斗 猪人
        PREY = "Hmm... just like this",  --战斗(猎物或者小动物)
        SPIDER = "Annoying creature",    --战斗 蜘蛛
        SPIDER_WARRIOR = "Hmph!",        --战斗 蜘蛛战士
        DEER = "You shouldn't disturb me", --战斗 无眼鹿
    },
    COMBAT_QUIT = --退出战斗
    {
        GENERIC = "Let's stop here...",  --攻击目标被卡住, 无法攻击
        PIG = "Let's stop here...",      --退出战斗-猪人
        PREY = "Let's stop here...",     --退出战斗 猎物??大象?
        SPIDER = "Let's stop here...",   -- 退出战斗 蜘蛛
        SPIDER_WARRIOR = "Let's stop here...", --退出战斗 蜘蛛战士
    },

    DESCRIBE = --检查描述
    {
        --yoshino
        YOSHINON = "Yoshinon... did Yoshino drop it?", --四糸奈手偶(检查四糸奈时六喰说的话（特殊语音）)
        YOSHINO_ELYONBAN = "Yoshino's astral dress, this land allows it to exist separate from the spirit itself", --四糸乃的初始灵装
        YOSHINO_ELFZ = "Inversion", --四糸乃的反转体灵装
        YOSHINO_SIRVON = "Ice Crystal·Frozen Armor", --四糸乃的特殊灵装——冰铠的特殊语音
        YOSHINO_MILKCOCO = "A cup of milk cocoa, hmm~ tastes good", --牛奶可可(四糸乃模组的新增料理)
        YOSHINO_OYAKODON = "Oyakodon... somewhat nostalgic", --亲子丼(四糸乃模组的新增料理)
        YOSHINO_CRYSTAL = "The source of Yoshino's spirit power, it has been filtered and purified", --灵结晶
        YOSHINO_ANTICRYSTAL = "The source of Yoshino's spirit power, but this one... it's very harmful to people", --反灵结晶
        YOSHINO_ZADKIEL = "Angel·Ice Crystal·Frozen",
        
        --mukuro
        MUKURO_MICHAEL = "michael~!",    --检查封解主时，六喰的专属台词
		MUKURO_TIPHERETH = "The source of an elf's magic is easier to handle if it's pure.",	--六喰的灵结晶
		MUKURO_KAITUL = "The source of an elf's magic, this is what it looks like before being purified.",	--六喰的反灵结晶
        
        MULTIPLAYER_PORTAL = "The gate to this world",           --绚丽之门
        MULTIPLAYER_PORTAL_MOONROCK = "A more magnificent gate", --天体传送门
        MOONROCKIDOL = "It has special uses at certain times",   --月岩雕像
        CONSTRUCTION_PLANS = "Decorate the gate",                --传送门用具

        ANTLION = {   --蚁狮
            GENERIC = "It sits there, very quiet",               --常态
            VERYHAPPY = "It looks quite happy",                  --交易后开心
            UNHAPPY = "It looks very angry",  --生气的蚁狮
        },
        ANTLIONTRINKET = "A common toy on the beach",            --沙滩玩具
        SANDSPIKE = "Trying to ambush me?",   --沙刺
        SANDBLOCK = "A fortress made of sand",                   --沙堡
        GLASSSPIKE = "It's very sharp",  --玻璃尖刺
        GLASSBLOCK = "A castle made of glass",                   --玻璃城堡
        ABIGAIL_FLOWER = {               --阿比盖尔之花
            GENERIC = "A beautiful flower",   --常态
            LEVEL1 = "Can she hear us?", --1级
            LEVEL2 = "Her energy is getting stronger",           --2级
            LEVEL3 = "Well, it's good to be energetic",          --3级
            --deprecated(旧版已废弃)
            --LONG = "看到那东西时, 我的灵魂受伤了。",
            --MEDIUM = "这让我毛骨悚然。",
            --SOON = "那朵花有情况! ",
            --HAUNTED_POCKET = "我该放下它。",
            --HAUNTED_GROUND = "我会查明它到底做了些什么。",
        },
        ABIGAIL = --阿比盖尔
        {
            LEVEL1 =
            {
                "Hmm? A ghost friend?",
                "Hmm? A ghost friend?",
            },
            LEVEL2 =
            {
                "Hmm? A ghost friend?",
                "Hmm? A ghost friend?",
            },
            LEVEL3 =
            {
                "Hmm? A ghost friend?",
                "Hmm? A ghost friend?",
            },
        },
        BALLOONS_EMPTY = "Balloons of various colors",              --一堆气球   制造描述:"要是有更简单的方法该多好。"
        BALLOON = "A balloon",              --气球
        BALLOONPARTY = "Balloons better for a party",               --派对气球
        BALLOONSPEED = { --迅捷气球
            DEFLATED = "The balloon is deflated",                   --泄气的
            GENERIC = "Carrying it makes me run faster",            --常态默认
        },
        BALLOONVEST = "Hmm... the sound is so annoying...",         --充气背心
        BALLOONHAT = "A cute hat, but it'll mess up my hair",       --气球帽

        BERNIE_INACTIVE = {                 --伯尼 制造描述:"这个疯狂的世界总有你熟悉的人。"
            BROKEN = "A teddy bear, broken",     -- 损坏
            GENERIC = "A teddy bear that seems to have a complex story", --常态默认
        },
        BERNIE_ACTIVE = "The doll... moved",     --活跃状态的伯尼
        BERNIE_BIG = "A bigger bear doll",  -- 大形态的伯尼

        BOOK_BIRDS = "The book contains a lot about birds",         -- 物品名:"世界鸟类大全" 制造描述:"涵盖1000个物种：习性、栖息地及叫声。"
        BOOK_TENTACLES = "Why read this book?",  -- 物品名:"触手的召唤" 制造描述:"让我们来了解一下地下的朋友们! "
        BOOK_GARDENING = "This book teaches gardening knowledge",   -- 物品名:"应用园艺学" 制造描述:"讲述培育和照料植物的相关知识。"
        BOOK_SLEEP = "I'm past the age for bedtime stories...",     -- 物品名:"睡前故事" 制造描述:"送你入梦的睡前故事。"
        BOOK_BRIMSTONE = "Doomsday... maybe space is relatively safe",   -- 物品名:"末日将至! " 制造描述:"世界将在火焰和灾难中终结! "
        BOOK_FISH = "Learn fishing techniques",  -- 物品名:"钓鱼者生存指南" 制造描述："让捕鱼变得简单! "
        BOOK_FIRE = "Magic related to fire?",    -- 物品名:"意念控火术详解" 制造描述:"使用这些简单的技巧来化解任何火爆的场面。"
        BOOK_WEB = "This is... a book about spiders...",            -- 物品名:"克服蛛形纲恐惧症" 制造描述:"要在对方的网络里行走过一里路才能算真正了解一个人。"
        BOOK_TEMPERATURE = "Magic to control temperature",          -- 物品名:"控温学" 制造描述:"通过这些简单的步骤完全控制你的个人气候。"
        BOOK_LIGHT = "It has magic to illuminate the surroundings", -- 物品名:"永恒之光" 制造描述:"阅读后能启迪出智慧的光芒。"
        BOOK_RAIN = "Magic to pray for rain",    -- 物品名:"实用求雨仪式" 制造描述:"留着防备雨天, 你来决定哪天是雨天。"
        BOOK_MOON = "Magic that can even change the moon phase",    -- 物品名:"月之魔典" 制造描述:"召唤月亮的力量。"
        BOOK_BEES = "This book teaches how to keep bees",           -- 物品名:"养蜂笔记" 制造描述:"学习养蜂的基本知识。"
        BOOK_HORTICULTURE_UPGRADED = "More profound gardening knowledge",                   -- 物品名:"园艺学扩展版" 制造描述:"专家分析如何进行高级农作物护理。"
        BOOK_RESEARCH_STATION = "This is a book containing a lot of things",                -- 物品名:"万物百科" 制造描述:"万事万物从A到Z的完整指南。"
        BOOK_LIGHT_UPGRADED = "A more comprehensive book",          -- 物品名:"永恒之光之复兴" 制造描述:"全本比之前的简本散发出更闪耀的光芒。"
        WAXWELLJOURNAL = "Seems not an ordinary book",		        -- 物品名:"暗影秘典" 制造描述:"这将让你大吃一惊。"

        FIREPEN = "A pen that can spit fire",    -- 物品名:"火焰笔"

        PLAYER =     --六喰检查不认识的玩家
        {
            GENERIC = "Are you okay, %s?",  -- 检查其他不认识的玩家, 通用描述
            ATTACKER = "%s... that's all you've got...",            -- 检查攻击者
            MURDERER = "%s... why did you do that",                 -- 检查击杀者
            REVIVER = "%s saved everyone",  -- 检查复活自身或其他玩家的玩家
            GHOST = "There must be a way to help %s return to this world...",               -- 检查变成幽灵的玩家
            FIRESTARTER = "%s has the magic of fire",               -- 检查放火的玩家
        },
        MUKURO =              --六喰检查自己
        {
            GENERIC = "You... another me?!",     -- 检查另一个自己, 通用描述
            ATTACKER = "Is that so? You did those...",              -- 检查攻击者
            MURDERER = "Is that so? You did those...",              -- 检查击杀者
            REVIVER = "Another me granted salvation",               -- 检查复活自身或其他玩家的玩家
            GHOST = "I wonder what happened...", -- 检查变成幽灵的另一个自己
            FIRESTARTER = "My spear cannot release fire",           -- 检查放火的另一个自己
        },
        YOSHINO =          --六喰检查四糸乃
        {
            GENERIC = "%s is also here...",      -- 检查四糸乃，通用描述
            ATTACKER = "Is that so? You did those...",              -- 检查攻击者
            MURDERER = "I never thought the hermit would kill, what drove you",             -- 检查击杀者
            REVIVER = "You granted everyone salvation",             -- 检查复活自身或其他玩家的玩家
            GHOST = "I wonder what happened...", -- 检查变成幽灵的四糸乃
            FIRESTARTER = "Your spirit power cannot release fire",  -- 检查放火的四糸乃
        },
        WILSON =          --检查威尔逊
        {
            GENERIC = "Good morning, %s",   -- 检查威尔逊, 通用描述
            ATTACKER = "Heh...",            -- 检查攻击者
            MURDERER = "Mr. %s... is this your science?",           -- 检查击杀者
            REVIVER = "%s saved people with science",               -- 检查复活自身或其他玩家的玩家
            GHOST = "%s might have left science to revive himself...",   -- 检查变成幽灵的玩家
            FIRESTARTER = "%s... what experiment are you doing",    -- 检查放火的玩家
        },
        WOLFGANG =        --检查沃尔夫冈
        {
            GENERIC = "Good morning, %s",   -- 检查沃尔夫冈, 通用描述
            ATTACKER = "Heh...",            -- 检查攻击者
            MURDERER = "%s... power was given to the wrong person", -- 检查击杀者
            REVIVER = "%s saved people",    -- 检查复活自身或其他玩家的玩家
            GHOST = "There's always a way to save %s",              -- 检查变成幽灵的玩家
            FIRESTARTER = "%s released fire",    -- 检查放火的玩家
        },
        WAXWELL =       --检查麦斯威尔
        {
            GENERIC = "Good morning, %s",   -- 检查麦斯威尔, 通用描述
            ATTACKER = "Heh...",            -- 检查攻击者
            MURDERER = "%s, heh!",          -- 检查击杀者
            REVIVER = "%s saved people",    -- 检查复活自身或其他玩家的玩家
            GHOST = "Maybe there's a way to revive %s",             -- 检查变成幽灵的玩家
            FIRESTARTER = "%s released fire",    -- 检查放火的玩家
        },
        WX78 =        --检查WX-78
        {
            GENERIC = "The nameplate says: \"%s\"",                 -- 检查WX-78, 通用描述
            ATTACKER = "Can't control the instructions",            -- 检查攻击者
            MURDERER = "%s's instructions have become brutal",      -- 检查击杀者
            REVIVER = "%s's science saved people",                  -- 检查复活自身或其他玩家的玩家
            GHOST = "Robots have souls too",     -- 检查变成幽灵的玩家
            FIRESTARTER = "%s... set the fire",  -- 检查放火的玩家
        },
        WILLOW =        --检查薇洛
        {
            GENERIC = "Good morning, %s",   -- 检查薇洛, 通用描述
            ATTACKER = "%s's sanity is hard to suppress",           -- 检查攻击者
            MURDERER = "%s's fire is spreading", -- 检查击杀者
            REVIVER = "%s's fire is warm",  -- 检查复活自身或其他玩家的玩家
            GHOST = "Maybe there's a way to revive %s",             -- 检查变成幽灵的玩家
            FIRESTARTER = "Fire has addicted %s",                   -- 检查放火的玩家
        },
        WENDY =       --检查温蒂
        {
            GENERIC = "Good morning, %s",   -- 检查温蒂, 通用描述
            ATTACKER = "%s has never been weak", -- 检查攻击者
            MURDERER = "...",               -- 检查击杀者
            REVIVER = "%s saved people",    -- 检查复活自身或其他玩家的玩家
            GHOST = "%s went to see her missed family, there's always a way to revive her", -- 检查变成幽灵的玩家
            FIRESTARTER = "%s released fire",    -- 检查放火的玩家
        },
        WOODIE =       --检查伍迪
        {
            GENERIC = "You seem very optimistic, %s",               -- 检查伍迪, 通用描述
            ATTACKER = "%s, in what form did you do that?",         -- 检查攻击者
            MURDERER = "%s, in what form did you do those things?", -- 检查击杀者
            REVIVER = "%s saved everyone",  -- 检查复活自身或其他玩家的玩家
            GHOST = "There must be a way to help %s return to this world...",               -- 检查变成幽灵的玩家
            FIRESTARTER = "%s knows the danger of fire, but...",    -- 检查放火的玩家
            BEAVER = "%s turned into a beaver",  -- 检查海狸人形态的伍迪
            BEAVERGHOST = "%s?",
            MOOSE = "%s turned into a moose",    -- 检查鹿形态的伍迪
            MOOSEGHOST = "%s?",
            GOOSE = "%s turned into a goose",    -- 检查鹅形态的伍迪
            GOOSEGHOST = "%s?",
        },
        WICKERBOTTOM =     --检查薇克巴顿
        {
            GENERIC = "%s has the scent of books",     -- 检查薇克巴顿, 通用描述
            ATTACKER = "A gentle scholar?",            -- 检查攻击者
            MURDERER = "Did you read an evil book to do this?",                -- 检查击杀者
            REVIVER = "%s saved people with knowledge from books",             -- 检查复活自身或其他玩家的玩家
            GHOST = "In books, this is called a 'ghost'",   -- 检查变成幽灵的玩家
            FIRESTARTER = "%s is setting fire",        -- 检查放火的玩家
        },
        WES =        --检查韦斯
        {
            GENERIC = "Poor %s",    -- 检查韦斯, 通用描述
            ATTACKER = "A silent thug",                -- 检查攻击者
            MURDERER = "%s became a silent killer",    -- 检查击杀者
            REVIVER = "%s's skill at saving people is impressive",             -- 检查复活自身或其他玩家的玩家
            GHOST = "There's always a way to revive %s",    -- 检查变成幽灵的玩家
            FIRESTARTER = "%s set the fire",           -- 检查放火的玩家
        },
        WEBBER =          --检查韦伯
        {
            GENERIC = "What's with that hood?",        -- 检查韦伯, 通用描述
            ATTACKER = "Should have seen it coming",   -- 检查攻击者
            MURDERER = "%s sides with his spider friends",  -- 检查击杀者
            REVIVER = "%s is a good person",           -- 检查复活自身或其他玩家的玩家
            GHOST = "I don't know if %s wants to return to this world",        -- 检查变成幽灵的玩家
            FIRESTARTER = "%s set the fire",           -- 检查放火的玩家
        },
        WATHGRITHR =        --检查薇格弗德
        {
            GENERIC = "Artist %s",  -- 检查薇格弗德, 通用描述
            ATTACKER = "This is not a stage, %s",      -- 检查攻击者
            MURDERER = "%s confused art with reality", -- 检查击杀者
            REVIVER = "The art of healing",            -- 检查复活自身或其他玩家的玩家
            GHOST = "%s surely wants to come back",    -- 检查变成幽灵的玩家
            FIRESTARTER = "%s set the fire",           -- 检查放火的玩家
        },
        WINONA =            --检查薇诺娜
        {
            GENERIC = "Hardworking %s",                -- 检查薇诺娜, 通用描述
            ATTACKER = "%s attacked someone",          -- 检查攻击者
            MURDERER = "%s tried to fight back",       -- 检查击杀者
            REVIVER = "%s knows how to save people",   -- 检查复活自身或其他玩家的玩家
            GHOST = "There must be a way to help %s return to this world...",  -- 检查变成幽灵的玩家
            FIRESTARTER = "What is %s doing with fire?",    -- 检查放火的玩家
        },
        WORTOX =        --检查沃拓克斯
        {
            GENERIC = "Morning, %s.",                  -- 检查沃拓克斯, 通用描述
            ATTACKER = "%s was always like this",      -- 检查攻击者
            MURDERER = "%s, showing your true nature", -- 检查击杀者
            REVIVER = "%s is kind", -- 检查复活自身或其他玩家的玩家
            GHOST = "%s must have seen this coming, he should be prepared...", -- 检查变成幽灵的玩家
            FIRESTARTER = "%s set hellfire",           -- 检查放火的玩家
        },
        WORMWOOD =     --检查沃姆伍德
        {
            GENERIC = "How are you, %s?",              -- 检查沃姆伍德, 通用描述
            ATTACKER = "%s doesn't cherish life",      -- 检查攻击者
            MURDERER = "%s... what do you mean by this?",   -- 检查击杀者
            REVIVER = "%s can save people",            -- 检查复活自身或其他玩家的玩家
            GHOST = "There must be a way to help %s return to this world...",  -- 检查变成幽灵的玩家
            FIRESTARTER = "Playing with fire?",        -- 检查放火的玩家
        },
        WARLY =      --检查沃利
        {
            GENERIC = "%s's cooking is delicious",     -- 检查沃利, 通用描述
            ATTACKER = "Was it intentional or an accident?",                   -- 检查攻击者
            MURDERER = "Kitchen knives aren't for this",    -- 检查击杀者
            REVIVER = "%s saved everyone with good food",   -- 检查复活自身或其他玩家的玩家
            GHOST = "%s might want to come back to explore more cuisine",      -- 检查变成幽灵的玩家
            FIRESTARTER = "%s's kitchen is on fire",   -- 检查放火的玩家
        },
        WURT =       --检查沃特
        {
            GENERIC = "Are you okay, %s?",             -- 检查沃特, 通用描述
            ATTACKER = "A different kind, with a different heart.",            -- 检查攻击者
            MURDERER = "%s killed someone",            -- 检查击杀者
            REVIVER = "%s saved us",                   -- 检查复活自身或其他玩家的玩家
            GHOST = "%s wants to return to this world",     -- 检查变成幽灵的玩家
            FIRESTARTER = "%s isn't afraid of me, but setting fire is bad",    -- 检查放火的玩家
        },
        WALTER =     --检查沃尔特
        {
            GENERIC = "Good morning, %s",              -- 检查沃尔特, 通用描述
            ATTACKER = "If it's necessary",            -- 检查攻击者
            MURDERER = "If it's necessary",            -- 检查击杀者
            REVIVER = "Rich adventure knowledge",      -- 检查复活自身或其他玩家的玩家
            GHOST = "Is this also part of the adventure?",  -- 检查变成幽灵的玩家
            FIRESTARTER = "%s lit the fire",           -- 检查放火的玩家
        },
        WANDA =       --检查旺达
        {
            GENERIC = "Hello, %s",  -- 检查旺达, 通用描述
            ATTACKER = "Didn't expect someone your age to have strength",      -- 检查攻击者(攻击者攻击过四糸乃或其他玩家)
            MURDERER = "%s can cut off others' futures",    -- 检查击杀者(该玩家杀过四糸乃或其他玩家)
            REVIVER = "%s took back time",             -- 检查复活自身或其他玩家的玩家
            GHOST = "%s has reached the end of time",  -- 检查变成幽灵的玩家
            FIRESTARTER = "Fire in time",              -- 检查放火的玩家
        },
        WONKEY =     --检查芜猴
        {
            GENERIC = "Who turned into this?",         -- 检查芜猴, 通用描述
            ATTACKER = "Has %s lost all reason?",      -- 检查攻击者(攻击者攻击过四糸乃或其他玩家)
            MURDERER = "Has %s lost all reason?",      -- 检查击杀者(该玩家杀过四糸乃或其他玩家)
            REVIVER = "%s saved people",               -- 检查复活自身或其他玩家的玩家
            GHOST = "%s might want to return to this world",                   -- 检查变成幽灵的玩家
            FIRESTARTER = "%s set the mountain on fire",    -- 检查放火的玩家
        },

        BELL = "Ring-a-ling.",       --远古铃铛

        GLOMMER = {   --格罗姆
            GENERIC = "A strange creature",                  --常态
            SLEEPING = "It's asleep",     --睡着的
        },
        GLOMMERFLOWER = {    --格罗姆之花
            GENERIC = "The petals are glowing",              --常态
            DEAD = "The flower has withered",                --枯萎
        },
        GLOMMERWINGS = "The wings of that strange creature", --格罗姆翅膀
        GLOMMERFUEL = "I don't want to touch this",          --格罗姆粘液
        STATUEGLOMMER = {    --格罗姆雕像
            GENERIC = "A statue of that strange creature",   --完整状态
            EMPTY = "Damaged",       --只剩底座
        },

        LAVA_POND_ROCK = "Very hot lava rock",          --岩浆池旁边的小石子(显示为岩石但不可挖掘只在岩浆池边上出现)
        WEBBERSKULL = "A spider-shaped skull",          --韦伯的头骨(韦伯没解锁时摧毁蜘蛛巢有5%的概率出现，世界唯一)

        WORMLIGHT = "A glowing berry",                  --发光浆果
        WORMLIGHT_LESSER = "A bit shriveled...",        --小发光浆果
        WORM =      --洞穴蠕虫
        {
            PLANT = "A glowing berry, hard to tell if it's real",               --检查神秘的发光浆果
            DIRT = "Hmm? What's underground?",          --检查洞穴蠕虫潜藏的土堆
            WORM = "A disgusting and annoying bug...",  --检查洞穴蠕虫
        },
        WORMLIGHT_PLANT = "A glowing berry, can be eaten as food.",             --检查神秘的发光浆果(但是没有洞穴蠕虫)

        MOLE = {        --鼹鼠
            HELD = "Just a mole.",   --检查物品栏的鼹鼠(可用Alt+鼠标左键强制检查)
            UNDERGROUND = "A mole looking for food",    --检查隆起的土堆
            ABOVEGROUND = "It's hiding down there",     --检查鼹鼠丘里的鼹鼠(被抓之前)
        },
        MOLEHILL = "A burrow",  --检查鼹鼠丘
        MOLEHAT = "See the world like those moles",     --鼹鼠帽

        EEL = "Can be used as ingredient",              --死鳗鱼
        EEL_COOKED = "Tastes better after roasting",    --熟鳗鱼
        UNAGI = "Eel dish",     --鳗鱼料理

        EYETURRET = "It can keep watch for me around here",  --眼球塔(放置在地上)
        EYETURRET_ITEM = "Need to find a place to put it",   --眼球塔(物品栏)
        MINOTAURHORN = "A very hard horn",              --守护者之角
        MINOTAURCHEST = "A magnificent chest, a trophy",     --大号华丽宝箱(守护者之角箱子)
        THULECITE = "A kind of ore. Speaking of ore, meteorites are also ore.", --铥矿
        THULECITE_PIECES = "Fragments of this mineral", --铥矿碎片
        POND_ALGAE = "A strand of algae",               --水藻
        GREENSTAFF = "Can dismantle items, but my spear is stronger.",          --拆解魔杖
        GIFT = "Hmm? A gift, for whom?",                --礼物
        GIFTWRAP = "Can be used to wrap gifts",         --礼物包装
        POTTEDFERN = "A potted fern",                   --蕨类盆栽
        CAVE_FERN = "Such plants grow easily in damp places.",                  --蕨类植物
        SUCCULENT_POTTED = "A potted succulent",        --多肉盆栽
        SUCCULENT_PLANT = "A succulent plant",          --多肉植物(地上)
        SUCCULENT_PICKED = "I can plant it in a pot as decoration",             --多肉植物(物品栏)
        SENTRYWARD = "Its name is... 'Moon Eye Guard'...?",  --月眼守卫
        TOWNPORTAL =    --懒人传送塔
        {
            GENERIC = "A teleportation tower made of sand and stone",           --静止状态
            ACTIVE = "Hmm, it's ready",                 --激活可使用
        },
        TOWNPORTALTALISMAN =    --沙之石
        {
			GENERIC = "This stone doesn't smell good.",	--静止状态
			ACTIVE = "Should I really use this to teleport?",		--激活可使用
		},
        WETPAPER = "Maybe it'll dry soon",			--(翻译为潮湿的纸,但是游戏中无法用代码直接生成出来)
        WETPOUCH = "A soggy pouch",				--潮湿的包裹

        MOONROCK_PIECES = "A bit different from fossils...",	--月亮石碎块(其实就是月台周围砸碎无掉落的碎片)
        MOONBASE =     		--月亮石(月台)
        {
            GENERIC = "There's a hole in the middle",							--常态未损坏
            BROKEN = "Always incomplete",								--损坏的
            STAFFED = "Seems like some ritual is needed",					--放置了唤星者魔杖的月台
            WRONGSTAFF = "Nothing happened",						--放错魔杖的月台
            MOONSTAFF = "It turned into a new staff, with power from moonlight",	--放置着唤月者魔杖的月台
        },
        MOONDIAL =      --月晷
        {
			GENERIC = "A moondial to observe the moon phases",	-- 白天常态
			NIGHT_NEW = "New moon",     			-- 新月
			NIGHT_WAX = "Waxing moon",				-- 由新月向满月
			NIGHT_FULL = "Full moon night",			-- 月圆
			NIGHT_WANE = "Waning moon",			-- 满月至新月
			CAVE = "Can't see the moon here",			-- 洞穴中查看月晷
			GLASSED = "Someone is watching me",			-- 月亮风暴
        },

		ARMORSKELETON = "Armor made of shadow bones... I don't need it",	--骨头盔甲
		SKELETONHAT = "Helmet made of bones... I don't need it",	--骨头头盔

        ARMORRUINS = "Hard ore made into hard armor",	--铥矿甲
		RUINS_BAT = "Hard ore made into a hard weapon",		--铥矿棒
		RUINSHAT = "Hard ore made into a hard helmet",		--铥矿皇冠
		NIGHTMARE_TIMEPIECE =       --铥矿徽章
		{
            CALM = "It's quiet now",				--平静
            WARN = "Hmm! Something changed",			--警告
            WAXING = "Hmm! Is this a warning?",	--警告，暴动正在逐渐增强
            STEADY = "Calm time",				--暴动很平稳
            WANING = "Hmm? This reaction...",		--暴动正在减弱
            DAWN = "The nightmare is over",				--黎明
            NOMAGIC = "It doesn't seem to change here",		--洞穴外
		},

		BISHOP = "Another mechanical device",				--物品名:"发条主教"
        BISHOP_NIGHTMARE = "Another mechanical device",		--损坏的发条主教
        ROOK = "Another mechanical device",					--物品名:"发条战车"
		ROOK_NIGHTMARE = "Another mechanical device",		--损坏的发条战车
        KNIGHT = "Another mechanical device",				--物品名:"发条骑士"
		KNIGHT_NIGHTMARE = "Another mechanical device",		--损坏的发条骑士
		MINOTAUR = "Do you want to compete with me?",		--远古守护者
		SPIDER_DROPPER = "White spider, maybe venomous",	--穴居悬蛛
        SLURPER = "What do you want to do to my hair?!",	--啜食者
		SLURPER_PELT = "Hmm... useless fur",	--啜食者皮毛
		NIGHTMARELIGHT = "Eerie lamp, be careful",--梦魇灯座

		NIGHTSTICK = "This hammer has electricity",				--晨星锤
        PURPLEGEM = "Purple gem",					--紫宝石
        YELLOWGEM = "Yellow gem",					--黄宝石
		GREENGEM = "Green gem",					--绿宝石
        ORANGEGEM = "Orange gem",					--橙宝石
        REDGEM = "Red gem",						--红宝石
		BLUEGEM = "Blue gem",						--蓝宝石
        OPALPRECIOUSGEM = "A rainbow-colored gem, very rare.",	--彩虹宝石
		MULTITOOL_AXE_PICKAXE = "Very practical.",			--多用斧镐
		ORANGESTAFF = "Convenient for traveling, but I have better",	--懒人魔杖
		YELLOWAMULET = "A magic amulet that glows anywhere",	--魔光护符
		GREENAMULET = "Has magic that doubles the effect.",		--建造护符
        BLUEAMULET = "Feel the cold similar to space",		--寒冰护符
		ORANGEAMULET = "Very suitable for me to wear",			--懒人护符
		ARMORSLURPER = "Ignores hunger, is it magic?",		--饥饿腰带
        YELLOWSTAFF = "A staff that summons the morning star",				--唤星者魔杖
        OPALSTAFF = "A staff that summons the cold moon",				--唤月者魔杖
        STAFFLIGHT = "Warm as the sun.",				--矮星
        STAFFCOLDLIGHT = "Quiet as the moon",			--极光

        TELEBASE =      --传送焦点
		{
			VALID = "It's ready",			--激活
			GEMS = "Seems to need some purple gems",--未激活
		},
        GEMSOCKET =     --宝石底座
		{
			VALID = "Already installed",		--激活
			GEMS = "Need a purple gem",	--未激活
		},

        ANCIENT_ALTAR = "This seems like something from a long time ago",			--远古伪科学站
        ANCIENT_ALTAR_BROKEN = "Too much time, only broken remains left",	--破损的远古伪科学站
        ANCIENT_STATUE = "Looks like a very old statue",			--远古雕像
		
        LICHEN = "Lichen",        --苔藓(地上)
		CUTLICHEN = "Lichen",     --苔藓(物品栏)
		CAVE_BANANA = "Banana",				--香蕉
		CAVE_BANANA_COOKED = "Roasted banana",	--熟香蕉
		CAVE_BANANA_TREE = "Banana tree",		--香蕉树
		CAVE_BANANA_BURNT = "Burnt banana tree",	--烧焦的洞穴香蕉树
		ROCKY = "Hmm? Rocks formed into a shrimp",		--石虾

        COMPASS =   --指南针
		{
			GENERIC="It will point the way for me",
			N = "This way is north",
			S = "This way is south",
			E = "This way is east",
			W = "This way is west",
			NE = "This way is northeast",
			SE = "This way is southeast",
			NW = "This way is northwest",
			SW = "This way is southwest",
		},
        HOUNDSTOOTH = "Hound's tooth",				--犬牙
        BAT = "Huh? A bat.",							--蝙蝠
        BATBAT = "A weapon made from bat wings",				--蝙蝠棒
        BATWING = "Bat wings... useless to me",				--蝙蝠翅膀
        BATWING_COOKED = "Hmm? So this can be eaten?",	--熟蝙蝠翅膀
        BATCAKE = "I sense danger",			--蝙蝠洞
        BEDROLL_FURRY = "I can sleep comfortably",	--毛皮铺盖
        BUNNYMAN = "Rabbit monster",				--兔人
        FLOWER_CAVE = "A breathing flower",			--荧光花
        LIGHTBULB = "Dim fluorescence",			--荧光果
        GUANO = "Animal fertilizer",					--鸟粪
        LANTERN = "Light in the darkness",				--提灯
        SLEEPBOMB = "I'd like to take a nap",		--睡袋
        MUSHROOMHAT = "A hat made from mushrooms",		--蘑菇帽
        MUSHROOM_LIGHT =		--蘑菇灯
        {
            ON = "Its light is very soft",			--放入燃料开启
            OFF = "It's not lit",				--未激活
            BURNT = "The lamp is burning, need to put it out",	--燃烧状态
        },
        MUSHROOM_LIGHT2 =   --菌伞灯
        {
            ON = "Colorful light",			--亮的
            OFF = "The light is off",					--不亮的
            BURNT = "The lamp is burning, need to put it out",	--燃烧中
        },
        MUSHROOMBOMB = "An exploding mushroom",		--爆炸蘑菇
        SHROOM_SKIN = "Mushroom skin",				--蘑菇皮
        TOADSTOOL_CAP =		--蟾蜍菇
        {
            EMPTY = "Only a hole left here",		--空状态
            INGROUND = "Something appeared!",	--毒菌蟾蜍在地里
            GENERIC = "A lonely mushroom...",		--常态默认
        },
        TOADSTOOL =			--毒菌蟾蜍
        {
            GENERIC = "It has mushrooms growing on it",		--常态默认
            RAGE = "It's very angry, why?",	--暴怒
        },
        MUSHROOMSPROUT =	--孢子帽(毒菌蟾蜍的技能之一)
        {
            GENERIC = "Is that the toad's ability?",--常态默认
            BURNT = "Just burn like that",			--燃烧状态
        },

        MUSHTREE_TALL =		--蓝磨菇树
        {
            GENERIC = "A tree grown from blue mushrooms",		--常态默认
            BLOOM = "The mushroom tree is shedding spores",		--产孢子
            ACIDCOVERED = "After acid rain, it smells bad",--淋了酸雨
        },
        MUSHTREE_MEDIUM =	--红磨菇树
        {
            GENERIC = "A tree grown from red mushrooms",		--常态默认
            BLOOM = "The mushroom tree is shedding spores",		--产孢子
            ACIDCOVERED = "After acid rain, it smells bad",--淋了酸雨
        },
        MUSHTREE_SMALL =	--绿磨菇树
        {
            GENERIC = "A tree grown from green mushrooms",		--常态默认
            BLOOM = "The mushroom tree is shedding spores",		--产孢子
            ACIDCOVERED = "After acid rain, it smells bad",--淋了酸雨
        },
        MUSHTREE_TALL_WEBBED =--蛛网蓝蘑菇树
        {
            GENERIC = "Covered in spider webs",		--常态默认
            ACIDCOVERED = "After acid rain, it smells bad",--淋了酸雨
        },
        SPORE_TALL =		--蓝磨菇孢子
        {
            GENERIC = "Spores drifting around",		--常态默认
            HELD = "Can be taken back to plant",		--物品栏内
        },
        SPORE_MEDIUM =		--红磨菇孢子
        {
            GENERIC = "Spores drifting around",		--常态默认
            HELD = "Can be taken back to plant",		--物品栏内
        },
        SPORE_SMALL =		--绿磨菇孢子
        {
            GENERIC = "Spores drifting around",		--常态默认
            HELD = "Can be taken back to plant",		--物品栏内
        },
        MUSHTREE_MOON = "The spores of this mushroom tree explode",--月亮蘑菇树
        SPORE_MOON = "Explosive, be careful",	--月亮蘑菇孢子

        MANRABBIT_TAIL = "Fluff from a rabbitman",	--兔绒
        RABBITHOUSE =   --兔屋
        {
            GENERIC = "Hmm, a carrot-shaped house",	--常态默认
            BURNT = "Burned...",				--燃烧状态
        },

        SNURTLE = "Looks like a snail",				--蜗牛龟
        SLURTLE = "Similar to a snail",				--蛞蝓龟
        SLURTLE_SHELLPIECES = "Tiny fragments",		--外壳碎片
        SLURTLEHAT = "A very sturdy helmet",			--背壳头盔
        ARMORSNURTLESHELL = "Be like a snail?",	--蜗牛护甲
        SLURTLEHOLE = "Full of slime",				--蛞蝓龟窝
        SLURTLESLIME = "As long as it doesn't touch my hair",	--蛞蝓龟黏液

        SPIDER_HIDER = "Spiders are common in caves",	--洞穴蜘蛛
        SPIDER_SPITTER = "A spider with special abilities",	--喷吐蜘蛛
        SPIDERHOLE = "Hmm~ looks like it hasn't been cleaned in a while",	--布满蛛网的蛛网岩
        SPIDERHOLE_ROCK = "Hmm~ can you see anything?",	--没有蛛网的蛛网岩

        STALAGMITE = "Bamboo-shaped rock",			--石笋
        STALAGMITE_TALL = "Stone pillar",		--石笋柱

        TURF_CARPETFLOOR = "Some turf.",		-- 物品名:"地毯地板" 制造描述:"超级柔软。闻着就像皮弗娄牛。"
        TURF_CHECKERFLOOR = "Some turf.",		-- 物品名:"棋盘地板" 制造描述:"精心制作成棋盘状的大理石地砖。"
        TURF_DIRT = "Some turf.",				-- 物品名:"泥土地皮" 最底层的地皮，可以把其他地皮放置其上
        TURF_FOREST = "Some turf.",				-- 物品名:"森林地皮" 制造描述:"一块森林地皮。"
        TURF_GRASS = "Some turf.",				-- 物品名:"长草地皮" 制造描述:"一片草地。"
        TURF_MARSH = "Some turf.",				-- 物品名:"沼泽地皮" 制造描述:"沼泽在哪，家就在哪！"
        TURF_METEOR = "Some turf.",				-- 物品名:"月球环形山地皮" 制造描述:"月球表面的月坑。"
        TURF_PEBBLEBEACH = "Some turf.",		-- 物品名:"岩石海滩地皮" 制造描述:"一块鹅卵石海滩地皮。"
        TURF_ROAD = "Some turf.",				-- 物品名:"卵石路" 制造描述:"修建你自己的道路，通往任何地方。"
        TURF_ROCKY = "Some turf.",				-- 物品名:"岩石地皮" 制造描述:"一块石头地皮。"
        TURF_SAVANNA = "Some turf.",			-- 物品名:"热带草原地皮" 制造描述:"一块热带草原地皮。"
        TURF_WOODFLOOR = "Wooden floor.",			-- 物品名:"木地板" 制造描述:"优质复合地板。"
		TURF_CAVE="Some turf.",					-- 物品名:"鸟粪地皮" 制造描述:"洞穴地面冰冷的岩石。"
		TURF_FUNGUS="Some turf.",				-- 物品名:"真菌地皮" 制造描述:"一块长满了真菌的洞穴地皮。"(蓝)
		TURF_SINKHOLE="Some turf.",				-- 物品名:"黏滑地皮" 制造描述:"一块潮湿、沾满泥巴的草地地皮。"
		TURF_UNDERROCK="Some turf.",			-- 物品名:"洞穴岩石地皮" 制造描述:"一块乱石嶙峋的洞穴地皮。"
		TURF_MUD="Some turf.",					-- 物品名:"泥泞地皮" 制造描述:"一块泥地地皮。"
		TURF_DECIDUOUS = "Some turf.",			-- 物品名:"落叶林地皮" 制造描述:"一块落叶林地皮。"
		TURF_SANDY = "Some turf.",				--(暂无注释)	--（似乎已废弃）
		TURF_BADLANDS = "Some turf.",			--(暂无注释)	--（似乎已废弃）
		TURF_DESERTDIRT = "Some turf.",			-- 物品名:"沙漠地皮" 制造描述:"一片干燥的沙子。"
		TURF_FUNGUS_GREEN = "Some turf.",		-- 物品名:"菌类地皮" 制造描述:"一块爬满绿菌的洞穴地皮。"(绿)
		TURF_FUNGUS_RED = "Some turf.",			-- 物品名:"菌类地皮" 制造描述:"一块爬满红菌的洞穴地皮。"(红)
		TURF_FUNGUS_MOON = "Some turf.",		-- 物品名:"变异菌类地皮" 制造描述:"一块长满了变异真菌的洞穴地皮。"
		TURF_ARCHIVE = "Some turf.",			-- 物品名:"远古石刻" 制造描述:"解封档案馆中的远古石器。"
        TURF_VAULT = "Some turf.",				-- 物品名:"远古圣殿石刻" 制造描述:"圣殿中的远古石刻。"
        TURF_VENT = "Some turf.",				-- 物品名:"洞穴喷气孔地皮" 制造描述:"一块乱石嶙峋的冒烟洞穴地皮。"
		TURF_DRAGONFLY = "Some turf.",			-- 物品名:"龙鳞地板" 制造描述:"消除火灾蔓延速度。"
        TURF_BEARD_RUG = "Some turf.",			-- 物品名:"胡须地毯" 制造描述:"有些人就是喜欢行为艺术。"
        TURF_SHELLBEACH = "Some turf.",			-- 物品名:"贝壳海滩地皮" 制造描述:"一块贝壳海岸。"
		TURF_RUINSBRICK = "Some turf.",			-- 物品名:"远古地面" 制造描述:"远古石制地面，装饰的魔法技艺早已失传。"
		TURF_RUINSBRICK_GLOW = "Some turf.",	-- 物品名:"仿远古地面" 制造描述:"远古石制地面的复刻。"
		TURF_RUINSTILES = "Some turf.",			-- 物品名:"远古瓷砖" 制造描述:"瓷砖地面，装饰的魔法技艺早已失传。"
		TURF_RUINSTILES_GLOW = "Some turf.",	-- 物品名:"仿远古瓷砖" 制造描述:"远古瓷砖地面的复刻。"
		TURF_RUINSTRIM = "Some turf.",			-- 物品名:"远古砖雕" 制造描述:"砖石地面，装饰的魔法技艺早已失传。"
		TURF_RUINSTRIM_GLOW = "Some turf.",		-- 物品名:"仿远古砖雕" 制造描述:"远古砖石地面的复刻。"
        TURF_MONKEY_GROUND = "Some turf.",		-- 物品名:"月亮码头海滩地皮" 制造描述:"一片沙地，散发着淡淡的香蕉香。"
        TURF_CARPETFLOOR2 = "Some turf.",		-- 物品名:"茂盛地毯" 制造描述:"超级超级软。"
        TURF_MOSAIC_GREY = "Some turf.",		-- 物品名:"灰色马赛克地板" 制造描述:"优雅的碎石。灰色。"
        TURF_MOSAIC_RED = "Some turf.",			-- 物品名:"红色马赛克地板" 制造描述:"优雅的碎石。红色。"
        TURF_MOSAIC_BLUE = "Some turf.",		-- 物品名:"蓝色马赛克地板" 制造描述:"优雅的碎石。蓝色。"
		TURF_COTL_GOLD = "Gold floor.",			-- 物品名:"黄金地板" 制造描述:"为新的黄金时代奠定基础。"
		TURF_COTL_BRICK = "Brick floor.",			-- 物品名:"砖地板" 制造描述:"单独的砖块聚集在一起用于更大的目的。"

		POWCAKE = "A cake for fun.",			--粉末蛋糕

        CAVE_ENTRANCE = "Rocks block the entrance",		--被堵住的洞穴
        CAVE_ENTRANCE_RUINS = "What's down there?",	--被堵住的陷洞
       	CAVE_ENTRANCE_OPEN =		--打开了的洞口
        {
            GENERIC = "I sense that going in now would be dangerous",	--洞穴服务器异常
            OPEN = "I'm not sure what's inside, better be cautious",	--洞穴世界开放中
            FULL = "Too many people",							--洞穴世界服务器满员了
        },
        CAVE_EXIT =		--楼梯
        {
            GENERIC = "Seems like I can't go up for now...",		--地上世界服务器异常(洞口堵住了)
            OPEN = "Time to go back to the surface...",					--楼梯开放中
            FULL = "Too many people",						--地上世界服务器满员了
        },
        --MAXWELLPHONOGRAPH = "音乐原来是从那来的。",--麦斯威尔的留声机(单机版独有，联机版名称仅为“留声机”)
        --ADVENTURE_PORTAL = "我不想再一次上当了。",--麦斯威尔之门(单机版独有，可进入冒险模式)

        BOOMERANG = "Boomerang",						--回旋镖
		PIGGUARD = "Huh? Pig monster.",					--猪人守卫
		AMULET = "Grants a new life.",				--重生护符
		ANIMAL_TRACK = "Hmm? Whose footprint?",	--动物足迹
		ARMORGRASS = "Armor woven from grass vines",			--草甲
		ARMORMARBLE = "Armor made of marble, very heavy",	--大理石甲
		ARMORWOOD = "Convenient armor made of wood",			--木甲
		ARMOR_SANITY = "As dark and deep as the universe",			--暗夜甲
        ASH =		--灰烬
		{
			GENERIC = "Remains after being burned",       --常态默认
			--REMAINS_GLOMMERFLOWER = "格罗姆花的灰烬",   --特殊的灰烬，单机独有
			--REMAINS_EYE_BONE = "眼骨的灰烬",   --特殊的灰烬，单机独有
			--REMAINS_THINGIE = "烧尽前曾是某样东西",   --特殊的灰烬，单机独有
		},
        AXE = "An axe",		-- 物品名:"斧头" 制造描述:"砍倒树木！"
		BABYBEEFALO =	--小皮弗娄牛
		{
			GENERIC = "A young beefalo",				--常态默认
		    SLEEPING = "Hmm, I should go to sleep too",	--睡着了
        },
        BUNDLE = "A bundle of unknown supplies",					-- 物品名:"捆绑物资"
        BUNDLEWRAP = "Wrap things up for easy carrying",		-- 物品名:"捆绑包装" 制造描述:"打包你的东西的部分和袋子。"
		BACKPACK = "A simple backpack for traveling.",		-- 物品名:"背包" 制造描述:"携带更多物品。"
		BACONEGGS = "Nutritious as breakfast",				-- 物品名:"培根煎蛋"
		BANDAGE = "Mixed with honey, can treat wounds simply",	-- 物品名:"蜂蜜药膏" 制造描述:"愈合小伤口。"
		BASALT = "Rock buried deep underground",				-- 物品名:"玄武岩"
		BEARDHAIR = "Whose hair? Get it away.",			-- 物品名:"胡须"
		BEARGER = "A big bear",						-- 物品名:"熊獾"
		BEARGERVEST = "A warm vest made of bear fur",			-- 物品名:"熊皮背心" 制造描述:"熊皮背心。"
		ICEPACK = "Has slight preservation function, essential for picnics",		-- 物品名:"保鲜背包" 制造描述:"容量虽小，但能保持东西新鲜。"
		BEARGER_FUR = "Bear fur, can make clothes",		-- 物品名:"熊皮" 制造描述:"毛皮再生。"
		BEDROLL_STRAW = "Cool straw mat, not suitable outdoors",	-- 物品名:"草席卷" 制造描述:"一觉睡到天亮。"
        BEEQUEEN = "The king of bees",					-- 物品名:"蜂王"
		BEEQUEENHIVE = 		-- 物品名:"小块蜂蜜"(巨大蜂窝重生的初始形态)
		{
			GENERIC = "Embryo of a hive",		-- 常态默认
			GROWING = "Not a threat for now",	-- 正在生长
		},
        BEEQUEENHIVEGROWN = "Hmm~ full of honey",	-- 物品名:"巨大蜂窝"
        BEEGUARD = "These bees are good at fighting",		-- 物品名:"嗡嗡蜜蜂"
        HIVEHAT = "I don't need to be a king",				-- 物品名:"蜂王冠"
        MINISIGN =		-- 物品名:"小木牌"
        {
            GENERIC = "Small sign",				-- 常态默认
            UNDRAWN = "No words on the sign",		-- 没有画画
        },
        MINISIGN_ITEM = "This sign can be used to write and draw",		-- 物品名:"小木牌" 制造描述:"用羽毛笔在这些上面画画。"
		BEE =			-- 物品名:"蜜蜂"
		{
			GENERIC = "Bee",			-- 常态默认
			HELD = "Don't touch with bare hands",		-- 放在物品栏
		},
		BEEBOX =		-- 物品名:"蜂箱" 制造描述:"贮存你自己的蜜蜂。"
		{
			READY = "Full of honey",			-- 准备好采收的，满的
			FULLHONEY = "Full of honey",		-- 蜂蜜满了
			GENERIC = "A beehive, start beekeeping",		-- 常态默认
			NOHONEY = "Empty",				-- 没有蜂蜜
			SOMEHONEY = "Wait a bit longer to gather more...",	-- 有一些蜂蜜
			BURNT = "The beehive is burned...",		-- 烧焦的
		},
        MUSHROOM_FARM =		-- 物品名:"蘑菇农场" 制造描述:"种蘑菇。"
		{
			STUFFED = "Completely full of life...",				-- 塞满了
			LOTS = "Despite difficulties... it's thriving...",	-- 很多
			SOME = "The beginning of life...",						-- 有一些
			EMPTY = "I need to do something",					-- 空的
			ROTTEN = "Abandoned...",							-- 腐烂的--需要活木
			BURNT = "Burned...",							-- 烧焦的
			SNOWCOVERED = "Covered in snow",					-- 被雪覆盖
		},
		BEEFALO =		-- 皮弗娄牛
		{
            FOLLOWER = "The beefalo follows closely",			-- 追随状态
			GENERIC = "Wild beefalo",			-- 常态默认
			NAKED = "A plucked beefalo",				-- 牛毛被刮干净了
			SLEEPING = "Sleeping is a comfortable thing",	-- 睡着了
            --Domesticated states:
            DOMESTICATED = "It's now a friend of mine",	-- 驯化牛
            ORNERY = "Can fight alongside me",		-- 战牛
            RIDER = "Travel together.",				-- 行牛
            PUDGY = "Too fat",				-- 肉牛
            MYPARTNER = "Became a partner",			-- 牛伙伴
            DEAD = "Its life is over...",			-- 牛死亡
            DEAD_MYPARTNER = "Lonely death...",		-- 牛伙伴死亡
		},
        BEEFALOHAT = "Beefalo hat.",					-- 物品名:"牛角帽" 制造描述:"成为牛群中的一员！连气味也变得一样。"
		BEEFALOWOOL = "Fur sheared from beefalo, very warm",	-- 物品名:"牛毛"
		BEEHAT = "Essential gear for beekeepers",				-- 物品名:"养蜂帽" 制造描述:"防止被愤怒的蜜蜂蜇伤。"
        BEESWAX = "Beeswax.",							-- 物品名:"蜂蜡" 制造描述:"一种有用的防腐蜂蜡。"
		BEEHIVE = "Just a beehive.",						-- 物品名:"蜂窝"
		BEEMINE = "Hides a few bees",					-- 物品名:"蜜蜂地雷" 制造描述:"变成武器的蜜蜂。会出什么问题？"
		--BEEMINE_MAXWELL = "里面暴怒的生物无比怀念往昔的自由。",		-- 物品名:"麦斯威尔的蚊子陷阱"->单机 麦斯威尔的蚊子陷阱
		BERRIES = "Berries",							-- 物品名:"浆果"
		BERRIES_COOKED = "A bit dry after roasting",				-- 物品名:"烤浆果"
        BERRIES_JUICY = "Juicier berries",			-- 物品名:"多汁浆果"
        BERRIES_JUICY_COOKED = "A bit dry after roasting",		-- 物品名:"烤多汁浆果"
		BERRYBUSH =		-- 物品名:"浆果丛"
		{
			BARREN = "Barren.",					-- (暂无注释)
			WITHERED = "Withered plant, no sign of life",	-- 枯萎了
			GENERIC = "Full of berries",				-- 常态默认
			PICKED = "Berries have been picked",			-- 被采完了
			BURNING = "Burning...",					-- 正在燃烧
		},
		BERRYBUSH_JUICY =		-- 物品名:"多汁浆果丛"
		{
			BARREN = "Barren.",					-- (暂无注释)
			WITHERED = "Withered plant, no sign of life",	-- 枯萎了
			GENERIC = "Full of berries",				-- 默认
			PICKED = "Berries have been picked",			-- 被采完了
			BURNING = "Burning...",					-- 正在燃烧
		},
        BIRDCAGE =	-- 物品名:"鸟笼" 制造描述:"为你的鸟类朋友提供一个幸福的家。"
		{
			GENERIC = "Birdcage",						-- 默认
			OCCUPIED = "Watch the clever bird",			-- 鸟笼放了鸟
			SLEEPING = "It's asleep, very quiet",			-- 睡着了
			HUNGRY = "It might be hungry...",				-- 有点饿了
			STARVING = "It's very hungry now...",				-- 挨饿
			DEAD = "Rest in peace...",						-- 死了
			SKELETON = "Some animal bones",				-- 只剩鸟骨头了
		},
        BIRDTRAP = "Bird trap",							-- 物品名:"捕鸟陷阱" 制造描述:"捕捉会飞的动物。"
		BIRD_EGG = "Bird egg",								-- 物品名:"鸟蛋"
		BIRD_EGG_COOKED = "Fried egg",					-- 物品名:"煎蛋"
		BLOWDART_FIRE = "Can shoot arrows with fire attached",		-- 物品名:"火焰吹箭" 制造描述:"向你的敌人喷火。"
		BLOWDART_SLEEP = "Can shoot arrows that induce sleep",		-- 物品名:"催眠吹箭" 制造描述:"催眠你的敌人。"
		BLOWDART_PIPE = "Can shoot arrows",					-- 物品名:"吹箭" 制造描述:"向你的敌人喷射利齿。"
		BLOWDART_YELLOW = "Can shoot arrows with lightning attached",		-- 物品名:"雷电吹箭" 制造描述:"朝你的敌人放闪电。"
		BLUEPRINT = 		-- 物品名:"蓝图"
		{ 
            COMMON = "A piece of knowledge",		-- 普通蓝图
            RARE = "A piece of precious knowledge",		-- 稀有蓝图
        },
        SKETCH = "I've seen this before.",		-- 物品名:"{item}雕塑草图"
		COOKINGRECIPECARD =		-- 食谱卡
		{
			GENERIC = "Records a recipe",
		},
        BLUE_CAP = "Blue mushroom",				-- 物品名:"采摘的蓝蘑菇"
		BLUE_CAP_COOKED = "Cooked blue mushroom",	-- 物品名:"烤蓝蘑菇"
		BLUE_MUSHROOM =		-- 物品名:"蓝蘑菇"
		{
			GENERIC = "Blue mushroom",				-- 常态默认
			INGROUND = "Blue mushroom growing in the ground",	-- 在地里面
			PICKED = "Already picked...",			-- 被采完了
		},
		BOARDS = "A few planks",				-- 物品名:"木板" 制造描述:"更平直的木头。"
		BONESHARD = "Broken bones",			-- 物品名:"骨头碎片"
		BONESTEW = "Simmered nutritious meat stew",		-- 物品名:"炖肉汤"
		BUGNET = "Bug net",					-- 物品名:"捕虫网" 制造描述:"抓虫子用的。"
		BUSHHAT = "I don't need a disguise",			-- 物品名:"灌木丛帽" 制造描述:"很好的伪装！"
		BUTTER = "A small piece of butter",				-- 物品名:"黄油"
		BUTTERFLY =		-- 物品名:"蝴蝶"
		{
			GENERIC = "Carefree butterfly",		-- 常态默认
			HELD = "Captured butterfly",			-- 在物品栏中
		},
		BUTTERFLYMUFFIN = "This dish is called \"Butterfly Muffin\"",	-- 物品名:"蝴蝶松饼"
		BUTTERFLYWINGS = "Butterfly wings.",			-- 物品名:"蝴蝶翅膀"
		BUZZARD = "Buzzard, a type of bird",					-- 物品名:"秃鹫"
		--SHADOWDIGGER = "",		-- 物品名:"暗影挖掘者" 已经归到了暗影仆人里面,代码为"shadowworker"
        --SHADOWDANCER = "Some things you can never unsee...",  --暗影舞者 (貌似已废弃)
        CACTUS = 	-- 物品名:"仙人掌"
		{
			GENERIC = "Cactus",				-- 常态默认
			PICKED = "There was a cactus here.",		-- 被采完了
		},
		CACTUS_MEAT_COOKED = "Roasted cactus flesh",			-- 物品名:"烤仙人掌肉"
		CACTUS_MEAT = "Cactus flesh, wonder how it tastes",		-- 物品名:"仙人掌肉"
		CACTUS_FLOWER = "Cactus flower, a rare sight",		-- 物品名:"仙人掌花"
		COLDFIRE =		-- 物品名:"吸热营火" 制造描述:"这火是越烤越冷的冰火。"
		{
			EMBERS = "Small embers.",	-- 即将熄灭
			GENERIC = "Light a blue flame",	-- 常态默认
			HIGH = "Very bright fire",		-- 高
			LOW = "The fire is a bit small",			-- 低
			NORMAL = "Blue flame",		-- 普通
			OUT = "The fire has gone out",		-- 熄灭后
		},
		CAMPFIRE =		-- 物品名:"营火" 
		{
			EMBERS = "Small embers.",					-- 即将熄灭
			GENERIC = "Warm flame, reminds me of the past...",	-- 常态默认
			HIGH = "Very bright fire",						-- 高
			LOW = "The fire is a bit small",							-- 低
			NORMAL = "Bright flame",						-- 普通
			OUT = "The fire has gone out",						-- 熄灭后
		},
		CANE = "A walking stick for easy travel",		-- 物品名:"步行手杖" 制造描述:"泰然自若地快步走。
        CATCOON = "It looks very playful",		-- 物品名:"浣猫"
		CATCOONDEN = 		-- 物品名:"空心树桩"
		{
			GENERIC = "A hole dug out",	-- 常态默认
			EMPTY = "Nothing inside",		-- 空的
		},
		CATCOONHAT = "This... is it really suitable for me to wear on my head?",		-- 物品名:"猫帽" 制造描述:"适合那些重视温暖甚于朋友的人。"
		COONTAIL = "Looks like a cat's tail",				-- 物品名:"猫尾"
		CARTOGRAPHYDESK =		-- 物品名:"制图桌" 制造描述:"准确地告诉别人你去过哪里。"
		{
			GENERIC = "Record the places you've been",	-- 常态默认
			BURNING = "How did it catch fire...",		-- 正在燃烧
			BURNT = "Can't be used anymore...",			-- 烧焦的
		},
		CHARCOAL = "Charcoal",		-- 物品名:"木炭"

        CHESSPIECE_PAWN = "A pawn sculpture",		-- 物品名:"卒子雕塑"
        CHESSPIECE_ROOK =		-- 物品名:"战车雕塑"
        {
            GENERIC = "A rook sculpture",		-- 常态默认
            STRUGGLE = "The chess piece is shaking.",		-- 三基佬棋子晃动
        },
        CHESSPIECE_KNIGHT =		-- 物品名:"骑士雕塑"
        {
            GENERIC = "A knight sculpture",		-- 常态默认
            STRUGGLE = "The chess piece is shaking.",		-- 三基佬棋子晃动
        },
		CHESSPIECE_BISHOP =		-- 物品名:"主教雕塑"
        {
            GENERIC = "Bishop sculpture",		-- 常态默认
            STRUGGLE = "The chess piece is shaking.",		-- 三基佬棋子晃动
        },
        CHESSPIECE_MUSE = "A sculpture of a chess queen.",			-- 物品名:"女王雕塑"
        CHESSPIECE_FORMAL = "A sculpture of a chess king.",		-- 物品名:"国王雕塑"
        CHESSPIECE_HORNUCOPIA = "Symbolizing harvest",					-- 物品名:"丰饶角雕塑"
        CHESSPIECE_PIPE = "A toy bubble pipe sculpture in the shape of a pipe",			-- 物品名:"泡泡烟斗雕塑"
        CHESSPIECE_DEERCLOPS = "A sculpture of the Deerclops",				-- 物品名:"独眼巨鹿雕塑"
        CHESSPIECE_MOON = "I know what the real moon looks like",			-- 物品名:"“月亮” 雕塑"
        CHESSPIECE_BUTTERFLY = "Looks just like it.",				-- 物品名:"月蛾雕塑"
        CHESSPIECE_BEARGER = "A sculpture of a giant bear.",						-- 物品名:"熊獾雕塑"
        CHESSPIECE_MOOSEGOOSE = {"A sculpture of a goose.",},				-- 物品名:"麋鹿鹅雕塑"
        CHESSPIECE_DRAGONFLY = "Looks just like it, except it can't fly",		-- 物品名:"龙蝇雕塑"
		CHESSPIECE_MINOTAUR = "Looks just like it.",					-- 物品名:"远古守护者雕塑"
        CHESSPIECE_ANCHOR = "A sculpture of an anchor",						-- 物品名:"锚雕塑"
        CHESSPIECE_CARRAT = "Looks just like it.",					-- 物品名:"胡萝卜鼠雕塑"
        CHESSPIECE_MALBATROSS = "Looks just like it.",				-- 物品名:"邪天翁雕塑"
        CHESSPIECE_CRABKING = "Looks just like it.",					-- 物品名:"帝王蟹雕塑"
        CHESSPIECE_TOADSTOOL = "Looks just like it.",				-- 物品名:"毒菌蟾蜍雕塑"
        CHESSPIECE_STALKER = "Looks just like it.",					-- 物品名:"远古织影者雕塑"
        CHESSPIECE_KLAUS = "Looks just like it.",					-- 物品名:"克劳斯雕塑"
        CHESSPIECE_BEEQUEEN = "Looks just like it.",					-- 物品名:"蜂王雕塑"
        CHESSPIECE_ANTLION = "Looks just like it.",					-- 物品名:"蚁狮雕塑"
        CHESSPIECE_BEEFALO = "Looks just like it.",					-- 物品名:"皮弗娄牛雕塑"
		CHESSPIECE_KITCOON = "Many little cats stacked high!",					-- 物品名:"浣猫崽雕塑"
		CHESSPIECE_CATCOON = "Looks just like it.",					-- 物品名:"浣猫雕塑"
        CHESSPIECE_MANRABBIT = "Looks just like it.",				-- 物品名:"兔人雕塑"
        CHESSPIECE_GUARDIANPHASE3 = "Looks just like it.",			-- 物品名:"天体英雄雕塑"
        CHESSPIECE_EYEOFTERROR = "Looks just like it.",				-- 物品名:"恐怖之眼雕塑"
        CHESSPIECE_TWINSOFTERROR = "Looks just like it.",			-- 物品名:"双子魔眼雕塑"
        CHESSPIECE_DAYWALKER = "Looks just like it.",				-- 物品名:"梦魇疯猪雕塑"
        CHESSPIECE_DAYWALKER2 = "Looks just like it.",				-- 物品名:"拾荒疯猪雕塑"
        CHESSPIECE_DEERCLOPS_MUTATED = "Looks just like it.",		-- 物品名:"晶体独眼巨鹿雕塑"
        CHESSPIECE_WARG_MUTATED = "Looks just like it.",				-- 物品名:"附身座狼雕塑"
        CHESSPIECE_BEARGER_MUTATED = "Looks just like it.",			-- 物品名:"装甲熊獾雕塑"
        CHESSPIECE_SHARKBOI = "Looks just like it.",					-- 物品名:"大霜鲨雕塑"
        CHESSPIECE_WORMBOSS = "Looks just like it.",					-- 物品名:"巨大洞穴蠕虫雕塑"
        CHESSPIECE_YOTS = "Looks just like it.",						-- 物品名:"镀金洞穴蠕虫雕塑"
        CHESSPIECE_WAGBOSS_ROBOT = "Looks just like it.",			-- 物品名:"战争瓦器人雕塑"
        CHESSPIECE_WAGBOSS_LUNAR = "Looks just like it.",			-- 物品名:"天体后裔雕塑"
		CHESSPIECE_YOTH = "A knight sculpture, full of majesty.",				-- 物品名:"镀金骑士雕塑"
        CHESSPIECE_VAULT_PILLAR_GUARD = "A smaller scale guard tower",		-- 物品名:"远古戍卫塔雕塑"
		
        CHESSJUNK1 = "A broken clockwork monster.",			-- 物品名:"损坏的发条装置(主教&骑士)"
        CHESSJUNK2 = "A broken clockwork monster.",			-- 物品名:"损坏的发条装置(骑士&战车)"
        CHESSJUNK3 = "A broken clockwork monster.",			-- 物品名:"损坏的发条装置(主教&战车)"

        CHESTER = "A storage chest that can move around.",			-- 物品名:"切斯特"
		CHESTER_EYEBONE =		-- 物品名:"眼骨"
		{
			GENERIC = "A mysterious eye.",					-- 常态默认(眼睛睁开时)
			WAITING = "I wonder if it will wake up again.",		-- 阖眼状态
		},
		COOKEDMEAT = "Will roasted meat be a bit tough?",			-- 物品名:"烤大肉"
		COOKEDMONSTERMEAT = "Even cooked, I don't want to eat it.",	-- 物品名:"烤怪物肉"
		COOKEDSMALLMEAT = "A small piece of roasted meat, enough",			-- 物品名:"烤小肉"
		COOKPOT =		-- 物品名:"烹饪锅" 制造描述:"制作更好的食物。"
		{
			COOKING_LONG = "I have enough patience.",	-- 饭还需要很久
			COOKING_SHORT = "I won't be impatient.",		-- 饭快做好了
			DONE = "The food is ready.",					-- 完成了
			EMPTY = "Time to add ingredients.",					-- 空的
			BURNT = "Burnt.",						-- 烧焦的
		},
		CORN = "Hmm... it's corn",				-- 物品名:"玉米"
		CORN_COOKED = "Popcorn",				-- 物品名:"爆米花"
		CORN_SEEDS = "Corn seeds",			-- 物品名:"玉米种子"
		CARROT = "Hmm... it's a carrot",			-- 物品名:"胡萝卜"
		CARROT_COOKED = "Roasted carrot.",	-- 物品名:"烤胡萝卜"
		CARROT_PLANTED = "Carrots growing in the ground",	-- 物品名:"胡萝卜" (地里)
		CARROT_SEEDS = "Carrot seeds",		-- 物品名:"胡萝卜种子"
        WATERMELON_SEEDS = "Watermelon seeds",		-- 物品名:"西瓜种子"
        CANARY =		-- 物品名:"金丝雀"
		{
			GENERIC = "Golden color",		-- 常态默认
			HELD = "I heard canaries are hard to keep alive",	-- 物品栏中
		},
        CANARY_POISONED = "It's poisoned",		-- 金丝雀（中毒）

        CRITTERLAB = "Hmm...? What's inside?",			-- 物品名:"岩石巢穴"
        CRITTER_GLOMLING = "A fluffy little creature",		-- 物品名:"小格罗姆"
        CRITTER_DRAGONLING = "I've seen what it grows into",	-- 物品名:"小龙蝇"
		CRITTER_LAMB = "Hmm...? A strange sheep.",			-- 物品名:"小钢羊"
        CRITTER_PUPPY = "A tamed puppy.",					-- 物品名:"小座狼"
        CRITTER_KITTEN = "A young catcoon.",					-- 物品名:"小浣猫"
        CRITTER_PERDLING = "Hmm! A cute chick",			-- 物品名:"小火鸡"
		CRITTER_LUNARMOTHLING = "It comes from the moon, so beautiful",		-- 物品名:"小蛾子"

        CROW =		-- 物品名:"乌鸦"
		{
			GENERIC = "Crow",		-- 常态默认
			HELD = "A crow",		-- 物品栏里
		},
		
		CUTGRASS = "Some grass",			-- 物品名:"采下的草"
		CUTREEDS = "Some reeds",			-- 物品名:"采下的芦苇"
		CUTSTONE = "Can be used to build houses",	-- 物品名:"石砖" 制造描述:"切成正方形的石头。"
		--DEADLYFEAST = "这，不错的最后一餐。",		-- 物品名:"致命的盛宴"->致命盛宴 单机
		DEER =		-- 物品名:"无眼鹿"
		{
			GENERIC = "Its fur is too long, covering its eyes",		-- 常态默认(无角的)
			ANTLER = "Maybe I need its antler",			-- 长角的
		},
        DEER_ANTLER = "Antler from some deer",						-- 物品名:"鹿角"
        DEER_GEMMED = "The gem on its head gives it greater power",	-- 物品名:"无眼鹿"(有宝石的)
		DEERCLOPS = "A one-eyed deer-headed monster.",					-- 物品名:"独眼巨鹿"
		DEERCLOPS_EYEBALL = "The eyeball of a Deerclops.",			-- 物品名:"独眼巨鹿眼球"
		EYEBRELLAHAT =	"It longs for the sky.",				-- 物品名:"眼球伞" 制造描述:"面向天空的眼球让你保持干燥。"
		--DEPLETED_GRASS =		-- 物品名:"草"(单机版冒险模式资源枯竭限定)
		--{
		--	GENERIC = "一丛草的遗迹。",		-- 常态默认
		--},
        GOGGLESHAT = "Will I look good wearing these goggles?",		-- 物品名:"时髦的护目镜" 制造描述:"你可以瞪大眼睛看装饰性护目镜。"
        DESERTHAT = "Protects the eyes when playing in the sand.",					-- 物品名:"沙漠护目镜" 制造描述:"从你的眼睛里把沙子揉出来。"
        ANTLIONHAT = "It makes landscaping work much easier",		-- 物品名:"刮地皮头盔" 制造描述:"“旧地不去，新地不来。”"
		--DEVTOOL = "It smells of bacon!",		-- 物品名:"开发工具"(单机独有)  
		--DEVTOOL_NODEV = "I'm not strong enough to wield it.",

        DIRTPILE = "Who's been here?",				-- 物品名:"可疑的土堆"
		DRAGONFLY = "I'd rather not anger it",			-- 物品名:"龙蝇"
		ARMORDRAGONFLY = "Armor made from scales",	-- 物品名:"鳞甲" 制造描述:"脾气火爆的盔甲。"
		DRAGON_SCALES = "Scales that bear pain.",		-- 物品名:"鳞片"
        DRAGONFLYCHEST =	-- 物品名:"龙鳞宝箱" 制造描述:"一种结实且防火的容器。"
		{
			GENERIC = "A large fireproof chest",						-- 常态默认
            UPGRADED_STACKSIZE = "Fireproof, and bigger.",	-- 用弹性空间制造器升级后
		},
        DRAGONFLYFURNACE = 		-- 物品名:"龙鳞火炉" 制造描述:"给自己建造一个苍蝇暖炉。"
		{
			HAMMERED = "Can it be repaired...",					-- 被锤了(疑似已废弃)
			GENERIC = "Hmm, a high-temperature furnace.", --no gems		-- 常态默认(现在的检查语音)
			NORMAL = "Hmm, a high-temperature furnace.", --one gem		-- 普通(疑似已废弃)
			HIGH = "High-temperature furnace, flames blazing.", --two gems	-- 高(疑似已废弃)
		},
        HUTCH = "A chest monster for storing things",		-- 物品名:"哈奇"
        HUTCH_FISHBOWL =		-- 物品名:"星空"
        {
            GENERIC = "There's a little fish inside",		-- 鱼活着
            WAITING = "Hmm... the little fish is dead...",		-- 鱼死亡
        },
		--LAVASPIT = 		-- 物品名:"龙蝇唾液"(单机巨人国DLC)
		--{
		--	HOT = "它在喷火。",
		--	COOL = "它凉下来了，气味很古怪。",
		--},
		LAVA_POND = "Scorching lava",			-- 物品名:"岩浆池"
		LAVAE = "A bug born from bathing in lava",		-- 物品名:"岩浆虫"
		LAVAE_COCOON = "Frozen eggs",		-- 物品名:"冷冻虫卵"
		LAVAE_PET = 		-- 物品名:"超级可爱岩浆虫"
		{
			STARVING = "It's starving",		-- 饥饿值≤25
			HUNGRY = "It's hungry",				-- 25<饥饿值≤50
			CONTENT = "It seems a bit hungry",		-- 50<饥饿值≤75
			GENERIC = "A happy lavae",	-- 75<饥饿值常态默认
		},
        LAVAE_EGG = 		-- 物品名:"岩浆虫卵"
		{
			GENERIC = "Hmm, what's inside?",		-- 常态默认
		},
		LAVAE_EGG_CRACKED = 		-- 物品名:"岩浆虫卵"(孵化中)
		{
			COLD = "This egg needs to be kept warm",		-- 过冷
			COMFY = "What will hatch from it",		-- 常态默认
		},
		LAVAE_TOOTH = "A tooth, also a token.",		-- 物品名:"岩浆虫尖牙"

		DRUMSTICK = "Bird leg",								-- 物品名:"鸟腿"
		DRUMSTICK_COOKED = "Roasted bird leg",				-- 物品名:"炸鸟腿"
		DUG_BERRYBUSH = "Can be transplanted elsewhere",			-- 采下的浆果丛
		DUG_BERRYBUSH_JUICY = "Can be transplanted elsewhere",		-- 采下的多汁浆果丛
		DUG_GRASS = "Plant somewhere else",						-- 挖掘的草丛
		DUG_MARSH_BUSH = "Hmm... full of thorns",				-- 物品名:"尖刺灌木"(物品栏中)
		DUG_SAPLING = "A sapling, find a place to plant it.",	-- 物品名:"树苗"
		DRAGONFRUIT = "Dragonfruit",					-- 物品名:"火龙果"
		DRAGONFRUIT_COOKED = "Roasted dragonfruit",	-- 物品名:"烤火龙果"
		DRAGONFRUIT_SEEDS = "Dragonfruit seeds.",		-- 物品名:"火龙果种子"
		DRAGONPIE = "Dragonfruit pie.",				-- 物品名:"火龙果派"
		DURIAN = "Durian",						-- 物品名:"榴莲"
		DURIAN_COOKED = "Roasted durian",			-- 物品名:"超臭榴莲"
		DURIAN_SEEDS = "Durian seeds",			-- 物品名:"榴莲种子"
		EARMUFFSHAT = "Hmm? You want me to wear it...?",	-- 物品名:"兔耳罩" 制造描述:"毛茸茸的保暖物品。"
		EGGPLANT = "Eggplant",						-- 物品名:"茄子"
		EGGPLANT_COOKED = "Roasted eggplant",			-- 物品名:"烤茄子"
		EGGPLANT_SEEDS = "Eggplant seeds.",			-- 物品名:"茄子种子"

        --TURNIP = " ",				--大萝卜(暴食)
        --TURNIP_COOKED = " ",		--烤大萝卜(暴食)
        --TURNIP_SEEDS = " ",		--大萝卜种子(圆形种子)(暴食)
        GARLIC = "Garlic",						--大蒜
        GARLIC_COOKED = "Roasted garlic",			--烤大蒜
        GARLIC_SEEDS = "Garlic seeds",			--大蒜种子(种子荚)
        ONION = "Onion",							--洋葱
        ONION_COOKED = "Roasted onion",			--烤洋葱
        ONION_SEEDS = "Onion seeds",				--洋葱种子(尖形种子)
        POTATO = "Potato",						--土豆
        POTATO_COOKED = "Baked potato",				--烤土豆
        POTATO_SEEDS = "Potato seeds",				--土豆种子(毛茸茸的种子)
        TOMATO = "Tomato",						--番茄
        TOMATO_COOKED = "Roasted tomato",			--烤番茄
        TOMATO_SEEDS = "Tomato seeds",			--番茄种子(带刺的种子)
        ASPARAGUS = "Asparagus", 					--芦笋
        ASPARAGUS_COOKED = "Roasted asparagus",			--烤芦笋
        ASPARAGUS_SEEDS = "Asparagus seeds",			--芦笋种子(筒状种子)
        PEPPER = "Pepper",						--辣椒
        PEPPER_COOKED = "Can pepper be roasted?",		--烤辣椒
        PEPPER_SEEDS = "Pepper seeds",				--辣椒种子(块状种子)

        ENDTABLE = 		-- 物品名:"茶几" 制造描述:"一张装饰桌。"
		{
			BURNT = "All burned...",						-- 烧焦的
			GENERIC = "There's a potted flower on the table",					-- 常态默认(插着花瓣时)
			EMPTY = "Hmm, I can try arranging flowers",			-- 花瓶里什么都没有
			WILTED = "Ah... wilted...",					-- 茶几花瓶里的光源枯萎了(因为插花不会枯萎)
			FRESHLIGHT = "It's glowing, lighting up whose night?",	-- 新的发光的(比如插入发光浆果)
			OLDLIGHT = "A small light can't last long",		-- 发光的即将枯萎
		},
		DECIDUOUSTREE = 		-- 物品名:"桦栗树"
		{
			BURNING = "It's burning fiercely.",				-- 正在燃烧
			BURNT = "Burnt out.",					-- 烧焦的
			CHOPPED = "I need wood, I have to do it.",	-- 被砍了
			POISON = "Eerie and frightening...",					-- 毒化的
			GENERIC = "A normal birch tree",				-- 常态默认
		},
		ACORN = "Birch nut",					-- 物品名:"桦栗果"
        ACORN_SAPLING = "Can be planted in soil",	-- 物品名:"桦栗树树苗"
		ACORN_COOKED = "Roasted birch nut",		-- 物品名:"烤桦栗果"
		BIRCHNUTDRAKE = "Such an annoying creature.",	-- 物品名:"桦栗果精"
		EVERGREEN =		-- 物品名:"常青树"
		{
			BURNING = "It's burning fiercely.",				-- 正在燃烧
			BURNT = "Burnt out.",					-- 烧焦的
			CHOPPED = "I need wood, I have to do it.",	-- 被砍了
			GENERIC = "An evergreen tree",				-- 常态默认
		},
        EVERGREEN_SPARSE =		-- 物品名:"粗壮常青树"
		{
			BURNING = "It's burning fiercely.",				-- 正在燃烧
			BURNT = "Burnt out.",					-- 烧焦的
			CHOPPED = "I need wood, I have to do it.",	-- 被砍了
			GENERIC = "A large evergreen tree",				-- 常态默认
		},
		TWIGGYTREE = 		-- 物品名:"多枝树"
		{
			BURNING = "It's burning fiercely.",				-- 正在燃烧
			BURNT = "Burnt out.",					-- 烧焦的
			CHOPPED = "It was cut down",					-- 被砍了
			GENERIC = "Fragile branches, ready to fall anytime.",	-- 常态默认
			DISEASED = "It no longer clings to this world...",		-- 生病了(机制已移除)
		},
		TWIGGY_NUT_SAPLING = "A sapling that will grow into a new tree",	-- 物品名:"多枝树苗"
        TWIGGY_OLD = "Its branches are fragile",					-- 物品名:"多枝树"(年老状态)
		TWIGGY_NUT = "Seed of a twiggy tree",					-- 物品名:"多枝树种"(多枝树果)
		EYEPLANT = "They obey their master without question.",				-- 物品名:"眼球草"
		INSPECTSELF = "I'm fine.",						-- 检查自己
		FARMPLOT =		-- 农场布景(疑似废弃)
		{
			GENERIC = "What seed should I plant?",						-- 常态默认
			GROWING = "Lush tendrils coil around the soil.",
			NEEDSFERTILIZER = "This land is cold and lifeless.",
			BURNT = "This land has been burned, losing its vitality.",	-- 烧焦的
		},
        FEATHERHAT = "A hat woven from feathers",			-- 物品名:"羽毛帽" 制造描述:"头上的装饰。"
        FEATHER_CROW = "Black feather",			-- 物品名:"黑色羽毛"
		FEATHER_ROBIN = "Redbird feather.",			-- 物品名:"红色羽毛"
		FEATHER_ROBIN_WINTER = "Snowbird feather",	-- 物品名:"蔚蓝羽毛"
		FEATHER_CANARY = "Canary feather",		-- 物品名:"黄色羽毛"
		FEATHERPENCIL = "A pen that can write",		-- 物品名:"羽毛笔" 制造描述:"是的，羽毛是必须的。"
        COOKBOOK = "My cooking experience.",			-- 物品名:"烹饪指南" 制造描述:"查看你收集的食谱"
		FEM_PUPPET = "I have no obligation to help others.",-- 没找到, 但根据台词, 貌似是王座上的查理?
		FIREFLIES =		-- 物品名:"萤火虫"
		{
			GENERIC = "A faint light in the darkness.",				-- 常态默认
			HELD = "Hmm... perhaps, this is fine as it is.",	-- 物品栏里
		},
		FIREPIT =		-- 物品名:"火坑" 制造描述:"一种更安全、更高效的营火。"
		{
			EMBERS = "About to go out...",					-- 即将熄灭
			GENERIC = "Rising flames, hmm... so warm...",	-- 常态默认
			HIGH = "Blazing fire",					-- 高
			LOW = "The fire is a bit small",						-- 低
			NORMAL = "It brings comfort.",				-- 普通
			OUT = "I prefer it when it's warm",			-- 熄灭后
		},
		COLDFIREPIT =		-- 物品名:"吸热火坑" 制造描述:"燃烧效率更高，但仍然越烤越冷。"
		{
			EMBERS = "Hmm... looks like it's about to go out",	-- 即将熄灭
			GENERIC = "Cold flame.",		-- 常态默认
			HIGH = "Very bright fire",			-- 高
			LOW = "The fire is a bit small",				-- 火焰低
			NORMAL = "Blue flame",			-- 普通
			OUT = "Can be relit when needed",		-- 熄灭后
		},
		FIRESTAFF = "A staff that can release fire",		-- 物品名:"火魔杖" 制造描述:"利用火焰的力量！"
        ICESTAFF = "A staff with freezing effect.",	-- 物品名:"冰魔杖" 制造描述:"把敌人冰冻在原地。"
		FIRESUPPRESSOR = 		-- 物品名:"雪球发射器" 制造描述:"拯救植物，扑灭火焰，可添加燃料。"
		{	
			ON = "Extinguish nearby fires",		-- 开启
			OFF = "Leave it off for now",		-- 关闭
			LOWFUEL = "Fuel is running low",	-- 燃料不足
		},
		FISH = "A fish, should taste good when roasted",		-- 物品名:"鱼"
		FISHINGROD = "Hmm... should I go fishing too?",	-- 物品名:"钓竿" 制造描述:"去钓鱼。为了鱼。"
		FISHSTICKS = "Fried fish sticks",					-- 物品名:"炸鱼排"
		FISHTACOS = "A dish with fish wrapped inside",		-- 物品名:"鱼肉玉米卷"
		FISH_COOKED = "Hmm... roasted fish.",			-- 物品名:"烤鱼"
		FLINT = "Flint.",						-- 物品名:"燧石"
		FLOWER = 		-- 物品名:"花"
		{
            GENERIC = "A beautiful flower.",	-- 常态默认(一般的花)
            ROSE = "A rose",			-- 玫瑰
        },
        FLOWER_WITHERED = "The flower has wilted",		-- 物品名:"枯萎的花"
		FLOWERHAT = "A garland",		-- 物品名:"花环" 制造描述:"放松神经的东西。"
		FLOWER_EVIL = "Hmm~ an ominous flower",		-- 物品名:"邪恶花"
		FOLIAGE = "Fern frond",		-- 物品名:"蕨叶"
		FOOTBALLHAT = "A helmet",		-- 物品名:"橄榄球头盔" 制造描述:"保护你的脑壳。"
        FOSSIL_PIECE = "Some fossil fragments",		-- 物品名:"化石碎片"
        FOSSIL_STALKER =		-- 物品名:"奇异的骨架"
        {
			GENERIC = "I want to put it back",		-- 常态默认
			FUNNY = "How to assemble this",			-- 还没拼好
			COMPLETE = "Assembled.",			-- 搭建完成
        },
        STALKER = "It's resurrecting...",		-- 物品名:"复活的骨架"
        STALKER_ATRIUM = "An undead from ancient times, do we fight?",	-- 物品名:"远古织影者"
        STALKER_MINION = "Too many!",		-- 物品名:"编织暗影" (远古织影者召唤的小怪)
        THURIBLE = "The scent of this incense burner is a bit unpleasant",		-- 物品名:"暗影香炉"
        ATRIUM_OVERGROWTH = "What is recorded on it?",		-- 物品名:"远古方尖碑"
		FROG =		-- 物品名:"青蛙"
		{
			DEAD = "The frog is dead",		-- 死了
			GENERIC = "A frog",		-- 常态默认
			SLEEPING = "It's sleeping.",		-- 睡着了
		},
		FROGGLEBUNWICH = "So frog legs can be used in cooking too",		-- 物品名:"蛙腿三明治"
		FROGLEGS = "It's broken off from a frog.",		-- 物品名:"蛙腿"
		FROGLEGS_COOKED = "Roasted frog legs...",		-- 物品名:"烤蛙腿"
		FRUITMEDLEY = "Served in a cup, sweet and sour.",		-- 物品名:"水果圣代"
		FURTUFT = "Fur shed from a bear", 		-- 物品名:"毛丛"
		GEARS = "A gear",		-- 物品名:"齿轮"
		GHOST = "A ghost?? A ghost!!",		-- 物品名:"幽灵"
		GOLDENAXE = "Golden axe",		-- 物品名:"黄金斧头" 制造描述:"砍树也要有格调！"
		GOLDENPICKAXE = "Golden pickaxe",		-- 物品名:"黄金鹤嘴锄" 制造描述:"像大Boss一样砸碎岩石。"
		GOLDENPITCHFORK = "Golden pitchfork",		-- 物品名:"黄金干草叉" 制造描述:"重新布置整个世界。"
		GOLDENSHOVEL = "Golden shovel",		-- 物品名:"黄金铲子" 制造描述:"挖掘作用相同，但使用寿命更长。"
		GOLDNUGGET = "Gold, it's precious.",		-- 物品名:"金块"
		GRASS =		-- 物品名:"草"
		{
			BARREN = "It needs fertilizer.",		-- 
			WITHERED = "It can't withstand such high temperature.",		-- 枯萎了
			BURNING = "Smells strange.",		-- 正在燃烧
			GENERIC = "Just a tuft of grass.",		-- 默认
			PICKED = "Already harvested",		-- 被采完了
			DISEASED = "Sick",		-- 生病了(机制已移除)
			DISEASING = "Getting sick...",		-- 生病中(机制已移除)
		},
		GRASSGEKKO = 			-- 物品名:"草壁虎"
		{
			GENERIC = "When it runs, it drops a lot of grass",			-- 常态默认
			DISEASED = "Sick",		-- 生病了(机制已移除)
		},
		GREEN_CAP = "Green mushroom, can it be eaten?",		-- 物品名:"采摘的绿蘑菇"
		GREEN_CAP_COOKED = "Roasted green mushroom, should be edible.",		-- 物品名:"烤绿蘑菇"
		GREEN_MUSHROOM =		-- 物品名:"绿蘑菇"
		{
			GENERIC = "Green mushroom",		-- 常态默认
			INGROUND = "Should I pull it out?",	-- 在地里面
			PICKED = "Already picked",		-- 被采完了
		},
		GUNPOWDER = "Careful of explosion",		-- 物品名:"火药" 制造描述:"一把火药。"
		HAMBAT = "Why fight with food...",		-- 物品名:"火腿棒" 制造描述:"舍不得火腿套不着狼。"
		HAMMER = "A good hammer",		-- 物品名:"锤子" 制造描述:"敲碎各种东西。"
		HEALINGSALVE = "Better to have it and not need it.",		-- 物品名:"治疗药膏" 制造描述:"对割伤和擦伤进行消毒杀菌。"
		HEATROCK =		-- 物品名:"暖石" 制造描述:"储存热能供旅行途中使用。"
		{
			FROZEN = "As cold as space",			-- 冰冻
			COLD = "Cooled down",					-- 冷了
			GENERIC = "It sits there quietly",		-- 常态默认
			WARM = "Very warm, maybe can be used to ward off the cold",-- 温暖
			HOT = "Glowing hot",					-- 热了
		},
		HOMESIGN =		-- 物品名:"路牌" 制造描述:"在世界中留下你的标记。"
		{
			GENERIC = "Leave a mark so it's easier to come back later",		-- 常态默认
            UNWRITTEN = "I should write something...",		-- 没有写字
			BURNT = "Burned... can't see what was written",		-- 烧焦的
		},
		ARROWSIGN_POST =		-- 物品名:"指路标志" 制造描述:"对这个世界指指点点。或许只是打下手势。"
		{
			GENERIC = "Just a sign, so you don't get lost",		-- 常态默认
            UNWRITTEN = "I should write something on it",		-- 没有写字
			BURNT = "Burned... can't see what was written",		-- 烧焦的
		},
		--ARROWSIGN_PANEL =		-- 物品名:"指路标志"(疑似废弃)
		--{
		--	GENERIC = "我做了个标记，不过是暂时的。",		-- 物品名:"指路标志"常态默认
        --    UNWRITTEN = "它一脸茫然，很快便会透露秘密。",		-- 物品名:"指路标志"->没有写字
		--	BURNT = "烧坏了...看不清原来写了什么",		-- 物品名:"指路标志"->烧焦的
		--},
		HONEY = "Sweet honey!",		-- 物品名:"蜂蜜"
		HONEYCOMB = "A whole piece of honeycomb",		-- 物品名:"蜜脾"
		HONEYHAM = "Fragrant ham glazed with sweet honey sauce, delicious!",		-- 物品名:"蜜汁火腿"
		HONEYNUGGETS = "Such a fragrant smell",		-- 物品名:"蜜汁卤肉"
		HORN = "Horn",		-- 物品名:"牛角"
		HOUND = "A dog with ill intent",		-- 物品名:"猎犬"
		HOUNDCORPSE =		-- 物品名:"猎犬尸体"(启蒙区域)
		{
			GENERIC = "It's dead...",		-- 常态默认
			BURNING = "The corpse is burning...",		-- 正在燃烧
			REVIVING = "It can actually revive",		-- 猎犬尸体复活(启蒙区域)
		},
		HOUNDBONE = "Some kind of bone",		-- 物品名:"犬骨"
		HOUNDMOUND = "Hmm? Those hounds come from this place?",		-- 物品名:"猎犬丘"
        FIREHOUND = "No different from ordinary hounds",		-- 物品名:"红色猎犬"
		ICEHOUND = "No different from ordinary hounds",		-- 物品名:"蓝色猎犬"
		ICEBOX = "It's a refrigerator, I know that.",		-- 物品名:"冰箱" 制造描述:"延缓食物变质。"
		ICEHAT = "It will get my hair wet",		-- 物品名:"冰帽" 制造描述:"用科学技术合成的冰帽。"
		INSANITYROCK =		-- 物品名:"方尖碑"(高理智版)
		{
			ACTIVE = "It cannot block my way",		-- 激活了(升起)
			INACTIVE = "A small stone, pointy",		-- 没有激活(降下)
		},
		JAMMYPRESERVES = "A little jam.",		-- 物品名:"果酱"
		KABOBS = "Roasted meat skewered on a stick",		-- 物品名:"肉串"
		KILLERBEE =		-- 物品名:"杀人蜂"
		{
			GENERIC = "It's not a bee",		-- 常态默认
			HELD = "Hope it doesn't escape",		-- 物品栏里
		},
		KOALEFANT_SUMMER = "A lonely koalefant.",	-- 物品名:"考拉象"
		KOALEFANT_WINTER = "It endures the harsh weather.",	-- 物品名:"考拉象"(冬)
		KRAMPUS = "A thief from hell",					-- 物品名:"坎普斯"
		KRAMPUS_SACK = "The thief's sack",				-- 物品名:"坎普斯背包"
		LEIF = "A tree with eyes, how strange",				-- 物品名:"树精守卫"
		LEIF_SPARSE = "A tree with eyes, how strange",			-- 物品名:"树精守卫"(粗壮)
		LIGHTER  = "Lighter",						-- 物品名:"薇洛的打火机" 制造描述:"火焰在雨中彻夜燃烧。"
		LIGHTNING_ROD =			-- 物品名:"避雷针" 制造描述:"防雷劈。"
		{
			CHARGED = "It stores a lot of electrical energy",		-- 已充电
			GENERIC = "Lightning rod, it can guide lightning into the ground",	-- 常态默认
		},
		LIGHTNINGGOAT = 		-- 物品名:"伏特羊"
		{
			GENERIC = "There are sheep here too",		-- 常态默认
			CHARGED = "They are all electrified",		-- 充电的
		},
		LIGHTNINGGOATHORN = "Goat horn",			-- 物品名:"伏特羊角"
		GOATMILK = "The product of that electric goat",		-- 物品名:"带电的羊奶"
		LITTLE_WALRUS = "The little one isn't as aggressive.",		-- 物品名:"小海象"
		LIVINGLOG = "Eerie wood...",		-- 物品名:"活木头" 制造描述:"用你的身体来代替\n你该干的活吧。"
		LOG =		-- 物品名:"木头"
		{
			BURNING = "A burning log.",		-- 正在燃烧
			GENERIC = "Wood, can be used for building",		-- 常态默认
		},
		LUCY = "Just an axe",				-- 物品名:"露西斧"
		LUREPLANT = "Lureplant",				-- 物品名:"食人花"
		LUREPLANTBULB = "Lureplant bulb",		-- 物品名:"食人花种子"
		--MALE_PUPPET = "",		-- 物品名:"木头"(单机版独有)

		MANDRAKE_ACTIVE = "It's following me.",				-- 物品名:"曼德拉草"(活动形态)
		MANDRAKE_PLANTED = "A magical creature... or plant?",	-- 物品名:"曼德拉草"(植物形态)
		COOKEDMANDRAKE = "Roasted precious ingredient",				-- 物品名:"熟曼德拉草"
		MANDRAKE = "Hmm? Mandrake...",					-- 物品名:"曼德拉草"(死亡的)
        MANDRAKESOUP = "Sorry, I ended up making it into soup",		-- 物品名:"曼德拉草汤"
        MANDRAKE_COOKED = "Now it's just food.",			-- 熟的曼德拉草？

        MAPSCROLL = "A blank map",				-- 物品名:"地图" 制造描述:"向别人展示你看到什么！"
        MARBLE = "Marble",					-- 物品名:"大理石"
        MARBLEBEAN = "Marble bean",				-- 物品名:"大理石豌豆" 制造描述:"种植一片大理石森林。"
        MARBLEBEAN_SAPLING = "If planted, it will grow",		-- 物品名:"大理石芽"(被刚种下去的大理石豌豆)
        MARBLESHRUB = "Marble that can be mined when grown",		-- 物品名:"大理石灌木"
        MARBLEPILLAR = "Marble pillar",		-- 物品名:"大理石柱"
        MARBLETREE = "A tree, but made of marble",		-- 物品名:"大理石树"
        MARSH_BUSH =		-- 物品名:"尖刺灌木"
        {
			BURNT = "Burnt",							-- 烧焦的
            BURNING = "Burning fiercely, I don't want to get close.",		-- 正在燃烧
            GENERIC = "Hmm, need protective gear to harvest.",	-- 常态默认
            PICKED = "Already harvested",						-- 被采完了
        },
        BURNT_MARSH_BUSH = "It's burned down.",		-- 物品名:"尖刺灌木"
        MARSH_PLANT = "Weeds growing by the water",		-- 物品名:"植物"(池塘边不知名的植物)
        MARSH_TREE =		-- 物品名:"针刺树"
        {
            BURNING = "It's burning.",		-- 正在燃烧
            BURNT = "Burnt.",		-- 烧焦的
            CHOPPED = "Its needles couldn't protect it.",		-- 被砍了
            GENERIC = "A tree full of thorns.",		-- 常态默认
        },
        --MAXWELL = "他让我觉得有一种奇怪的亲切感。",		-- 物品名:"麦斯威尔"->单机 麦斯威尔
        --MAXWELLHEAD = "他确实对戏剧有品味。",		-- 物品名:"麦斯威尔的头"->单机 麦斯威尔的头
        --MAXWELLLIGHT = "多么奇妙的光芒。",		-- 物品名:"麦斯威尔灯"->单机 麦斯威尔的灯
        --MAXWELLLOCK = "看起来充满魔力。",		-- 物品名:"梦魇锁"->单机 麦斯威尔的噩梦锁
		        --MAXWELLTHRONE = "Not quite what I expected.",		-- 物品名:"梦魇王座"->单机 麦斯威尔的噩梦王座
        MEAT = "A piece of meat",		-- 物品名:"肉"
        MEATBALLS = "A serving of meatballs.",		-- 物品名:"肉丸"
        MEATRACK =		-- 物品名:"晾肉架" 制造描述:"晾肉的架子。"
        {
            DONE = "The meat is dried.",		-- 完成了
            DRYING = "It sways in the dry wind.",		--正在风干
            DRYINGINRAIN = "The rain makes it harder to dry.",		-- 雨天风干
            GENERIC = "I can hang meat here.",		-- 常态默认
            BURNT = "A burnt rack can't dry things",		-- 烧焦的
            DONE_NOTMEAT = "Done drying.",		-- 非肉类晾晒完成(比如海带)
            DRYING_NOTMEAT = "It sways in the dry wind.",		-- 非肉类晾晒中(比如海带)
            DRYINGINRAIN_NOTMEAT = "The rain makes it harder to dry.",		-- 非肉类雨天晾晒(比如海带)
        },
        MEAT_DRIED = "Dried meat lasts longer.",		-- 物品名:"风干肉"
        MERM = "Disgusting swamp monster!",		-- 物品名:"鱼人"
        MERMHEAD =		-- 物品名:"鱼人头"
        {
            GENERIC = "So smelly!",		-- 常态默认
            BURNT = "Burned, but the stench remains...",		-- 烧焦的
        },
        MERMHOUSE =		-- 物品名:"漏雨的小屋"
        {
            GENERIC = "A leaky hut",		-- 常态默认
            BURNT = "Now even more dilapidated...",		-- 烧焦的
        },
        MINERHAT = "A hat that definitely can light up",				-- 物品名:"矿工帽" 制造描述:"用你脑袋上的灯照亮夜晚。"
        MONKEY = "Monkeys that have lived in caves for a long time",				-- 物品名:"穴居猴"
        MONKEYBARREL = "Will there be many monkeys hidden inside?",			-- 物品名:"穴居猴桶"
        MONSTERLASAGNA = "Looks a bit suspicious... probably shouldn't eat it",	-- 物品名:"怪物千层饼"
        FLOWERSALAD = "A dish made from cactus flowers",				-- 物品名:"花沙拉"
        ICECREAM = "An ice cream in summer would be very refreshing.",		-- 物品名:"冰淇淋"
        WATERMELONICLE = "A popsicle made of watermelon, cool and refreshing.",	-- 物品名:"西瓜冰棍"
        TRAILMIX = "A snack of dried fruit",						-- 物品名:"什锦干果"
        HOTCHILI = "Stewed meat, but with lots of chili.",			-- 物品名:"辣椒炖肉"
        GUACAMOLE = "Guacamole, but not made from avocados.",		-- 物品名:"鳄梨酱"
        MONSTERMEAT = "Only eat this meat when extremely hungry",		-- 物品名:"怪物肉"
        MONSTERMEAT_DRIED = "Even dried, don't expect me to eat this",		-- 物品名:"怪物肉干"
        MOOSE = "Moosegoose... is it a deer or a goose? Maybe neither",				-- 物品名:"麋鹿鹅"
        MOOSE_NESTING_GROUND = "In spring, the geese will appear",			-- 物品名:"麋鹿鹅筑巢地"
        MOOSEEGG = "A huge goose egg",						-- 物品名:"麋鹿鹅蛋"
        MOSSLING = "Moosegoose chicks, hope they behave",			-- 物品名:"麋鹿鹅幼崽"
        FEATHERFAN = "Fan yourself when it's hot",				-- 物品名:"羽毛扇" 制造描述:"超柔软、超大的扇子。"
        MINIFAN = "A small windmill that spins when you run, played with it as a kid.",			-- 物品名:"旋转的风扇" 制造描述:"你得跑起来，才能带来风！"
        GOOSE_FEATHER = "Moosegoose down",							-- 物品名:"麋鹿鹅羽毛"
        STAFF_TORNADO = "Can summon a storm, nothing to do with the Yatogami sisters.",			-- 物品名:"天气风向标" 制造描述:"把你的敌人吹走。"
        MOSQUITO =		-- 物品名:"蚊子"
        {
            GENERIC = "Damn mosquitoes...",				-- 常态默认
            HELD = "Why did I catch it again?",		-- 物品栏里
        },
        MOSQUITOSACK = "A blood sac dropped from a mosquito",		-- 物品名:"蚊子血囊"
        MOUND =		-- 物品名:"坟墓"
        {
            DUG = "Dug up, how terrible.",			-- 被挖了
            GENERIC = "A grave... may the dead rest in peace.",		-- 常态默认
        },
        NIGHTLIGHT = "It burns with a dark light",		-- 物品名:"暗夜灯" 制造描述:"用你的噩梦点亮夜晚。"
        NIGHTMAREFUEL = "Like a residue of energy",	-- 物品名:"噩梦燃料" 制造描述:"傻子和疯子使用的邪恶残渣。"
        NIGHTSWORD = "This sword... drives people crazy...",		-- 物品名:"暗夜剑" 制造描述:"造成噩梦般的伤害。"
        NITRE = "A mineral",						-- 物品名:"硝石"
        ONEMANBAND = "I don't know how to play this...",		-- 物品名:"独奏乐器" 制造描述:"疯子音乐家也有粉丝。"
        OASISLAKE =		-- 物品名:"湖泊"
		{
			GENERIC = "A beautiful lake",				-- 常态默认
			EMPTY = "Hmm? This seems to have been an oasis...",	-- 干涸
		},
        PANDORASCHEST = "A very ornate chest, what could be inside?",	-- 物品名:"华丽箱子"
        PANFLUTE = "I'd like to lull you to sleep.",						-- 物品名:"排箫" 制造描述:"抚慰凶猛野兽的音乐。"
        PAPYRUS = "Paper made from papyrus",							-- 物品名:"莎草纸" 制造描述:"用于书写。"
        WAXPAPER = "Looks like it can preserve food well.",			-- 物品名:"蜡纸" 制造描述:"用于打包东西。"
        PENGUIN = "They waddle when they walk",						-- 物品名:"企鸥"
        PERD = "Hmm... it's eaten too many berries",						-- 物品名:"火鸡"
        PEROGIES = "Small and cute nutritious dumplings.",					-- 物品名:"波兰水饺"
        PETALS = "These petals are beautiful",							-- 物品名:"花瓣"
        PETALS_EVIL = "These petals... their aura makes me dizzy",		-- 物品名:"恶魔花瓣/深色花瓣"
        PHLEGM = "Disgusting! Don't touch my hair!",			-- 物品名:"脓鼻涕"
        PICKAXE = "Can be used for mining",							-- 物品名:"鹤嘴锄" 制造描述:"凿碎岩石。"
        PIGGYBACK = "A good backpack...",							-- 物品名:"猪皮包" 制造描述:"能装许多东西，但会减慢你的速度。"
        PIGHEAD =		-- 物品名:"猪头"
        {
            GENERIC = "Tribal trophy?",	-- 常态默认
            BURNT = "It's burnt.",		-- 烧焦的
        },
        PIGHOUSE =		-- 物品名:"猪屋" 制造描述:"可以住一只猪。"
        {
            FULL = "No more room",				-- 满了
            GENERIC = "A primitive wooden house.",		-- 常态默认
            LIGHTSOUT = "Is there anyone inside...?",		-- 关灯了
            BURNT = "Burned down",					-- 烧焦的
        },
        PIGKING = "It was just a king once...",		-- 物品名:"猪王"
        PIGMAN =		-- 物品名:"猪人"
        {
            DEAD = "It's peaceful",				-- 死了
            FOLLOWER = "Does it want to be my friend?",	-- 追随者
            GENERIC = "Pigman",				-- 常态默认
            GUARD = "Is there something nearby scaring it?",	-- 警戒
            WEREPIG = "It's gone mad...",			-- 疯猪
        },
        PIGSKIN = "Skin that once belonged to a pig.",				-- 物品名:"猪皮"
        PIGTENT = "Temporary shelter for Mr. Pig",					-- 物品名:"猪帐篷"(疑似废案)
        PIGTORCH = "It dispels the darkness.",					-- 物品名:"猪火炬"
        PINECONE = "A pinecone, crunchy.",					-- 物品名:"松果"
        PINECONE_SAPLING = "A tree will grow soon.",	-- 物品名:"常青树苗"
        LUMPY_SAPLING = "A tree will grow soon.",		-- 物品名:"有疙瘩的树苗"
        PITCHFORK = "A tool used for weeding..",				-- 物品名:"干草叉" 制造描述:"铲地用具。"
        PLANTMEAT = "Looks a bit like meat, but obviously isn't.",			-- 物品名:"叶肉"
        PLANTMEAT_COOKED = "Tastes much better after cooking",		-- 物品名:"烤叶肉"
        --PLANT_NORMAL =		-- 物品名:"农作物"(此处为单机版)
        --{
        --    GENERIC = "一株可食用的植物。",		-- 常态默认
        --    GROWING = "继续生长吧。我会等着的。",		-- 正在生长
        --    READY = "可以收获了。",		-- 成熟了
        --    WITHERED = "它的生命被抽空了。",		-- 枯萎了
        --},
        POMEGRANATE = "This is... a pomegranate",						-- 物品名:"石榴"
        POMEGRANATE_COOKED = "Will it taste good roasted? Let me try",	-- 物品名:"切片熟石榴"
        POMEGRANATE_SEEDS = "Pomegranate seeds",					-- 物品名:"石榴种子"
        POND = "A pond",									-- 物品名:"池塘"
        POOP = "Hmmph!!! Don't touch!",							-- 物品名:"粪肥"
        FERTILIZER = "A bucket of fertilizer, used for farming.",				-- 物品名:"便便桶" 制造描述:"少拉点在手上，多拉点在庄稼上。"
        PUMPKIN = "Pumpkin",									-- 物品名:"南瓜"
        PUMPKINCOOKIE = "Delicious pumpkin cookies",						-- 物品名:"南瓜饼"
        PUMPKIN_COOKED = "Roasted pumpkin",						-- 物品名:"烤南瓜"
        PUMPKIN_LANTERN = "Just a pumpkin with a light inside",				-- 物品名:"南瓜灯" 制造描述:"长着鬼脸的照明用具。"
        PUMPKIN_SEEDS = "Pumpkin seeds",						-- 物品名:"南瓜种子"
        PURPLEAMULET = "This kind of thing is better off dismantled.",			-- 物品名:"梦魇护符" 制造描述:"引起精神错乱。"

        RABBIT =		-- 物品名:"兔子"
        {
            GENERIC = "A cute little rabbit",	-- 常态默认
            HELD = "It wants to follow me.",	-- 物品栏里
        },
        RABBITHOLE =		-- 物品名:"兔洞"
        {
            GENERIC = "Rabbit hole",		-- 常态默认
            SPRING = "Collapsed rabbit hole",		-- 春天 or 潮湿 塌陷
        },
        RAINOMETER =		-- 物品名:"雨量计" 制造描述:"观测降雨机率。"
        {
            GENERIC = "Check before going out to avoid getting wet",		-- 常态默认
            BURNT = "Burned down",					-- 烧焦的
        },
        RAINCOAT = "Can wear a raincoat when in a hurry to go out on rainy days",		-- 物品名:"雨衣" 制造描述:"让你保持干燥的防水外套。"
        RAINHAT = "Wearing it on rainy days can block a little rain",			-- 物品名:"雨帽" 制造描述:"手感柔软，防雨必备。"
        RATATOUILLE = "A big pot of vegetable stew, looks delicious.",	-- 物品名:"蔬菜杂烩"
        RAZOR = "For shearing beefalo.",							-- 物品名:"剃刀" 制造描述:"剃掉你脏脏的山羊胡子。"
        RED_CAP = "Red mushroom",							-- 物品名:"采摘的红蘑菇"
        RED_CAP_COOKED = "Roasted red mushroom",				-- 物品名:"烤红蘑菇"
        RED_MUSHROOM =		-- 物品名:"红蘑菇"
        {
            GENERIC = "A magical mushroom that appears during the day",	-- 常态默认
            INGROUND = "Red mushroom growing in the ground",		-- 在地里面
            PICKED = "...picked",				-- 被采完了
        },
        REEDS =		-- 物品名:"芦苇"
        {
            BURNING = "The reeds are ablaze",		-- 正在燃烧
            GENERIC = "A patch of reeds.",			-- 常态默认
            PICKED = "They've been stripped.",	-- 被采完了
        },
        RELIC = "Relic of the ancient world.",			-- 物品名:"遗物"
        RUINS_RUBBLE = "A pile of broken dreams.",	-- 物品名:"损毁的废墟"
        RUBBLE = "Broken stones.",			-- 物品名:"碎石"
        RESEARCHLAB =		-- 物品名:"科学机器" 制造描述:"解锁新的合成配方！"
        {
            GENERIC = "With this I can make more things",		-- 常态默认
            BURNT = "Burned",		-- 烧焦的
        },
        RESEARCHLAB2 =		-- 物品名:"炼金引擎" 制造描述:"解锁更多合成配方！"
        {
            GENERIC = "I need to learn some science from this machine",		-- 常态默认
            BURNT = "Burned",		-- 烧焦的 
        },
        RESEARCHLAB3 =		-- 物品名:"暗影操控器" 制造描述:"这还是科学吗？"
        {
            GENERIC = "A crafting station for shadow magic",		-- 常态默认
            BURNT = "Burned",		-- 烧焦的
        },
        RESEARCHLAB4 =		-- 物品名:"灵子分解器" 制造描述:"增强高礼帽的魔力。"
        {
            GENERIC = "A magical tool, seems to use magic",		-- 常态默认
            BURNT = "Burned",		-- 烧焦的
        },
        RESURRECTIONSTATUE =		-- 物品名:"肉块雕像" 制造描述:"以肉的力量让你重生。"
        {
            GENERIC = "Simply put, it's my clone.",	-- 常态默认
            BURNT = "Burned, it's okay",				-- 烧焦的
        },
        RESURRECTIONSTONE = "What does it do?",		-- 物品名:"试金石"
        ROBIN =		-- 物品名:"红雀"
        {
            GENERIC = "A red bird",		-- 常态默认
            HELD = "A captured red bird",	-- 物品栏里
        },
        ROBIN_WINTER =		-- 物品名:"雪雀"
        {
            GENERIC = "An ice-blue bird",		-- 常态默认
            HELD = "A captured ice-blue bird",		-- 物品栏里
        },
        --ROBOT_PUPPET = "",		-- (暂无注释)
        --ROCK_LIGHT =		-- 物品名:"熔岩坑"(单机版,废案)
        --{
        --    GENERIC = "那个坑洞里有一团火。",		-- 常态默认
        --    OUT = "岩浆失去了燃烧的意愿...",		-- 完整
        --    LOW = "阴影来袭。",		-- 工作量≤4
        --    NORMAL = "熔岩着火了。",		-- 工作量≤2
        --},
        CAVEIN_BOULDER =		-- 物品名:"落石"
        {
            GENERIC = "Trying to block my way?",	-- 常态默认
            RAISED = "Time to use spatial power",		-- 够不着
        },
        ROCK = "A rock rich in minerals",		-- 物品名:"岩石"(硝矿)
        PETRIFIED_TREE = "A petrified tree",		-- 物品名:"石化树"
        ROCK_PETRIFIED_TREE = "A petrified tree",		-- 物品名:"石化树"
        ROCK_PETRIFIED_TREE_OLD = "A petrified tree",		-- 物品名:"石化树"
        ROCK_ICE =		-- 物品名:"迷你冰川"
        {
            GENERIC = "A large chunk of ice.",		-- 常态默认
            MELTED = "Chilled meltwater.",	-- 融化了
        },
        ROCK_ICE_MELTED = "Chilled meltwater.",		-- 物品名:"融化的迷你冰川"
        ICE = "Some ice, might be useful elsewhere",		-- 物品名:"冰"
        ROCKS = "Some small stones.",					-- 物品名:"石头"
        
        ROPE = "Tightly braided grass rope, very useful.",	-- 物品名:"绳子" 制造描述:"紧密编成的草绳，非常有用。"
        ROTTENEGG = "Not edible",					-- 物品名:"腐烂鸟蛋"
        ROYAL_JELLY = "The legendary royal jelly.",		-- 物品名:"蜂王浆"
        JELLYBEAN = "A jar of colorful jelly bean snacks",			-- 物品名:"彩虹糖豆"
        SADDLE_BASIC = "Saddle",					-- 物品名:"鞍具" 制造描述:"你坐在动物身上。仅仅是理论上。"
        SADDLE_RACE = "A shinier saddle",				-- 物品名:"闪亮鞍具" 制造描述:"抵消掉完成目标所花费的时间。或许。"
        SADDLE_WAR = "A saddle better suited for combat",		-- 物品名:"战争鞍具" 制造描述:"战场首领的王位。"
        SADDLEHORN = "A gentler way to remove the saddle",		-- 物品名:"鞍角" 制造描述:"把鞍具撬开。"
        SALTLICK = "Beasts crave it.",			-- 物品名:"舔盐块" 制造描述:"好好喂养你家的牲畜。"
        BRUSH = "A brush. No need to say what it's for.",	-- 物品名:"刷子" 制造描述:"减缓皮弗娄牛毛发的生长速度。"
		SANITYROCK =		-- 物品名:"方尖碑"(低理智版)
		{
			ACTIVE = "An obelisk stands tall",			-- 激活了(升起)
			INACTIVE = "Am I hallucinating?",			-- 没有激活(降下)
		},
		SAPLING =		-- 物品名:"树苗"
		{
			BURNING = "A burning sapling...",			-- 正在燃烧
			WITHERED = "It has withered...",				-- 枯萎了
			GENERIC = "It's striving to grow.",			-- 常态默认
			PICKED = "It's just not the right time yet.",	-- 被采完了
			--DISEASED = "它不再留恋这个世界...",		-- 物品名:"树苗"->生病了(已废弃的机制)
			--DISEASING = "它在悬崖上...",		-- 物品名:"树苗"->正在生病(已废弃的机制)
		},
   		SCARECROW = 		-- 物品名:"友善的稻草人" 制造描述:"模仿最新的秋季时尚。"
   		{
			GENERIC = "Scarecrow",			-- 常态默认
			BURNING = "Who set it on fire?",		-- 正在燃烧
			BURNT = "Burned to charcoal...",		-- 烧焦的
   		},
   		SCULPTINGTABLE =		-- 物品名:"陶轮" 制造描述:"大理石在你手里将像黏土一样！"
   		{
			EMPTY = "Maybe I should put something on it",		-- 空的，什么也没放
			BLOCK = "Ready to start crafting?",			-- 放了大理石上去
			SCULPTURE = "Hmm! I can do it too~!",-- 雕像做好了
			BURNT = "It's burned...",				-- 烧焦的
   		},
        SCULPTURE_KNIGHTHEAD = "Strange marble...",		-- 物品名:"可疑的大理石"(发条骑士)
		SCULPTURE_KNIGHTBODY = 		-- 物品名:"大理石雕像"(发条骑士)
		{
			COVERED = "A bit odd.",				-- 未开采时
			UNCOVERED = "Missing something",			-- 开采后
			FINISHED = "It's whole again.",		-- 三基佬雕像修好了
			READY = "It wants to break free...",			-- 准备好的 满的
		},
        SCULPTURE_BISHOPHEAD = "Strange marble...",		-- 物品名:"可疑的大理石"(发条主教)
		SCULPTURE_BISHOPBODY =  		-- 物品名:"大理石雕像"(发条主教)
		{
			COVERED = "A bit odd.",				-- 未开采时
			UNCOVERED = "Missing something",			-- 开采后
			FINISHED = "It's whole again.",		-- 三基佬雕像修好了
			READY = "It wants to break free...",			-- 准备好的 满的
		},
        SCULPTURE_ROOKNOSE = "Strange marble...",		-- 物品名:"可疑的大理石"(发条战车)
		SCULPTURE_ROOKBODY =  		-- 物品名:"大理石雕像"(发条战车)
		{
			COVERED = "A bit odd.",				-- 未开采时
			UNCOVERED = "Missing something",			-- 开采后
			FINISHED = "It's whole again.",		-- 三基佬雕像修好了
			READY = "It wants to break free...",			-- 准备好的 满的
		},
        GARGOYLE_HOUND = "What made it become like this...",		-- 物品名:"可疑的月岩"(猎犬外形)
        GARGOYLE_WEREPIG = "What made it become like this...",	-- 物品名:"可疑的月岩"(狂暴猪人外形)
		SEEDS = "A seed",								-- 物品名:"种子"
		SEEDS_COOKED = "Roasted seeds, can be eaten",			-- 物品名:"烤种子"
		SEWING_KIT = "I know how to use it.",				-- 物品名:"针线包" 制造描述:"缝补受损的衣物。"
		SEWING_TAPE = "Tape, can be used to stick things.",			-- 物品名:"可靠的胶布" 制造描述:"缝补受损的衣物。"
		SHOVEL = "A shovel",							-- 物品名:"铲子" 制造描述:"挖掘各种各样的东西。"
		SILK = "Silk from spiders",						-- 物品名:"蜘蛛丝"
		SKELETON = "Remains of the dead",						-- 物品名:"骷髅"
		SCORCHED_SKELETON = "Burned clean...",			-- 物品名:"易碎骷髅"
		--SKULLCHEST = "那里面应该有我的死亡警告。",		-- 物品名:"骷髅箱"(单机)
		SMALLBIRD =		-- 物品名:"小鸟"(比小高脚鸟更幼小的小高脚鸟)
		{
			GENERIC = "Hello, little one.",			-- 常态默认
			HUNGRY = "Are you hungry?",				-- 有点饿了
			STARVING = "I know you're hungry, so am I...",	-- 挨饿
			SLEEPING = "Seems to be sleeping soundly",		-- 睡着了
		},
		SMALLMEAT = "A small piece of meat",						-- 物品名:"小肉"
		SMALLMEAT_DRIED = "Dried meat lasts longer",		-- 物品名:"小风干肉"
		SPAT = "Its fur doesn't look soft",			-- 物品名:"钢羊"
		SPEAR = "A wooden stick with a sharp stone tied to it.",				-- 物品名:"长矛" 制造描述:"使用尖的那一端。"
		SPEAR_WATHGRITHR = "A more powerful spear",			-- 物品名:"战斗长矛" 制造描述:"黄金使它更锋利。"
		WATHGRITHRHAT = "Wearing it makes one obsessed with combat",		-- 物品名:"战斗头盔" 制造描述:"独角兽是你的保护神。"
		SPIDER =		-- 物品名:"蜘蛛"
		{
			DEAD = "The spider is dead",				-- 死了
			GENERIC = "A strange spider.",		-- 常态默认
			SLEEPING = "Sleeping spider",		-- 睡着了
		},
		SPIDERDEN = "Spider den",						-- 物品名:"蜘蛛巢"
		SPIDEREGGSACK = "Unborn spiders",					-- 物品名:"蜘蛛卵" 制造描述:"跟你的朋友寻求点帮助。"
		SPIDERGLAND = "A strange gland, maybe has medicinal value.",	-- 物品名:"蜘蛛腺"
        SPIDERHAT = "I can blend in too.",				-- 物品名:"蜘蛛帽" 制造描述:"蜘蛛们会喊你\"妈妈\"。"
		SPIDERQUEEN = "Spider queen",						-- 物品名:"蜘蛛女王"
		SPIDER_WARRIOR =		-- 物品名:"蜘蛛战士"
		{
			DEAD = "The spider is dead",				-- 死了
			GENERIC = "A strange spider.",		-- 常态默认
			SLEEPING = "Sleeping spider",		-- 睡着了
		},
		SPOILED_FOOD = "Rotten... so smelly!",		-- 物品名:"腐烂物"
        STAGEHAND =		-- 物品名:"舞台之手"
        {
			AWAKE = "It! It moved!",		-- 活动
			HIDING = "Just a coffee table.",		-- 隐藏
        },
        STATUE_MARBLE = 		-- 物品名:"大理石雕像"
        {
            GENERIC = "A pale statue",		-- 卒子样式
            TYPE1 = "A pale statue",		-- 悲剧样式
            TYPE2 = "A pale statue",		-- 喜剧样式
            TYPE3 = "A pale statue", --bird bath type statue		-- 花瓶样式
        },
		STATUEHARP = "A pale marble statue",			-- 物品名:"竖琴雕像"
		STATUEMAXWELL = "The person on this statue...",		-- 物品名:"麦斯威尔雕像"
		STEELWOOL = "It doesn't provide warmth.",			-- 物品名:"钢丝绵"
		STINGER = "A sharp stinger",						-- 物品名:"蜂刺"
		STRAWHAT = "A straw hat, cool to wear~",			-- 物品名:"草帽" 制造描述:"帮助你保持清凉干爽。"
		STUFFEDEGGPLANT = "Stuffed eggplant",					-- 物品名:"酿茄子"
		SWEATERVEST = "Supposedly fashionable... I don't understand",	-- 物品名:"犬牙背心" 制造描述:"粗糙，但挺时尚。"
		REFLECTIVEVEST = "A cool summer vest",		-- 物品名:"清凉夏装" 制造描述:"穿上这件时尚的背心，让你神清气爽。"
		HAWAIIANSHIRT = "Very suitable for summer, full of vacation vibe",-- 物品名:"花衬衫" 制造描述:"适合夏日穿着，或在周五便装日穿着。"
		TAFFY = "Sweet candy",						-- 物品名:"太妃糖"
		TALLBIRD = "Tallbird",						-- 物品名:"高脚鸟"
		TALLBIRDEGG = "A huge bird egg",				-- 物品名:"高脚鸟蛋"
		TALLBIRDEGG_COOKED = "A special fried egg",			-- 物品名:"煎高脚鸟蛋"
		TALLBIRDEGG_CRACKED =		-- 物品名:"孵化中的高脚鸟蛋"
		{
			COLD = "Is it a bit cold..?",					-- 冷了
			GENERIC = "A fragile life, struggling towards the world outside the shell.",	-- 常态默认
			HOT = "It can't stand this heat.",					-- 热了
			LONG = "I'm willing to wait patiently.",					-- 还需要很久
			SHORT = "It's about to hatch.",							-- 很快了
		},
		TALLBIRDNEST =		-- 物品名:"高脚鸟巢"
		{
			GENERIC = "This egg represents a new life.",	-- 常态默认
			PICKED = "The nest is empty.",					-- 被采完了
		},
		TEENBIRD =		-- 物品名:"小高脚鸟"
		{
			GENERIC = "Should I raise it?",		-- 常态默认
			HUNGRY = "Are you hungry?",			-- 有点饿了
			STARVING = "Looks like it's starving...",	-- 挨饿(快饿死了)
			SLEEPING = "Rest now.",			-- 睡着了
		},
		--TELEPORTATO_BASE =		-- 物品名:"木制装置"(单机版的内容)
		--{
		--	ACTIVE = "我确信下一个地方会更可怕！",		-- 物品名:"木制装置"->激活了
		--	GENERIC = "它不会带来什么好事。",		-- 物品名:"木制装置"常态默认
		--	LOCKED = "它仍然是上锁关闭的状态。",		-- 物品名:"木制装置"->锁住了
		--	PARTIAL = "它是建了一半，还是毁了一半？",		-- 物品名:"木制装置"->已经有部分了
		--},
		--TELEPORTATO_BOX = "它包含着至关重要的火花。",		-- 物品名:"盒状零件"(单机版的内容)
		--TELEPORTATO_CRANK = "它看起来很复杂。",		-- 物品名:"曲柄零件"(单机版的内容)
		--TELEPORTATO_POTATO = "多么丑陋的产物！",		-- 物品名:"金属土豆状零件"(单机版的内容)
		--TELEPORTATO_RING = "它没有锋利的边缘。",		-- 物品名:"环状零件"(单机版的内容)
		TELESTAFF = "Where will it take me?",		-- 物品名:"传送魔杖" 制造描述:"穿越空间的法杖！时间要另外收费。"
		TENT = 		-- 物品名:"帐篷" 制造描述:"回复精神值，但要花费时间并导致饥饿。"
		{
			GENERIC = "A simple tent, at least I can sleep well",		-- 常态默认
			BURNT = "It's burned...",						-- 烧焦的
		},
		SIESTAHUT = 		-- 物品名:"遮阳篷" 制造描述:"躲避烈日，回复精神值。"
		{
			GENERIC = "Can hide from the sun, don't get tanned",	-- 常态默认
			BURNT = "It's burned...",					-- 烧焦的
		},
		TENTACLE = "Why is there such a thing underground?!",		-- 物品名:"触手"
		TENTACLESPIKE = "It's very sharp",						-- 物品名:"触手尖刺"
		TENTACLESPOTS = "A piece of tough leather",				-- 物品名:"触手皮"
		TENTACLE_PILLAR = "It's bigger than the ones on the surface...",		-- 物品名:"大触手"
        TENTACLE_PILLAR_HOLE = "What's down there...?",		-- 物品名:"硕大的泥坑"
		TENTACLE_PILLAR_ARM = "Troublesome... so annoying!",			-- 物品名:"小触手"
		--TENTACLE_GARDEN = "这东西是不同的。",			-- 物品名:"大触手"(单机版)
		TOPHAT = "Magician's hat",							-- 物品名:"高礼帽" 制造描述:"最经典的帽子款式。"
		TORCH = "Raise a torch in the darkness.",					-- 物品名:"火炬" 制造描述:"可携带的光源。"
		TRANSISTOR = "This is an electronic component",				-- 物品名:"电子元件" 制造描述:"科学至上！滋滋滋！"
		TRAP = "A simple trap, let the willing come.",					-- 物品名:"陷阱" 制造描述:"捕捉小型生物。"
		TRAP_TEETH = "It's very sharp",						-- 物品名:"犬牙陷阱" 制造描述:"弹出来并咬伤任何踩到它的东西。"
		--TRAP_TEETH_MAXWELL = "猝不及防的死亡。",		-- 物品名:"麦斯威尔的犬牙陷阱" 制造描述:"弹出来并咬伤任何踩到它的东西。"
		TREASURECHEST = 		-- 物品名:"箱子" 制造描述:"一种结实的容器。"
		{
			GENERIC = "A closed chest.",		-- 常态默认
			BURNT = "The chest is burned...",		-- 烧焦的
		},
		TREASURECHEST_TRAP = "Will there be treasure?",		-- 物品名:"宝箱"
		SACRED_CHEST = 		-- 物品名:"远古宝箱"
		{
			GENERIC = "There's treasure inside",		-- 常态默认
			LOCKED = "How to unlock it..?",		-- 锁住了
		},
		--TREECLUMP = "这是故意放的吗？",		-- 物品名:"远古宝箱"
		TRINKET_1 = "The marbles are melted by the heat...", 			-- Melted Marbles		-- 物品名:"熔化的弹珠"
		TRINKET_2 = "Toy kazoo", 						-- Fake Kazoo		-- 物品名:"假卡祖笛"
		TRINKET_3 = "Gordian knot", 							-- Gord's Knot		-- 物品名:"戈尔迪之结"
		TRINKET_4 = "Gnome grandfather toy", 					-- Gnome		-- 物品名:"地精爷爷"
		TRINKET_5 = "Toy rocket", 						-- Toy Rocketship		-- 物品名:"迷你火箭"
		TRINKET_6 = "Frazzled wires, no longer effective", 				-- Frazzled Wires		-- 物品名:"烂电线"
		TRINKET_7 = "Just a simple game.", 			-- Ball and Cup		-- 物品名:"杯子和球"
		TRINKET_8 = "I wish I could take a bath.", 				-- Rubber Bung		-- 物品名:"硬化橡胶塞"
		TRINKET_9 = "Not from my clothes", 			-- Mismatched Buttons		-- 物品名:"不搭的纽扣"
		TRINKET_10 = "I shouldn't be holding this", 			-- Dentures		-- 物品名:"二手假牙"
		TRINKET_11 = "Little robot", 						-- Lying Robot		-- 物品名:"机器人玩偶"
		TRINKET_12 = "Not so slimy anymore, right?", 			-- Dessicated Tentacle		-- 物品名:"干瘪的触手"
		TRINKET_13 = "Gnome grandmother toy",					-- Gnomette		-- 物品名:"地精奶奶"
		TRINKET_14 = "It leaks, can't use it anymore", 			-- Leaky Teacup		-- 物品名:"漏水的茶杯"
		TRINKET_15 = "White chess piece", 						-- Pawn		-- 物品名:"白色主教"
		TRINKET_16 = "Black chess piece", 						-- Pawn		-- 物品名:"黑色主教"
		TRINKET_17 = "Whose fork", 						-- Bent Spork		-- 物品名:"弯曲的叉子"
		TRINKET_18 = "Children's toy", 						-- Trojan Horse		-- 物品名:"玩具木马"
		TRINKET_19 = "It won't spin", 						-- Unbalanced Top		-- 物品名:"失衡陀螺"
		TRINKET_20 = "Maybe someone else needs this more", 				-- Backscratcher		-- 物品名:"痒痒挠"
		TRINKET_21 = "Broken, but might still work..?", 			-- Egg Beater		-- 物品名:"破搅拌器"
		TRINKET_22 = "Make clothes from yarn", 					-- Frayed Yarn		-- 物品名:"磨损的纱线"
		TRINKET_23 = "I don't need it.", 					-- Shoehorn		-- 物品名:"鞋拔子"
		TRINKET_24 = "Will it bring more luck..?", 			-- Lucky Cat Jar		-- 物品名:"幸运猫扎尔"
		TRINKET_25 = "Just a toy, strong smell", 			-- Air Unfreshener		-- 物品名:"臭气制造器"
		TRINKET_26 = "Looks a bit like a potato... hey, is it really?", 	-- Potato Cup		-- 物品名:"土豆杯"
		TRINKET_27 = "For hanging clothes", 						-- Coat Hanger		-- 物品名:"钢丝衣架"
		TRINKET_28 = "White chess piece", 						-- Rook		-- 物品名:"白色战车"
        TRINKET_29 = "Black chess piece", 						-- Rook		-- 物品名:"黑色战车"
        TRINKET_30 = "White chess piece", 						-- Knight		-- 物品名:"白色骑士"
        TRINKET_31 = "Black chess piece", 						-- Knight		-- 物品名:"黑色骑士"
        TRINKET_32 = "What kind of toy is this?", 					-- Cubic Zirconia Ball		-- 物品名:"立方氧化锆球"
        TRINKET_33 = "Who would play with this?", 					-- Spider Ring		-- 物品名:"蜘蛛指环"
        TRINKET_34 = "A hand... it's a toy...", 					-- Monkey Paw		-- 物品名:"猴爪"
        TRINKET_35 = "A bottle for medicine",					 	-- Empty Elixir		-- 物品名:"空的长生不老药"
        TRINKET_36 = "A pair of sharp fake fangs.", 				-- Faux fangs		-- 物品名:"人造尖牙"
        TRINKET_37 = "A broken stake",						-- Broken Stake		-- 物品名:"断桩"
        TRINKET_38 = "Can see far away", 				-- Binoculars Griftlands trinket		-- 物品名:"双筒望远镜"
        TRINKET_39 = "Only one... where is the other..?", 	-- Lone Glove Griftlands trinket		-- 物品名:"单只手套"
        TRINKET_40 = "A snail-shaped scale", 					-- Snail Scale Griftlands trinket		-- 物品名:"蜗牛秤"
        TRINKET_41 = "What is this used for..?", 				-- Goop Canister Hot Lava trinket		-- 物品名:"黏液罐"
        TRINKET_42 = "Toy cobra", 						-- Toy Cobra Hot Lava trinket		-- 物品名:"玩具眼镜蛇"
        TRINKET_43= "Crocodile toy", 						-- Crocodile Toy Hot Lava trinket		-- 物品名:"鳄鱼玩具"
        TRINKET_44 = "It will be repaired one day", 				-- Broken Terrarium ONI trinket		-- 物品名:"破碎的玻璃罐"
        TRINKET_45 = "As expected... no signal, just like there...", -- Odd Radio ONI trinket		-- 物品名:"奇怪的收音机"
        TRINKET_46 = "Can blow-dry wet hair, but it's broken...", -- Hairdryer ONI trinket		-- 物品名:"损坏的吹风机"
        LOST_TOY_1  = "Strange? I can't see anything...",		-- 物品名:"遗失的玻璃球"
        LOST_TOY_2  = "Strange? I can't see anything...",		-- 物品名:"多愁善感的卡祖笛"
        LOST_TOY_7  = "Strange? I can't see anything...",		-- 物品名:"珍视的抽线陀螺"
        LOST_TOY_10 = "Strange? I can't see anything...",		-- 物品名:"缺少的牙齿"
        LOST_TOY_11 = "Strange? I can't see anything...",		-- 物品名:"珍贵的玩具机器人"
        LOST_TOY_14 = "Strange? I can't see anything...",		-- 物品名:"妈妈最爱的茶杯"
        LOST_TOY_18 = "Strange? I can't see anything...",		-- 物品名:"宝贵的玩具木马"
        LOST_TOY_19 = "Strange? I can't see anything...",		-- 物品名:"最爱的陀螺"
        LOST_TOY_42 = "Strange? I can't see anything...",		-- 物品名:"装错的玩具眼镜蛇"
        LOST_TOY_43 = "Strange? I can't see anything...",		-- 物品名:"宠爱的鳄鱼玩具"
        HALLOWEENCANDY_1 = "A candy apple",					-- 物品名:"糖果苹果"
        HALLOWEENCANDY_2 = "Candy corn",					-- 物品名:"糖果玉米"
        HALLOWEENCANDY_3 = "A piece of corn",					-- 物品名:"不太甜的玉米"
        HALLOWEENCANDY_4 = "Such a scary candy...",			-- 物品名:"粘液蜘蛛"
        HALLOWEENCANDY_5 = "Catcoon patterned wrapper",			-- 物品名:"浣猫糖果"
        HALLOWEENCANDY_6 = "These are not raisins",				-- 物品名:"\"葡萄干\""
        HALLOWEENCANDY_7 = "Raisins",					-- 物品名:"葡萄干"
        HALLOWEENCANDY_8 = "This is... interesting...",			-- 物品名:"鬼魂棒棒糖"
        HALLOWEENCANDY_9 = "I have mixed feelings",			-- 物品名:"果冻虫"
        HALLOWEENCANDY_10 = "Why is it this color..?",		-- 物品名:"触手棒棒糖"
        HALLOWEENCANDY_11 = "Is this really chocolate?",		-- 物品名:"巧克力猪"
        HALLOWEENCANDY_12 = "Such a scary candy...", 			--ONI meal lice candy		-- 物品名:"糖果虱"
        HALLOWEENCANDY_13 = "A bit hard, but I'll finish it eventually.",	--Griftlands themed candy		-- 物品名:"无敌硬糖"
        HALLOWEENCANDY_14 = "This shouldn't be candy...",		--Hot Lava pepper candy		-- 物品名:"熔岩椒"
        CANDYBAG = "Can be used to hold lots of candy on Halloween",	-- 物品名:"糖果袋" 制造描述:"只带万圣夜好吃的东西。"
		HALLOWEEN_ORNAMENT_1 = "Can be hung somewhere.",		-- 物品名:"幽灵装饰"
		HALLOWEEN_ORNAMENT_2 = "Can be hung somewhere.",		-- 物品名:"蝙蝠装饰"
		HALLOWEEN_ORNAMENT_3 = "Can be hung somewhere.", 		-- 物品名:"蜘蛛装饰"
		HALLOWEEN_ORNAMENT_4 = "Can be hung somewhere.",		-- 物品名:"触手装饰"
		HALLOWEEN_ORNAMENT_5 = "Can be hung somewhere.",		-- 物品名:"悬垂蜘蛛装饰"
		HALLOWEEN_ORNAMENT_6 = "Can be hung somewhere.", 		-- 物品名:"乌鸦装饰"
		HALLOWEENPOTION_DRINKS_WEAK = "A bit small, did it fail...",				-- 乐观/精神病实验产出药液(能找到检查语句但代码对应不上)
		HALLOWEENPOTION_DRINKS_POTENT = "Do you really want me to drink this",				-- 乐观/精神病实验产出药液(能找到检查语句但代码对应不上)
        HALLOWEENPOTION_BRAVERY = "With it, many things don't seem so scary.",	-- 恐惧实验产出药液
		HALLOWEENPOTION_MOON = "A bottle of potion full of magic",						-- 物品名:"月亮精华液"
		HALLOWEENPOTION_FIRE_FX = "Can burn like fireworks", 					-- 硫化实验产出药液
		MADSCIENCE_LAB = "Filled with madness.",			-- 物品名:"疯狂科学家实验室" 制造描述:"疯狂实验无极限。唯独神智有极限。"
		LIVINGTREE_ROOT = "A tree root grown in a bottle", 		-- 物品名:"完全正常的树根"
		LIVINGTREE_SAPLING = "A sapling grown in a bottle",		-- 物品名:"完全正常的树苗"
        DRAGONHEADHAT = "The front part of a costume",		-- 物品名:"幸运兽脑袋" 制造描述:"野兽装束的前端。"
        DRAGONBODYHAT = "The middle part of a costume",		-- 物品名:"幸运兽躯体" 制造描述:"野兽装束的中间部分。"
        DRAGONTAILHAT = "The back part of a costume",		-- 物品名:"幸运兽尾巴" 制造描述:"野兽装束的尾端。"
        PERDSHRINE =		-- 物品名:"火鸡神龛" 制造描述:"供奉庄严之火鸡。"
        {
            GENERIC = "This turkey likes gold.",		-- 常态默认(已供奉)
            EMPTY = "Need to put something in",			-- 未供奉
            BURNT = "Burned...",				-- 烧焦的
        },
        REDLANTERN = "A red lantern",					-- 物品名:"红灯笼" 制造描述:"照亮你的路的幸运灯笼。"
        LUCKY_GOLDNUGGET = "Brings more luck",		-- 物品名:"幸运金块"
        FIRECRACKERS = "Firecrackers... there's New Year here too...",		-- 物品名:"红鞭炮" 制造描述:"用重击来庆祝！"
        PERDFAN = "Looks a bit like a turkey's tail",				-- 物品名:"幸运扇" 制造描述:"额外的运气，超级多。"
        REDPOUCH = "What's inside?",					-- 物品名:"红袋子"
        WARGSHRINE = 		-- 物品名:"座狼神龛" 制造描述:"供奉陶土之座狼。"
        {
            GENERIC = "What should I do now?",	-- 常态默认(已供奉)
            EMPTY = "Need to put something in",		-- 未供奉
            BURNT = "Burned...",			-- 烧焦的
        },
        CLAYWARG = 		-- 物品名:"黏土座狼"
        {
        	GENERIC = "It... it came to life!",		-- 活动状态
        	STATUE = "Its eyes are lifeless.",		-- 雕像状态
        },
        CLAYHOUND = 		-- 物品名:"黏土猎犬"
        {
        	GENERIC = "It... it came to life!",		-- 活动状态
        	STATUE = "Its eyes are lifeless.",		-- 雕像状态
        },
        HOUNDWHISTLE = "Just a whistle.",				-- 物品名:"幸运哨子" 制造描述:"对野猎犬吹哨。"
        CHESSPIECE_CLAYHOUND = "A hound sculpture",		-- 物品名:"猎犬雕塑"
        CHESSPIECE_CLAYWARG = "A warg sculpture",			-- 物品名:"座狼雕塑"
		PIGSHRINE =		-- 物品名:"猪神龛" 制造描述:"供奉富饶之猪人。"
		{
            GENERIC = "What should I do next?",	-- 已供奉
            EMPTY = "Need to put something in",		-- 未供奉
            BURNT = "Burned...",			-- 烧焦的
		},
		PIG_TOKEN = "What is this used for?",		-- 物品名:"金腰带"
		PIG_COIN = "It seems like it can be used as a token",		-- 物品名:"猪鼻铸币"
		YOTP_FOOD1 = "So abundant!",					-- 物品名:"贡品烤肉" 制造描述:"向猪王敬肉。"
		YOTP_FOOD2 = "I don't want to eat it.",			-- 物品名:"八宝泥馅饼" 制造描述:"那里隐藏着什么？"
		YOTP_FOOD3 = "Just... one bite?",			-- 物品名:"鱼头串" 制造描述:"棍子上的荣华富贵。"
		--PIGELITE1 = "暴风雨在他体内肆虐着。", --BLUE		-- 物品名:"韦德"(疑似废案)
		--PIGELITE2 = "怒不可遏。", --RED		-- 物品名:"伊格内修斯"(疑似废案)
		--PIGELITE3 = "他的整个职业生涯都以暴力为基础。", --WHITE		-- 物品名:"德米特里"(疑似废案)
		--PIGELITE4 = "石化。", --GREEN		-- 物品名:"索耶"(疑似废案)
		PIGELITEFIGHTER1 = "It looks tough, but I'm not weak either!", 			--BLUE		-- 物品名:"韦德"(精英猪)
		PIGELITEFIGHTER2 = "It looks tough, but I'm not weak either!", 			--RED		-- 物品名:"伊格内修斯"(精英猪)
		PIGELITEFIGHTER3 = "It looks tough, but I'm not weak either!", 			--WHITE		-- 物品名:"德米特里"(精英猪)
		PIGELITEFIGHTER4 = "It looks tough, but I'm not weak either!", 			--GREEN		-- 物品名:"索耶"(精英猪)
		CARRAT_GHOSTRACER = "That's... a shadow?",								-- 物品名:"查理的胡萝卜鼠"
        YOTC_CARRAT_RACE_START = "The starting point of the race, we will definitely win",			-- 物品名:"起点" 制造描述:"冲向比赛！"
        YOTC_CARRAT_RACE_CHECKPOINT = "Mark this spot, it's a must-pass.",		-- 物品名:"检查点" 制造描述:"通往光荣之路上的一站。"
        YOTC_CARRAT_RACE_FINISH =		-- 物品名:"终点线" 制造描述:"你走投无路了。"
        {
            GENERIC = "Don't worry, the finish line is close.",			-- 常态默认
            BURNT = "The finish line is gone, can the race still continue..?",		-- 烧焦的
            I_WON = "I... we won..?! Great... phew~",	-- 自己赢了
            SOMEONE_ELSE_WON = "Congratulations, {winner}.",	-- 其他人赢了
        },
		YOTC_CARRAT_RACE_START_ITEM = "Set a starting point for the race",		-- 物品名:"起点套装" 制造描述:"冲向比赛！"
        YOTC_CARRAT_RACE_CHECKPOINT_ITEM = "Divide the race into stages",	-- 物品名:"检查点套装" 制造描述:"通往光荣之路上的一站。"
		YOTC_CARRAT_RACE_FINISH_ITEM = "Time to complete this track...",	-- 物品名:"终点线套装" 制造描述:"你走投无路了。"
		YOTC_SEEDPACKET = "Contains some seeds",						-- 物品名:"种子包" 制造描述:"一包普通的混合种子。"
		YOTC_SEEDPACKET_RARE = "Contains some seeds",					-- 物品名:"高级种子包" 制造描述:"一包高质量的种子。"
		MINIBOATLANTERN = "Can be placed at sea",							-- 物品名:"漂浮灯笼" 制造描述:"闪着暖暖的光亮。"
        YOTC_CARRATSHRINE =		-- 物品名:"胡萝卜鼠神龛" 制造描述:"供奉灵巧之胡萝卜鼠。"
        {
            GENERIC = "What should I do next?",	-- 已供奉
            EMPTY = "Need to put something in",		-- 未供奉
            BURNT = "Burned...",			-- 烧焦的
        },
        YOTC_CARRAT_GYM_DIRECTION = 	-- 物品名:"方向健身房"
        {
            GENERIC = "Point the way for training.",			-- 常态默认
            RAT = "Come on",							-- 训练时
            BURNT = "We can't train for now...",	-- 烧焦的
        },
        YOTC_CARRAT_GYM_SPEED = 		-- 物品名:"速度健身房"
        {
            GENERIC = "I need to increase the carrat's speed.",	-- 常态默认
            RAT = "Come on",							-- 训练时
            BURNT = "We can't train for now...",	-- 烧焦的
        },
        YOTC_CARRAT_GYM_REACTION = 		-- 物品名:"反应健身房"
        {
            GENERIC = "Enhance the carrat's reaction",		-- 常态默认
            RAT = "Come on",							-- 训练时
            BURNT = "We can't train for now...",	-- 烧焦的
        },
        YOTC_CARRAT_GYM_STAMINA = 		-- 物品名:"耐力健身房"
        {
            GENERIC = "Maybe I also need to improve stamina...",	-- 常态默认
            RAT = "Come on",							-- 训练时
            BURNT = "We can't train for now...",	-- 烧焦的
        }, 
        YOTC_CARRAT_GYM_DIRECTION_ITEM = "Improve the carrat's sense of direction.",		-- 物品名:"方向健身房套装" 制造描述:"提高你的胡萝卜鼠的方向感。"
        YOTC_CARRAT_GYM_SPEED_ITEM = "Increase the carrat's speed.",			-- 物品名:"速度健身房套装" 制造描述:"增加你的胡萝卜鼠的速度。"
        YOTC_CARRAT_GYM_STAMINA_ITEM = "Enhance the carrat's stamina.",			-- 物品名:"耐力健身房套装" 制造描述:"增强你的胡萝卜鼠的耐力。"
        YOTC_CARRAT_GYM_REACTION_ITEM = "Speed up the carrat's reaction time.",		-- 物品名:"反应健身房套装" 制造描述:"加快你的胡萝卜鼠的反应时间。"
        YOTC_CARRAT_SCALE_ITEM = "Used to see the carrat's progress",          -- 物品名:"胡萝卜鼠秤套装" 制造描述:"看看你的胡萝卜鼠的情况。"
        YOTC_CARRAT_SCALE = 		-- 物品名:"胡萝卜鼠秤" 制造描述:"灵巧机敏，富含胡萝卜素。"
        {
            GENERIC = "Witness the growth of the carrat",			-- 常态默认
            CARRAT = "Seems we still need to work harder for a while",	-- 普通上秤展示
            CARRAT_GOOD = "Hmm! Great!",					-- 高指标上秤展示
            BURNT = "Burned...",							-- 烧焦的
        },
		BISHOP_CHARGE_HIT = "Oh no!",					-- (暂无注释)
		TRUNKVEST_SUMMER = "Good-looking and breathable",				-- 物品名:"透气背心" 制造描述:"暖和，但算不上非常暖和。"
		TRUNKVEST_WINTER = "Must be very warm to wear~",			-- 物品名:"松软背心" 制造描述:"足以抵御冬季暴雪的保暖背心。"
		TRUNK_COOKED = "Hmm? This is also a dish?",		-- 物品名:"象鼻排"
		TRUNK_SUMMER = "Elephant trunk",							-- 物品名:"象鼻"
		TRUNK_WINTER = "Winter elephant trunk",						-- 物品名:"冬象鼻"
		TUMBLEWEED = "The wind carries dry grass, bringing treasures from the fields.",	-- 物品名:"风滚草"
		TURKEYDINNER = "Turkey dinner!",						-- 物品名:"火鸡大餐"
		TWIGS = "Picked twigs",							-- 物品名:"树枝"
		UMBRELLA = "Can block sun and rain",				-- 物品名:"雨伞" 制造描述:"遮阳挡雨！"
		GRASS_UMBRELLA = "A very beautiful umbrella",				-- 物品名:"花伞" 制造描述:"漂亮轻便的保护伞。"
		--UNIMPLEMENTED = "还没有完结，就像生命一样。",	-- （未实现）
		WAFFLES = "Waffles are delicious.",						-- 物品名:"华夫饼"
		WALL_HAY = 		-- 物品名:"草墙"
		{	
			GENERIC = "A wall made of hay",				-- 常态默认
			BURNT = "Burned, can't protect anymore..?",			-- 烧焦的
		},
		WALL_HAY_ITEM = "Stack hay into a simple wall",			-- 物品名:"草墙"(物品栏) 制造描述:"草墙墙体。不太结实。"
		WALL_STONE = "A sturdier wall",						-- 物品名:"石墙"
		WALL_STONE_ITEM = "Brick by brick, build a thick wall",-- 物品名:"石墙"(物品栏) 制造描述:"石墙墙体。"
		WALL_RUINS = "A wall from this place long ago",			-- 物品名:"铥矿墙"
		WALL_RUINS_ITEM = "A wall left by ancient craftsmen",			-- 物品名:"铥矿墙"(物品栏) 制造描述:"这些墙可以承受相当多的打击。"
		WALL_WOOD = 		-- 物品名:"木墙"
		{
			GENERIC = "A wall made of wooden planks",			-- 常态默认
			BURNT = "Burned, can't protect anymore...",			-- 烧焦的
		},
		WALL_WOOD_ITEM = "Bundled wood.",				-- 物品名:"木墙"(物品栏) 制造描述:"木墙墙体。"
		WALL_MOONROCK = "The moon whispers a promise of protection.",		-- 物品名:"月岩墙"
		WALL_MOONROCK_ITEM = "Build a wall from moon rocks",	-- 物品名:"月岩墙"(物品栏) 制造描述:"月球疯子之墙。"
		FENCE = "Wooden fence",								-- 物品名:"木栅栏"
        FENCE_ITEM = "We can use it to build a fence.",	-- 物品名:"木栅栏"(物品栏) 制造描述:"木栅栏部分。"
        FENCE_GATE = "A common wooden gate",					-- 物品名:"木门"
        FENCE_GATE_ITEM = "We can use it to build a gate.",	-- 物品名:"木门"(物品栏) 制造描述:"木栅栏的门。"
		WALRUS = "Walrus",								-- 物品名:"海象"
		WALRUSHAT = "A warm hat",						-- 物品名:"贝雷帽"
		WALRUS_CAMP =		-- 物品名:"海象营地"
		{
			EMPTY = "If they're not here, where are they?",	-- 空的
			GENERIC = "The walrus and its child live here",		-- 常态默认
		},
		WALRUS_TUSK = "A walrus tooth",					-- 物品名:"海象牙"
		WARDROBE = 		-- 物品名:"衣柜" 制造描述:"随心变换面容。"
		{
			GENERIC = "A wardrobe for storing clothes",			-- 常态默认
            BURNING = "Are the clothes inside okay...?",			-- 正在燃烧
			BURNT = "Nothing left...",					-- 烧焦的
		},
		WARG = "Bad wolf",									-- 物品名:"座狼"
		WASPHIVE = "Better not get close to this hive...",		-- 物品名:"杀人蜂蜂窝"
		WATERBALLOON = "Can we have a water fight..?",				-- 物品名:"水球" 制造描述:"球体灭火。"
		WATERMELON = "Refreshing watermelon",						-- 物品名:"西瓜"
		WATERMELON_COOKED = "Now it's cooked watermelon.",		-- 物品名:"烤西瓜"
		WATERMELONHAT = "I've seen kids at the park play with this",			-- 物品名:"西瓜帽" 制造描述:"提神醒脑，但感觉黏黏的。"
		WETGOOP = "Hmm... seems I need more practice",		-- 物品名:"潮湿黏糊"(失败料理)
        WHIP = "Hmm? What is this?",						-- 物品名:"三尾猫鞭" 制造描述:"提出有建设性的反馈意见。"
		WINTERHAT = "A warm hat",					-- 物品名:"冬帽" 制造描述:"保持脑袋温暖。"
		WINTEROMETER = 		-- 物品名:"温度测量仪" 制造描述:"测量环境气温。"
		{
			GENERIC = "A thermometer",						-- 常态默认
			BURNT = "No longer usable...",					-- 烧焦的
		},
        WINTER_TREE =		-- 物品名:"冬季盛宴树"
        {
            BURNT = "Burned...",						-- 烧焦的
            BURNING = "It's burning fiercely, adding a touch of warmth to the cold winter",	-- 正在燃烧
            CANDECORATE = "Should I say \"Merry Christmas\"?",		-- 长大后
            YOUNG = "The tree is growing, hope it's in time",			-- 生长中
        },
		WINTER_TREESTAND = 		-- 物品名:"盛宴树盆" 制造描述:"种植并装饰一棵冬季圣诞树！"
		{
			GENERIC = "We can plant a Christmas tree in it",		-- 常态默认
            BURNT = "Burned...",						-- 烧焦的
		},
        WINTER_ORNAMENT = "A little toy..",							-- 物品名:"圣诞小玩意"
        WINTER_ORNAMENTLIGHT = "This light can be hung on the Christmas tree",			-- 物品名:"圣诞灯"
        WINTER_ORNAMENTBOSS = "Recalls a happy time.",				-- 物品名:"华丽的装饰"
		WINTER_ORNAMENTFORGE = "Seems to have special meaning to others",		-- 物品名:"熔炉装饰"
		WINTER_ORNAMENTGORGE = "Very beautiful.",							-- 物品名:"暴食装饰"
        WINTER_FOOD1 = "Just a gingerbread cookie...", 				--gingerbread cookie-- 物品名:"小姜饼"
        WINTER_FOOD2 = "Delicious holiday cookie", 				--sugar cookie		-- 物品名:"糖曲奇饼"
        WINTER_FOOD3 = "Candy cane shaped candy", 				--candy cane		-- 物品名:"拐杖糖"
        WINTER_FOOD4 = "Eternal fruitcake.", 				--fruitcake			-- 物品名:"永远的水果蛋糕"
        WINTER_FOOD5 = "Chocolate log cake.",				--yule log cake		-- 物品名:"巧克力原木蛋糕"
        WINTER_FOOD6 = "It's pudding! But where are the plums?", 		--plum pudding		-- 物品名:"李子布丁"
        WINTER_FOOD7 = "I can't drink alcohol... hey, it's just apple juice?", --apple cider		-- 物品名:"苹果酒"
        WINTER_FOOD8 = "Hot cocoa exudes comfort and satisfaction.",--hot cocoa			-- 物品名:"热可可"
        WINTER_FOOD9 = "Is it egg or wine?",					--eggnog			-- 物品名:"美味的蛋酒"
		WINTERSFEASTOVEN =		-- 物品名:"砖砌烤炉" 制造描述:"燃起了喜庆的火焰。"
		{
			GENERIC = "This oven is special",					-- 常态默认
			COOKING = "Just wait a little longer~",				-- 烹饪中
			ALMOST_DONE_COOKING = "Seems almost ready...",	-- 即将烹饪完毕
			DISH_READY = "The food is out.",				-- 烹饪结束
		},
		BERRYSAUCE = "Berry sauce, but seems a bit different...",	-- 物品名:"快乐浆果酱"
		BIBINGKA = "The texture of this bread is amazing.",			-- 物品名:"比宾卡米糕"
		CABBAGEROLLS = "Cabbage rolls, but seems a bit different...",-- 物品名:"白菜卷"
		FESTIVEFISH = "Fish dish, but seems a bit different...",	-- 物品名:"节庆鱼料理"
		GRAVY = "Is it really just gravy..?",					-- 物品名:"好肉汁"
		LATKES = "Fried potato pancakes, but seems a bit different...",	-- 物品名:"土豆饼"
		LUTEFISK = "Lye fish, I don't really like it...",				-- 物品名:"苏打鱼"
		MULLEDDRINK = "I can't drink alcohol...",				-- 物品名:"香料潘趣酒"
		PANETTONE = "It is indeed bread, but seems a bit different...",	-- 物品名:"托尼甜面包"
		PAVLOVA = "Meringue cake, but seems a bit different...",	-- 物品名:"巴甫洛娃蛋糕"
		PICKLEDHERRING = "It's not smelly, but is this really fish..?",	-- 物品名:"腌鲱鱼"
		POLISHCOOKIE = "Some cookies, but seems a bit different...",	-- 物品名:"波兰饼干"
		PUMPKINPIE = "Pumpkin pie, but seems a bit different...",	-- 物品名:"南瓜派"
		ROASTTURKEY = "Roast turkey, but seems a bit different...",	-- 物品名:"烤火鸡"
		STUFFING = "I think this dish is abnormal...",			-- 物品名:"烤火鸡面包馅"
		SWEETPOTATO = "Sweet potato and rice, shouldn't be here...",	-- 物品名:"红薯焗饭"
		TAMALES = "Now is not the time to eat this",				-- 物品名:"塔马利"
		TOURTIERE = "Meat pie, filling is rich, but somewhat unreal...",	-- 物品名:"饕餮馅饼"
		TABLE_WINTERS_FEAST = 		-- 物品名:"冬季盛宴餐桌" 制造描述:"一起来享用冬季盛宴吧。"
		{
			GENERIC = "A dining table for gathering.",					-- 常态默认
			HAS_FOOD = "So abundant it feels unreal...",			-- 有冬季盛宴食物在桌上
			WRONG_TYPE = "Hmm? Can't place it?",				-- 放置非冬季盛宴食物在桌上
			BURNT = "The table is burned...",					-- 烧焦的
		},
		GINGERBREADWARG = "A bad wolf dressed in festive clothing.", 		-- 物品名:"姜饼座狼"
		GINGERBREADHOUSE = "An edible little house.", 		-- 物品名:"姜饼猪屋"
		GINGERBREADPIG = "Gingerbread, but in pigman shape",		-- 物品名:"姜饼猪"
		CRUMBS = "Some cookie crumbs",						-- 物品名:"饼干屑"
		WINTERSFEASTFUEL = "A very pretty little ball",			-- 物品名:"节日欢愉"

        KLAUS = "A powerful being from hell.",					-- 物品名:"克劳斯"
        KLAUS_SACK = "A package, what could be inside?",		-- 物品名:"赃物袋"
		KLAUSSACKKEY = "This can be used as a key",				-- 物品名:"麋鹿茸"
		WORMHOLE =		-- 物品名:"虫洞"
		{
			GENERIC = "Hmm...?",			-- 常态默认(虫洞闭合)
			OPEN = "Where does it want to take me?",		-- 打开
		},
		--WORMHOLE_LIMITED = "它很快就会放弃。",		-- 物品名:"生病的虫洞"->一次性虫洞
		--ACCOMPLISHMENT_SHRINE = "我向来不太关心隐喻。",        		-- 物品名:"奖杯" 单机 制造描述:"证明你作为一个人的价值。"
		LIVINGTREE = "Such a strange tree",						-- 物品名:"完全正常的树"
		REVIVER = "Bring the dead back to this world",				-- 物品名:"告密的心" 制造描述:"鬼魂朋友复活了，好可怕。"
		SHADOWHEART = "So cold... so sad...",					-- 物品名:"暗影心房"
        ATRIUM_RUBBLE = 		-- 物品名:"远古壁画"
        {
			LINE_1 = "People were struck by famine and sorrow.",					-- 第一行
			LINE_2 = "It's illegible now.",						-- 第二行
			LINE_3 = "Something dark crept upon the city and its people.",	-- 第三行
			LINE_4 = "People underwent unimaginable changes.",					-- 第四行
			LINE_5 = "In the end, the city was full of life.",					-- 第五行
		},
        ATRIUM_STATUE = "A tormented soul.",		-- 物品名:"远古雕像"
        ATRIUM_LIGHT = 			-- 物品名:"远古灯柱"
        {
			ON = "What makes it light up?",		-- 激活
			OFF = "It's off now.",			-- 熄灭
		},
        ATRIUM_GATE =		-- 物品名:"远古大门"
        {
			ON = "Activated",						-- 开启
			OFF = "Maybe it can be repaired",				-- 关闭
			CHARGING = "It's absorbing energy",		-- 充能中
			DESTABILIZING = "Is it going to explode?!",	-- 不稳定
			COOLDOWN = "It's preparing",			-- 冷却中
        },
        ATRIUM_KEY = "A key to open some gate",		-- 物品名:"远古钥匙"
		LIFEINJECTOR = "Makes the body healthier.",			-- 物品名:"强心针" 制造描述:"提高下你那日渐衰退的最大健康值吧。"
		SKELETON_PLAYER =		-- 物品名:"骷髅"(由玩家产生的骷髅)
		{
			MALE = "Poor %s, I need to be more careful in this land",			-- 男性
			FEMALE = "Poor %s, I need to be more careful in this land",		-- 女性
			ROBOT = "Poor %s, I need to be more careful in this land",		-- 机器人
			DEFAULT = "Poor %s, I need to be more careful in this land",		-- 常态默认(物品栏?)
		},
		ROCK_MOON = "Meteorite from the moon",						-- 物品名:"岩石"(月岩矿)
		MOONROCKNUGGET = "Stone knocked off from a moon meteorite",	-- 物品名:"月岩"
		MOONROCKCRATER = "Missing a piece, just right to fit a gem",		-- 物品名:"带孔月岩" 制造描述:"用于划定地盘的岩石。"
		MOONROCKSEED = "This is like a pocket version of the moon.",			-- 物品名:"天体宝球"
        REDMOONEYE = "Looks like an eye",						-- 物品名:"红色月眼"
        PURPLEMOONEYE = "Looks like an eye",					-- 物品名:"紫色月眼"
        GREENMOONEYE = "Looks like an eye",					-- 物品名:"绿色月眼"
        ORANGEMOONEYE = "Looks like an eye",					-- 物品名:"橙色月眼"
        YELLOWMOONEYE = "Looks like an eye",					-- 物品名:"黄色月眼"
        BLUEMOONEYE = "Looks like an eye",						-- 物品名:"蓝色月眼"
        --BOARRIOR = "请……请不要伤害我……",		-- 物品名:"大熔炉猪战士"(熔炉模式)
        --BOARON = "请……请不要伤害我……",		-- 物品名:"战猪"(熔炉模式)
        --PEGHOOK = "请……请不要伤害我……",		-- 物品名:"蝎子"(熔炉模式)
        --TRAILS = "请……请不要伤害我……",		-- 物品名:"野猪猩"(熔炉模式)
        --TURTILLUS = "请……请不要伤害我……",		-- 物品名:"坦克龟"(熔炉模式)
        --SNAPPER = "请……请不要伤害我……",		-- 物品名:"鳄鱼指挥官"(熔炉模式)
		--RHINODRILL = "请……请不要伤害我……",		-- 物品名:"后扣帽犀牛兄弟"(熔炉模式)
		--BEETLETAUR = "请……请不要伤害我……",		-- 物品名:"地狱独眼巨猪"(熔炉模式)
        --LAVAARENA_PORTAL = 		-- 物品名:"熔炉传送门"(代码是lavaarena_spawner,因此对不上)
        --{
        --    ON = "祝你度过愉快的一天。",		-- 开启
        --    GENERIC = "我不敢奢望它能送我回家。",		-- 常态默认
        --},
        --HEALINGSTAFF = "我能让我的盟友复活。",		-- 物品名:"生命魔杖"(熔炉模式)
        --FIREBALLSTAFF = "召唤死亡从天而降。",		-- 物品名:"地狱魔杖"(熔炉模式)
        --HAMMER_MJOLNIR = "多么残暴的工具。",		-- 物品名:"锻锤"(熔炉模式)
        --SPEAR_GUNGNIR = "用来切割和挥砍...",		-- 物品名:"尖齿矛"(熔炉模式)
        --BLOWDART_LAVA = "刺穿我敌人的心脏...",		-- 物品名:"吹箭"(熔炉模式)
        --BLOWDART_LAVA2 = "燃烧加刺穿！",		-- 物品名:"熔化吹箭"(熔炉模式)
        --WEBBER_SPIDER_MINION = "韦伯似乎以它们为骄傲。",		-- 物品名:"蜘蛛宝宝"(熔炉模式)
        --BOOK_FOSSIL = "文字中蕴含着力量。",		-- 物品名:"石化之书"(熔炉模式)
		--SPEAR_LANCE = "多么残暴的武器...",		-- 物品名:"螺旋矛"(熔炉模式)
		--BOOK_ELEMENTAL = "我可不想要这种力量。",		-- 物品名:"召唤之书"(熔炉模式)
        --QUAGMIRE_ALTAR = 		-- 物品名:"饕餮祭坛"(暴食模式)
        --{
        --	GENERIC = "它想吃些好吃的",		-- 常态默认
        --	FULL = "它暂时不想再吃更多了",		-- 满了
    	--},
		--QUAGMIRE_SUGARWOODTREE = 		-- 物品名:"糖木树"(暴食模式)
		--{
		--	GENERIC = "它有一种病态的美。",		-- 常态默认
		--	STUMP = "桩桩件件，总有终结的时候。",		-- 只剩树桩了
		--	TAPPED_EMPTY = "犹如匕首穿过心脏，树木的心脏。",		-- 糖木树空了
		--	TAPPED_READY = "现在我可以收了它啦。",		-- 糖木树好了
		--	TAPPED_BUGS = "它们全都白白献身了。",		-- 糖木树上有蚂蚁
		--	--WOUNDED = "它的生命危在旦夕。",		-- 糖木树生病了(已移除的机制)
		--},
		--QUAGMIRE_SPOTSPICE_SHRUB = 
		--{
		--	GENERIC = "我估计它是可以吃的。",		-- 物品名:"带斑点的小灌木"(暴食模式)->常态默认
		--	PICKED = "能拿的我们都拿完了。",		-- 物品名:"带斑点的小灌木"->被采完了
		--},
		--QUAGMIRE_SALT_RACK =
		--{
		--	READY = "没有盐。",		-- 物品名:"盐架"(暴食模式)->准备好的 满的
		--	GENERIC = "还没有盐。",		-- 物品名:"盐架"常态默认
		--},
		--QUAGMIRE_SAFE = 
		--{
		--	GENERIC = "我们往里面瞧一眼吧...",		-- 物品名:"保险箱"(暴食模式)->常态默认
		--	LOCKED = "锁住了，就像我的心一样。",		-- 物品名:"保险箱"->锁住了
		--},
		--QUAGMIRE_MUSHROOMSTUMP =
		--{
		--	GENERIC = "它们在死神创造的树桩上茁壮成长。",		-- 物品名:"蘑菇"(暴食模式)->常态默认
		--	PICKED = "万物都会消亡，就连菌类也不例外。",		-- 物品名:"蘑菇"->被采完了
		--},
        --QUAGMIRE_RUBBLE_HOUSE =
        --{
        --    "死神来过这里。",		-- 物品名:"残破的房子"(暴食模式)
        --    "这是一座鬼城。",		-- 物品名:"残破的房子"
        --    "这个房子发生过悲剧。",		-- 物品名:"残破的房子"
        --QUAGMIRE_SWAMPIGELDER =
        --{
        --    GENERIC = "你好吗，先生？",		-- 物品名:"沼泽猪长老"(暴食模式)->常态默认
        --    SLEEPING = "他正在为长睡不醒做准备呢。",		-- 物品名:"沼泽猪长老"->睡着了
        --},
        --QUAGMIRE_FOOD =		-- (暴食模式)
        --{
        --	GENERIC = "我们应当把它献祭给野兽。",		-- 物品名: 
        --    MISMATCH = "它不是野兽想要的。",		-- 物品名: 
        --    MATCH = "对此，野兽会感到满意的。",		-- 物品名: 
        --    MATCH_BUT_SNACK = "这会满足野兽的，但不会长久。",		-- 物品名: 
        --},
        --QUAGMIRE_PARK_GATE =
        --{
        --    GENERIC = "现在我可以进入公园了。",		-- 物品名:"铁门"(暴食模式)->常态默认
        --    LOCKED = "我要有钥匙才能进入。",		-- 物品名:"铁门"->锁住了
        --},
        --QUAGMIRE_PIGEON =
        --{
        --    DEAD = "冷冰冰，死翘翘。",		-- 物品名:"鸽子"(暴食模式)->死了 制造描述:"这是一只完整的活鸽。"
        --    GENERIC = "要不要把你做成馅饼呀，小鸟？",		-- 物品名:"鸽子"常态默认 制造描述:"这是一只完整的活鸽。"
        --    SLEEPING = "它正在为长睡不醒做准备呢。",		-- 物品名:"鸽子"->睡着了 制造描述:"这是一只完整的活鸽。"
        --},
        WINONA_CATAPULT = 		-- 物品名:"薇诺娜的投石机" 制造描述:"向敌人投掷大石块"
        {
        	GENERIC = "Catapult.",				-- 常态默认
        	OFF = "It's off now",				-- 关闭
        	BURNING = "Burning is also part of battle",	-- 正在燃烧
        	BURNT = "Burned...",					-- 烧焦的
        },
        WINONA_SPOTLIGHT = 		-- 物品名:"薇诺娜的聚光灯" 制造描述:"白天夜里都发光"
        {
        	GENERIC = "Under the spotlight, it's always the brightest",	-- 常态默认
        	OFF = "It's off now",				-- 关闭
        	BURNING = "Oh no, need to put out the fire",		-- 正在燃烧
        	BURNT = "Burned...",				-- 烧焦的
        },
        WINONA_BATTERY_LOW = 		-- 物品名:"薇诺娜的发电机" 制造描述:"要确保电力供应充足"
        {
        	GENERIC = "A generator",			-- 常态默认
        	LOWPOWER = "Seems to be running out of power",		-- 电量低于1/6
        	OFF = "It's off now",			-- 关闭(没电了)
        	BURNING = "Oh no, need to put out the fire",	-- 正在燃烧
        	BURNT = "Burned...",			-- 烧焦的
        },
        WINONA_BATTERY_HIGH = 		-- 物品名:"薇诺娜的宝石发电机" 制造描述:"这玩意烧宝石，所以肯定不会差。"
        {
        	GENERIC = "Using gems as fuel..?",		-- 常态默认
        	LOWPOWER = "Seems to be running out of power",				-- 快没电了
        	OFF = "It's off now, maybe needs some gems",-- 关闭(没电了)
        	BURNING = "Oh no, need to put out the fire",			-- 正在燃烧
        	BURNT = "Burned...",					-- 烧焦的
        },
        COMPOSTWRAP = "Can be sprinkled in the garden",				-- 物品名:"肥料包" 制造描述:"\"草本\"的疗法。"
        ARMOR_BRAMBLE = "So I won't feel pain anymore...",	-- 物品名:"荆棘外壳" 制造描述:"让大自然告诉你什么叫\"滚开\"。"
        TRAP_BRAMBLE = "Setting traps... is necessary",		-- 物品名:"荆棘陷阱" 制造描述:"都有机会中招的干\n扰陷阱。"
        BOATFRAGMENT03 = "Only wreckage remains.",		-- 物品名:"船碎片"(样式1)
        BOATFRAGMENT04 = "Only wreckage remains.",		-- 物品名:"船碎片"(样式2)
        BOATFRAGMENT05 = "Only wreckage remains.",		-- 物品名:"船碎片"(样式3)
		BOAT_LEAK = "The boat is leaking, I should leave.",		-- 物品名:"漏洞"
        MAST = "Boat mast, used for sails",					-- 物品名:"桅杆" 制造描述:"乘风破浪会有时。"
        SEASTACK = "Be careful not to hit it.",				-- 物品名:"海蚀柱"
        FISHINGNET = "The purpose of a fishing net is to catch fish",			-- 物品名:"渔网" 制造描述:"就是一张网。"
        ANTCHOVIES = "A somewhat special fish",				-- 物品名:"蚁头凤尾鱼"(游戏中发现此鱼地面贴图丢失,怀疑是废案)
        STEERINGWHEEL = "Controls the direction of the boat",				-- 物品名:"方向舵" 制造描述:"航海必备道具。"
        ANCHOR = "Keeps the boat stable at sea",					-- 物品名:"锚" 制造描述:"船用刹车"
        BOATPATCH = "A patch specifically for boats.",				-- 物品名:"船补丁" 制造描述:"打补丁永远不晚。"
        DRIFTWOOD_TREE = 		-- 物品名:"浮木"
        {
            BURNING = "A pale tree is burning,",	-- 正在燃烧
            BURNT = "Burned clean...",		-- 烧焦的
            CHOPPED = "Already chopped...",	-- 被砍了
            GENERIC = "A bleached dead tree.",		-- 常态默认
        },
        DRIFTWOOD_LOG = "Light enough to float on the sea",		-- 物品名:"浮木桩"
        MOON_TREE = 		-- 物品名:"月树"
        {
            BURNING = "It's burning",			-- 正在燃烧
            BURNT = "Burned clean...",		-- 烧焦的
            CHOPPED = "Already chopped...",	-- 被砍了
            GENERIC = "A tree shining with moonlight.",	-- 常态默认
        },
		MOON_TREE_BLOSSOM = "A flower that fell from a moon tree.",		-- 物品名:"月树花"
        MOONBUTTERFLY = 
        {
        	GENERIC = "Such a beautiful moth",			-- 物品名:"月蛾"常态默认
        	HELD = "Who should I share this moment with",		-- 物品栏内
        },
		MOONBUTTERFLYWINGS = "All things come to an end...",						-- 物品名:"月蛾翅膀"
        MOONBUTTERFLY_SAPLING = "Despite difficulties... it's thriving...",	-- 物品名:"月树苗"
        ROCK_AVOCADO_FRUIT = "Grows on a tree, but looks like a rock.",		-- 物品名:"石果"
        ROCK_AVOCADO_FRUIT_RIPE = "Now ready to harvest.",				-- 物品名:"成熟石果"
        ROCK_AVOCADO_FRUIT_RIPE_COOKED = "Maybe it'll taste better cooked.",		-- 物品名:"熟石果"
        ROCK_AVOCADO_FRUIT_SPROUT = "Sprouting...",						-- 物品名:"发芽的石果"
        ROCK_AVOCADO_BUSH = 		-- 物品名:"石果灌木丛"
        {
        	BARREN = "It won't bear fruit anymore.",		-- 坏掉了
			WITHERED = "Withered...",				-- 枯萎了
			GENERIC = "It's bearing fruit.",				-- 常态默认
			PICKED = "Nothing left for me.",		-- 被采完了
			--DISEASED = "它腐化了，被污染了。",		-- 生病了(已移除的机制)
            --DISEASING = "里面充斥着邪恶。",		-- 正在生病(已移除的机制)
			BURNING = "It's burning...",			-- 正在燃烧
		},
        DEAD_SEA_BONES = "Seems the ocean holds many secrets",		-- 物品名:"海骨"
        HOTSPRING = 		-- 物品名:"温泉"
        {
        	GENERIC = "Hmm? A natural hot spring",			-- 常态默认
        	BOMBED = "Hmm? Seems overheated...",		-- 沸腾
        	GLASS = "Covered in glass...",				-- 结晶
			EMPTY = "It has dried up...",				-- 干涸
        },
        MOONGLASS = "Very sharp fragments",						-- 物品名:"月亮碎片"
        MOONGLASS_ROCK = "Crystalline glass",				-- 物品名:"月光玻璃"
        BATHBOMB = "Although it's a bath bomb, seems to have other uses",	-- 物品名:"沐浴球" 制造描述:"春天里来百花香？这点子把地都炸碎了"
        TRAP_STARFISH =		-- 物品名:"海星"
        {
            GENERIC = "It's a starfish.",			-- 常态默认
            CLOSED = "It swallowed something",		-- 闭合
        },
        DUG_TRAP_STARFISH = "Starfish always waits for prey",		-- 物品名:"海星陷阱"
        SPIDER_MOON = 		-- 物品名:"破碎蜘蛛"
        {
        	GENERIC = "Spiders again!",				-- 常态默认
        	SLEEPING = "Carefully pass by now",		-- 睡着了
        	DEAD = "Goodbye.",					-- 死了
        },
        MOONSPIDERDEN = "There's a terrifying creature inside.",		-- 物品名:"破碎蜘蛛洞"
		FRUITDRAGON =		-- 物品名:"沙拉蝾螈"
		{
			GENERIC = "It's cute when not angry",		-- 常态默认
			RIPE = "It turned red",				-- 成熟
			SLEEPING = "It sleeps soundly.",		-- 睡着了
		},
        PUFFIN =		-- 物品名:"海鹦鹉"
        {
            GENERIC = "It's a puffin",				-- 物品名:"海鹦鹉"常态默认
            HELD = "I'll take care of you",			-- 物品栏
            SLEEPING = "It's sleeping.",			-- 睡着了
        },
		MOONGLASSAXE = "It looks very fragile",			-- 物品名:"月光玻璃斧" 制造描述:"脆弱而有效。"
		GLASSCUTTER = "Fragile, but also very sharp",		-- 物品名:"玻璃刀" 制造描述:"尖端武器。"
        ICEBERG =		-- 物品名:"迷你冰山"
        {
            GENERIC = "Be careful of obstacles when sailing.",	-- 常态默认
            MELTED = "Melted a bit.",			-- 融化了
        },
        ICEBERG_MELTED = "Melted a bit.",		-- 物品名:"融化的迷你冰山"
        MINIFLARE = "Tell others where I am",		-- 物品名:"信号弹" 制造描述:"为你信任的朋友照亮前路。"
		MOON_FISSURE =  		-- 物品名:"天体裂隙"
		{
			GENERIC = "The fissure is glowing", 		-- 发光了
			NOLIGHT = "What's in the fissure..?",		-- 无光
		},
        MOON_ALTAR =		-- 天体祭坛
        {
            MOON_ALTAR_WIP = "Seems like something is missing",	-- 仅安装了一部分
            GENERIC = "Hmm! Assembled.",		-- 安装好的
        },
        MOON_ALTAR_IDOL = "I'll put you back together.",		-- 物品名:"天体祭坛雕像"
        MOON_ALTAR_GLASS = "It wants to find its missing parts.",		-- 物品名:"天体祭坛底座"
        MOON_ALTAR_SEED = "It wants some kind of energy.",			-- 物品名:"天体祭坛宝球"
        MOON_ALTAR_ROCK_IDOL = "Feels like there's something inside...",		-- 物品名:"吸引人的结构"(未凿开的天体祭坛雕像)
        MOON_ALTAR_ROCK_GLASS = "Feels like there's something inside...",	-- 物品名:"吸引人的结构"(未凿开的天体祭坛底座)
        MOON_ALTAR_ROCK_SEED = "Feels like there's something inside...",		-- 物品名:"吸引人的结构"(未凿开的天体祭坛宝球)
        MOON_ALTAR_CROWN = "It has its place",			-- 物品名:"未激活天体贡品"
        MOON_ALTAR_COSMIC = "Feels like it's waiting for something to happen.",	-- 物品名:"天体贡品"
        SEAFARING_PROTOTYPER =		-- 物品名:"智囊团" 制造描述:"海上科学。"
        {
            GENERIC = "Learn knowledge about sailing",			-- 常态默认
            BURNT = "It's burned, can't use it anymore...",		-- 烧焦的
        },
        BOAT_ITEM = "Build a small boat",						-- 物品名:"船套装" 制造描述:"让大海成为你的领地。"
        STEERINGWHEEL_ITEM = "Can be assembled into a steering wheel...",		-- 物品名:"方向舵套装" 制造描述:"航海必备道具。"
        ANCHOR_ITEM = "Anchor parts kit.",				-- 物品名:"锚套装" 制造描述:"船用刹车"
        MAST_ITEM = "Parts kit for building a mast.",				-- 物品名:"桅杆套装" 制造描述:"乘风破浪会有时。"
        MUTATEDHOUND = 		-- 物品名:"恐怖猎犬"
        {
        	DEAD = "It has truly left this world.",			-- 死了
        	GENERIC = "Your will is no longer your own.",		-- 常态默认
        	SLEEPING = "Just sleep like this...",					-- 睡着了
        },
        MUTATED_PENGUIN = 		-- 物品名:"月岩企鸥"
        {
			DEAD = "It has truly left this world",				-- 死了
			GENERIC = "Keeping it alive is torture.",				-- 常态默认
			SLEEPING = "Don't wake up.",					-- 睡着了
		},
        CARRAT = 		-- 物品名:"胡萝卜鼠" 制造描述:"灵巧机敏，富含胡萝卜素。"
        {
        	DEAD = "Forever left this world",				-- 死了
        	GENERIC = "A carrot you can't eat",					-- 常态默认
        	HELD = "Huh? Why did I catch this again",			-- 物品栏
        	SLEEPING = "Asleep...?",						-- 睡着了
        },
		BULLKELP_PLANT = 		-- 物品名:"公牛海带"
        {
            GENERIC = "Some kelp floating on the sea",				-- 常态默认
            PICKED = "Harvested",						-- 被采完了
        },
		BULLKELP_ROOT = "Kelp root.",					-- 物品名:"公牛海带茎"
        KELPHAT = "I don't want to get my hair dirty...",					-- 物品名:"海花环" 制造描述:"让人神经焦虑的东西。"
		KELP = "Can be eaten after cooking",						-- 物品名:"海带叶"
		KELP_COOKED = "Cooked kelp, tastes like the ocean",		-- 物品名:"熟海带叶"
		KELP_DRIED = "Dried kelp",						-- 物品名:"干海带叶"
		GESTALT = "They seem to want to tell a story.",					-- 物品名:"虚影"
		COOKIECUTTER = "These things have great malice towards boats",		-- 物品名:"饼干切割机"
		COOKIECUTTERSHELL = "Some shells",					-- 物品名:"饼干切割机壳"
		COOKIECUTTERHAT = "Can be used as a hard hat at sea",	-- 物品名:"饼干切割机帽子" 制造描述:"穿着必须犀利。"
		SALTSTACK =		-- 物品名:"盐堆"
		{
			GENERIC = "Solidified... salt?",					-- 常态默认
			MINED_OUT = "Completely destroyed.",				-- 检查盐堆底座(已弃用)
			GROWING = "Salt crystals are accumulating",					-- 正在生长
		},
		SALTROCK = "These taste the same as salt",					-- 物品名:"盐晶"
		SALTBOX = "Can preserve food",								-- 物品名:"盐盒" 制造描述:"用盐来储存食物。"
		TACKLESTATION = "Contains fishing gear",						-- 物品名:"钓具容器" 制造描述:"传统的用饵钓鱼。"
		TACKLESKETCH = "The ad introduces some fishing techniques",			-- 物品名:"{item}广告"
        MALBATROSS = "A huge bird...",						-- 物品名:"邪天翁"
        MALBATROSS_FEATHER = "Shed feathers",					-- 物品名:"邪天翁羽毛"
        MALBATROSS_BEAK = "Very long.",							-- 物品名:"邪天翁喙"
        MAST_MALBATROSS_ITEM = "A very good sail",				-- 物品名:"飞翼风帆套装" 制造描述:"像海鸟一样航向深蓝。"
        MAST_MALBATROSS = "A very good sail",					-- 物品名:"飞翼风帆" 制造描述:"像海鸟一样航向深蓝。"
		MALBATROSS_FEATHERED_WEAVE = "Carefully woven canvas",	-- 物品名:"羽毛帆布" 制造描述:"精美的羽毛布料。"
        GNARWAIL =		-- 物品名:"一角鲸"
        {
            GENERIC = "What's that... a big whale...?",				-- 常态默认
            BROKENHORN = "Its horn is gone...",				-- 角被摧毁
            FOLLOWER = "You... want to follow me?",				-- 跟随中(角还在)
            BROKENHORN_FOLLOWER = "You... want to follow me?",	-- 跟随中(角被摧毁)
        },
        GNARWAIL_HORN = "Very hard and sharp",					-- 物品名:"一角鲸的角"
        --WALKINGPLANK = "那样就太简单了。",			-- 物品名:"跳板"(已更新为"船")
        OAR = "Boat oar",								-- 物品名:"桨" 制造描述:"划，划，划小船。"
		OAR_DRIFTWOOD = "A better oar",					-- 物品名:"浮木桨" 制造描述:"小桨要用浮木造？"
		OCEANFISHINGROD = "Professional tool for sea fishing",		-- 物品名:"海钓竿" 制造描述:"像职业选手一样钓鱼吧。"
		OCEANFISHINGBOBBER_NONE = "Need to attach a hook first to fish",	-- 物品名:"鱼钩"

        OCEANFISHINGBOBBER_BALL = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"木球浮标" 制造描述:"经典设计，初学者和职业钓手两相宜。"
        OCEANFISHINGBOBBER_OVAL = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"硬物浮标" 制造描述:"在经典浮标的基础上融入了时尚设计。"
		OCEANFISHINGBOBBER_CROW = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"黑羽浮标" 制造描述:"深受职业钓手的喜爱。"
		OCEANFISHINGBOBBER_ROBIN = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"红羽浮标" 制造描述:"深受职业钓手的喜爱。"
		OCEANFISHINGBOBBER_ROBIN_WINTER = "I need to be patient and watch, and when it sinks... reel it in!",	-- 物品名:"蔚蓝羽浮标" 制造描述:"深受职业钓手的喜爱。"
		OCEANFISHINGBOBBER_CANARY = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"黄羽浮标" 制造描述:"深受职业钓手的喜爱。"
		OCEANFISHINGBOBBER_GOOSE = "I need to be patient and watch, and when it sinks... reel it in!",			-- 物品名:"鹅羽浮标" 制造描述:"高级羽绒浮标。"
		OCEANFISHINGBOBBER_MALBATROSS = "I need to be patient and watch, and when it sinks... reel it in!",		-- 物品名:"邪天翁羽浮标" 制造描述:"高级巨鸟浮标。"
		OCEANFISHINGLURE_SPINNER_RED = "Better to use in the morning",						-- 物品名:"日出旋转亮片" 制造描述:"早起的鱼儿有虫吃。"
		OCEANFISHINGLURE_SPINNER_GREEN = "Better to use at dusk",						-- 物品名:"黄昏旋转亮片" 制造描述:"低光照环境里效果最好。"
		OCEANFISHINGLURE_SPINNER_BLUE = "Better to use at night",						-- 物品名:"夜间旋转亮片" 制造描述:"适用于夜间垂钓。"
		OCEANFISHINGLURE_SPOON_RED = "Better to use in the morning.",						-- 物品名:"日出匙型假饵" 制造描述:"早起的鱼儿有虫吃。"
		OCEANFISHINGLURE_SPOON_GREEN = "Better to use at dusk",						-- 物品名:"黄昏匙型假饵" 制造描述:"在夕阳中继续垂钓。"
		OCEANFISHINGLURE_SPOON_BLUE = "Better to use at night",							-- 物品名:"夜间匙型假饵" 制造描述:"适用于夜间垂钓。"
		OCEANFISHINGLURE_HERMIT_RAIN = "Fishing on rainy days? I don't really get it.",					-- 物品名:"雨天鱼饵" 制造描述:"留着雨天用。"
		OCEANFISHINGLURE_HERMIT_SNOW = "No need to fish when it's snowing",							-- 物品名:"雪天鱼饵" 制造描述:"雪天适合用它钓鱼。"
		OCEANFISHINGLURE_HERMIT_DROWSY = "A new fishing invention",								-- 物品名:"麻醉鱼饵" 制造描述:"把鱼闷住就抓住了一半。"
		OCEANFISHINGLURE_HERMIT_HEAVY = "Hmm... only heavy enough fish would be interested in this bait",		-- 物品名:"重量级鱼饵" 制造描述:"钓一条大鱼！"
		
        OCEANFISH_SMALL_1 = "It hasn't had time to grow up.",				-- 物品名:"小孔雀鱼"
		OCEANFISH_SMALL_2 = "Cuttlefish, watch out for the ink",					-- 物品名:"针鼻喷墨鱼"
		OCEANFISH_SMALL_3 = "Maybe... throw it back into the sea...?",					-- 物品名:"小饵鱼"
		OCEANFISH_SMALL_4 = "Reward for hard work.",					-- 物品名:"三文鱼苗"
		OCEANFISH_SMALL_5 = "Looks very odd... very brittle?",				-- 物品名:"爆米花鱼"
		OCEANFISH_SMALL_6 = "Flounder, but it has the rustling sound of fallen leaves",	-- 物品名:"落叶比目鱼"
		OCEANFISH_SMALL_7 = "This fish has a small flower on its head",			-- 物品名:"花朵金枪鱼"
		OCEANFISH_SMALL_8 = "A very hot fish",						-- 物品名:"炽热太阳鱼"
        OCEANFISH_SMALL_9 = "It seems to have endless water in its belly",		-- 物品名:"口水鱼"

		OCEANFISH_MEDIUM_1 = "It probably likes to sleep in the sand at the seabed",	-- 物品名:"泥鱼"
		OCEANFISH_MEDIUM_2 = "Catch one for dinner.",				-- 物品名:"斑鱼"
		OCEANFISH_MEDIUM_3 = "Looks so flashy...",					-- 物品名:"浮夸狮子鱼"
		OCEANFISH_MEDIUM_4 = "Hmm... should I say lucky... or unlucky...?",	-- 物品名:"黑鲶鱼"
		OCEANFISH_MEDIUM_5 = "Is it corn or fish? How strange...",			-- 物品名:"玉米鳕鱼"
		OCEANFISH_MEDIUM_6 = "A lucky koi, very beautiful",			-- 物品名:"花锦鲤"
		OCEANFISH_MEDIUM_7 = "A lucky koi, very beautiful",			-- 物品名:"金锦鲤"
		OCEANFISH_MEDIUM_8 = "They only appear in winter.",				-- 物品名:"冰鲷鱼"
        OCEANFISH_MEDIUM_9 = "It has a sweet scent.",			-- 物品名:"甜味鱼"

		PONDFISH = "A fish caught in a pond",						-- 物品名:"淡水鱼"
		PONDEEL = "An eel.",									-- 物品名:"活鳗鱼"
        FISHMEAT = "Raw fish, what dish should I make with it",				-- 物品名:"生鱼肉"
        FISHMEAT_COOKED = "Very flavorful after roasting",						-- 物品名:"鱼排"
        FISHMEAT_SMALL = "A small piece of fish, can I eat it?",			-- 物品名:"小鱼块"
        --此处缺失"鱼肉干("fishmeat_dried")"和"小鱼干("fishmeat_small_dried")"的检查语音,但在speech_wilson.lua中没有找到,仅在wiki和游戏中有出现物品，已补充。
		FISHMEAT_DRIED = "Dried fish",
		FISHMEAT_SMALL_DRIED = "Dried small fish",
        FISHMEAT_SMALL_COOKED = "Tastes great after roasting",				-- 物品名:"烤小鱼块"
		SPOILED_FISH = "Spoiled fish, can't eat it anymore",				-- 物品名:"变质的鱼"
		FISH_BOX = "Keeps fish fresh longer",						-- 物品名:"锡鱼罐" 制造描述:"保持鱼与网捕之日一样新鲜。"
        POCKET_SCALE = "Weigh the fish",						-- 物品名:"弹簧秤" 制造描述:"随时称鱼的重量！"
		TACKLECONTAINER = "Store all the fishing gear together",			-- 物品名:"钓具箱" 制造描述:"整齐收纳你的钓具。"
		SUPERTACKLECONTAINER = "Store all the fishing gear together",		-- 物品名:"超级钓具箱" 制造描述:"更多收纳钓具的空间？我上钩了！"
		TROPHYSCALE_FISH =		-- 物品名:"鱼类计重器" 制造描述:"炫耀你的斩获。"
		{
			GENERIC = "For weighing",		-- 常态默认
			HAS_ITEM = "Weight: {weight}\nCatcher: {owner}",			-- 存放着不是自己钓的鱼,且重量在此类鱼重量范围的后80%
			HAS_ITEM_HEAVY = "Weight: {weight}\nCatcher: {owner}\n",	-- 存放着不是自己钓的鱼,且重量在此类鱼重量范围的前20% 
			BURNING = "Burning... need something to put it out.",					-- 正在燃烧
			BURNT = "Already burned like this...",								-- 烧焦的
			OWNER = "Weight: {weight}\nCatcher: {owner}\n",			-- 存放着自己钓的鱼,且重量在此类鱼重量范围的后80%
			OWNER_HEAVY = "Weight: {weight}\nCatcher: {owner}\n",		-- 存放着自己钓的鱼,且重量在此类鱼重量范围的前20%
		},
		OCEANFISHABLEFLOTSAM = "A pile of mud and weeds.",					-- 物品名:"海洋残骸"(离开了水下)

		CALIFORNIAROLL = "Simple sushi",							-- 物品名:"加州卷"
		SEAFOODGUMBO = "A bowl of nutritious seafood soup",							-- 物品名:"海鲜浓汤"
		SURFNTURF = "Seafood... and steak...",								-- 物品名:"海鲜牛排"
        WOBSTER_SHELLER = "Lobster, a great ingredient.", 					-- 物品名:"龙虾"
        WOBSTER_DEN = "There should be a lot of lobsters inside, right?",						-- 物品名:"龙虾窝"
        WOBSTER_SHELLER_DEAD = "Make it into a dish while it's fresh",			-- 物品名:"死龙虾"
        WOBSTER_SHELLER_DEAD_COOKED = "Maybe needs some seasoning",			-- 物品名:"美味的龙虾"
        LOBSTERBISQUE = "I need a spoon.",						-- 物品名:"龙虾汤"
        LOBSTERDINNER = "Lobster dinner.",								-- 物品名:"龙虾正餐"
        WOBSTER_MOONGLASS = "It's a bit different from the lobsters I've seen.",	-- 物品名:"月光龙虾"
        MOONGLASS_WOBSTER_DEN = "What's hidden inside?",					-- 物品名:"月光玻璃窝"

		TRIDENT = "A weapon dropped by someone?",								-- 物品名:"刺耳三叉戟" 制造描述:"在汹涌波涛中引领潮流吧！"
		WINCH =		-- 物品名:"夹夹绞盘" 制造描述:"让它帮你捞起重的东西吧。"
		{
			GENERIC = "Help me salvage things from the sea",				-- 常态默认(放置)
			RETRIEVING_ITEM = "Caught something?",				-- 正在打捞
			HOLDING_ITEM = "This is what's under the sea...",		-- 打捞成功尚未取下时
		},
        HERMITHOUSE = 		-- 物品名:"隐士之家"
		{
            GENERIC = "There's a secluded little house",				-- 第一阶段
            BUILTUP = "Looks safer now",			-- 其他阶段
        }, 
        SHELL_CLUSTER = "Shells mixed with sand",		-- 贝壳堆
		SINGINGSHELL_OCTAVE3 =						-- 低音贝壳钟
		{
			GENERIC = "A singing shell",				-- 常态默认
		},
		SINGINGSHELL_OCTAVE4 =						-- 中音贝壳钟
		{
			GENERIC = "A singing shell",				-- 常态默认
		},
		SINGINGSHELL_OCTAVE5 =						-- 高音贝壳钟
		{
			GENERIC = "A singing shell",				-- 常态默认
        },
        CHUM = "Bait for the fish",					-- 鱼食
        SUNKENCHEST =		--沉底宝箱
        {
            GENERIC = "Found a treasure chest",				-- 常态默认
            LOCKED = "I need a key to open it.",	-- 锁上了
        },
        
        HERMIT_BUNDLE = "A reward for hard work.",					-- 一包谢意
        HERMIT_BUNDLE_SHELLS = "It's full of clinking shells.",	-- 贝壳钟包

        RESKIN_TOOL = "Clean the item",							-- 清洁扫把
        MOON_FISSURE_PLUGGED = "A plugged crack, what's on the other side?",	-- 堵住的裂缝


		----------------------- ROT STRINGS GO ABOVE HERE ------------------

		-- Walter
        WOBYBIG = 		--大沃比
        {
            "Big dog",
            "Its fur looks very soft...",
        },
        WOBYSMALL = 		--小沃比
        {
            "It's so cute!",
            "A very good little dog",
        },
		WALTERHAT = "Do I join too?",						--松树先锋队帽子
		SLINGSHOT = "A slingshot",								--可靠的弹弓
		SLINGSHOTAMMO_ROCK = "Small pebbles",						--鹅卵石
		SLINGSHOTAMMO_MARBLE = "Made of marble",				--大理石弹
		SLINGSHOTAMMO_THULECITE = "Magical ammunition",			--诅咒弹药
        SLINGSHOTAMMO_GOLD = "Golden pellets",					--黄金弹药
        SLINGSHOTAMMO_HONEY = "Sticky...",				--黏黏弹
        SLINGSHOTAMMO_SLOW = "I'm not afraid of slow",				--减速弹药
        SLINGSHOTAMMO_FREEZE = "Can freeze enemies",			--冰冻弹药
		SLINGSHOTAMMO_POOP = "It must have its use.",		--便便弹
		SLINGSHOTAMMO_STINGER = "As sharp as a bee's stinger",		--针刺弹
		SLINGSHOTAMMO_MOONGLASS = "Very beautiful marbles",			--月亮弹
		SLINGSHOTAMMO_GELBLOB = "Hmm... strange ammunition",			--恶液弹
		SLINGSHOTAMMO_SCRAPFEATHER = "It has lightning magic on it",		--电击废料弹
        SLINGSHOTAMMO_DREADSTONE = "As its name suggests",				--绝望小石
        SLINGSHOTAMMO_GUNPOWDER = "Will it explode? Probably...",		--轰轰弹
        SLINGSHOTAMMO_LUNARPLANTHUSK = "Handmade bullets",	--亮茄外壳弹药
        SLINGSHOTAMMO_PUREBRILLIANCE = "Handmade bullets",	--纯粹辉煌弹药
        SLINGSHOTAMMO_HORRORFUEL = "Handmade bullets",		--纯粹恐惧弹药
        PORTABLETENT = "Hmm! Feels like camping~",				--宿营帐篷
        PORTABLETENT_ITEM = "A packed tent",				--宿营帐篷(物品栏)

        -- Wigfrid
        BATTLESONG_DURABILITY = "A song with magical power",			--武器化的颤音
        BATTLESONG_HEALTHGAIN = "A song with magical power",			--心碎歌谣
        BATTLESONG_SANITYGAIN = "A song with magical power",			--醍醐灌顶华彩
        BATTLESONG_SANITYAURA = "A song with magical power",			--英勇美声颂
        BATTLESONG_FIRERESISTANCE = "A song with magical power",		--防火假声
        BATTLESONG_INSTANT_TAUNT = "A song with magical power",		--粗鲁插曲
        BATTLESONG_INSTANT_PANIC = "A song with magical power",		--惊心独白

        -- Webber
        MUTATOR_WARRIOR = "What's this for?",					--战士变身涂鸦
        MUTATOR_DROPPER = "What's this for?",					--悬蛛变身涂鸦
        MUTATOR_HIDER = "What's this for?",						--洞穴变身涂鸦
        MUTATOR_SPITTER = "What's this for?",					--喷吐变身涂鸦
        MUTATOR_MOON = "What's this for?",						--破碎变身涂鸦
        MUTATOR_HEALER = "What's this for?",					--护士变身涂鸦
        SPIDER_WHISTLE = "Why attract spiders?",				--韦伯口哨
        SPIDERDEN_BEDAZZLER = "Can decorate spider dens",				--蛛巢装饰套装
        SPIDER_HEALER = "A spider that has learned medical care.",			--护士蜘蛛
        SPIDER_REPELLENT = "What's this for?",					--驱赶盒子
        SPIDER_HEALER_ITEM = "What's this for?",				--治疗黏团

        -- Wendy
		GHOSTFLOWER = "Such a strange flower",					--哀悼荣耀
		GHOSTLYELIXIR_SLOWREGEN = "Spirits don't drink this",			--亡者补药
		GHOSTLYELIXIR_FASTREGEN = "Spirits don't drink this",			--灵魂万灵药
		GHOSTLYELIXIR_SHIELD = "Spirits don't drink this",				--不屈药剂
		GHOSTLYELIXIR_ATTACK = "Spirits don't drink this",				--夜影万金油
		GHOSTLYELIXIR_SPEED = "Spirits don't drink this",				--强健精油
		GHOSTLYELIXIR_RETALIATION = "Spirits don't drink this",			--蒸馏复仇
        GHOSTLYELIXIR_REVIVE = "Spirits don't drink this",				--恐怖经历
		SISTURN =		--姐妹骨灰罐
		{
			GENERIC = "I'll help collect some flowers too",		--常态默认(空)
			SOME_FLOWERS = "Need more petals",		--内有1·3片花瓣
			LOTS_OF_FLOWERS = "Looks like it worked",		--激活
            LOTS_OF_FLOWERS_EVIL = "I have a bad feeling about this.",		--(暂无注释)
            LOTS_OF_FLOWERS_BLOSSOM = "What's that sound..?",  		--(暂无注释)
		},
        SMALLGHOST = "Whose ghost?",		--小惊吓

        --warly
        PORTABLECOOKPOT_ITEM =		--便携烹饪锅
        {
            GENERIC = "Can cook anywhere, anytime.",			--常态默认(物品栏)
            DONE = "Cooking done~",							--有烹饪好的料理
			COOKING_LONG = "The dish needs a bit more time",			--烹饪倒计时大于15秒
			COOKING_SHORT = "Don't worry, it'll be ready soon",			--烹饪倒计时小于等于15秒
			EMPTY = "I need to prepare some ingredients",					--不在烹饪且没有烹饪好的料理
        },
        PORTABLEBLENDER_ITEM = "Can grind some ingredients into powder",	--便携研磨器(物品栏)
        PORTABLESPICER_ITEM =		--便携香料站
        {
            GENERIC = "Can make simple spices for cooking",		--常态默认
            DONE = "A fragrant dish.",				--有调味好的料理
        },
        SPICEPACK = "A bag specifically for food.",					--厨师袋
        SPICE_GARLIC = "Garlic powder",							--蒜粉
        SPICE_SUGAR = "Adds sweetness",							--蜂蜜水晶
        SPICE_CHILI = "A spicy seasoning",						--辣椒面
        SPICE_SALT = "Can't cook without salt",					--调味盐
        MONSTERTARTARE = "Do I have anything else to eat?",			--怪物鞑靼(大厨特色菜)
        FRESHFRUITCREPES = "This is... a crepe...?",				--鲜果可丽饼(大厨特色菜)
        FROGFISHBOWL = "Hmm...",								--蓝带鱼排(大厨特色菜)
        POTATOTORNADO = "Potato skewers.",							--花式回旋块茎
        DRAGONCHILISALAD = "So exquisite, but also so spicy... hmm~",		--辣龙椒沙拉(大厨特色菜)
        GLOWBERRYMOUSSE = "A unique mousse.",			--发光浆果慕斯(大厨特色菜)
        VOLTGOATJELLY = "The goat horn in the middle is just decoration",				--伏特羊肉冻(大厨特色菜)
        NIGHTMAREPIE = "Looks very scary.",					--恐怖国王饼(大厨特色菜)
        BONESOUP = "A thick soup made with bones",					--骨头汤(大厨特色菜)
        MASHEDPOTATOES = "Mashed potatoes mixed with cream...",		--奶油土豆泥
        POTATOSOUFFLE = "Soft and delicious",							--蓬松土豆蛋奶酥(大厨特色菜)
        MOQUECA = "A big pot of seafood stew",						--海鲜杂烩(大厨特色菜)
        GAZPACHO = "Cold asparagus juice, good for summer",				--芦笋冷汤(大厨特色菜)
        ASPARAGUSSOUP = "Asparagus soup.",					--芦笋汤
        VEGSTINGER = "Drink in moderation",							--蔬菜鸡尾酒
        BANANAPOP = "Frozen banana",								--香蕉冻
        CEVICHE = "A special dish with a mix of sour and fishy flavors.",		--酸橘汁腌鱼
        SALSA = "Looks very spicy",								--生鲜萨尔萨酱
        PEPPERPOPPER = "Looks very spicy",						--爆炒填馅辣椒

        -- Wolfgang
        MIGHTY_GYM =		--强大健身房
        {
            GENERIC = "A gym.",		--常态默认
            BURNT = "Burned...",			--烧毁
        },

        DUMBBELL = "A dumbbell for exercise",						--哑铃
        DUMBBELL_GOLDEN = "A shiny premium dumbbell",				--黄金哑铃
		DUMBBELL_MARBLE = "A sturdier dumbbell made of marble",		--大理石哑铃
        DUMBBELL_GEM = "...a dumbbell made of gems",				--宝石哑铃
        POTATOSACK = "Filled with potatoes",						--土豆袋

        DUMBBELL_HEAT = "Keeps you warm while exercising",			--热铃
        DUMBBELL_REDGEM = "A dumbbell with fire power",				--火铃
        DUMBBELL_BLUEGEM = "A dumbbell with ice power",			--冰铃

        --woodie
        WEREITEM_BEAVER = "What's this?",				--俗气海狸像
        WEREITEM_GOOSE = "What's this?",				--俗气鹅像
        WEREITEM_MOOSE = "What's this?",				--俗气鹿像

        -- Wanda
        POCKETWATCH_HEAL = 		--不老表
        {
			GENERIC = "Just a pocket watch on the surface",			--常态默认
			RECHARGING = "It seems to be preparing something",		--冷却中
		},

        POCKETWATCH_REVIVE = 		--第二次机会表
        {
			GENERIC = "Just a pocket watch",				--常态默认
			RECHARGING = "Its function is cooling down",			--冷却中
		},

        POCKETWATCH_WARP = 		--倒走表
        {
			GENERIC = "A pocket watch that runs backwards",			--常态默认
			RECHARGING = "The watch's time is wrong...",			--冷却中
		},

        POCKETWATCH_RECALL = 		--溯源表
        {
			GENERIC = "Looks like just an ordinary pocket watch",	--常态默认
			RECHARGING = "The watch is still cooling down",			--冷却中
			--UNMARKED = "only_used_by_wanda",		--
			--MARKED_SAMESHARD = "only_used_by_wanda",		--
			--MARKED_DIFFERENTSHARD = "only_used_by_wanda",		--
		},

        POCKETWATCH_PORTAL = 		--裂缝表
        {
			GENERIC = "Just a pocket watch on the surface",			--常态默认
			RECHARGING = "It's quiet now",			--冷却中
			--UNMARKED = "only_used_by_wanda unmarked",		--
			--MARKED_SAMESHARD = "only_used_by_wanda same shard",		--
			--MARKED_DIFFERENTSHARD = "only_used_by_wanda other shard",		--
		},

        POCKETWATCH_WEAPON = 		--警钟
        {
			GENERIC = "Dangerous as a weapon.",		--常态默认
			--DEPLETED = "only_used_by_wanda",		--
		},

        POCKETWATCH_PARTS = "Just some watch parts",		--时间碎片
        POCKETWATCH_DISMANTLER = "A repair kit",	--钟表匠工具

        POCKETWATCH_PORTAL_ENTRANCE =		--时间裂缝(入口)
		{
			GENERIC = "A power equal to mine",		--常态默认
			DIFFERENTSHARD = "Where will it go?",		--裂缝开启中
		},
        POCKETWATCH_PORTAL_EXIT = "One-way door",		--时间裂缝(出口)

        -- Waxwell
		MAGICIAN_CHEST = "It seems to connect to a larger space",		-- 魔术师箱子
		TOPHAT_MAGICIAN = "A magician's hat",			-- 魔术师高礼帽

        --wurt
        MERMHAT = "Disguise as a fishman",						--聪明的伪装
        MERMTHRONE =		--皇家地毯
        {
            GENERIC = "The throne of the Merm King",		--常态默认
            BURNT = "It's burned...",			--烧毁
        },        
        MERMTHRONE_CONSTRUCTION =		--皇家手工套装
        {
            GENERIC = "Crafting kit",		--常态默认
            BURNT = "Burned...",		--烧毁
        },        
        MERMHOUSE_CRAFTED = 		--鱼人工艺屋
        {
            GENERIC = "Merm house",		--常态默认
            BURNT = "Burned...",		--烧毁
        },
        MERMWATCHTOWER_REGULAR = "There's a majestic king inside",		--鱼人堡垒(有国王时)
        MERMWATCHTOWER_NOKING = "The fort has no king, guarding nothing...",		--鱼人堡垒(鱼人王不在)
        MERMKING = "The Merm King",		--鱼人之王
        MERMGUARD = "It respects its king greatly and guards him at all times",		--忠诚鱼人守卫
        MERM_PRINCE = "It's trying hard to be a good king",		--皇室练习生

        SQUID = "Its eyes are stars of the sea at night",			--鱿鱼

        -- WX78
        WX78MODULE_MAXHEALTH = "A circuit board, I don't need it.",		--强化电路
        WX78MODULE_MAXHEALTH2 = "A circuit board, I don't need it.",		--超级强化电路
        WX78MODULE_MAXSANITY = "A circuit board, I don't need it.",		--超级处理器电路
        WX78MODULE_MAXSANITY1 = "A circuit board, I don't need it.",		--处理器电路
        WX78MODULE_MOVESPEED = "A circuit board, I don't need it.",		--加速电路                                                           
        WX78MODULE_MOVESPEED2 = "A circuit board, I don't need it.",		--超级加速电路
        WX78MODULE_HEAT = "A circuit board, I don't need it.",			--热能电路
        WX78MODULE_NIGHTVISION = "A circuit board, I don't need it.",	--光电电路
        WX78MODULE_COLD = "A circuit board, I don't need it.",			--制冷电路
        WX78MODULE_TASER = "A circuit board, I don't need it.",			--电气化电路
        WX78MODULE_LIGHT = "A circuit board, I don't need it.",			--照明电路
        WX78MODULE_MAXHUNGER = "A circuit board, I don't need it.",		--超级胃增益电路
        WX78MODULE_MAXHUNGER1 = "A circuit board, I don't need it.",		--胃增益电路
        WX78MODULE_MUSIC = "A circuit board, I don't need it.",			--合唱盒电路
        WX78MODULE_BEE = "A circuit board, I don't need it.",			--豆增压电路

        WX78_SCANNER =		--生物扫描分析仪
        {
            GENERIC = "Seems to be some kind of analysis instrument",		--常态默认
            HUNTING = "It seems to be looking for something",			--寻找可扫描物品
            SCANNING = "It seems to have found something",		--扫描中
        },

        WX78_SCANNER_ITEM = "I can't use it",						--生物扫描分析仪(物品栏)
        WX78_SCANNER_SUCCEEDED = "It seems to have completed a task successfully",	--生物扫描分析仪(扫描成功)

        WX78_MODULEREMOVER = "Electronic tool",			--电路提取器

        SCANDATA = "Hmm... I don't understand...",				--生物数据

        --hermit
        CRABKING = 		--帝王蟹
        {
            GENERIC = "It doesn't look very happy...",		--常态默认
            INERT = "It wants some gems to adorn itself",		--沉睡
        },
		CRABKING_CLAW = "Giant pincer",		--巨钳
		MESSAGEBOTTLE = "A message in a bottle, with a letter inside",			--瓶中信
		MESSAGEBOTTLEEMPTY = "An empty bottle, can be used to hold things",		--空瓶子
        MEATRACK_HERMIT =		--晾肉架(寄居蟹奶奶的晾肉架)
        {
            DONE = "The meat is dried.",								-- 完成了
            DRYING = "It sways in the dry wind.",				--正在风干
            DRYINGINRAIN = "The rain makes it harder to dry.",			-- 雨天风干
            GENERIC = "Can hang something to dry",						-- 常态默认
            BURNT = "The rack is burned",								-- 烧焦的
            DONE_NOTMEAT = "Done drying",						-- 非肉类晾晒完成(比如海带)
            DRYING_NOTMEAT = "It sways in the dry wind.",		-- 非肉类晾晒中(比如海带)
            DRYINGINRAIN_NOTMEAT = "The rain makes it harder to dry.",	-- 非肉类雨天晾晒(比如海带)
        },
        BEEBOX_HERMIT =		--蜂箱(寄居蟹奶奶的蜂箱)
        {
            READY = "Full of honey",				-- 准备好采收的，满的
			FULLHONEY = "Full of honey",			-- 蜂蜜满了
			GENERIC = "A new home for the little bees",			-- 常态默认
			NOHONEY = "The little bees are tired",			-- 没有蜂蜜
			SOMEHONEY = "Wait a bit longer...",	-- 有一些蜂蜜
			BURNT = "The beehive is burned...",			-- 烧焦的
        },
        HERMITCRAB = "Is she the only one here...",			--寄居蟹隐士
        HERMIT_PEARL = "A token of trust.",				--珍珠的珍珠
        HERMIT_CRACKED_PEARL = "Like that feeling... can't go back",	--开裂的珍珠


        WATERPLANT = "Be careful when taking things from it.",				--海草
        WATERPLANT_BOMB = "Has thorns, be careful",							--种壳
        WATERPLANT_BABY = "Seedling",								--海芽
        WATERPLANT_PLANTER = "Can grow barnacles",					--海芽插穗
        SHARK = "That mark... is it a shark?!",							--岩石大白鲨
        MASTUPGRADE_LAMP_ITEM = "Essential for night sailing",				--甲板照明灯(物品栏)
        MASTUPGRADE_LIGHTNINGROD_ITEM = "Hmm. Lightning protection is important.",	--避雷导线(物品栏)
        WATERPUMP = "Emergency firefighting equipment for boats",						--消防泵
        BARNACLE = "Barnacle",										--藤壶
        BARNACLE_COOKED = "The taste... hmm... not bad",					--熟藤壶
        BARNACLEPITA = "...a bit hard",								--藤壶皮塔饼
        BARNACLESUSHI = "Sushi with barnacles",					--藤壶握寿司
        BARNACLINGUINE = "Pasta with barnacles",					--藤壶中细面
        BARNACLESTUFFEDFISHHEAD = "Stuffed fish head",						--酿鱼头
        LEAFLOAF = "Looks soft, maybe tastes good.",				--叶肉糕
        LEAFYMEATBURGER = "All-vegetarian feast.",							--素食堡
        LEAFYMEATSOUFFLE = "Jelly and salad",						--果冻沙拉
        MEATYSALAD = "Hmm... meat-flavored vegetables..?",					--牛肉绿叶菜
        
        -- GROTTO

		MOLEBAT = "What environment made it like this?",					--裸鼹蝠
        MOLEBATHILL = "Ugh... such a dirty place...",						--裸鼹蝠丘

        BATNOSE = "I'd rather not hold this...",						--裸露鼻孔
        BATNOSE_COOKED = "Even less want to hold it after roasting...",					--炭烤鼻孔
        BATNOSEHAT = "Hmm... want me to wear this? Okay~",				--牛奶帽

        MUSHGNOME = "Where did it come from..?",						--蘑菇地精

        MOON_CAP = "Mushroom tainted by moonlight.",						--月亮蘑菇
        MOON_CAP_COOKED = "Cooked mushroom, can be eaten.",					--熟月亮蘑菇

        LIGHTFLIER = "Just a little light...",						--球状光虫

        GROTTO_POOL_BIG = "The oasis turned into glass...",					--玻璃绿洲
        GROTTO_POOL_SMALL = "Hmm...?",							--小玻璃绿洲

        DUSTMOTH = "A clean little creature",							--尘蛾

        DUSTMOTHDEN = "Their home is very clean",							--整洁洞穴

        ARCHIVE_LOCKBOX = "Hmm... how do I open it?",				--蒸馏的知识
        ARCHIVE_CENTIPEDE = "The guardian here.",					--远古哨兵蜈蚣
        ARCHIVE_CENTIPEDE_HUSK = "Quiet for now...",					--哨兵蜈蚣壳

        ARCHIVE_COOKPOT =		--远古窑
        {
			COOKING_LONG = "Just put it in...",			--烹饪倒计时大于15秒
			COOKING_SHORT = "Just wait a little longer",		--烹饪倒计时小于等于15秒
			DONE = "The food is ready.",					--烹饪结束,或已有烹饪好的料理
			EMPTY = "Time to cook",						--空的
			BURNT = "The pot is burned...",				--烧毁
        },

        ARCHIVE_MOON_STATUE = "Ancient statue",					--远古月亮雕像
        ARCHIVE_RUNE_STATUE =		--远古月符石
        {
            LINE_1 = "I can't read the text on it, maybe some ancient script?",		--第一块
            LINE_2 = "If only someone could tell me what it says",			--第二块
            LINE_3 = "I can't read the text on it, maybe some ancient script?",		--第三块
            LINE_4 = "If only someone could tell me what it says",			--第四块
            LINE_5 = "I can't read the text on it, maybe some ancient script?",		--第五块
        },
		VAULT_RUNE = "I can't read the text on it, maybe some ancient script?",		--进漩涡之后，检查圣殿月符石
		VAULT_STATUE =		--圣殿月符石
		{
			LORE1 = "...what's written on this?",		--第一块
			LORE2 = "...what's written on this?",		--第二块
			LORE3 = "...what's written on this?",		--第三块
		},

        ARCHIVE_RESONATOR = 		--星象探测仪
        {
            GENERIC = "Maybe it can point the way.",		--常态默认
            IDLE = "A detection instrument, standing by",	--探测结束
        },

        ARCHIVE_RESONATOR_ITEM = "A detection machine, drop it to start.",--星象探测仪(物品栏)

        ARCHIVE_LOCKBOX_DISPENCER = 		--知识饮水机
        {
          POWEROFF = "Looks like it needs energy",		--充能前
          GENERIC =  "Hmm, can be used now.",	--充能后
        },

        ARCHIVE_SECURITY_DESK = 		--远古哨所
        {
            POWEROFF = "It's off now",		--关闭
            GENERIC = "Activated... what will happen...",		--激活
        },

        ARCHIVE_SECURITY_PULSE = "Follow it",		--安保脉冲

        ARCHIVE_SWITCH = 		--华丽基座
        {
            VALID = "The gem gives it energy",			--有宝石
            GEMS = "It needs a gem to work",		--无宝石
        },

        ARCHIVE_PORTAL = 		--封印的传送门
        {
            POWEROFF = "This is also a door..?",		--未激活
            GENERIC = "Doesn't seem that easy",			--已激活
        },

        WALL_STONE_2 = "Stone, a sturdier wall",		--档案馆石墙
        WALL_RUINS_2 = "A wall made of ancient thulecite",		--档案馆铥墙

        REFINED_DUST = "Dust clumped together...",			--尘土块
        DUSTMERINGUE = "Amber block, not human food anyway.",		--琥珀美食

        SHROOMCAKE = "A mushroom-based cake",		--蘑菇蛋糕
        SHROOMBAIT = "Is this really edible..?",		--酿夜帽

        NIGHTMAREGROWTH = "We should stay away from them.",		--梦魇城墙

        TURFCRAFTINGSTATION = "Learn knowledge about changing the land",		--土地夯实器

        MOON_ALTAR_LINK = "What's inside?",		--神秘能量

        -- FARMING
        COMPOSTINGBIN =		--堆肥桶
        {
            GENERIC = "Wait... until it ferments into fertilizer",		--常态默认
            WET = "A bit too wet",		--潮湿度高
            DRY = "A bit too dry",		--干燥度高
            BALANCED = "Done~",		--完成
            BURNT = "Oh no...",		--烧毁
        },
        COMPOST = "Finished compost",		--堆肥
        SOIL_AMENDER =		--催长剂起子
		{
			GENERIC = "Wait for the stuff inside to ferment for a while",		--常态默认
			STALE = "Already starting to ferment, be patient~",		--正在发酵的催长剂
			SPOILED = "Maybe... it's almost ready...",		--已发酵的催长剂
		},
		SOIL_AMENDER_FERMENTED = "Success!",		--超级催长剂

        WATERINGCAN =		--浇水壶
        {
            GENERIC = "Can water plants.",		--常态默认
            EMPTY = "Not sure if there's a pond nearby",		--空的
        },
        PREMIUMWATERINGCAN =		--鸟嘴壶
        {
            GENERIC = "Can water plants.",		--常态默认
            EMPTY = "Need to fill it with water first",			--空的
        },

		FARM_PLOW = "Hmm... I've never farmed before.",		--耕地机
		FARM_PLOW_ITEM = "Start farming on this continent",		--耕地机(物品栏)
		FARM_HOE = "One of the gardening tools.",		--园艺锄
		GOLDEN_FARM_HOE = "Loosen soil with a better hoe",		--黄金园艺锄
		NUTRIENTSGOGGLESHAT = "Advanced equipment, makes farming easier.",		--高级耕作先驱帽
		PLANTREGISTRYHAT = "It's teaching me more about plants!",		--耕作先驱帽

        FARM_SOIL_DEBRIS = "Clear the farmland to make more room~!",		--农田杂物

		FIRENETTLES = "Be careful when picking, fire nettles are not edible",		--火荨麻叶
		FORGETMELOTS = "A flower named 'Forget-me-lots'",				--必忘我
		SWEETTEA = "Have a cup of warm tea to soothe the mood",				--舒缓茶
		TILLWEED = "Be careful, don't get close to this grass",					--犁地草
		TILLWEEDSALVE = "Hmm... works well as a wound salve.",		--犁地草膏
        WEED_IVY = "Careful of the thorns.",							--刺针旋花
        IVY_SNARE = "These roots... annoying!",					--缠绕根须

		TROPHYSCALE_OVERSIZEDVEGGIES =		--农产品秤
		{
			GENERIC = "Weigh the crops.",		--常态默认
			HAS_ITEM = "Weight: {weight}\nHarvest day: {day}\n",		--存在巨大作物并且重量在其重量范围的后 80%
			HAS_ITEM_HEAVY = "Weight: {weight}\nHarvest day: {day}\nI wonder if there's a bigger one",		--存在巨大作物并且重量在其重量范围的前 20%
            HAS_ITEM_LIGHT = "Is the machine broken?",		--放普通作物
			BURNING = "Oh no... need to put out the fire",		--正在燃烧
			BURNT = "Burned...",		--烧毁
        },

        CARROT_OVERSIZED = "Such a big carrot, amazing~!",		--巨型胡萝卜
        CORN_OVERSIZED = "Such a big corn, amazing~!",			--巨型玉米
        PUMPKIN_OVERSIZED = "Such a big pumpkin, amazing~!",		--巨型南瓜
        EGGPLANT_OVERSIZED = "Such a big eggplant, amazing~!",		--巨型茄子
        DURIAN_OVERSIZED = "Such a big durian, amazing~!",			--巨型榴莲
        POMEGRANATE_OVERSIZED = "Such a big pomegranate, amazing~!",	--巨型石榴
        DRAGONFRUIT_OVERSIZED = "Such a big dragonfruit, amazing~!",	--巨型火龙果
        WATERMELON_OVERSIZED = "Such a big watermelon, amazing~!",		--巨型西瓜
        TOMATO_OVERSIZED = "Such a big tomato, amazing~!",			--巨型番茄
        POTATO_OVERSIZED = "Such a big potato, amazing~!",			--巨型土豆
        ASPARAGUS_OVERSIZED = "Such a big asparagus, amazing~!",		--巨型芦笋
        ONION_OVERSIZED = "Such a big onion, amazing~!",			--巨型洋葱
        GARLIC_OVERSIZED = "Such a big garlic, amazing~!",			--巨型大蒜
        PEPPER_OVERSIZED = "Such a big pepper, amazing~!",			--巨型辣椒

        VEGGIE_OVERSIZED_ROTTEN = "Giant vegetable rotted... what a pity...",	--巨型腐烂蔬菜

		FARM_PLANT =		--作物植株
		{
			GENERIC = "A plant",						--常态默认
			SEED = "The seed is growing~",					--种子
			GROWING = "It's still growing",					--萌芽阶段、小阶段、中阶段
			FULL = "Ripe fruit, ready to harvest",				--已长成阶段
			ROTTEN = "Left too long, rotted...",				--腐烂阶段
			FULL_OVERSIZED = "Giant vegetable, amazing...",		--巨大阶段
			ROTTEN_OVERSIZED = "Giant vegetable rotted... what a pity...",	--腐烂巨大阶段
			FULL_WEED = "This shouldn't be a vegetable or fruit",		--杂草已长成
			BURNING = "Oh no...",						--正在燃烧
		},

        FRUITFLY = "Annoying bug!",								--果蝇
        LORDFRUITFLY = "Annoying bug! Do we fight?!",				--果蝇王
        FRIENDLYFRUITFLY = "A fruit fly that helps take care of the garden is welcome",	--友好果蝇
        FRUITFLYFRUIT = "Fruit flies seem to like flying around it.",				--友好果蝇果

        SEEDPOUCH = "Store seeds together so they don't get messy",					--种子袋

		-- Crow Carnival(鸦年华)
		CARNIVAL_HOST = "A strange person.",						--良羽鸦
		CARNIVAL_CROWKID = "A group of crows flew in, here to have fun?",		--小乌鸦
		CARNIVAL_GAMETOKEN = "Carnival game token.",				--鸦年华代币
		CARNIVAL_PRIZETICKET =		--
		{
			GENERIC = "A prize ticket",								--常态默认（单张）
			GENERIC_SMALLSTACK = "Can exchange for some small trinkets.",		--小堆奖票
			GENERIC_LARGESTACK = "Hmm... is there a big prize to exchange?",	--大堆奖票
		},

		CARNIVALGAME_FEEDCHICKS_NEST = "This is a small trapdoor",		--鸟吃虫游戏的场地活板门
		CARNIVALGAME_FEEDCHICKS_STATION =		--鸟吃虫游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "Looks quite fun.",			--玩家游玩中
		},
		CARNIVALGAME_FEEDCHICKS_KIT = "So I have to assemble it myself...",		--鸟吃虫游戏套装(物品栏)
		CARNIVALGAME_FEEDCHICKS_FOOD = "What the birds eat",		--蛴螬(鸟吃虫游戏中喂鸟的食物)

		CARNIVALGAME_MEMORY_KIT = "So I have to assemble it myself...",		--篮中蛋套装(物品栏)
		CARNIVALGAME_MEMORY_STATION =		--篮中蛋游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "Looks quite fun.",			--玩家游玩中
		},
		CARNIVALGAME_MEMORY_CARD =		--篮中蛋游戏的场地活板门
		{
			GENERIC = "What will pop out?",		--常态默认
			PLAYING = "Is that the right one?",		--玩家游玩中
		},

		CARNIVALGAME_HERDING_KIT = "So I have to assemble it myself...",		--追蛋游戏套装(物品栏)
		CARNIVALGAME_HERDING_STATION =		--追蛋游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "Just herd all the eggs back.",		--玩家游玩中
		},
		CARNIVALGAME_HERDING_CHICK = "Head back to the center",			--"追蛋"(需要赶回来的那些蛋)

		CARNIVALGAME_SHOOTING_KIT = "So I have to assemble it myself...",		--保卫鸟巢游戏套装(物品栏)
		CARNIVALGAME_SHOOTING_STATION =		--保卫鸟巢游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "Aim in the right direction",				--玩家游玩中
		},
		CARNIVALGAME_SHOOTING_TARGET =		--保卫鸟巢游戏的活板门
		{
			GENERIC = "A small door, targets appear from it",	--常态默认
			PLAYING = "Will the right one come out?",		--玩家游玩中
		},

		CARNIVALGAME_SHOOTING_BUTTON =		--保卫鸟巢游戏的按钮
		{
			GENERIC = "Can play after paying tokens",		--常态默认
			PLAYING = "Wait for the right moment... press the button!",	--玩家游玩中
		},

		CARNIVALGAME_WHEELSPIN_KIT = "So I have to assemble it myself...",		--布谷鸟转盘游戏套装(物品栏)
		CARNIVALGAME_WHEELSPIN_STATION =		--布谷鸟转盘游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "Stop when you think it's the right time",	--玩家游玩中
		},

		CARNIVALGAME_PUCKDROP_KIT = "Find a place to set up the venue",			--鸟房落球游戏套装(物品栏)
		CARNIVALGAME_PUCKDROP_STATION =		--鸟房落球游戏建筑
		{
			GENERIC = "Pay tokens to play",		--常态默认
			PLAYING = "It falls randomly into a hole.",		--玩家游玩中
		},

		CARNIVAL_PRIZEBOOTH_KIT = "Maybe this is the prize...?",		--奖品摊位套装(物品栏)
		CARNIVAL_PRIZEBOOTH =		--奖品摊位建筑
		{
			GENERIC = "See what prizes I can exchange",		--常态默认
		},

		CARNIVALCANNON_KIT = "Is this the same as fireworks...?",		--亮片、彩纸、彩带等大炮套装
		CARNIVALCANNON =		--亮片、彩纸、彩带等大炮(放置地上)
		{
			GENERIC = "This carnival is very lively",				--常态默认(未激活)
			COOLDOWN = "Hmm! Everyone will be happy!",		--已激活
		},

		CARNIVAL_PLAZA_KIT = "A special sapling, symbolizing the start of the carnival.",		--鸦年华树苗
		CARNIVAL_PLAZA =		--鸦年华树
		{
			GENERIC = "Not lively enough yet",							-- 1级
			LEVEL_2 = "Not enough decorations",							-- 2级
			LEVEL_3 = "Hmm! You can tell the carnival is bustling from this tree!",		-- 3级
		},

		CARNIVALDECOR_EGGRIDE_KIT = "As a souvenir",		-- 奖品摊位的各种迷你游戏设施套装(物品栏)
		CARNIVALDECOR_EGGRIDE = "Very nice decoration",			-- 奖品摊位的各种迷你游戏设施

		CARNIVALDECOR_LAMP_KIT = "Light, illuminating the cool summer night",		--盛夏夜灯套装
		CARNIVALDECOR_LAMP = "It's very bright around",				--盛夏夜灯
		CARNIVALDECOR_PLANT_KIT = "Miniature landscape",				--微型树套装
		CARNIVALDECOR_PLANT = "Miniature landscape",					--微型树
		CARNIVALDECOR_BANNER_KIT = "Try assembling it.",	--光线捕捉器套装
		CARNIVALDECOR_BANNER = "A shinier decoration.",			--光线捕捉器

		CARNIVALDECOR_FIGURE =		-- 神秘盒子(放在地上)
		{
			RARE = "Hmm? Is it a rare one...?",					-- 稀有
			UNCOMMON = "Seems not very common.",				-- 特别
			GENERIC = "Seems to have received a lot of these",			-- 常态默认(普通款)
		},
		CARNIVALDECOR_FIGURE_KIT = "Try opening a blind box",				--绿色神秘盒子套装(物品栏)
		CARNIVALDECOR_FIGURE_KIT_SEASON2 = "Try opening a blind box",		--金色神秘盒子套装(物品栏)
		CARNIVALDECOR_FIGURE_KIT_SEASON3 = "Try opening a blind box",		--红色神秘盒子套装(物品栏)

        --CARNIVAL_BALL = "It's genius in its simplicity.", --unimplemented		--
		CARNIVAL_SEEDPACKET = "A bag of seeds",						-- 种子包
		CARNIVALFOOD_CORNTEA = "It's cold, not very tasty.",			-- 玉米泥

        CARNIVAL_VEST_A = "A scarf made of leaves is cool, but...",		--叽叽喳喳围巾
        CARNIVAL_VEST_B = "Put on the cloak, like a little elf in the woods",			--叽叽喳喳斗篷
        CARNIVAL_VEST_C = "It exudes the unique fragrance of summer leaves.",			--叽叽喳喳小披肩
		
		
        -- YOTB(皮弗娄牛之年)(有空再写)
        --[[YOTB_SEWINGMACHINE = "Sewing can't be that hard... can it?",		--
        YOTB_SEWINGMACHINE_ITEM = "There looks to be a bit of assembly required.",		--
        YOTB_STAGE = "Strange, I never see him enter or leave...",		--
        YOTB_POST =  "This contest is going to go off without a hitch! Well, figuratively speaking.",		--
        YOTB_STAGE_ITEM = "It looks like a bit of building is in order.",		--
        YOTB_POST_ITEM =  "I'd better get that set up.",		--

        YOTB_PATTERN_FRAGMENT_1 = "If I put some of these together, I bet I could make a beefalo costume.",		--
        YOTB_PATTERN_FRAGMENT_2 = "If I put some of these together, I bet I could make a beefalo costume.",		--
        YOTB_PATTERN_FRAGMENT_3 = "If I put some of these together, I bet I could make a beefalo costume.",		--

        YOTB_BEEFALO_DOLL_WAR = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_DOLL = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_FESTIVE = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_NATURE = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_ROBOT = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_ICE = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_FORMAL = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_VICTORIAN = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        YOTB_BEEFALO_DOLL_BEAST = {		--
            GENERIC = "Scientifically formulated for maximum huggableness.",		--
            YOTB = "I wonder what the Judge would say about this?",		--
        },
        WAR_BLUEPRINT = "How ferocious!",		--
        DOLL_BLUEPRINT = "My beefalo will look as cute as a button!",		--
        FESTIVE_BLUEPRINT = "This is just the occasion for some festivity!",		--
        ROBOT_BLUEPRINT = "This requires a suspicious amount of welding for a sewing project.",		--
        NATURE_BLUEPRINT = "You really can't go wrong with flowers.",		--
        FORMAL_BLUEPRINT = "This is a costume for some Grade A beefalo.",		--
        VICTORIAN_BLUEPRINT = "I think my grandmother wore something similar.",		--
        ICE_BLUEPRINT = "I usually like my beefalo fresh, not frozen.",		--
        BEAST_BLUEPRINT = "I'm feeling lucky about this one!",		--幸运兽礼服款式

        --]]

        --[[-- YOT Catcoon(也是浣猫之年)(有空再写)
		KITCOONDEN =		--
		{
			GENERIC = "You'd have to be pretty small to fit in there.",		--
            BURNT = "NOOOO!",		--
			PLAYING_HIDEANDSEEK = "Now where could they be...",		--
			PLAYING_HIDEANDSEEK_TIME_ALMOST_UP = "Not much time left! Where are they?!",		--
		},

		KITCOONDEN_KIT = "The whole kit and caboodle.",		--

		TICOON =		--
		{
			GENERIC = "He looks like he knows what he's doing!",		--
			ABANDONED = "I'm sure I can find them on my own.",		--
			SUCCESS = "Hey, he found one!",		--
			LOST_TRACK = "Someone else found them first.",		--
			NEARBY = "Looks like there's something nearby.",		--
			TRACKING = "I should follow his lead.",		--
			TRACKING_NOT_MINE = "He's leading the way for someone else.",		--
			NOTHING_TO_TRACK = "It doesn't look like there's anything left to find.",		--
			TARGET_TOO_FAR_AWAY = "They might be too far away for him to sniff out.",		--
		},

		YOT_CATCOONSHRINE =		--
        {
            GENERIC = "What to make...",		--
            EMPTY = "Maybe it would like a feather to play with...",		--
            BURNT = "Smells like scorched fur.",		--
        },

		KITCOON_FOREST = "Aren't you the cutest little cat thing!",		--
		KITCOON_SAVANNA = "Aren't you the cutest little cat thing!",		--
		KITCOON_MARSH = "I must collect more... for research!",		--
		KITCOON_DECIDUOUS = "Aren't you the cutest little cat thing!",		--
		KITCOON_GRASS = "Aren't you the cutest little cat thing!",		--
		KITCOON_ROCKY = "I must collect more... for research!",		--
		KITCOON_DESERT = "I must collect more... for research!",		--
		KITCOON_MOON = "I must collect more... for research!",		--
		KITCOON_YOT = "I must collect more... for research!",		--
        --]]

        --[[-- Year of the Rabbit(兔人之年)(有空再写)
        YOTR_FIGHTRING_KIT = "It must be built, for science!",		--枕头大战坑套装
        YOTR_FIGHTRING_BELL =		--枕头大战钟
        {
            GENERIC = "It's peaceful, for now.",
            PLAYING = "I think we've all learned a lot here today.",
        },

        YOTR_DECOR_1 = {		--矮兔灯
            GENERAL = "That rabbit can really light up a room.",
            OUT = "That rabbit isn't lighting up anything.",
        },
        YOTR_DECOR_2 = {		--高兔灯
            GENERAL = "That rabbit can really light up a room.",
            OUT = "That rabbit isn't lighting up anything.",
        },

        HAREBALL = "At this point... I've eaten worse things.",		--兔毛球
        YOTR_DECOR_1_ITEM = "I know just the place for it.",		--矮兔灯(物品栏)
        YOTR_DECOR_2_ITEM = "I know just the place for it.",		--高兔灯(物品栏)
        --]]

        --[[-- Year of the Dragon(龙蝇之年)(有空再写)
        YOTD_DRAGONSHRINE =		-- 
        {
            GENERIC = "I'm burning with curiosity to see what's on offer.",		-- 
            EMPTY = "It might like a piece of charcoal.",		-- 
            BURNT = "Things got a little heated.",		-- 
        },

        DRAGONBOAT_KIT = "I'd better stop dragon my feet and build it.",		-- 
        DRAGONBOAT_PACK = "Boat building made easy!",		-- 

        BOATRACE_CHECKPOINT = "There's the checkpoint!",		-- 
        BOATRACE_CHECKPOINT_THROWABLE_DEPLOYKIT = "One more thing to check off my list.",		-- 
        BOATRACE_START = "You have to start somewhere.",		-- 
        BOATRACE_START_THROWABLE_DEPLOYKIT = "Where to start?",		-- 

        BOATRACE_PRIMEMATE = "Someone's shadowing me!",		-- 
        BOATRACE_SPECTATOR_DRAGONLING = "Its support is getting me all fired up!",		-- 

        YOTD_STEERINGWHEEL = "That'll steer me in the right direction. And the left direction.",		-- 
        YOTD_STEERINGWHEEL_ITEM = "That's going to be the steering wheel.",		-- 
        YOTD_OAR = "It's a really handy paddle.",		-- 
        YOTD_ANCHOR = "I wouldn't want my boat to fly away.",		-- 
        YOTD_ANCHOR_ITEM = "Now I can build an anchor.",		-- 
        MAST_YOTD = "That's one scaly sail.",		-- 
        MAST_YOTD_ITEM = "Now I can build a mast.",		-- 
        BOAT_BUMPER_YOTD = "When you mess with a dragon boat, you get the horns!",		-- 
        BOAT_BUMPER_YOTD_KIT = "A soon-to-be boat bumper.",		-- 
        BOATRACE_SEASTACK = "Buoy oh buoy!",		-- 
        BOATRACE_SEASTACK_THROWABLE_DEPLOYKIT = "Buoy oh buoy!",		-- 
        BOATRACE_SEASTACK_MONKEY = "Buoy oh buoy!",		-- 
        BOATRACE_SEASTACK_MONKEY_THROWABLE_DEPLOYKIT = "Buoy oh buoy!",		-- 
        MASTUPGRADE_LAMP_YOTD = "Aww, just look how its eyes light up when it sees me!",		-- 
        MASTUPGRADE_LAMP_ITEM_YOTD = "I'm full of bright ideas.",		-- 
        WALKINGPLANK_YOTD = "Dressing it up doesn't make me feel better about using it.",		-- 
        CHESSPIECE_YOTD = "Just the sight of it gets my heart racing!",		-- 物品名:"“起点塔”雕塑"
        --]]

        BEEF_BELL = "Hmm! Start raising beefalo.",		--皮弗娄牛铃
		
		        -- Moon Storm
        ALTERGUARDIAN_PHASE1 = 		--天体英雄(一阶段)
        {
            GENERIC = "Ah... it's angry...",			--常态默认
            DEAD = "F-finally... defeated... phew...",		--死亡
        },
        ALTERGUARDIAN_PHASE2 = 		--天体英雄(二阶段)
        {
            GENERIC = "Its form has changed",				--常态默认
            DEAD = "F-finally... defeated... phew...",		--死亡
        },
        ALTERGUARDIAN_PHASE2SPIKE = "Getting close is dangerous",					--月光玻璃尖刺
        ALTERGUARDIAN_PHASE3 = "Why does it have to revive?",					--天体英雄(三阶段)
        ALTERGUARDIAN_PHASE3TRAP = "Getting close is dangerous",					--启迪陷阱
        ALTERGUARDIAN_PHASE3DEADORB = "Unfathomable energy emanates",		--天体英雄三阶段击败后的尸体(瓦斯塔夫到来前)
        ALTERGUARDIAN_PHASE3DEAD = "Truly at peace...",					--天体英雄三阶段击败后的尸体(瓦斯塔夫到来后)

        ALTERGUARDIANHAT = "Enlightens people's wisdom",						--启迪之冠
        ALTERGUARDIANHATSHARD = "A fragment that looks important",				--启迪碎片

        MOONSTORM_GLASS = 		--充能玻璃石
        {
            GENERIC = "Glass as smooth as ice", 				--常态默认
            INFUSED = "It's constantly radiating energy" 			--充能的
        },

        MOONSTORM_STATIC = "Looks quite dangerous", 						--能量静电
        MOONSTORM_STATIC_ITEM = "A cluster of static sparks inside", 				--约束静电
        MOONSTORM_STATIC_ROAMER = "Unrestrained fury.", 				--未约束的静电
        MOONSTORM_SPARK = "What is this... seems electric", 					--月熠

        BIRD_MUTANT = "What affected it..?", 						--月盲乌鸦
        BIRD_MUTANT_SPITTER = "What affected it..?", 				--奇形鸟

        WAGSTAFF_NPC = "Seems someone needs help", 							--颗粒状传输(月亮风暴中的瓦斯塔夫)

        WAGSTAFF_NPC_MUTATIONS = "He seems to need help...? Something's wrong.", 		--颗粒状传输(击杀变异Boss后出现的瓦斯塔夫)
        WAGSTAFF_NPC_WAGPUNK = "Where is he going... should I follow?", 		--颗粒状传输(指引玩家寻找"被丢弃的垃圾"的瓦斯塔夫)

        ALTERGUARDIAN_CONTAINED = "That machine...", 					--月亮精华提取器

        WAGSTAFF_TOOL_1 = "Is this what he's looking for?", 				--网状缓冲器
        WAGSTAFF_TOOL_2 = "Is this what he's looking for?", 				--装置除垢器
        WAGSTAFF_TOOL_3 = "Is this what he's looking for?", 				--垫圈开槽器
        WAGSTAFF_TOOL_4 = "Is this what he's looking for?", 				--概念刷洗器
        WAGSTAFF_TOOL_5 = "Is this what he's looking for?", 				--校准观察机

        MOONSTORM_GOGGLESHAT = "Can withstand stronger storms", 				--星象护目镜

        MOON_DEVICE = 		--月亮虹吸器
        {
            GENERIC = "How should I use this?", 							--常态默认(三阶段)
            CONSTRUCTION1 = "Still a lot of work left, can't rest yet...", 	--一阶段
            CONSTRUCTION2 = "Hmm... feels like something is missing", 				--二阶段
        },

        -- Waterlog
        WATERTREE_PILLAR = "A rather huge tree", 							--大树干
        OCEANTREE = "A tree growing in water", 								--疙瘩树
        OCEANTREENUT = "Tree seed", 									--疙瘩树果
        WATERTREE_ROOT = "Be careful not to hit it", 								--大树根

        OCEANTREE_PILLAR = "Its height exceeds expectations now.", 				--高出平均值的树干

        OCEANVINE = "Vines hanging from the tree", 						--苔藓藤条
        FIG = "Fig", 											--无花果
        FIG_COOKED = "Roasted fig, wonder what it tastes like?", 				--熟无花果

        SPIDER_WATER = "These things are on the sea too, annoying!", 					--海黾
        MUTATOR_WATER = "This seems to be spider food...", 						--海黾变身涂鸦
        OCEANVINE_COCOON = "Not recommended to get close.", 							--海黾巢穴
        OCEANVINE_COCOON_BURNT = "Burned down.", 						--海黾巢穴(烧毁)

        GRASSGATOR = "A crocodile covered in grass.", 							--草鳄鱼

        TREEGROWTHSOLUTION = "A very useful sticky fertilizer", 				--树果酱

        FIGATONI = "Figs added to pasta.", 						--无花果意面
        FIGKABAB = "A skewer of roasted figs", 									--无花果烤串
        KOALEFIG_TRUNK = "Hmm... what kind of combination is this?", 					--无花果酿象鼻
        FROGNEWTON = "Figs added to the sandwich.", 						--无花果蛙腿三明治

        -- The Terrorarium
        TERRARIUM =  		--盒中泰拉
        {
            GENERIC = "A miniature landscape model.", 							--常态默认
            CRIMSON = "The little tree in the box doesn't look very healthy...", 				--猩红
            ENABLED = "Hmm... I have a bad feeling about this.", 					--激活
			WAITING_FOR_DARK = "A restless night ahead.", 					--非黑夜时触摸
			COOLDOWN = "The little tree inside is gone.", 						--冷却
			SPAWN_DISABLED = "Now it's really just a miniature landscape model.", 	--由自定义世界禁用
        },
        TERRARIUMCHEST =		--显眼箱子
		{
			GENERIC = "This chest isn't glowing anymore",	--常态默认(首次开箱之后)
			BURNT = "Burned down",					--烧毁
			SHIMMER = "A very attractive chest.",		--首次开启前
		},
        EYEMASKHAT = "A mask with an eyeball pattern, just a mask.",					--眼面具

        EYEOFTERROR = "Why do you stare at me like that?",					--恐怖之眼
        EYEOFTERROR_MINI = "I sense malice from it.",					--可疑窥视者
        EYEOFTERROR_MINI_GROUNDED = "It seems to be hatching...",				--恐怖之蛋

        FROZENBANANADAIQUIRI = "A cool drink to beat the heat.",				--冰香蕉冻唇蜜
        BUNNYSTEW = "Hmm... rabbit stew.",								--炖兔子
        MILKYWHITES = "...ugh",										--乳白物

        CRITTER_EYEOFTERROR = "What are you looking at?",							--友好窥视者

        SHIELDOFTERROR ="A shield that consumes food.",							--恐怖盾牌
        TWINOFTERROR1 = "Why do you stare at me like that?",					--激光眼
        TWINOFTERROR2 = "Why do you stare at me like that?",					--魔焰眼

        -- Cult of the Lamb(咩咩启示录)
		--[[COTL_TRINKET = "What a crowning achievement.",
		TURF_COTL_GOLD = "Don't walk on that, it was expensive!",
		TURF_COTL_BRICK = "Bricks are the building blocks of the floor.",
		COTL_TABERNACLE_LEVEL1 =
		{
			LIT = "What a soothing light.",
			GENERIC = "It needs some fuel.",
		},
		COTL_TABERNACLE_LEVEL2 =
		{
			LIT = "What an inspirational figure!",
			GENERIC = "It needs some fuel.",
		},
		COTL_TABERNACLE_LEVEL3 =
		{
			LIT = "I could stare at it forever... and ever...",
			GENERIC = "It needs some fuel.",
		},--]]

        -- Year of the Catcoon(浣猫之年)(有空再写)
        --[[CATTOY_MOUSE = "Mice with wheels, what will science think up next?",
        KITCOON_NAMETAG = "I should think of some names! Let's see, Wilson Jr., Wilson Jr. 2...",

		KITCOONDECOR1 =
        {
            GENERIC = "It's not a real bird, but the kits don't know that.",
            BURNT = "Combustion!",
        },
		KITCOONDECOR2 =
        {
            GENERIC = "Those kits are so easily distracted. Now what was I doing again?",
            BURNT = "It went up in flames.",
        },

		KITCOONDECOR1_KIT = "It looks like there's some assembly required.",
		KITCOONDECOR2_KIT = "It doesn't look too hard to build.",--]]

        -- Pirates
        BOAT_ROTATOR = "Controls the direction of sailing",							-- 转向舵
        BOAT_ROTATOR_KIT = "Assemble one for the boat.",						-- 转向舵套装
        BOAT_BUMPER_KELP = "These kelp reinforce the hull.",					-- 海带保险杠
        BOAT_BUMPER_KELP_KIT = "Place some kelp around the boat to protect it",			-- 海带保险杠套装
		BOAT_BUMPER_SHELL = "Tough shells protect the boat well",			-- 贝壳保险杠
        BOAT_BUMPER_SHELL_KIT = "Place shells around the boat for protection",			-- 贝壳保险杠套装
        BOAT_BUMPER_CRABKING = "The boat now has a hard rocky shell.",		-- 帝王蟹保险杠
        BOAT_BUMPER_CRABKING_KIT = "Sturdy crab shell.",					-- 帝王蟹保险杠套装

        BOAT_CANNON = 		-- 大炮
        {
            GENERIC = "A cannon.",		-- 常态默认(未装填)
            AMMOLOADED = "Loaded.\nWhy did I do this? (muttering)",	-- 已装填
            NOAMMO = "Out of cannonballs",		-- 炮弹全部发射完毕
        },
        BOAT_CANNON_KIT = "Assemble a cannon",								-- 大炮套装
        CANNONBALL_ROCK_ITEM = "Some cannonballs, need a cannon to use",			-- 炮弹(物品栏)

        OCEAN_TRAWLER = 		-- 海洋拖网捕鱼器
        {
            GENERIC = "A convenient fishing device",		-- 常态默认
            LOWERED = "Now we wait",			-- 等待
            CAUGHT = "Seems like we caught something...",		-- 捕捉到了
            ESCAPED = "Looks like it got away...",		-- 鱼逃脱
            FIXED = "Let's try again now...",		-- 修复完成(重新放下)
        },
        OCEAN_TRAWLER_KIT = "I should place it where there are lots of fish",			-- 海洋拖网捕鱼器套装

        BOAT_MAGNET =		-- 自动航行仪
        {
            GENERIC = "A convenient navigation instrument.",	-- 常态默认
            ACTIVATED = "It's working successfully",			-- 激活
        },
        BOAT_MAGNET_KIT = "Place this on the boat to assemble, simplifying sailing.",			-- 自动航行仪套装

        BOAT_MAGNET_BEACON =		-- 自动航行灯塔
        {
            GENERIC = "A lighthouse, so you don't lose your way",	-- 常态默认
            ACTIVATED = "It's attracting boats closer",		-- 激活
        },
        DOCK_KIT = "Hmm... can build a dock",								-- 码头套装
        DOCK_WOODPOSTS_ITEM = "Pillars to make the dock sturdier",					-- 码头桩(物品栏)

        MONKEYHUT =		-- 猴子小屋
        {
            GENERIC = "Annoying monkey hut",		-- 常态默认
            BURNT = "Burned down...",		-- 烧毁
        },
        POWDER_MONKEY = "Are you going to take away my last things too...",				-- 火药猴
        PRIME_MATE = "One who holds sway among the pirate monkeys.",					-- 大副
		LIGHTCRAB = "Illuminates the deep sea, lights up hope.",							-- 发光蟹
        CUTLESS = "A wooden sword",								-- 木头短剑
        CURSED_MONKEY_TOKEN = "Curse... I care not for curses anymore.",			-- 诅咒饰品
        OAR_MONKEY = "Boat oar",										-- 战桨
        BANANABUSH = "Bananas growing here? Unbelievable.",					-- 香蕉丛
        DUG_BANANABUSH = "A transplantable sprout.",							-- 采下的香蕉丛
        PALMCONETREE = "A palm tree that looks like a pine tree.",					-- 棕榈松果树
        PALMCONE_SEED = "Tree seed",									-- 棕榈松果树芽
        PALMCONE_SAPLING = "Wait for the sapling to grow into a big tree",						-- 棕榈松果树苗
        PALMCONE_SCALE = "Hard shell on the tree",							-- 棕榈松果树鳞片
        MONKEYTAIL = "A grass that looks like a tail",							-- 猴尾草
        DUG_MONKEYTAIL = "It deserves a better place.",						-- 采下的猴尾草

        MONKEY_MEDIUMHAT = "Captain's hat",							-- 船长的三角帽
        MONKEY_SMALLHAT = "The cloth tied around a pirate's head",						-- 海盗头巾
        POLLY_ROGERSHAT = "That parrot's hat",						-- 波莉·罗杰的帽子
        POLLY_ROGERS = "Little parrot, what's your name?",					-- 波莉·罗杰

        MONKEYISLAND_PORTAL = "This portal is not safe.",					-- 非自然传送门
        MONKEYISLAND_PORTAL_DEBRIS = "It's broken...",					-- 损坏的机器
        MONKEYQUEEN = "The queen of monkeys, she has always lived in this place",			-- 月亮码头女王
        MONKEYPILLAR = "Pillar",										-- 猴子柱
        PIRATE_FLAG_POLE = "Pirate flag",								-- 月亮码头海盗旗

        BLACKFLAG = "A black flag",								-- 黑旗
        PIRATE_STASH = "What's buried underneath..?",							-- X(宝藏埋藏点(被火药猴抢走的东西也会在这里))
        STASH_MAP = "What do the symbols on the map represent?",						-- 海盗地图

        BANANAJUICE = "Banana milkshake",								-- 香蕉奶昔

        FENCE_ROTATOR = "A magical weapon to turn buildings around",				-- 栅栏击剑

        CHARLIE_STAGE_POST = "A stage play is being performed on stage",					-- 舞台
        CHARLIE_LECTURN = "Script prepared for the performance",							-- 剧本

        CHARLIE_HECKLER = "They play the role of narrator",						-- 嘲鸫

        PLAYBILL_THE_DOLL = "Script title: The Enchanted Doll",					-- 附魔玩偶\n舞台剧
        PLAYBILL_THE_VEIL = "Script title: The Black Veil",						-- 黑罩\n舞台剧
        PLAYBILL_THE_VAULT = "Script title: Mission Accomplished, A Confession",			-- 任务完成\n一份忏悔
        STATUEHARP_HEDGESPAWNER = "Overgrown with roses",						-- 荆棘密布的雕像
        HEDGEHOUND = "Just some strange rose bushes",						-- 蔷薇狼
        HEDGEHOUND_BUSH = "Beautiful roses",							-- 蔷薇

        MASK_DOLLHAT = "A doll mask",								-- 玩偶面具
        MASK_DOLLBROKENHAT = "A doll mask, it's cracked...",			-- 开裂玩偶面具
        MASK_DOLLREPAIREDHAT = "A doll mask, but very worn",				-- 破碎玩偶面具
        MASK_BLACKSMITHHAT = "A blacksmith mask, wear it to play a blacksmith",			-- 铁匠面具
        MASK_MIRRORHAT = "A mirror mask, wear it to play a mirror",			-- 镜子面具
        MASK_QUEENHAT = "A queen mask, wear it to play a queen",				-- 女王面具
        MASK_KINGHAT = "A king mask, wear it to play a king",					-- 国王面具
        MASK_TREEHAT = "A tree mask, wear it to play a tree",					-- 树木面具
        MASK_FOOLHAT = "A fool mask, wear it to play a fool",					-- 小丑面具

        COSTUME_DOLL_BODY = "Doll costume",							-- 玩偶服
        COSTUME_QUEEN_BODY = "Queen costume",						-- 女王服
        COSTUME_KING_BODY = "King costume",							-- 国王服
        COSTUME_BLACKSMITH_BODY = "Blacksmith costume",					-- 铁匠服
        COSTUME_MIRROR_BODY = "Mirror costume",						-- 镜子服
        COSTUME_TREE_BODY = "Tree costume",							-- 树木服
        COSTUME_FOOL_BODY = "Fool costume",							-- 小丑服

        STAGEUSHER =		-- 多刺舞台之手
        {
            STANDING = "Who dares to ambush me?!",					-- 暗影触手伸出来时
            SITTING = "A rather odd table",							-- 坐下(暗影之手收起来)
        },
        SEWING_MANNEQUIN =		-- 假人
        {
            GENERIC = "Can it guard the fields like a scarecrow..?",		-- 常态默认
            BURNT = "The mannequin is burned...",							-- 烧毁
        },

        --
		DREADSTONE = "A stone that has accumulated a lot of despair.",					--绝望石
		HORRORFUEL = "What kind of despair could have given birth to this?",			--纯粹恐惧
		DAYWALKER =		--梦魇疯猪
		{
			GENERIC = "Lost its mind, so pathetic.",					--常态默认(拘束解开)
			IMPRISONED = "It looks a bit pitiful...",					--封印中
		},
		DAYWALKER_PILLAR =		--开裂的柱子
		{
			GENERIC = "A very sturdy pillar",							--常态默认(完整)
			EXPOSED = "Inside is a stone filled with despair.",					--绝望石暴露出来
		},
		DAYWALKER2 =		--拾荒疯猪
		{
			GENERIC = "It seems to be doing much better than before",						--常态默认
			BURIED = "It's trapped under that pile of junk.",				--受困
			HOSTILE = "No more suffering needed.",							--击败
		},
		ARMORDREADSTONE = "Armor made of despair stone",						--绝望石盔甲
		DREADSTONEHAT = "Helmet made of despair stone",						--绝望石头盔

        -- Rifts 1
        LUNARRIFT_PORTAL = "A wound torn in space.",					--裂隙(月亮裂隙)
        LUNARRIFT_CRYSTAL = "An ore that shines like ice",					--裂隙晶体

        LUNARTHRALL_PLANT = "Tch... left alone, it'll become a problem.",				--致命亮茄
        LUNARTHRALL_PLANT_VINE_END = "Time to clear these vines...",		--钻地藤蔓

		LUNAR_GRAZER = "It probably came through that strange fissure",			--牧者

        PUREBRILLIANCE = "A shiny stone",							--纯粹辉煌
        LUNARPLANT_HUSK = "Hmm! It's very hard",						--亮茄外壳

		LUNAR_FORGE = "A new workbench for processing stones.",						--辉煌铁匠铺
		LUNAR_FORGE_KIT = "Need to place it in the right spot and assemble",				--辉煌铁匠铺套装

		LUNARPLANT_KIT = "Repair kit for the Luneplant series.",							--亮茄修补套件
		ARMOR_LUNARPLANT = "Very sturdy armor, just... hmm... so heavy.",			--亮茄盔甲
		LUNARPLANTHAT = "It's uncomfortable pressing on my hair...",					--亮茄头盔
		BOMB_LUNARPLANT = "More powerful than regular bombs",						--亮茄炸弹
		STAFF_LUNARPLANT = "A staff.",							--亮茄魔杖
		SWORD_LUNARPLANT = "Hmm, simply put, it's an energy sword",				--亮茄剑
		PICKAXE_LUNARPLANT = "Both a hammer and an axe",					--亮茄粉碎者
		SHOVEL_LUNARPLANT = "Hmm... a shovel with many uses",					--亮茄锄铲

		--BROKEN_FORGEDITEM = "它坏了,我修不好...",		--(暂无注释)

        PUNCHINGBAG = "A fitness prop for training strength.",						--拳击袋

        -- Rifts 2
        SHADOWRIFT_PORTAL = "More and more cracks on the ground...",				--裂隙(暗影)

		SHADOW_FORGE = "A workbench that gives new purpose to despair energy",				--暗影术基座
		SHADOW_FORGE_KIT = "Need to place it in the right spot and assemble",			--暗影术基座套装

        FUSED_SHADELING = "It knows nothing but pain and hunger.",		--熔合暗影
        FUSED_SHADELING_BOMB = "Even with only its tail left, it won't give up...",			--绝望螨

		VOIDCLOTH = "A piece of cloth, can make clothes",							--暗影碎布
		VOIDCLOTH_KIT = "Repair kit for the Void series",							--虚空修补套件
		VOIDCLOTHHAT = "Hmm... it's so dark inside!",							--虚空风帽
		ARMOR_VOIDCLOTH = "A cloak",								--虚空长袍

        VOIDCLOTH_UMBRELLA = "This umbrella can protect me from acid rain",			--暗影伞
        VOIDCLOTH_SCYTHE = "A scythe, very convenient for harvesting",				--暗影收割者

		SHADOWTHRALL_HANDS = "What is your true name?",					--墨荒(躁动未被识别前)
		SHADOWTHRALL_HORNS = "What is your true name?",					--墨荒(刮擦未被识别前)
		SHADOWTHRALL_WINGS = "What is your true name?",					--墨荒(尖叫未被识别前)
		SHADOWTHRALL_MOUTH = "What is your true name?",					--墨荒(狞笑未被识别前)

        CHARLIE_NPC = "The queen hidden in darkness.",						--暗影女王(查理)
        CHARLIE_HAND = "What is it craving?",								--召唤之手

        NITRE_FORMATION = "A big pile of rocks",								--硝石堆
        DREADSTONE_STACK = "Stones from deep underground",					--绝望石矿苗
        
        SCRAPBOOK_PAGE = "An unknown thing to me.",							--丢失的图鉴页面

        LEIF_IDOL = "It can be ignited.",								--树精守卫雕像
        WOODCARVEDHAT = "A hard hat made of wood",							--硬木帽
        WALKING_STICK = "A walking stick to help with walking",						--木手杖

        IPECACSYRUP = "Induces vomiting and diarrhea.",									--泻根糖浆
        --BOMB_LUNARPLANT_WORMWOOD = "Our friend seems to be getting more in touch with his lunar roots.", -- Unused
        --WORMWOOD_MUTANTPROXY_CARRAT =		--(暂无注释,命令生成貌似是个特效)
        --{
        --	DEAD = "That's the end of that.",		--
        --	GENERIC = "Are carrots supposed to have legs?",		--
        --	HELD = "You're kind of ugly up close.",		--
        --	SLEEPING = "It's almost cute.",		--
        --},
        --WORMWOOD_MUTANTPROXY_LIGHTFLIER = "How strange, carrying one makes my pocket feel lighter!",		--
		--WORMWOOD_MUTANTPROXY_FRUITDRAGON =		--
		--{
		--	GENERIC = "It's cute, but it's not ripe yet.",		--
		--	RIPE = "I think it's ripe now.",		--
		--	SLEEPING = "It's snoozing.",		--
		--},

        SUPPORT_PILLAR_SCAFFOLD = "Scaffolding, often seen in construction.",		--支柱脚手架
        SUPPORT_PILLAR = "A pillar to prevent collapse",							--支柱
        SUPPORT_PILLAR_COMPLETE = "Reinforce the pillar so it lasts longer",	--加固支柱
        SUPPORT_PILLAR_BROKEN = "Only this little bit is left broken...",		--支柱瓦砾

		SUPPORT_PILLAR_DREADSTONE_SCAFFOLD = "Convenient for building things up high.",					--绝望石支柱脚手架
		SUPPORT_PILLAR_DREADSTONE = "A pillar made of better materials to prevent collapse",				--绝望石支柱
		SUPPORT_PILLAR_DREADSTONE_COMPLETE = "Reinforce the pillar so it lasts longer",		--加固绝望石支柱
		SUPPORT_PILLAR_DREADSTONE_BROKEN = "I didn't expect only this little bit is left broken...",		--绝望石支柱瓦砾

        WOLFGANG_WHISTLE = "Just a whistle.",							--训练哨

        -- Rifts 3

        MUTATEDDEERCLOPS = "It is no longer itself, even death offers no peace...",			--晶体独眼巨鹿
        MUTATEDWARG = "It is no longer itself, even death offers no peace...",				--附身座狼
        MUTATEDBEARGER = "It is no longer itself, even death offers no peace...",			--装甲熊獾

        LUNARFROG = "This is no ordinary frog.",							--明眼青蛙

        DEERCLOPSCORPSE =		--死掉了的独眼巨鹿
        {
            GENERIC  = "Can this be called death?",		--常态默认
            BURNING  = "Burned clean, no return",			--燃烧中
            REVIVING = "Resurrection is not a good thing for you",		--复活中
        },

        WARGCORPSE =		--死掉了的座狼
        {
            GENERIC  = "Can this be called death?",		--常态默认
            BURNING  = "Burned clean, no return",			--燃烧中
            REVIVING = "Resurrection is not a good thing for you",		--复活中
        },

        BEARGERCORPSE =		--死掉了的熊獾
        {
            GENERIC  = "Can this be called death?",		--常态默认
            BURNING  = "Burned clean, no return",			--燃烧中
            REVIVING = "Resurrection is not a good thing for you",		--复活中
        },

        BEARGERFUR_SACK = "This ice bucket... I'll only use it for storing food",			--极地熊獾桶
        HOUNDSTOOTH_BLOWPIPE = "Launch collected hound teeth",			--嚎弹炮
        DEERCLOPSEYEBALL_SENTRYWARD =		--冰眼结晶器
        {
            GENERIC = "It's cool around it",    			-- Enabled.(常态默认(有眼球))
            NOEYEBALL = "Seems something is missing from it",  	-- Disabled.(无眼球)
        },
        DEERCLOPSEYEBALL_SENTRYWARD_KIT = "Place it on the ground and assemble.",	--冰眼结晶器套装

        SECURITY_PULSE_CAGE = "Can hold special things, like energy balls",	--火花柜
        SECURITY_PULSE_CAGE_FULL = "Absorbed a little light orb",				--火花柜(满)

		CARPENTRY_STATION =		--锯马
        {
            GENERIC = "Can be used to make wooden furniture",			--常态默认
            BURNT = "Burned clean...",					--烧毁
        },

        WOOD_TABLE = -- Shared between the round and square tables.		--木桌(木方桌和木圆桌共用检查台词)
        {
            GENERIC = "A simple wooden table",			--常态默认
            HAS_ITEM = "There are some things on the table",		--放置物品
            BURNT = "Burned...",					--烧毁
        },

        WOOD_CHAIR =		--木椅
        {
            GENERIC = "Take a seat and rest for a while",			--常态默认
            OCCUPIED = "Someone got there first...",				--被占用
            BURNT = "Completely burned...",					--烧毁
        },

        DECOR_CENTERPIECE = "Just a decoration",						--物品名:"艺术？"
        DECOR_LAMP = "A table lamp that can be placed on the table",					--餐桌灯
        DECOR_FLOWERVASE =		--餐桌花瓶
        {
			GENERIC = "There's a potted flower on the table",				-- 常态默认(插着花瓣时)
			EMPTY = "I can arrange some flowers in it",			-- 花瓶里什么都没有
			WILTED = "Ah... wilted...",				-- 花瓶里的光源枯萎了(因为插花不会枯萎)
			FRESHLIGHT = "Now... it's glowing",			-- 新的发光的(比如插入发光浆果)
			OLDLIGHT = "It's at this point... time for a new one...",		-- 发光的即将枯萎
        },
        DECOR_PICTUREFRAME =		--空画框
        {
            GENERIC = "A painting",						--常态默认(有绘制(物品画))
            UNDRAWN = "Paint something on it",				--未绘制
        },
        DECOR_PORTRAITFRAME = "Hmm! Very beautiful",						--愉快画像

        PHONOGRAPH = "An old-fashioned phonograph",								--留声机
        RECORD = "Play it on the phonograph",								--唱片
        RECORD_CREEPYFOREST = "This tune...",						--惊悚森林(唱片)
        RECORD_DRSTYLE = "This tune...",								--D.R.风格(唱片)
        RECORD_EFS = "This tune...",									--E.F.S.(唱片)
        RECORD_HALLOWEDNIGHTS = "A track suitable for Halloween",					--万圣夜

        ARCHIVE_ORCHESTRINA_MAIN = "Seems to have a special order",				--远古小合奏机

        WAGPUNKHAT = "Seems to have high technology",							--W.A.R.B.I.S.头戴齿轮
        ARMORWAGPUNK = "Spirits have their own spiritual barrier for protection.",				--W.A.R.B.I.S.盔甲
        WAGSTAFF_MACHINERY = "This machine is no longer wanted...",				--被丢弃的垃圾
        WAGPUNK_BITS = "Some metal parts",									--废料
        WAGPUNKBITS_KIT = "Can auto-repair, very nice.",					--自动修理机

        WAGSTAFF_MUTATIONS_NOTE = "Hmm... I don't understand...",					--研究笔记(被丢弃的垃圾研究笔记)

        -- Meta 3
        BATTLESONG_INSTANT_REVIVE = "This tune is very lively",				-- 战士重奏

        WATHGRITHR_IMPROVEDHAT = "Generals love this helmet",				-- 统帅头盔
        SPEAR_WATHGRITHR_LIGHTNING = "Lightning-charged spear",					-- 奔雷矛

        BATTLESONG_CONTAINER = "Stores many tunes",					-- 战斗号子罐

        SADDLE_WATHGRITHR = "Bring the beefalo to the battlefield.",						-- 战斗鞍具

        WATHGRITHR_SHIELD = "Can attack and defend.",							-- 战斗圆盾

        BATTLESONG_SHADOWALIGNED = "A song I haven't heard before",				-- 黑暗悲歌
        BATTLESONG_LUNARALIGNED = "A song I haven't heard before",				-- 启迪摇篮曲

		SHARKBOI = "Still a shark.",									-- 大霜鲨
        BOOTLEG = "Whose shoes are these, where are they taking me?",					-- 出逃腿靴
        OCEANWHIRLPORTAL = "There's a whirlpool at sea",							-- 漩涡传送门

        EMBERLIGHT = "Comfortable and warm",									-- 火球
        --WILLOW_EMBER = "only_used_by_willow",		-- 以太余烬

        -- Rifts / Meta QoL

        HEALINGSALVE_ACID = "Very smelly, but effective",						-- 黏糊糊的药膏

        BEESWAX_SPRAY = "Preservative spray",									-- 防腐喷雾
        WAXED_PLANT = "It doesn't move", 		-- Used for all waxed plants, from farm plants to trees.(用于给所有的打蜡植物)

        STORAGE_ROBOT = {		-- 瓦器人
            GENERIC = "Automatically collects materials around",			-- 常态默认
            BROKEN = "It's broken...",					-- 破损
        },

        SCRAP_MONOCLEHAT = "Can see more things",						-- 视界扩展器
        SCRAPHAT = "A safety helmet",									-- 拾荒尖帽

        FENCE_JUNK = "Fence",										-- 垃圾栅栏
        JUNK_PILE = "This is a scrap yard",								-- 垃圾堆
        JUNK_PILE_BIG = 		-- 摇摇欲坠的垃圾堆
		{
            BLUEPRINT = "There seems to be something inside",		-- 具有蓝图
            GENERIC = "Too much...",				-- 常态默认
        },
        
        ARMOR_LUNARPLANT_HUSK = "Return all damage back!",				-- 荆棘茄甲

        -- Meta 4 / Ocean QoL

        OTTER = "It always likes to steal food",									-- 水獭掠夺者
        OTTERDEN = 		-- 水獭掠夺者窝点
		{
            GENERIC = "There's nothing inside",		-- 常态默认(无物品)
            HAS_LOOT = "There seems to be something inside",		-- 有物品
        },
        OTTERDEN_DEAD = "Water overflows from here",								-- 拆毁的水獭掠夺者窝点

        BOAT_ANCIENT_ITEM = "Boats were built like this in ancient times",				-- 古董船套装
        BOAT_ANCIENT_CONTAINER = "This can store cargo",				-- 货舱
        WALKINGPLANK_ANCIENT = "Leave via the gangplank",						-- 古董跳板

        ANCIENTTREE_SEED = "I'm curious what it will grow into...",			-- 惊喜种子

        ANCIENTTREE_GEM = 		-- 萌芽石
		{
            GENERIC = "This is a strange tree, it seems to have fire inside",	-- 常态默认(长成)
            STUMP = "Mature fruit has grown",						-- 结果
        },

        ANCIENTTREE_SAPLING_ITEM = "Just planted, no need to rush",			-- 萌芽石苗(控制台代码是"ancienttree_gem_sapling_item")

        ANCIENTTREE_SAPLING = 		-- 种下的惊喜种子(控制台代码是"ancienttree_gem_sapling")
		{
            GENERIC = "A quiet plant.",						-- 常态默认
            WRONG_TILE = "This place can't provide the nutrients it needs.",		-- 种错地方
            WRONG_SEASON = "Doesn't seem to be the right season",		-- 季节错误
        },
 
        ANCIENTTREE_NIGHTVISION = 		-- 阴郁之棘(由惊喜种子发芽长成年轻的阴郁之棘)
		{
            GENERIC = "A thorny purple tree",		-- 常态默认(长成)
            STUMP = "It bore fruit",				-- 结果
        },

        ANCIENTFRUIT_GEM = "The fruit of that hot tree",			-- 晶洞果
        ANCIENTFRUIT_NIGHTVISION = "Only pickable at night",				-- 夜莓
        ANCIENTFRUIT_NIGHTVISION_COOKED = "Cooked berries",				-- 熟夜莓

        BOATPATCH_KELP = "Temporarily patch the boat hole with kelp.",				-- 海带补丁

        CRABKING_MOB = "Crab guard",									-- 蟹卫
        CRABKING_MOB_KNIGHT = "Knight of the crab clan",						-- 蟹骑士
        CRABKING_CANNONTOWER = "A powerful cannon turret.",					-- 加农炮塔
        CRABKING_ICEWALL = "A wall made of ice.",						-- 冰障

        SALTLICK_IMPROVED = "Wild animals crave it.",					-- 美味舔盐块

        OFFERING_POT =		-- 食堂海带盘
        {
            GENERIC = "There's nothing inside, probably finished...",	-- 常态默认(空的)
            SOME_KELP = "Maybe I can put a bit more kelp in",		-- 有一点海带
            LOTS_OF_KELP = "It's very full now",			-- 海带很多(满的)
        },

        OFFERING_POT_UPGRADED =		-- 高级食堂海带盘
        {
            GENERIC = "There's nothing inside, probably finished...",	-- 常态默认(空的)
            SOME_KELP = "Maybe I can put a bit more kelp in",		-- 有一点海带
            LOTS_OF_KELP = "It's very full",					-- 海带很多(满的)
        },

        MERM_ARMORY = "An armory for the merms",							-- 鱼人军械库
        MERM_ARMORY_UPGRADED = "An armory for the merms",				-- 高级鱼人军械库
        MERM_TOOLSHED = "A simple tool shed for the merms",					-- 劣质工具棚
        MERM_TOOLSHED_UPGRADED = "A tool shed for the merms",				-- 不那么劣质的工具棚
        MERMARMORHAT = "This helmet is worn by merms",						-- 沼泽斗士头盔
        MERMARMORUPGRADEDHAT = "This helmet is worn by merms",				-- 沼泽战士头盔
        MERM_TOOL = "A simple tool",									-- 劣质工具
        MERM_TOOL_UPGRADED = "A tool for the merms",					-- 不那么劣质的工具

        WURT_SWAMPITEM_SHADOW = "Maybe someone can use it.",					-- 绝望投泥带
        WURT_SWAMPITEM_LUNAR = "Maybe someone can use it.",					-- 光芒投泥带

        MERM_SHADOW = "It's been affected by shadow magic",							-- 暗影鱼人
        MERMGUARD_SHADOW = "It's been affected by shadow magic",					-- 暗影鱼人守卫
        MERM_LUNAR = "It's been affected by lunar magic",						-- 变异鱼人
        MERMGUARD_LUNAR = "It's been affected by lunar magic",					-- 变异鱼人守卫

        -- Rifts 4

        SHADOW_BEEF_BELL = "It can revive your mount in this land",			-- 阴郁皮弗娄牛铃
        SADDLE_SHADOW = "A saddle that brings nightmares",						-- 梦魇鞍具
        SHADOW_BATTLEAXE = "A cursed axe",					-- 暗影槌
        VOIDCLOTH_BOOMERANG = "A boomerang infused with shadow power",				-- 阴郁回旋镖
		ROPE_BRIDGE_KIT = "Build a temporary bridge over a cliff",				-- 洞穴探险者的桥梁套件
		GELBLOB =		-- 恶液
		{
			GENERIC = "A blob of goo, stay away!",			-- 常态默认
			HAS_ITEM = "It doesn't want to give it back...",			-- 有物品在里面
			HAS_CHARACTER = "Someone needs saving!",				--有玩家在里面 
		},
        RABBITKING_AGGRESSIVE = "The Rabbit King is angry",					-- 暴戾兔王
        RABBITKING_PASSIVE = "Hmm... the Rabbit King seems in a good mood",			-- 和善兔王
        RABBITKING_LUCKY = "There it is, the legendary lucky rabbit",			-- 机缘兔子
        RABBITKINGMINION_BUNNYMAN = "They are protecting the Rabbit King",			-- 皇家兔子警卫
        ARMOR_CARROTLURE = "Wrap a bunch of rabbit food around oneself",				-- 胡萝卜外套
        RABBITKINGHORN = "Can let rabbits help store some items",				-- 挖洞兔号角
        RABBITKINGHORN_CHEST = "Put things in, rabbits will help look after them.",	-- 便携式巢穴
        RABBITKINGSPEAR = "The symbol of power of the Aggressive Rabbit King",						-- 兔王棍
        RABBITHAT = "Hmm...? Will this make me look cute? I don't understand",		-- 洞穴花环
        WORM_BOSS = "A giant worm in the caves, full of deception.",				-- 巨大洞穴蠕虫

        STONE_TABLE = 		-- 石桌(方形圆形共用)
        {
            GENERIC = "A stone table",				-- 常态默认
            HAS_ITEM = "There are some items on the table",		-- 有物品摆放在上面
        },

        STONE_CHAIR =		-- 石椅
        {
            GENERIC = "A stone chair, want to sit on it?",		-- 常态默认
            OCCUPIED = "Someone is using it now, come back later...",			-- 被占用
        },

        CARPENTRY_BLADE_MOONGLASS = "Be careful when using it, it's very sharp",			-- 月光玻璃锯片

        CHEST_MIMIC_REVEALED = "Just a trap.",		-- 暴躁箱子(显性)

        GELBLOB_STORAGE = 		-- 恶液储存箱
		{
            GENERIC  = "It's empty inside",					--常态默认(空的) 
            FULL = "Sealed from air, it will stay fresh forever",		--装满了
        },
        GELBLOB_STORAGE_KIT = "Assemble a preservation box",						-- 恶液储存箱套件
        GELBLOB_BOTTLE = "Can I throw this away?",						-- 恶液罐

        PLAYER_HOSTED =		-- 被附身的尸体
        {
            GENERIC = "What a terrible turn of events...",		-- 常态默认
            ME = "Why...! Who are you!",			-- 自己
        },

        MASK_SAGEHAT = "A sage mask, wear it to play the sage",					-- 贤者面具
        MASK_HALFWITHAT = "A fool mask, wear it to play a fool",			-- 蠢人面具
        MASK_TOADYHAT = "A sycophant mask, wear it to play a sycophant",			-- 马屁精面具

        SHADOWTHRALL_PARASITE = "Uncomfortable, unpleasant.",				-- 虚空面具/暗域先驱

        PUMPKINCARVER = "Want to try carving a pumpkin?",						-- 巨型南瓜雕刻工具(南瓜勺、南瓜刀、南瓜锯共用一句检查语句)
		SNOWMAN =		-- 雪人
		{
			GENERIC = "Winter is good for building snowmen",						-- 常态默认
			SNOWBALL = "The big snowball rolled can be used to build a snowman",		-- 滚起的雪球
		},
        SNOWBALL_ITEM = "A snowball picked up casually.",							-- 雪球(物品栏)

        --[[-- Year of the Snake(洞穴蠕虫之年)(有空再写)
        YOTS_SNAKESHRINE =		-- 洞穴蠕虫神龛
        {
            GENERIC = "It's bursting with promise!",		-- 
            EMPTY = "It has a monstrous appetite.",		-- 
            BURNT = "Willow!",		-- 
        },
        YOTS_WORM = "It comes from lesser depths.",		-- 镀金洞穴蠕虫
        YOTS_LANTERN_POST = 		-- 喜庆灯笼柱
        {
            GENERIC = "It's post to be there.",		-- 
            BURNT = "It's post post",		-- 
        },
        YOTS_LANTERN_POST_ITEM = "Where's it post to go?",		-- 喜庆灯笼柱套装
        CHESSPIECE_DEPTHWORM  = "It's a worm, figures.",		-- (暂无注释)
        --]]

        -- Meta 5
        GHOSTLYELIXIR_LUNAR = "Spirits don't drink this",						-- 光之怒
        GHOSTLYELIXIR_SHADOW = "Spirits don't drink this",						-- 诅咒之苦

		SLINGSHOTMODKIT = "Mod parts for the slingshot, I don't need them",			-- 弹弓野外作业包
		SLINGSHOT_BAND_PIGSKIN = "Mod parts for the slingshot, I don't need them",	-- 猪皮弹弓皮筋
		SLINGSHOT_BAND_TENTACLE = "Mod parts for the slingshot, I don't need them",	-- 甩尾弹弓皮筋
		SLINGSHOT_BAND_MIMIC = "Mod parts for the slingshot, I don't need them",		-- 附身弹弓皮筋
		SLINGSHOT_FRAME_BONE = "Mod parts for the slingshot, I don't need them",		-- 骨制弹弓框
		SLINGSHOT_FRAME_GEMS = "Mod parts for the slingshot, I don't need them",		-- 铥矿弹弓框
		SLINGSHOT_FRAME_WAGPUNK_0 = "Mod parts for the slingshot, I don't need them",	-- 废料弹弓框
		SLINGSHOT_FRAME_WAGPUNK = "Mod parts for the slingshot, I don't need them",	-- 加量废料弹弓框
		SLINGSHOT_HANDLE_STICKY = "Mod parts for the slingshot, I don't need them",	-- 粘性弹弓手柄
		SLINGSHOT_HANDLE_JELLY = "Mod parts for the slingshot, I don't need them",	-- 蜂王浆弹弓手柄
		SLINGSHOT_HANDLE_SILK = "Mod parts for the slingshot, I don't need them",		-- 弹弓手柄缠带
		SLINGSHOT_HANDLE_VOIDCLOTH = "Mod parts for the slingshot, I don't need them",-- 虚空弹弓手柄

		WOBY_TREAT = "Pet treat",									-- 沃比零食
		BANDAGE_BUTTERFLYWINGS = "First aid for pets",				-- 扑腾绷带
		PORTABLEFIREPIT_ITEM = "Build a simple campfire in the forest",			-- 便携营火
        SLINGSHOTAMMO_CONTAINER = "A small pouch for ammo",					-- 弹药袋

        ELIXIR_CONTAINER = "Wonder what delicacies are inside",				-- 野餐盒
        GHOSTFLOWERHAT = "Will I experience ghostly feelings by wearing it?",					-- 幽魂花冠
        WENDY_RESURRECTIONGRAVE = "An altar for soul resurrection.",				-- 多年生植物祭坛
        GRAVEURN =		-- 灵魂容器
        {
            GENERIC = "Empty",						-- 常态默认(空)
            HAS_SPIRIT = "There's... something moving inside...",		-- 盛有灵魂
        },

        --SHALLOW_GRAVE = "Better you than me.",		-- 矮坟(非玩家)(wegame特供)
        THULECITEBUGNET = "A more advanced bug net",							-- 铥矿捕虫网

        -- Deck of Cards(有空再写)
        DECK_OF_CARDS = "A pile of cards.",									-- 牌堆
        PLAYING_CARD = "Can play poker",								-- 扑克牌
        BALATRO_MACHINE = "Should I give it a try?",						-- 小丑

		-- Rifts 5
		GESTALT_CAGE =		-- 幻灵捕获机
		{
			GENERIC = "It's empty now",		-- 常态默认(空)
			FILLED = "Caught one",				-- 满的
		},
		WAGBOSS_ROBOT_SECRET = "There should be some kind of machine inside",				-- 未公开构造体
        WAGBOSS_ROBOT = "A big robot",									-- 战争瓦器人
        WAGBOSS_ROBOT_POSSESSED = "Is it out of control?!",				-- 启迪战争瓦器人
		WAGBOSS_ROBOT_LEG = "Part of the robot...",					-- 战争瓦器人腿
		ALTERGUARDIAN_PHASE1_LUNARRIFT = "Have I met you before?",	-- 天体仇灵
		ALTERGUARDIAN_PHASE1_LUNARRIFT_GESTALT = "A unique individual",	-- 纯粹虚影
        ALTERGUARDIAN_PHASE4_LUNARRIFT = "Why! Do you want to fight?!",	-- 天体后裔
		WAGDRONE_ROLLING =		-- 螨地爬
        {
            GENERIC = "They're out of control...",				-- 常态默认(敌对活动状态)
            INACTIVE = "What is it doing..?",				-- 敌对闲置状态
            DAMAGED = "Is there any way to fix it..?",	-- 损坏状态
            FRIENDLY = "Is it... safe now..?",			-- 友好状态
        },
        WAGDRONE_FLYING =		-- 黄莺
        {
            GENERIC = "Their attacks are a bit numbing...",	-- 常态默认(活动状态)
            INACTIVE = "Maybe out of energy..?",			-- 闲置状态
            DAMAGED = "Completely broken...",				--损坏状态 
        },
		WAGDRONE_PARTS = "Can be used to repair the rolling drones.",				-- 陀螺传导核心
		--WAGDRONE_BEACON = "This will help keep things contained.",		-- 螨地爬屏障柱 (疑似未实装台词)

        WAGPUNK_WORKSTATION = "This is a workbench, can learn new knowledge",	-- 概念制造器
        WAGPUNK_LEVER = "Make your choice.",							-- 杠杆选择器
        WAGPUNK_FLOOR_KIT = "Expand the island area.",						-- 基底扩展器
        WAGPUNK_CAGEWALL = "Trying to trap me",							-- 动能场扩展器

		WAGSTAFF_ITEM_1 = "This... whose glove is this?",						-- 手套
		WAGSTAFF_ITEM_2 = "A real clipboard.",							-- 剪贴板

        HERMITCRAB_RELOCATION_KIT = "Moving house?",					-- 隐士迁居套装

        WANDERINGTRADER =		-- 怪皮弗娄牛
        {
            REVEALED = "What would you like to buy?",				-- 流浪商人形态
            GENERIC = "Seems like there's a beefalo different from the others.",	-- 常态默认
        },

        GESTALT_GUARD_EVOLVED = "Do you want to fight me?",					-- 敌意虚影
        FLOTATIONCUSHION = "Emergency rescue equipment at sea.",					-- 个人漂浮装置
        LUNAR_SEED = "A pretty bead",								-- 天体珠宝

        -- rifts5.1
        WAGBOSS_ROBOT_CONSTRUCTIONSITE = "Need more parts",		-- 战争瓦器人底座
        WAGBOSS_ROBOT_CONSTRUCTIONSITE_KIT = "Easy to carry",			-- 战争瓦器人底座套装
        WAGBOSS_ROBOT_CREATION_PARTS = "Robot parts",				-- 战争瓦器人零件
        MOONSTORM_STATIC_CATCHER = "There's nothing inside",				-- 静电约束仪
        COOLANT = "Feels like it's not good to keep it on me",						-- 核化液

        FENCE_ELECTRIC = {		-- 麻刺节点
            LINKED = "Hmm... now it works",		-- 连接      --NOTE: the fence post is fully linked to two other posts
            GENERIC = "Just one doesn't seem to do much",		-- 常态默认(单个)           --NOTE: no links or electricity, just boring ol fence post
        },
        FENCE_ELECTRIC_ITEM = "Need to plant it in the ground first",						-- 麻刺节点(物品栏)

        MUTATEDBIRD = "A bird affected by the moon.",							-- 亮喙鸟

        BIRDCORPSE =		-- 死掉了的亮喙鸟
        {
            GENERIC  = "It shouldn't get up again...",	--witnessing the corpse						-- 常态默认
            BURNING  = "May the soul rest in peace...",		--when its burning							-- 燃烧中
            REVIVING = "It's still alive",				--when its mutating and being revived		-- 复活中
        },

        BUZZARDCORPSE =			-- 死掉了的秃鹫
		{
            GENERIC  = "It shouldn't get up again...",	--witnessing the corpse						-- 常态默认
            BURNING  = "May the soul rest in peace...",		--when its burning							-- 燃烧中
            REVIVING = "It's still alive",				--when its mutating and being revived		-- 复活中
        },

        MUTATEDBUZZARD_GESTALT = {		-- 水晶冠秃鹫
            GENERIC = "Driven mad by the moon's influence.",			-- 常态默认 -- Generic string
            EATING_CORPSE = "Endless cycle, never stopping.",		-- 进食中 -- Eating from a fresh corpse (might be from the players kill or another creatures kill)
        },

        -- Rifts 6

        SHADOWTHRALL_CENTIPEDE = {		-- 巨荒蜈/涟漪
            HEAD = "It has two heads", --The head segment
            BODY = "The hard shell on its back cannot be broken normally.", --The body segment
            FLIPPED = "It exposed its soft belly.", --When it's flipped over (either head or body segment)
        },

        TREE_ROCK =		-- 巨石枝
		{
			BURNING = "The \"trunk\" below is burned...", --It's vines are burning, it will collapse		-- 烧毁
			CHOPPED = "The rock fell to the ground", --It's 'chopped', so the rock fell		-- 砍倒
			GENERIC = "Vines entwined with the boulder, symbiotic", --Rock is still on tree		-- 常态默认
		},
        CAVE_VENT_ROCK =		-- 喷气孔
        {
            GENERIC = "The earth is breathing", -- Not ventilating anything		-- 常态默认
            HOT     = "It's getting hotter around...", -- Ventiliating hot air, making the area warm		-- 炙热蒸汽
            GAS     = "I hate this smell.", -- Ventiliating Toadstools gas fumes and spores		-- 瓦斯气体
            MIASMA  = "I hate this smell.", -- Ventiliating the shadow rift miasma		-- 暗影瘴气
        },
        CAVE_FERN_WITHERED = "It has withered...",							-- 枯萎的蕨类
        FLOWER_CAVE_WITHERED = "It has withered, unable to light up the darkness anymore.",		-- 枯萎的荧光花

		ABYSSPILLAR_MINION =		-- 追随者
		{
			GENERIC = "Just a statue", --off, looks like decor/statue		-- 常态默认
			ACTIVATED = "Hmm! Want to imitate me? Go ahead and try.", --turned on and hopping over puzzle pillars		-- 活动
		},
		ABYSSPILLAR_TRIAL = "A lever, what does it control?",				-- 杠杆

        VAULT_TELEPORTER =		-- 圣殿路标
        {
            GENERIC = "It will take me to an unknown place.",		-- 常态默认
            BROKEN = "It's broken now",				-- 破损
            UNPOWERED = "It needs some energy",				-- 未充能
        },
		--VAULT_TELEPORTER_UNDERCONSTRUCTION = "\"This Waymark is under development for a future update.\"",		-- (暂无注释)
		VAULT_ORB = "I wonder if this can be used to repair the waymark",					-- 传送宝珠
        VAULT_LOBBY_EXIT = "I have no fear.",						-- 裂口（圣殿前厅）
		VAULT_CHANDELIER_BROKEN = "Too long, it fell down by itself",			-- 圣殿华灯(由于玩家只能检查损坏的,因此只有这一句台词)
		
        TRAP_FUMAROLE =			--煤炭
        {
            HELD = "It's burning hot to hold", 						-- 物品状态			-- When held in the inventory.
            GENERIC = "It can be picked up when cooled down.", 			-- 常态默认(已部署，常温状态)			-- Coldest state, the trap is ineffective.
            WARM = "Warm to it, but still harmful to people.", 	-- 温暖状态	-- Warm, a bit red hot, it does some damage.
            HOT = "Hmm... better not get close for now.",			-- 高温状态。			 -- Super hot, it's doing full fire damage.
        },

        HEALINGSALVE_FUMAROLE = "Will protect me from burns.",		-- 避火膏

		VAULT_PILLAR_GUARD = "I should have guessed.",						--戍卫塔及远古戍卫塔（激活）
		VAULT_PILLAR_GUARD_CRAFTED = "It's guarding this place.",				--(暂无注释)
		VAULT_PILLAR_GUARD_DORMANT = "It's like a tower.",				--戍卫塔及远古戍卫塔（休眠）
		VAULT_PILLAR_GUARD_DORMANT_CRAFTED = "It needs some energy.",		--戍卫塔及远古戍卫塔（能量耗尽）
		VAULT_PILLAR_GUARD_CONSTR = "What else does it need?",				--(暂无注释)
		VAULT_PILLAR_GUARD_CONSTR_PLANS = "Hmm? What should I do",		--(暂无注释)
		VAULT_CRAWLER =
		{
			GENERIC = "This is the missing part",
			SOCKETED = "Fitted in the right place.",
		},

        VAULT_DECON_DOOR = "No barrier can trap me",					--内殿屏障
        VAULT_DECON_MISTER = "It will purify this place",					--圣殿净化器
		VAULT_KEY_ACTIVATOR = "It needs some kind of energy.",					--脉冲基座
		VAULT_CRAWLER_LEVER = "The lever in this place must be important",			--杠杆(钥石试炼房间)
        VAULT_KEY = "There's a gate that needs this key.",							--钥石
        VAULT_KEY_PEDESTAL =		--圣匣
        {
            GENERIC = "This is the reward for passing the trial.",	--常态默认
            PICKED = "It's empty.", 				--钥匙被取走了
        },
        VAULT_ORB_REFINED = "Used for teleportation, I don't really need it",			--传送宝珠碎片
        VAULT_PILLAR_GUARD_PIECE = "Parts to build the walking tower",			--戍卫塔零件
        VAULT_REFINER_PEDESTAL = "An ancient crafting station",				--圣殿锻台

        VAULT_COMPASS =		--路标导航仪
        {
            GENERIC = "Where will it take me?",			--常态默认(圣殿内)
            NOTVAULT = "It doesn't seem to work here.",	--圣殿外
            KEYROOM = "Seems we've arrived.",			--钥石房间中
        },

        CEILING_ROPE = "Better safe than sorry.",				--绳子（圣殿）
        VAULT_KEY_EXIT = "Time to leave",			--裂口（钥石房间）
		

		ANCIENT_HUSK = "Something bad happened here.",					-- 远古遗骸
		MASK_ANCIENT_HANDMAIDHAT = "He must have been formidable",				-- 鞘翅面具
		MASK_ANCIENT_ARCHITECTHAT = "A scientist who loved science",			-- 远见者面具
		MASK_ANCIENT_MASONHAT = "He must have been very hardworking",						-- 工匠面具

        TREE_ROCK_SEED = "A seed",								-- 巨石枝种子
        TREE_ROCK_SAPLING = "It sprouted",								-- 巨石枝树苗

        -- Rifts 6.1
        OCEANWHIRLBIGPORTALEXIT = "There should be what we need inside.",			-- 海洋漂浮物 -- The flotsam pickable not the waterfall.	

		VAULT_TORCH =		-- 谜之火焰
		{
			GENERIC = "A lamp used by ancient people",		-- 常态默认(卡住)
			BROKEN = "The switch is broken...", --the torch still functions, just the lever is broken		-- 损坏
		},

        CAVE_VENT_MITE =		-- 地热螨
		{
			DEAD = "It's lifeless",			-- 死亡
			GENERIC = "Just a bug",		-- 常态默认
			SLEEPING = "It's sleeping",			-- 睡眠
            VENTING = "Ugh... such a bad smell!", -- 喷气		-- in the shield state and venting out gasses
        },
		
		-- Rifts 7
        STALKER_NPC = "For now, it's not hostile, temporary.",					--远古织影者(NPC)

        MITEGLAND =		-- 火腺
        {
            GENERIC = "Hmm... I don't want to hold this.",	--常态默认
            COLD = "Looks completely cold.",				--冷掉了
        },
        MITEGLAND_COOKED = "Cooked... but is it really edible?",					-- 熟火腺

        BROKEN_FUMAROLETOOLITEM = "Maybe it needs a lot of heat.", -- character should comment that they could melt the pieces back together by heating it.
        FUMAROLEAXE =			--炽热斧
		{
			GENERIC = "Cold and brittle.",				-- 最冷的状态(1级)		-- This is the coldest state, the heat tool is about to break and shatter into the broken state if used a bit more, there are visible cracks.
			LUKEWARM = "Almost cold", 					-- 比最冷好一点(2级)	-- The next state, its lukewarm, no cracks.
			WARM = "Warm and full of energy", 				-- 温暖状态(3级)		-- It's starting to get red hot, it's a bit more efficient in the action it does, and keeps the player cozy.
			HOT = "It's this hot, hope it's efficient enough.", -- 最热的状态(4级)		-- SUPER HOT, it's very efficient in the action it does, e.g. the axe fells trees in half the hits needed, keeps the player cozy, maybe too cozy! (e.g. overheat in summer)
		},

        FUMAROLEPICKAXE =		--烈焰鹤嘴锄
		{
			GENERIC = "Cold and brittle.",				-- 最冷的状态(1级)		-- This is the coldest state, the heat tool is about to break and shatter into the broken state if used a bit more, there are visible cracks.
			LUKEWARM = "Almost cold", 					-- 比最冷好一点(2级)	-- The next state, its lukewarm, no cracks.
			WARM = "Warm and full of energy", 				-- 温暖状态(3级)		-- It's starting to get red hot, it's a bit more efficient in the action it does, and keeps the player cozy.
			HOT = "It's this hot, hope it's efficient enough.", -- 最热的状态(4级)		-- SUPER HOT, it's very efficient in the action it does, e.g. the axe fells trees in half the hits needed, keeps the player cozy, maybe too cozy! (e.g. overheat in summer)
		},

        FUMAROLEHAMMER =		--炎头锤
		{
			GENERIC = "Cold and brittle.",				-- 最冷的状态(1级)		-- This is the coldest state, the heat tool is about to break and shatter into the broken state if used a bit more, there are visible cracks.
			LUKEWARM = "Almost cold", 					-- 比最冷好一点(2级)	-- The next state, its lukewarm, no cracks.
			WARM = "Warm and full of energy", 				-- 温暖状态(3级)		-- It's starting to get red hot, it's a bit more efficient in the action it does, and keeps the player cozy.
			HOT = "It's this hot, hope it's efficient enough.", -- 最热的状态(4级)		-- SUPER HOT, it's very efficient in the action it does, e.g. the axe fells trees in half the hits needed, keeps the player cozy, maybe too cozy! (e.g. overheat in summer)
		},

        FUMAROLESHOVEL =		--呲啦铲
		{
			GENERIC = "Cold and brittle.",				-- 最冷的状态(1级)		-- This is the coldest state, the heat tool is about to break and shatter into the broken state if used a bit more, there are visible cracks.
			LUKEWARM = "Almost cold", 					-- 比最冷好一点(2级)	-- The next state, its lukewarm, no cracks.
			WARM = "Warm and full of energy", 				-- 温暖状态(3级)		-- It's starting to get red hot, it's a bit more efficient in the action it does, and keeps the player cozy.
			HOT = "It's this hot, hope it's efficient enough.", -- 最热的状态(4级)		-- SUPER HOT, it's very efficient in the action it does, e.g. the axe fells trees in half the hits needed, keeps the player cozy, maybe too cozy! (e.g. overheat in summer)
		},

        FUMAROLE_FARM_HOE =		--烧灼园艺锄
		{
			GENERIC = "Cold and brittle.",				-- 最冷的状态(1级)		-- This is the coldest state, the heat tool is about to break and shatter into the broken state if used a bit more, there are visible cracks.
			LUKEWARM = "Almost cold", 					-- 比最冷好一点(2级)	-- The next state, its lukewarm, no cracks.
			WARM = "Warm and full of energy", 				-- 温暖状态(3级)		-- It's starting to get red hot, it's a bit more efficient in the action it does, and keeps the player cozy.
			HOT = "It's this hot, hope it's efficient enough.", -- 最热的状态(4级)		-- SUPER HOT, it's very efficient in the action it does, e.g. the axe fells trees in half the hits needed, keeps the player cozy, maybe too cozy! (e.g. overheat in summer)
		},
		
		--[[-- Year of the Clockwork Knight（发条骑士之年）(有空再写)

        YOTH_KNIGHTSHRINE =
        {
            GENERIC = "I was shrine my best.", -- Has an offering of either gears, wires or doodad.
            EMPTY = "It gives the colt shoulder unless I offer it something.", -- No offering. Character should hint at it wanting an offering.
            BURNT = "It's not a donkey, but it's definitely an ash.", -- Burnt.
        },

        MASK_PRINCESSHAT = "Hay, princess!",
        COSTUME_PRINCESS_BODY = "Ignore the neigh-sayers.",

        PLAYBILL_THE_PRINCESS_YOTH = "Hoof you seen this one yet?",

        KNIGHT_YOTH =
        {
            GENERIC = "Quit horsin' around!", -- Generic quote. It's aggressive.
            FOLLOWING = "Good knight!", -- Following the character examining
            FOLLOWING_OTHER = "Who's in charge? Have you herd?", -- Following another character or mannequin
        },

        YOTH_KNIGHTHAT = "Will I look like a foal?",
        ARMOR_YOTH_KNIGHT = "I'm saddled with questions.",
        HORSESHOE = "It would behoove me to keep this.",
        YOTH_LANCE = "Hm, can't say I lance-a-lot.",

        FLOATINGLANTERN =
        {
            DEFLATED = "Admit deflate!", -- Depleted and on the ground
            HELD = "The trick is to let it go.", -- In the players inventory
            GENERIC = "There we glow!", -- Floating in the sky!
        },

        YOTH_KNIGHTSTICK = "I'm hot to trot!",
        YOTH_CHAIR_ROCKING_ITEM = "It's a rocky ride!", -- The chair itself uses WOOD_CHAIR inspect states.--]]

        --[[--Hallowed Nights 2025(20025万圣夜)(没有写的必要)
		PUMPKINHAT =		-- 无面南瓜
		{
			GENERIC = "That's a hollow expression.",
			UNCARVED = "It's no gourd to wear without a face.",--can't wear it unless it's carved.
		},

        PENGUINCORPSE =		-- 死掉了的企鸥
		{
            GENERIC  = "I call fowl.", --witnessing the corpse
            BURNING  = "That's what I call a firebird.", --when its burning
            REVIVING = "It's becoming a new species!", --when its mutating and being revived
		},
        SPIDERCORPSE =		-- 死掉了的蜘蛛
		{
			GENERIC = "Ewwww!",
			BURNING = "Much better.",
			REVIVING = "This is all wrong.",
		},
        SPIDERQUEENCORPSE =		-- 死掉了的蜘蛛女王
		{
			GENERIC = "Eww! I feel sick.",
			BURNING = "Much better.",
			REVIVING = "This is not good.",
		},
        MERMCORPSE =		-- 死掉了的鱼人
		{
			GENERIC = "A merm has died.",
			BURNING = "That smell is the worst.",
			REVIVING = "Dead merm waking!",
		},
        GENERIC_CORPSE = -- A generic set of lines for ANY corpse, until they get their own unique lines at least.
        {		-- 通用"死掉了的{name}"
            GENERIC = "It's definitely dead.",
            BURNING = "No coming back from that.",
            REVIVING = "TODO",
        },
        --]]
		
		 -- Crow Carnival 2026（鸦年华 2026年新增）

        CARNIVALGAME_GOLFGAME_KIT_EASY = "Easy mode, obstacles are more forgiving.",			--初级高尔夫游戏套装
        CARNIVALGAME_GOLFGAME_KIT_MEDIUM = "Standard version, can give it a try.",			--中级高尔夫游戏套装
        CARNIVALGAME_GOLFGAME_KIT_HARD = "Requires more refined skills.",					--困难高尔夫游戏套装
        CARNIVALGAME_GOLFGAME_KIT_DIY = "Hmm! Do I have to assemble and set up the obstacles myself?",	--自定义高尔夫游戏套装

        CARNIVALGAME_GOLF_TEE =
        {
            GENERIC = "Need a game token to start playing.",  -- Ready to take a game token, reference other carnival game strings
            PLAYING = "The game is in progress.", -- The game is active and in play
            INACTIVE = "The game hasn't started yet.", -- The game token slot is covered, due to the course not being fully complete (e.g. hole marker isn't placed)
        },
        CARNIVALGAME_GOLF_HOLE = "Just get the ball into this hole.",

        CARNIVALGAME_GOLF_TEE_KIT = "Need to find a good spot.",		--高尔夫游戏起始点套装(自定义高尔夫游戏会用到)
        CARNIVALGAME_GOLF_HOLE_KIT = "Where should the finish line be?",		--高尔夫游戏结束点套装(自定义高尔夫游戏会用到)

        CARNIVALGAME_GOLFCLUB = "A club.",					--高尔夫游戏推杆
        CARNIVALGAME_GOLFBALL = "A golf ball.",			--高尔夫球

        CARNIVALGAME_GOLFPROP_FENCE = "The ball can't go around this.",	--游戏固定障碍

        CARNIVALGAME_GOLFPROP_SPINNER = "It will affect the ball's trajectory.", -- All 4 spin plates(size/rotation) use the same inspect
        CARNIVALGAME_GOLFPROP_CUTOUT = "Always blocks my way.", -- All 10 prop wood cutouts use the same inspect
        CARNIVALGAME_GOLFPROP_MOVINGWALL = "Let the ball pass when it lowers!",	-- All colored moving walls use this space inspect

        CARNIVALGAME_GOLFPROP_WORMHOLE = "Where do you want to send the ball?", -- a fake wormhole, that lets the ball travel to another random wormhole

        CARNIVALGAME_GOLFPROP_SPRING = "It bounces the ball away...", -- spring that pops up to launch the ball(弹起来发射球的弹簧)

        CARNIVALGAME_GOLFPROP_FAN = "Where will it blow the ball?", -- fan that blows wind and pushes in a direction
		
		-- Rifts 8
		ROCKY_BOSS =		--岩石大师
        {
            GENERIC = "It has giant pincers!",		--常态默认
            BOULDER = "An uneasy aura comes from the stone",		--缩壳
            ACID = "The acid rain has changed its structure",			--酸雨下，硝石形态
        },
		ROCKY_BOSS_SHADOW = "It has reversed too…?",	--枯萎岩石大师
        BAT_BOSS =		--猎犬蝙蝠
        {
            GENERIC = "Hmm… a different kind of bat",		--常态默认
            ACID = "This rain is making it emotionally unstable",		--酸雨
        },
		BAT_BOSS_SHADOW = "It has reversed too…?",	--枯萎猎犬蝙蝠

        BATBOSSCAVE =		--巨蝠洞
        {
            GENERIC = "There seems to be something inside",		--常态默认
            VACANT = "Completely empty",			--空置
        },

        WORM_BOSS_SHADOW = "It has reversed too…?",		--枯萎洞穴巨虫

        ARMOR_ROCKY = "This armor…… is just like its skin",			--嶙峋甲壳
        BAT_BOSSCORPSEHAT = "Just looking at it makes me uncomfortable",		--蝙蝠帽

        ATRIUM_RITUAL_ORGAN_ROCKY =		--枯萎钳爪
        {
            GENERIC = "This is a trophy",		--常态默认
            IN_RITUAL = "An offering required for the ritual", -- 仪式中
        },
        ATRIUM_RITUAL_ORGAN_BAT =		--枯萎喉头
        {
            GENERIC = "This is a trophy",		--常态默认
            IN_RITUAL = "An offering required for the ritual", -- 仪式中
        },
        ATRIUM_RITUAL_ORGAN_WORM =		--枯萎内脏
        {
            GENERIC = "This is a trophy",		--常态默认
            IN_RITUAL = "An offering required for the ritual", -- 仪式中
        },

		CHARLIE_BOSS = "This turn of events is wrong…",		--藏影女王
		SHROUDEN =			--暗影憎恶
		{
			GENERIC = "This turn of events is wrong…",				--二阶段大体型
			PUDDLE = "That eye… I should just destroy it",		-- 击杀后落在地上的眼睛
		},

        CHARLIEARENA_SPIKE = "Trying to use something like this to stop me, hmph!",	--绝望石矿苗（Boss技能版）

        KING_CANE =		--国王魔杖
        {
            GENERIC = "It's a very powerful scepter~",	--常态默认
            EMPTY = "It needs a gem", -- 空的，需要镶嵌宝石
        },
        QUEEN_TORCH = "Its flames unsettle the mind",		--女王火炬
        
        CHARLIEARENA_TELEPORTER = "Hmm, I should get prepared before setting out",	--查理的竞技场传送器

        MASK_CHARLIE_BOSSHAT = "Is this also a trophy……",		--查理女王面容
    },
	DESCRIBE_GENERIC = "What is this?",		--检查物品描述的缺省值
    DESCRIBE_TOODARK = "It's getting dark",			--天太黑
    DESCRIBE_SMOLDERING = "It's smoking.",		--冒烟

    DESCRIBE_PLANTHAPPY = "Looks very healthy.",								--检查开心的农作物
    DESCRIBE_PLANTVERYSTRESSED = "How can I help it?",						--检查压力巨大的农作物
    DESCRIBE_PLANTSTRESSED = "What is causing you stress",						--检查有压力的农作物
    DESCRIBE_PLANTSTRESSORKILLJOYS = "Time to weed.",						--压力来源是杂草
    DESCRIBE_PLANTSTRESSORFAMILY = "It's too lonely",						--压力来源是没有其他种在一起的植物
    DESCRIBE_PLANTSTRESSOROVERCROWDING = "They're too crowded",					--压力来源是一块地里的农作物太满了
    DESCRIBE_PLANTSTRESSORSEASON = "This season doesn't seem suitable for growing this crop...",	--压力来源是季节不对
    DESCRIBE_PLANTSTRESSORMOISTURE = "Time to water it",						--压力来源是缺水了
    DESCRIBE_PLANTSTRESSORNUTRIENTS = "The soil is a bit poor",					--压力来源是缺少肥料
    DESCRIBE_PLANTSTRESSORHAPPINESS = "It seems to want someone to talk to it",			--压力来源是没人对话

    EAT_FOOD =		--吃特殊食物
    {
        TALLBIRDEGG_CRACKED = "Tastes alright.",					--吃孵化的高脚鸟蛋
		WINTERSFEASTFUEL = "My soul seems somewhat moved.",		--吃节日欢愉
    },
	
}
