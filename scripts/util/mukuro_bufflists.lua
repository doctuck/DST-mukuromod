--本页buff实际命名格式为"mukuro_buff_"+ key

local ModLanguage = TUNING.MUKUROCONFIG.modlanguage                  --获取模组的语言配置

local buffs = {
	losshealth = {				--持续扣血的buff，“解”技能有用到
		duration = TUNING.MOD_MUKURO.mukuro_michael.heresu.duration, --持续时间
		frequency = 1.0,                                             --频率(单位：秒)
		onattachedfn = function(inst, target)                        --buff触发时单次执行
			--实体有效且有生命组件
			if target ~= nil and target:IsValid() and target.components.health then
				target:AddTag("losthealth_by_mukuro") --添加一个标签
			end
		end,
		onextendedfn = function(inst, target) --重复添加此buff则执行
			--已在外部执行
		end,
		ondetachedfn = function(inst, target)  --buff结束时单次执行
			--实体有效且有生命组件
			if target ~= nil and target:IsValid() and target.components.health then
				target:RemoveTag("losthealth_by_mukuro") --移除对应标签
			end
		end,
		ontickfn = function(inst, target)                                                                                     --根据频率，每隔一段时间执行
			if target ~= nil and target:IsValid() and target.components.health then
				target.components.health:DoDelta(-TUNING.MOD_MUKURO.mukuro_michael.heresu.reduceHp, nil, nil, nil, nil,	true)	--无视护甲扣血
			end
		end
	},
	releasecombat = { 			--"放"技能给其他玩家施加的增益buff
		duration = TUNING.MOD_MUKURO.mukuro_michael.shifururu.time,
		frequency = 2.0,
		onattachedfn = function(inst, target)  --buff触发时单次执行
			if target ~= nil and target:IsValid() and not target:HasTag("playerghost") and target.components.combat and target.components.locomotor then
				target.components.combat.externaldamagemultipliers:SetModifier(target, TUNING.MOD_MUKURO.mukuro_michael.shifururu.other_atk, "mukuro_shifururu_skill")
				target.components.locomotor:SetExternalSpeedMultiplier(target, "shifururu_speed", TUNING.MOD_MUKURO.mukuro_michael.shifururu.other_speed)	--设置额外移速（备注：人物基础无加成跑步速度是6)
				target.components.talker:Say(STRINGS.CHARACTERS.GENERIC.ANNOUNCE_SHIFURURU_BUFF)
			end
		end,
		onextendedfn = function(inst, target) --重复添加此buff则执行
			--已在外部执行
		end,
		ondetachedfn = function(inst, target)                                                                       --buff结束时单次执行
			if target ~= nil and target:HasTag("player") and target.components.combat and target.components.locomotor and target.components.talker then
				target.components.combat.externaldamagemultipliers:RemoveModifier(target, "mukuro_shifururu_skill") --移除额外攻击倍率
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, "shifururu_speed")                --移除添加的额外移速
				target.components.talker:Say(STRINGS.CHARACTERS.GENERIC.ANNOUNCE_SHIFURURU_BUFF_LEFT)
			end
		end,
		ontickfn = function(inst, target)  --根据频率，每隔一段时间执行

		end
	},
	toxinbuff = {				--毒素buff
		duration = TUNING.MOD_MUKURO.ZODIAC.scorpio.toxintime,
		frequency = 1.5,                 --触发频率
		onattachedfn = function(inst, target) --buff触发时单次执行
			--先获取已叠层数(该属性上下线会清空)
			if target.mukuro_toxinbuff == nil then
				target.mukuro_toxinbuff = 1
			else
				if target.mukuro_toxinbuff < TUNING.MOD_MUKURO.ZODIAC.scorpio.maxcount then
					target.mukuro_toxinbuff = target.mukuro_toxinbuff + 1
				end
			end
			if target.mukuro_toxinfx == nil then
				local fx = SpawnPrefab("mukuro_toxinfx") -- 生成一个特效
    			fx.entity:SetParent(target.entity) -- 设置成跟随目标
				target.mukuro_toxinfx = fx
			end
		end,
		onextendedfn = function(inst, target) --重复添加此buff则执行
			--重复触发叠加层数,不超过最大层数
			if target.mukuro_toxinbuff == nil then
				target.mukuro_toxinbuff = 1
			else
				if target.mukuro_toxinbuff < TUNING.MOD_MUKURO.ZODIAC.scorpio.maxcount then
					target.mukuro_toxinbuff = target.mukuro_toxinbuff + 1
					-- 刷新持续时间
    				if inst.components.timer then
    				    inst.components.timer:StopTimer("buffover")
    				    inst.components.timer:StartTimer("buffover", TUNING.MOD_MUKURO.ZODIAC.scorpio.toxintime)
    				end
				end
			end
		end,
		ondetachedfn = function(inst, target) --buff结束时单次执行
			if target.mukuro_toxinbuff ~= nil then
				target.mukuro_toxinbuff = nil
			end
			if target.mukuro_toxinfx ~= nil then
				target.mukuro_toxinfx:Remove()
				target.mukuro_toxinfx = nil
			end
		end,
		ontickfn = function(inst, target)  --根据频率，每隔一段时间执行
			if target ~= nil and target:IsValid() and target.components.health then
				if target.mukuro_toxinbuff == nil then	--确保触发时至少为1层
					target.mukuro_toxinbuff = 1
				end
				--确保毒buff不致死
				if target.components.health.currenthealth > (TUNING.MOD_MUKURO.ZODIAC.scorpio.toxinbuff_damage * target.mukuro_toxinbuff) then
					target.components.health:DoDelta(-TUNING.MOD_MUKURO.ZODIAC.scorpio.toxinbuff_damage * target.mukuro_toxinbuff, nil, nil, nil, nil, true)
				end
			end
		end
	},
	fragile = {			--易伤buff
		duration = TUNING.MOD_MUKURO.ZODIAC.scorpio.fragiletime,	--buff持续时间
		frequency = 1,		--这个buff用不到，随便写的
		onattachedfn = function(inst, target) --buff触发时单次执行
			if target.components.health == nil then return end
			if inst.buffabsorb == nil then
				inst.buffabsorb = target.components.health.absorb
			end
			--将原来的基础防御(减伤)保存好后，降低其减伤
			target.components.health:SetAbsorptionAmount(inst.buffabsorb - TUNING.MOD_MUKURO.ZODIAC.scorpio.fragile)
			
			local fx = SpawnPrefab("mukuro_low_absorb")
			fx.entity:SetParent(target.entity)
			target.mukuro_fragilefx = fx
		end,
		onextendedfn = function(inst, target) --重复添加此buff则执行
			if inst.components.timer then
    			inst.components.timer:StopTimer("buffover")
    			inst.components.timer:StartTimer("buffover", TUNING.MOD_MUKURO.ZODIAC.scorpio.fragiletime)
    		end
		end,
		ondetachedfn = function(inst, target) --buff结束时单次执行
			if inst.buffabsorb ~= nil then
				target.components.health:SetAbsorptionAmount(inst.buffabsorb)
			end
			if target.mukuro_fragilefx ~= nil then
				target.mukuro_fragilefx:Remove()
				target.mukuro_fragilefx = nil
			end
			target.buffabsorb = nil
		end,
		ontickfn = function(inst, target)  --根据频率，每隔一段时间执行
			return nil
		end
	}
}

return buffs
