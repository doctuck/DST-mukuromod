Assets = Assets or {}

table.insert(Assets, Asset("IMAGE", "levels/textures/Ground_noise_fire_aries.tex"))
table.insert(Assets, Asset("IMAGE", "levels/textures/mini_fire_aries_noise.tex"))
table.insert(Assets, Asset("ANIM", "anim/turf_fire_aries.zip"))
table.insert(Assets, Asset("ATLAS", "images/inventoryimages/turf_fire_aries.xml"))	--地皮物品贴图，名字固定格式为turf_xxx
RegisterInventoryItemAtlas("images/inventoryimages/turf_fire_aries.xml", "turf_fire_aries.tex")


--[[
-- API添加地皮，默认添加至列表最尾，让模组的地皮总是在原版地皮的最上层
-- AddTile(tile_name, tile_range, tile_data, ground_tile_def, minimap_tile_def, turf_def)
AddTile(
    "xxx",           --地皮ID，在 WORLD_TILES 中的引用名"WORLD_TILES.XXX"
    "LAND",          		-- tile_range：注册的范围名，必须是已注册的范围名（此处意为注册在陆地）
    {	--注册的地皮信息
        ground_name = "我的地皮",	--地皮名字（不是地皮物品turf_xxx的名字）
		old_static_id = nil，		--旧静态ID（现在版本已经不需要了）
    },
    {	--地皮铺在地上的数据
        name = "xxx",          -- 地皮的相连结构文件（先在 data/levels/texture/ 下查找，失败则把name当作完整路径）
        noise_texture = "xxx",  -- 铺在地面上时的噪点纹理(tex)（1024*1024）
        walksound = "dontstarve/movement/walk_dirt",	--干燥时走在上面的声音
        runsound = "dontstarve/movement/run_dirt",		--干燥时在上面跑步的声音
        snowsound = "dontstarve/movement/run_snow",		--下雪时走在上面的声音
        mudsound = "dontstarve/movement/run_mud",		--潮湿时走在上面的声音
    },
    {	--在地图上的显示
        name = "map_edge",			-- 地图纹理的名字
		atlas = "xxx.xml",		-- 地图纹理的xml，
        noise_texture = "minimap_noise_xxx",	-- 地图纹理（256x256）
    },
	{	-- 地皮物品定义，nil 则不生成可拾取的地皮物品，地皮物品名字固定格式为"turf_" .. "turf_def.name"
        name = "xxx",		--拾取的物品名字，不要有turf_前缀，系统会自己加的
        anim = "turf_xxx",	--地皮动画
        bank_build = "turf_xxx",	--对应的素材包（如果bank和build相同则可以使用这个，否则需要分开写）
        pickupsound = "cloth",		--拾取时的声音
    }
)
]] --

AddTile(
	"FIRE_ARIES",
	"LAND",
	{ ground_name = "火象羊地皮" },
	{
		name = "carpet",
		noise_texture = "Ground_noise_fire_aries",
		runsound = "dontstarve/movement/run_dirt",
		walksound = "dontstarve/movement/walk_dirt",
		snowsound = "dontstarve/movement/run_snow",
		mudsound = "dontstarve/movement/run_mud",
	},
	{
		name = "map_edge",
		noise_texture = "mini_fire_aries_noise"
	},
	{
		name = "fire_aries",
		anim = "fire_aries",
		bank_build = "turf_fire_aries",
		pickupsound = "cloth",
	}
)

--修改地皮层级关系必须在地皮AddTile添加以后
ChangeTileRenderOrder(WORLD_TILES.FIRE_ARIES, WORLD_TILES.CARPET2)	--设置地皮在地上的先后关系，参数1的地皮在参数2地皮的下面
ChangeMiniMapTileRenderOrder(WORLD_TILES.FIRE_ARIES, WORLD_TILES.CARPET2)	--设置地皮在地图上的先后关系，参数1的地皮在参数2地皮的下面

