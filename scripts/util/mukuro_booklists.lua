
local ModLanguage = TUNING.MUKUROCONFIG.modlanguage                  --获取模组的语言配置

local books = {
	book_sagittarius = {		--贤者指引
        animbank = "book_sagittarius",		--放地上时的动画
		imagename = "mukuro_book_sagittarius",	--背包中的贴图
		--atlasname = "images/inventoryimages/mukuro_book_sagittarius.xml",
        uses = TUNING.MOD_MUKURO.ZODIAC.sagittarius.maxuse,				--最大使用次数
        read_sanity = -TUNING.MOD_MUKURO.ZODIAC.sagittarius.read_sanity,			--阅读消耗的理智
        --peruse_sanity = TUNING.SANITY_LARGE,		--鱼妹阅读时的理智变化
        deps = { "fx_book_research_station", "fx_book_research_station_mount" },		--特效预制物
        fn = function(inst, reader)					--书籍功能实现函数
            local x, y, z = reader.Transform:GetWorldPosition()
            local players = FindPlayersInRange( x, y, z, TUNING.MOD_MUKURO.ZODIAC.sagittarius.range, true )

            for k,player in pairs(players) do
                player.components.builder:GiveTempTechBonus({SCIENCE = 2, MAGIC = 3, SEAFARING = 2, CELESTIAL = 3, ANCIENT = 4 })		--解锁科学一本、魔法二本、智囊团、天体祭坛、远古科技站

                local fx = SpawnPrefab(player.components.rider ~= nil and player.components.rider:IsRiding() and "fx_book_research_station_mount" or "fx_book_research_station")
                fx.Transform:SetPosition(player.Transform:GetWorldPosition())
                fx.Transform:SetRotation(player.Transform:GetRotation())
            end

            return true
        end,
        --perusefn = function(inst,reader)		--沃特阅读时触发的独立函数
        --end,
	}
}

return books