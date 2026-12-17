# Executor: wood minion marker in all-positions mode (wood.dir "all"); #minion_id holds its ID. Caller: work/tree/start.
# Each side (north, east, south, west) keeps its own cycle in data.leMinions.trees.<side>. One action works one side:
# starting at wood.next, the sides are tried in button order until one does something (at most 4 tries); wood.next
# then points to the side after it, so the sides alternate. A side that only waits does not use up the action.
# A cycle started in single-side mode is parked under its own side first (nothing is moved or replaced).
execute if data entity @s data.leMinions.tree.dir run function le_minions:minions/work/tree/all/park_current with entity @s data.leMinions.tree
# A cycle that could not be parked (unexpected) is finished on its own, as in single-side mode.
execute if data entity @s data.leMinions.tree run data modify storage le_minions:stats tree_want set from entity @s data.leMinions.tree.dir
execute if data entity @s data.leMinions.tree run return run function le_minions:minions/work/tree/run
execute unless data entity @s data.leMinions.wood.next run data modify entity @s data.leMinions.wood.next set value "north"
scoreboard players set #tree_try leMinions.temp 0
return run function le_minions:minions/work/tree/all/try with entity @s data.leMinions.wood
