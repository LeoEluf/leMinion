# Executor: wood minion marker in the sapling stage. Arguments: storage le_minions:stats tree_args.
# Growth follows only the minion timer: one stage per work action, grow_actions stages in total.
data modify storage le_minions:stats tree_args.block set from storage le_minions:stats tree_args.sapling
data modify storage le_minions:stats tree_args merge value {scale:"0.6",shift:"0.2"}
execute unless data entity @s data.leMinions.tree{stage:0} run data modify storage le_minions:stats tree_args merge value {scale:"0.85",shift:"0.075"}
function le_minions:minions/work/tree/claim/ensure with storage le_minions:stats tree_args

$scoreboard players set #tree_stage leMinions.temp $(stage)
scoreboard players add #tree_stage leMinions.temp 1
scoreboard players set #tree_grow leMinions.temp 2
execute if data entity @s data.leMinions.stats.grow_actions store result score #tree_grow leMinions.temp run data get entity @s data.leMinions.stats.grow_actions 1
execute if score #tree_stage leMinions.temp >= #tree_grow leMinions.temp run return run function le_minions:minions/work/tree/grow with storage le_minions:stats tree_args

execute store result entity @s data.leMinions.tree.stage int 1 run scoreboard players get #tree_stage leMinions.temp
function le_minions:minions/work/tree/claim/grow_display with storage le_minions:stats tree_args
function le_minions:minions/work/tree/clear_wait
$return run function le_minions:minions/work/tree/feedback {sound:"tree_plant",animation:"place",x:$(x),y:0,z:$(z)}
