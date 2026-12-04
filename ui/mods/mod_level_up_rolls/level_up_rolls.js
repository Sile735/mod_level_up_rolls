// Level-Up Roll Icons: draws the icon chosen in Squirrel (LUR_Icons in the level-up data) on each stat's "+" button
// of the level-up window.
var LevelUpRolls = {
	Icons: {
		best: "ui/icons/level.png",		// arrow: the best possible roll
		worst: "ui/icons/cancel.png",	// cross: the worst possible roll
		above: "ui/icons/special.png"	// star: above the normal best (Gambler's lucky 6)
	}
};

LevelUpRolls.createLevelUpDialogContentRow = CharacterScreenLeftPanelHeaderModule.prototype.createLevelUpDialogContentRow;
CharacterScreenLeftPanelHeaderModule.prototype.createLevelUpDialogContentRow = function (_definitions, _parentDiv, _data, _stats)
{
	LevelUpRolls.createLevelUpDialogContentRow.call(this, _definitions, _parentDiv, _data, _stats);
	var icons = (_data !== null && _data !== undefined) ? _data.LUR_Icons : null;
	if (icons === null || icons === undefined)
	{
		return;
	}
	$.each(_definitions, function (_key, _value)
	{
		var icon = icons[_value.StatValueIdentifier];
		if (icon in LevelUpRolls.Icons && _value.Button !== null)
		{
			_value.Button.append($('<img class="lur-roll-icon" src="' + Path.GFX + LevelUpRolls.Icons[icon] + '"/>'));
		}
	});
};
