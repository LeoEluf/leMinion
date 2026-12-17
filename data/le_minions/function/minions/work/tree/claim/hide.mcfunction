# Executor: wood minion marker whose tree now exists. Argument: dir (side of the cycle). The claim stays, but shows nothing.
$execute as @e[type=block_display,tag=leMinions.tree_claim,tag=leMinions.tree_$(dir),distance=..6] if score @s leMinions.id = #minion_id leMinions.temp run data merge entity @s {block_state:"minecraft:air"}