--test，用于输出官方地皮顺序
--local g = require("worldtiledefs").ground
--for i, v in ipairs(g) do
--	print(i, v[1], INVERTED_WORLD_TILES[v[1]])
--end
--[[
--在列表中靠前的在底下，靠后的在上面
--========================================================
列表顺序	？？？		地皮ID
 1			202		OCEAN_COASTAL_SHORE	
 2			206		OCEAN_BRINEPOOL_SHORE	
 3			201		OCEAN_COASTAL	
 4			208		OCEAN_WATERLOG	
 5			205		OCEAN_BRINEPOOL	
 6			203		OCEAN_SWELL	
 7			204		OCEAN_ROUGH	
 8			207		OCEAN_HAZARDOUS	
 9			38		QUAGMIRE_GATEWAY	
 10			41		QUAGMIRE_CITYSTONE	
 11			36		QUAGMIRE_PARKFIELD	
 12			37		QUAGMIRE_PARKSTONE	
 13			35		QUAGMIRE_PEATFOREST	
 14			2		ROAD						--卵石路
 15			256		COTL_BRICK					--转地板
 16			42		PEBBLEBEACH					--岩石海滩地皮
 17			257		MONKEY_GROUND				--月亮码头海滩地皮
 18			44		SHELLBEACH					--贝壳海滩地皮
 19			8		MARSH						--沼泽地皮
 20			258		LUNAR_MARSH	
 21			259		SHADOW_MARSH	
 22			3		ROCKY						--岩石地皮
 23			5		SAVANNA						--热带草原地皮
 24			7		FOREST						--森林地皮
 25			6		GRASS						--长草地皮
 26			4		DIRT	
 27			30		DECIDUOUS					--落叶林地皮
 28			31		DESERT_DIRT					--沙漠地皮
 29			13		CAVE						--鸟粪地皮
 30			14		FUNGUS						--真菌地皮-蓝
 31			24		FUNGUSRED					--真菌地皮-红
 32			25		FUNGUSGREEN					--真菌地皮-绿
 33			46		FUNGUSMOON					--真菌地皮-月亮
 34			15		SINKHOLE					--黏滑地皮
 35			16		UNDERROCK					--洞穴岩石地皮
 36			260		VENT						--洞穴喷气孔地皮
 37			17		MUD							--泥泞地皮
 38			45		ARCHIVE						--远古石刻
 39			261		VAULT						--远古圣殿石刻
 40			262		VAULT_CLEAN	
 41			19		BRICK_GLOW					--远古地面
 42			18		BRICK						--仿远古地面
 43			21		TILES_GLOW					--远古瓷砖
 44			20		TILES						--仿远古瓷砖
 45			23		TRIM_GLOW					--远古砖雕
 46			22		TRIM						--仿远古砖雕
 47			43		METEOR						--月球环形山地皮
 48			263		MONKEY_DOCK	
 49			264		OCEAN_ICE	
 50			265		CHARLIE_VINE	
 51			266		ROPE_BRIDGE	
 52			267		WAGSTAFF_FLOOR	
 53			32		SCALE						--龙鳞地板
 54			10		WOODFLOOR					--木地板
 55			268		COTL_GOLD					--黄金地板
 56			12		CHECKER						--棋盘地板
 57			269		MOSAIC_GREY					--灰色马赛克地板
 58			270		MOSAIC_RED					--红色马赛克地板
 59			271		MOSAIC_BLUE					--蓝色马赛克地板
 60			272		CARPET2						--茂盛地毯
 61			11		CARPET						--地毯地板
 62			39		QUAGMIRE_SOIL				
 63			273		BEARD_RUG					--胡须地毯
 64			47		FARMING_SOIL				--农田地块	（没有对应的可制作物品）
 65			34		LAVAARENA_TRIM				
 66			33		LAVAARENA_FLOOR	
 67			274		RIFT_MOON	
]]