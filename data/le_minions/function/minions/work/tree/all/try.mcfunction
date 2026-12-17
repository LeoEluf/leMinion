# Executor: wood minion marker in all-positions mode. Argument: next (the side to try). #tree_try counts tries in this action.
scoreboard players add #tree_try leMinions.temp 1
$data modify storage le_minions:stats tree_want set value "$(next)"
data remove entity @s data.leMinions.tree
$execute if data entity @s data.leMinions.trees.$(next) run data modify entity @s data.leMinions.tree set from entity @s data.leMinions.trees.$(next)
scoreboard players set #tree_done leMinions.temp 0
execute store result score #tree_done leMinions.temp run function le_minions:minions/work/tree/run
# Park the cycle back under its side (or forget the side when its cycle ended).
$execute if data entity @s data.leMinions.tree run data modify entity @s data.leMinions.trees.$(next) set from entity @s data.leMinions.tree
$execute unless data entity @s data.leMinions.tree run data remove entity @s data.leMinions.trees.$(next)
data remove entity @s data.leMinions.tree
execute unless function le_minions:minions/work/tree/parked run data remove entity @s data.leMinions.trees
$function le_minions:minions/work/tree/all/advance {side:"$(next)"}
execute if score #tree_done leMinions.temp matches 1.. run return 1
execute if score #tree_try leMinions.temp matches 4.. run return 0
return run function le_minions:minions/work/tree/all/try with entity @s data.leMinions.wood
