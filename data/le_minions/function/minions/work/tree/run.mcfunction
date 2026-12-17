# Executor: wood minion marker; #minion_id holds its ID. Callers: work/tree/start (one side) and work/tree/all/try.
# Input: data.leMinions.tree (the cycle of this action, if any) and storage le_minions:stats tree_want (side for a new tree).
# Returns 1 when the action did something (plant, grow stage, tree, cut) and 0 when it only waited.
# Arguments for this action only: the registered cycle plus the block names from the marker's catalog copy.
data modify storage le_minions:stats tree_args set value {}
data modify storage le_minions:stats tree_args.want set from storage le_minions:stats tree_want
execute if data entity @s data.leMinions.tree run data modify storage le_minions:stats tree_args merge from entity @s data.leMinions.tree
data modify storage le_minions:stats tree_args.sapling set from entity @s data.leMinions.stats.sapling
data modify storage le_minions:stats tree_args.log set from entity @s data.leMinions.stats.log
data modify storage le_minions:stats tree_args.log_test set from entity @s data.leMinions.stats.log_test
data modify storage le_minions:stats tree_args.leaves set from entity @s data.leMinions.stats.leaves
# The leaf block drawn for this cycle (poplar) wins over the catalog default. Cycles from before 2026-12-15 17:30 have none.
execute if data entity @s data.leMinions.tree.leaves run data modify storage le_minions:stats tree_args.leaves set from entity @s data.leMinions.tree.leaves

execute unless data entity @s data.leMinions.tree run return run function le_minions:minions/work/tree/plant
execute if data entity @s data.leMinions.tree{state:"sapling"} run return run function le_minions:minions/work/tree/sapling with storage le_minions:stats tree_args
execute if data entity @s data.leMinions.tree{state:"tree"} run return run function le_minions:minions/work/tree/chop with storage le_minions:stats tree_args
# Unknown state: release this minion's claim; the next action starts a clean cycle. No block is touched.
return run function le_minions:minions/work/tree/end_cycle
