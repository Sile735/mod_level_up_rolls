// The level-up data sent to the level-up window gets one icon per stat (LUR_Icons, keyed like the rolls).
// Past level 11 (veterans) every stat gets a fixed +1: no icons then. The base game fills the empty roll lists with
// those +1s inside getAttributeLevelUpValues, so a veteran level-up is recognized by the lists being empty before it.
::LevelUpRolls.HooksMod.hook("scripts/entity/tactical/player", function(q) {
	q.getAttributeLevelUpValues = @(__original) { function getAttributeLevelUpValues()
	{
		local isVeteran = this.m.Attributes.len() == 0 || this.m.Attributes[0].len() == 0;
		local ret = __original();

		local icons = {};
		if (!isVeteran)
		{
			local talents = this.getTalents();
			foreach (attribute, key in ::LevelUpRolls.IncreaseKeys)
			{
				if (key in ret)
					icons[key] <- ::LevelUpRolls.getIcon(attribute, attribute < talents.len() ? talents[attribute] : 0, ret[key]);
			}
		}
		ret.LUR_Icons <- icons;
		return ret;
	}}.getAttributeLevelUpValues;
});
