
local containers = require "containers"
local params = containers.params

params.mukuro_eloah = {
    widget = {
        slotpos = {
            Vector3(0, 0, 0),
        },
        slotbg= {  --分别设置格子的背景图片,如果置空表示使用原版的
            { image = "eloah_slot.tex", atlas = "images/mukuro_slots/mukuro_slots.xml" }
        },
        animbank = "eloah_ui_1x1",  --容器的背景动画
        animbuild = "eloah_ui_1x1", --容器的背景动画素材
        pos = Vector3(46, 40, 0) --容器的绝对位置
    },
    acceptsstacks = false,   -- 不允许物品堆叠
    --issidewidget = true,    -- 确定该容器在边缘而不是玩家附近
    type = "hand_inv",          -- 容器的类型，除了几个特别的，其余类型和自定义类型都决定了params.xxx.widget.pos的位置以玩家左上角为中心，hand_inv类型决定容器位置以手部物品左上角为中心
    --openlimit = 1,          -- 限制整个世界里只允许有几个当前类型的容器被打开
    itemtestfn = function(self, item, slot) -- 容器里可以装的物品的条件(self是容器组件本身,item是放入容器的物品,slot是容器物品栏里的物品序号)
        --此函数内部属于服务端
        if not item:HasTag("gem") or item.prefab == "opalpreciousgem" or item.prefab == "hermit_pearl" then  --只能放入彩虹宝石以外的宝石（珍珠的珍珠也有宝石标签，要额外排除, 好在开裂的珍珠不是）
            return false
        end
        return true
    end,
}

params.mukuro_cancerhouse_wallphoto = {
    widget = {
        slotpos = {},
        slotbg = {},
        animbank = "ui_chester_upgraded_3x4",
        animbuild = "ui_chester_upgraded_3x4",
        pos = Vector3(-200, 200, 0),
        side_align_tip = 160,
    },
    type = "chest",
    itemtestfn = function(self, item, slot) -- 容器里可以装的物品的条件(self是容器组件本身,item是放入容器的物品,slot是容器物品栏里的物品序号)
        local tags = {"mukuro_zodiac_aries", "mukuro_zodiac_aquarius", "mukuro_zodiac_cancer", "mukuro_zodiac_capricorn", "mukuro_zodiac_gemini", "mukuro_zodiac_leo",
                      "mukuro_zodiac_libra", "mukuro_zodiac_pisces", "mukuro_zodiac_sagittarius", "mukuro_zodiac_scorpio", "mukuro_zodiac_taurus","mukruo_zodiac_virgo"}
        return item:HasAnyTag(tags)
    end
}
for y = 2.5, -0.5, -1 do
    for x = 0, 2 do
        table.insert(params.mukuro_cancerhouse_wallphoto.widget.slotpos, Vector3(75 * x - 75 * 2 + 75, 75 * y - 75 * 2 + 75, 0))
    end
end

params.mukuro_libra = {
	widget = {
		slotpos = {
			Vector3(-140, -20, 0),
			Vector3(-65, -20, 0),
			Vector3(150, -20, 0),
		},
		slotbg = {},
		animbank = "libra_ui_4x1",
		animbuild = "libra_ui_4x1",
		pos = Vector3(0, 200, 0),
		side_align_tip = 200,
		converbtn_x = 40,
		converbtn_y = -15,
		enable_convert = true,
		enable_drag = true,     --判断是否可以被拖拽
	},
	type = "convert",
	openlimit = 1,			-- 限制整个世界里只允许有几个当前类型的容器被打开
	acceptsstacks = true,	-- 允许物品堆叠
	itemtestfn = function(self, item, slot)
		if item:HasAnyTag({"irreplaceable", "_container" }) then  --不能放其他容器，也不能放诅咒饰品、启迪碎片、圣殿钥石等独特物品（备注：具有“irreplaceable”标签的物品，无法被常规方式摧毁，无法打包，也不会被除玩家以外的任何生物捡起,玩家下线时会掉落在地。）
            return false
        end
		--一些特殊的也不能放
		--local CANT_PREFAB = { "lavae_tooth", "beef_bell", "shadow_beef_bell"}
		if item.prefab == "lavae_tooth" or item.prefab:match("_bell$") then
			return false
		end
		--2号位只能是星尘结晶
		if slot == 2 and not item:HasTag("mukuro_stardust") then
			return false
		end
		--不能由玩家将物品放入3号位（mukuro_allow_slot3属性在物品文件中修改和设置）
		if slot == 3 and not self.mukuro_allow_slot3 then
        	return false
    	end
		return true
	end
}


params.zodiac_aquarius ={
    widget = {
        slotpos = {},
        slotbg = {},
        animbank = "aquarius_ui_15x4",
        animbuild = "aquarius_ui_15x4",
        pos = Vector3(-40, 140, 0),
        enable_Page = true, --可翻页
        max_page = 3,   --最大三页
        page_grid_num = 60,     -- 每页60格
        page_text_x = -18, --文字
        page_text_y = -140,
        page_btn_spacing = 100,	--两个按钮之间的间距
        page_btn_x = -71, --按钮
        page_btn_y = -145,
        page_btn_x_scale = .7,
        page_btn_y_scale = .7,
        enable_drag = true,     --判断是否可以被拖拽
    },
    acceptsstacks = true,   --允许物品堆叠
    type = "zodiac_chest",         --自定义类型：十二宫系列的箱子
    itemtestfn = function(self, item, slot) -- 容器里可以装的物品的条件(self是容器组件本身,item是放入容器的物品,slot是容器物品栏里的物品序号)
        --if item:HasAnyTag({"irreplaceable", "_container", "_combat" }) then  --不能放生物、其他容器，也不能放诅咒饰品、启迪碎片、圣殿钥石等独特物品（备注：具有“irreplaceable”标签的物品，无法被常规方式摧毁，无法打包，也不会被除玩家以外的任何生物捡起,玩家下线时会掉落在地。）
        --    return false
        --end
        return true
    end
}
for page = 1, params.zodiac_aquarius.widget.max_page do
    for x = -7, 7 do
        table.insert(params.zodiac_aquarius.widget.slotpos, Vector3(72 * x - 10, 136, 0))
        table.insert(params.zodiac_aquarius.widget.slotpos, Vector3(72 * x - 10,  62, 0))
        table.insert(params.zodiac_aquarius.widget.slotpos, Vector3(72 * x - 10, -12, 0))
        table.insert(params.zodiac_aquarius.widget.slotpos, Vector3(72 * x - 10, -86, 0))
    end
end