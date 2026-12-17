# Executor: wood minion marker (type 4) at its own position. Caller: work/start, once per finished timer.
# Cycle in data.leMinions.tree: absent = free, "sapling" = artificial sapling (block_display), "tree" = real logs and leaves.
# wood.dir "all" (all positions): one cycle per side, parked in data.leMinions.trees.<side> between actions (work/tree/all/).
# Restart the timer first, as get_grid/end does for the grid types, so a paused step waits a full interval.
function le_minions:minions/work/finish
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute unless data entity @s data.leMinions.wood.dir run data modify entity @s data.leMinions.wood set value {dir:"north"}

execute if data entity @s data.leMinions.wood{dir:"all"} run return run function le_minions:minions/work/tree/all/start
# Single side: cycles parked by the all-positions mode finish first, the chosen side before the others.
execute unless data entity @s data.leMinions.tree if function le_minions:minions/work/tree/parked run function le_minions:minions/work/tree/all/unpark_single with entity @s data.leMinions.wood
data modify storage le_minions:stats tree_want set from entity @s data.leMinions.wood.dir
return run function le_minions:minions/work/tree/run
