# Arguments: id, slot, kind. A catalog id that does not exist leaves the entry as it was.
$execute unless data storage le_minions:stats upgrades.$(kind)."$(id)" run return 0
$data modify entity @s data.leMinions.ui.upgrades.$(slot) merge from storage le_minions:stats upgrades.$(kind)."$(id)"
return 1
