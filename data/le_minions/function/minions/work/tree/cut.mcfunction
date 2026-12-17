# Executor: wood minion marker. tree_args.next is a height where find_log saw a log in this same tick.
# Credit follows the confirmed removal, never the other way around.
scoreboard players set #tree_cut leMinions.temp 0
$execute positioned ~$(x) ~$(next) ~$(z) if block ~ ~ ~ $(log_test) store success score #tree_cut leMinions.temp run setblock ~ ~ ~ minecraft:air
execute unless score #tree_cut leMinions.temp matches 1 run return 0
$particle minecraft:block{block_state:"$(log_test)"} ~$(x) ~$(next).5 ~$(z) 0.3 0.3 0.3 0 20 normal
function le_minions:minions/storage/reward

# The next search starts one block lower; after the bottom log the cycle ends.
scoreboard players remove #tree_next leMinions.temp 1
execute store result entity @s data.leMinions.tree.next int 1 run scoreboard players get #tree_next leMinions.temp
function le_minions:minions/work/tree/clear_wait
$function le_minions:minions/work/tree/feedback {sound:"tree_chop",animation:"break",x:$(x),y:$(next),z:$(z)}
# After the bottom log the minion also harvests this cycle's leaves: saplings to the stock, other drops on the ground.
$execute if score #tree_next leMinions.temp matches ..-1 positioned ~$(x) ~ ~$(z) run function le_minions:minions/work/tree/leaves/harvest with storage le_minions:stats tree_args
execute if score #tree_next leMinions.temp matches ..-1 run function le_minions:minions/work/tree/end_cycle
return 1
