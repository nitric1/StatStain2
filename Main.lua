--[[
  *
  * StatStain2: StatStain Rebuilt.
  *
  * This addon is compact and updated version of StatStain (by Nymbia).
  *
  ]]

local L = StatStain2Locale
local AppName = L['StatStain2: StatStain Rebuilt']
local Version = '0.15.2'
local AppFullName = AppName .. ' ' .. Version

local statstr = '%c%d STAT'

local transforms = {
	[L[statstr]:gsub('STAT', ITEM_MOD_STRENGTH_SHORT)]		= statsColors.strength,
	[statstr:gsub('STAT', ITEM_MOD_STRENGTH_SHORT)]			= statsColors.strength,
	[L[statstr]:gsub('STAT', ITEM_MOD_AGILITY_SHORT)]		= statsColors.agility,
	[statstr:gsub('STAT', ITEM_MOD_AGILITY_SHORT)]			= statsColors.agility,
	[L[statstr]:gsub('STAT', ITEM_MOD_STAMINA_SHORT)]		= statsColors.stamina,
	[statstr:gsub('STAT', ITEM_MOD_STAMINA_SHORT)]			= statsColors.stamina,
	[L[statstr]:gsub('STAT', ITEM_MOD_INTELLECT_SHORT)]		= statsColors.intellect,
	[statstr:gsub('STAT', ITEM_MOD_INTELLECT_SHORT)]		= statsColors.intellect,

	[L[statstr]:gsub('STAT', ITEM_MOD_CRIT_RATING_SHORT)]		= statsColors.critical,
	[statstr:gsub('STAT', ITEM_MOD_CRIT_RATING_SHORT)]			= statsColors.critical,
	[L[statstr]:gsub('STAT', ITEM_MOD_HASTE_RATING_SHORT)]		= statsColors.haste,
	[statstr:gsub('STAT', ITEM_MOD_HASTE_RATING_SHORT)]			= statsColors.haste,
	[L[statstr]:gsub('STAT', ITEM_MOD_MASTERY_RATING_SHORT)]	= statsColors.mastery,
	[statstr:gsub('STAT', ITEM_MOD_MASTERY_RATING_SHORT)]		= statsColors.mastery,
	[L[statstr]:gsub('STAT', ITEM_MOD_CR_MULTISTRIKE_SHORT)]	= statsColors.multistrike,
	[statstr:gsub('STAT', ITEM_MOD_CR_MULTISTRIKE_SHORT)]		= statsColors.multistrike,
	[L[statstr]:gsub('STAT', ITEM_MOD_VERSATILITY)]				= statsColors.versatility,
	[statstr:gsub('STAT', ITEM_MOD_VERSATILITY)]				= statsColors.versatility,

	[L[statstr]:gsub('STAT', ITEM_MOD_PARRY_RATING_SHORT)]		= statsColors.parry,
	[statstr:gsub('STAT', ITEM_MOD_PARRY_RATING_SHORT)]			= statsColors.parry,
	[L[statstr]:gsub('STAT', ITEM_MOD_DODGE_RATING_SHORT)]		= statsColors.dodge,
	[statstr:gsub('STAT', ITEM_MOD_DODGE_RATING_SHORT)]			= statsColors.dodge,
	[L[statstr]:gsub('STAT', ITEM_MOD_EXTRA_ARMOR_SHORT)]		= statsColors.bonusArmor,
	[statstr:gsub('STAT', ITEM_MOD_EXTRA_ARMOR_SHORT)]			= statsColors.bonusArmor,

	[L[statstr]:gsub('STAT', ITEM_MOD_SPIRIT_SHORT)]		= statsColors.spirit,
	[statstr:gsub('STAT', ITEM_MOD_SPIRIT_SHORT)]			= statsColors.spirit,

	[L[statstr]:gsub('STAT', ITEM_MOD_RESILIENCE_RATING_SHORT)]		= statsColors.resilience,
	[statstr:gsub('STAT', ITEM_MOD_RESILIENCE_RATING_SHORT)]		= statsColors.resilience,
	[L[statstr]:gsub('STAT', ITEM_MOD_PVP_POWER_SHORT)]				= statsColors.pvppower,
	[statstr:gsub('STAT', ITEM_MOD_PVP_POWER_SHORT)]				= statsColors.pvppower,

	[L[statstr]:gsub('STAT', ITEM_MOD_CR_AVOIDANCE_SHORT)]	= statsColors.avoidance,
	[statstr:gsub('STAT', ITEM_MOD_CR_AVOIDANCE_SHORT)]		= statsColors.avoidance,
	[L[statstr]:gsub('STAT', ITEM_MOD_CR_LIFESTEAL_SHORT)]	= statsColors.leech,
	[statstr:gsub('STAT', ITEM_MOD_CR_LIFESTEAL_SHORT)]		= statsColors.leech,
	[L[statstr]:gsub('STAT', ITEM_MOD_CR_SPEED_SHORT)]		= statsColors.speed,
	[statstr:gsub('STAT', ITEM_MOD_CR_SPEED_SHORT)]			= statsColors.speed,

	[L[statstr]:gsub('STAT', ITEM_MOD_SPELL_POWER_SHORT)]	= statsColors.spellPower,
	[statstr:gsub('STAT', ITEM_MOD_SPELL_POWER_SHORT)]		= statsColors.spellPower,

	[L[statstr]:gsub('STAT', ITEM_MOD_ATTACK_POWER_SHORT)]	= statsColors.attackPower,
	[statstr:gsub('STAT', ITEM_MOD_ATTACK_POWER_SHORT)]		= statsColors.attackPower,
	[L[statstr]:gsub('STAT', ITEM_MOD_HEALTH_REGEN_SHORT)]	= statsColors.hp5,
	[statstr:gsub('STAT', ITEM_MOD_HEALTH_REGEN_SHORT)]		= statsColors.hp5,

	[DAMAGE_TEMPLATE]	= statsColors.weaponDamage,
	[SPEED .. ' %.2f']	= statsColors.weaponSpeed,
	[ARMOR_TEMPLATE]	= statsColors.armor,

	[SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL:format('%c%d', STRING_SCHOOL_ARCANE)]	= statsColors.arcaneDamage, -- Wands
	[SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL:format('%c%d', STRING_SCHOOL_FIRE)]		= statsColors.fireDamage,
	[SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL:format('%c%d', STRING_SCHOOL_FROST)]	= statsColors.frostDamage,
	[SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL:format('%c%d', STRING_SCHOOL_NATURE)]	= statsColors.natureDamage,
	[SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL:format('%c%d', STRING_SCHOOL_SHADOW)]	= statsColors.shadowDamage,

	[DAMAGE_TEMPLATE_WITH_SCHOOL:format('%d', '%d', STRING_SCHOOL_ARCANE)]	= statsColors.arcaneDamage, -- Wands
	[DAMAGE_TEMPLATE_WITH_SCHOOL:format('%d', '%d', STRING_SCHOOL_FIRE)]	= statsColors.fireDamage,
	[DAMAGE_TEMPLATE_WITH_SCHOOL:format('%d', '%d', STRING_SCHOOL_FROST)]	= statsColors.frostDamage,
	[DAMAGE_TEMPLATE_WITH_SCHOOL:format('%d', '%d', STRING_SCHOOL_NATURE)]	= statsColors.natureDamage,
	[DAMAGE_TEMPLATE_WITH_SCHOOL:format('%d', '%d', STRING_SCHOOL_SHADOW)]	= statsColors.shadowDamage,

	[ITEM_RESIST_SINGLE:gsub('%%%d?%$?([cds])', '%%%1'):gsub('%%s', STRING_SCHOOL_ARCANE)]	= statsColors.arcaneResist,
	[ITEM_RESIST_SINGLE:gsub('%%%d?%$?([cds])', '%%%1'):gsub('%%s', STRING_SCHOOL_FIRE)]	= statsColors.fireResist,
	[ITEM_RESIST_SINGLE:gsub('%%%d?%$?([cds])', '%%%1'):gsub('%%s', STRING_SCHOOL_FROST)]	= statsColors.frostResist,
	[ITEM_RESIST_SINGLE:gsub('%%%d?%$?([cds])', '%%%1'):gsub('%%s', STRING_SCHOOL_NATURE)]	= statsColors.natureResist,
	[ITEM_RESIST_SINGLE:gsub('%%%d?%$?([cds])', '%%%1'):gsub('%%s', STRING_SCHOOL_SHADOW)]	= statsColors.shadowResist,
	[ITEM_RESIST_ALL]																		= statsColors.allResist,
}

