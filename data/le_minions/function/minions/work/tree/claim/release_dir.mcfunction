# Argument: dir. Kills this minion's claim display on that side only (its tag leMinions.tree_<dir>).
$execute as @e[type=block_display,tag=leMinions.tree_claim,tag=leMinions.tree_$(dir),distance=..6] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
return 1
