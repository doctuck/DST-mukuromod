--这里面定义的是料理配方
local foods =
{
    mukurofood_taroyokan = --料理名字：芋羊羹
    {
        test = function(cooker, names, tags)    --入锅测试
            -- 需要土豆1个, 甜度>=0.5, 冰度 >=1, 不能有不可食用度
            return ((names.potato or 0) >= 1)
            and ((tags.sweetener or 0) >= 0.5)
            and ((tags.frozen or 0) >=1)
            and not tags.inedible
			and not tags.meat
        end,
        --tags = { "fooddrink" }, --标签：饮品类食物
        weight = 5, --食谱权重/食物重量(不知道哪一个)
        priority = 15,  --优先级
        foodtype = FOODTYPE.VEGGIE,    --食物类型，这里设置的是“素食”类型
        perishtime = 10 * TUNING.TOTAL_DAY_TIME,    --腐烂时间 (需要*0.5才是实际时间, 比如这里是10*8*0.5 = 40分钟)
        hunger = 32,    --回复的饥饿值
        sanity = 5,    --回复的理智值
        health = 15,    --回复的健康值
        cooktime = .5,  --烹饪时间(需要*20才是真正的烹饪时间, 比如这里是0.5*20=10秒)
        floater = { 'small', 0.1, 0.55 }, --漂浮状态设置
        oneatenfn = function(inst, eater)   --吃下后触发的函数
            if eater.components.spiritual_energy ~= nil then    --四糸乃食用回复灵力值
                eater.components.spiritual_energy:DoDelta(5)
            end
            if eater.components[eater.prefab .. "_reiryoku"] ~= nil then    --此写法给以后的其他模组做准备
                eater.components[eater.prefab .. "_reiryoku"]:DoDelta(5)
            end
        end,
        card_def = {ingredients = {{"potato_cooked", 1}, {"ice", 1}, {"honey", 1}, {"kelp", 1}} },	--食谱配方( 烤土豆*1，冰块*1，蜂蜜*1，海带叶*1 )
    },

}

for k, v in pairs(foods) do
    v.name = k
    v.basename = k
    v.weight = v.weight or 1
    v.priority = v.priority or 0
    v.cookbook_atlas = v.cookbook_atlas or ("images/inventoryimages/" .. k .. ".xml") -- 烹饪指南图集
    -- v.cookbook_catogory = "mod" -- 料理在烹饪指南中所处的目录，这一项有官方组件自己判断, 写了也不会生效
    v.cookbook_tex = (v.cookbook_tex or k) .. ".tex"            -- 烹饪指南tex名，不设置则为prefab名
    v.atlasname = "images/inventoryimages/"..v.name..".xml"
    v.imagename ="images/inventoryimages/".. v.name
    v.overridebuild = "mukuro_foods" or v.name
    v.whethermod = "mukuro_modfood"
end

return foods