function StatStain2_initialize()
	DEFAULT_CHAT_FRAME:AddMessage(AppFullName)
	StatStain2_initTransform()
	StatStain2_initTooltip()
end

local function convertMatch(str)
	str = str:gsub('([%.%(%)%%%+%-%*%?%[%]%^%$])', '%%%1')
	str = str:gsub('(%%%%s)', '%%%%f')
	str = str:gsub('(%%%%f)', '%%%%f')
	str = str:gsub('(%%%%d)', '[%%d,%%.]+')
	str = str:gsub('(%%%%%d+d)', '[%%d,%%.]+')
	str = str:gsub('(%%%%c)', '.')
	str = str:gsub('(%%%%%.?%d*f)', '%d+%%.?%%d*')
	return str
end

function StatStain2_initTransform()
	local new = {}
	for k, v in pairs(transforms) do
		new[convertMatch(k)] = v
	end
	transforms = new
end

function StatStain2_initTooltip()
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, tooltipData) StatStain2_modifyTooltip(tooltip) end)
end

local function parseTextColor(str)
	if str:len() ~= 8 then
		return 1.0, 1.0, 1.0, 1.0
	end
	local a, r, g, b = str:match('(%x%x)(%x%x)(%x%x)(%x%x)')
	return tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255, tonumber(a, 16) / 255
end

function StatStain2_modifyTooltip(tooltip)
	local regions = { tooltip:GetRegions() }
	local name = tooltip:GetName()
	for i = 4, #regions do -- Skip some non-stat lines (item name, item level, grade, ...)
		local sobj = regions[i]
		if sobj then
			local objectType = sobj:GetObjectType()
			if objectType == 'FontString' then
				local text = sobj:GetText()

				if text and text ~= '' then
					local noescape = text:match('^|cffffffff(.+)|r')
					local r, g, b = sobj:GetTextColor()
					if noescape then
						text = noescape
					end
					if noescape or (r > 0.95 and g > 0.95) or (r < 0.05 and g > 0.95) then
						local replaced = false
						-- TODO: mark string indices first, colorize later
						for k, v in pairs(transforms) do
							local new, matched = text:gsub(k, '|c' .. v .. '%0|r') -- TODO: "광역회피 +35"
							if matched > 0 then
								text = new
								replaced = true
							end
						end
						if replaced then
							sobj:SetText(text)
						end
					end
				end
			end
		end
	end

	tooltip:Show()
end

function StatStain2_onLoad()
	StatStain2_initialize()
end
