--|***************************************|
--|****这个文件包含本mod中的合成台制作配方***|
--|***************************************|

--封解主的合成配方
--CHARACTER_INGREDIENT.MUKURO_REIRYOKU = "decrease_mukuro_reiryoku"
AddRecipe2("mukuro_michael",      --配方ID
    --材料：灵力50、金块*4、沙之石*8、月岩*12
    {   Ingredient("decrease_mukuro_reiryoku", 50, "images/inventoryimages/decrease_mukuro_reiryoku.xml"), 
        Ingredient("goldnugget",4), 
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
AddRecipe2("mukuro_eloah_replica",      --配方ID
    --材料：灵力*9.12、蜘蛛丝*6、月树花*3、钢丝棉*2
    {   Ingredient("decrease_mukuro_reiryoku", 9.12, "images/inventoryimages/decrease_mukuro_reiryoku.xml"), 
        Ingredient("silk", 6), 
        Ingredient("moon_tree_blossom", 3), 
        Ingredient("steelwool",2) 
    },
    TECH.MAGIC_TWO,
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

--配方分解(注意：自己写的分解配方，物品名不能和自己写的合成配方ID一致)
--AddDeconstructRecipe("axe", {Ingredient("twigs", 2)}) --分解斧头得到两个树枝
AddDeconstructRecipe("mukuro_eloah", {Ingredient("silk", 6), Ingredient("moon_tree_blossom", 3), Ingredient("steelwool",2)}) --分解神威灵装·六番得到原材料