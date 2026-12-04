// Level-Up Roll Icons - preload / registration
// In the level-up window, marks each stat's roll: an arrow for the best possible roll, a cross for the worst one,
// a star for a roll above the normal best (Gambler's lucky 6). Replaces View Potential (no projections).

::LevelUpRolls <- {
	ID = "mod_level_up_rolls",
	Name = "Level-Up Roll Icons",
	Version = "1.0.2"	// keep in sync with the GitHub release tag
};

::LevelUpRolls.HooksMod <- ::Hooks.register(::LevelUpRolls.ID, ::LevelUpRolls.Version, ::LevelUpRolls.Name);
::LevelUpRolls.HooksMod.conflictWith("mod_viewPotential");	// the mod it replaces: both would draw icons on the same buttons

// After the mods that change level-up rolls (ignored when they are not installed): the ranges are read when a
// level-up is shown, so the order only matters for the hook on getAttributeLevelUpValues
::LevelUpRolls.HooksMod.queue([">mod_reforged", ">mod_ONB", ">backgroundBonuses"], function() {
	::include("level_up_rolls/rolls.nut");
	::include("level_up_rolls/player.nut");
	::Hooks.registerJS("ui/mods/mod_level_up_rolls/level_up_rolls.js");
	::Hooks.registerCSS("ui/mods/mod_level_up_rolls/level_up_rolls.css");
});
