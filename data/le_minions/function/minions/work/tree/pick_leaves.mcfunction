# Executor: wood minion marker whose catalog copy has leaves_pick (poplar: orange, red or yellow leaves).
# Draws one entry for this cycle into tree_args.leaves; plant_at records it, so the whole cycle uses the same block.
scoreboard players set #tree_pick leMinions.temp 0
execute store result score #tree_pick_max leMinions.temp run data get entity @s data.leMinions.stats.leaves_pick
scoreboard players remove #tree_pick_max leMinions.temp 1
execute store result storage le_minions:stats tree_pick.max int 1 run scoreboard players get #tree_pick_max leMinions.temp
execute store result storage le_minions:stats tree_pick.i int 1 run function le_minions:minions/work/tree/pick_roll with storage le_minions:stats tree_pick
function le_minions:minions/work/tree/pick_apply with storage le_minions:stats tree_pick
data remove storage le_minions:stats tree_pick
