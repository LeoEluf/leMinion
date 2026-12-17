# Executor: wood minion marker in the tree stage. Arguments: storage le_minions:stats tree_args.
# One log per action, from the top down, only at the column registered for this cycle.
function le_minions:minions/work/tree/claim/ensure with storage le_minions:stats tree_args
# Storage full: stop before removing a log that could not be stored (same guard as work/finish/break).
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return 0

# Highest remaining registered log (searched in the trunk column, not the marker column) at or below "next". Cells that are no longer a log are skipped, never touched.
$scoreboard players set #tree_next leMinions.temp $(next)
scoreboard players set #tree_found leMinions.temp 0
$execute if score #tree_next leMinions.temp matches 0.. positioned ~$(x) ~ ~$(z) store result score #tree_found leMinions.temp run function le_minions:minions/work/tree/find_log with storage le_minions:stats tree_args
# Nothing left to harvest (the player took the rest): end the cycle without any reward.
execute unless score #tree_found leMinions.temp matches 1 run return run function le_minions:minions/work/tree/end_cycle

execute store result storage le_minions:stats tree_args.next int 1 run scoreboard players get #tree_next leMinions.temp
return run function le_minions:minions/work/tree/cut with storage le_minions:stats tree_args
