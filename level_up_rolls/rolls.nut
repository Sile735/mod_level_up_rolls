// Which icon a level-up roll gets, from the roll ranges the game actually uses (::Const.AttributesLevelUp, which
// other mods may change, e.g. Okrane's Nutty Balance gives Hitpoints 3-5).

// The key of each attribute's roll in the level-up data (player.getAttributeLevelUpValues)
::LevelUpRolls.IncreaseKeys <- [];
::LevelUpRolls.IncreaseKeys.resize(::Const.Attributes.COUNT);
::LevelUpRolls.IncreaseKeys[::Const.Attributes.Hitpoints] = "hitpointsIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.Bravery] = "braveryIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.Fatigue] = "fatigueIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.Initiative] = "initiativeIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.MeleeSkill] = "meleeSkillIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.RangedSkill] = "rangeSkillIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.MeleeDefense] = "meleeDefenseIncrease";
::LevelUpRolls.IncreaseKeys[::Const.Attributes.RangedDefense] = "rangeDefenseIncrease";

// Lowest and highest normal roll of an attribute with the given stars (the base game's rule: each star raises the
// lowest roll by 1, up to 2; three stars also raise the highest roll by 1).
// Reforged moves half of the two-star rolls 1 up or down, so those can be 1 lower or higher than the fixed roll.
::LevelUpRolls.getRange <- function( _attribute, _stars )
{
	local range = ::Const.AttributesLevelUp[_attribute];
	local lo = range.Min + ::Math.min(_stars, 2);
	local hi = range.Max + (_stars == 3 ? 1 : 0);
	if (_stars == 2 && ::Hooks.hasMod("mod_reforged"))
	{
		lo = ::Math.min(lo, hi) - 1;
		hi = hi + 1;
	}
	return { Lo = lo, Hi = hi };
}

// "above": better than any normal roll (Gambler's lucky 6), "best": the highest normal roll, "worst": the lowest
// (or below it, e.g. Gambler's unlucky 1), null: in between, or a stat whose roll is always the same
::LevelUpRolls.getIcon <- function( _attribute, _stars, _value )
{
	local range = this.getRange(_attribute, _stars);
	if (_value > range.Hi)
		return "above";
	if (_value < range.Lo)
		return "worst";
	if (range.Lo >= range.Hi)
		return null;
	if (_value == range.Hi)
		return "best";
	if (_value == range.Lo)
		return "worst";
	return null;
}
