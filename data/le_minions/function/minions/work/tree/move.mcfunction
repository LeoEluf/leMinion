# Executor: wood minion marker in single-side mode. Cancels a sapling-stage cycle only; never called while real blocks exist.
function le_minions:minions/work/tree/claim/release_own
data remove entity @s data.leMinions.tree
data modify storage le_minions:stats tree_args set value {}
data modify storage le_minions:stats tree_args.want set from entity @s data.leMinions.wood.dir
data modify storage le_minions:stats tree_args.sapling set from entity @s data.leMinions.stats.sapling
data modify storage le_minions:stats tree_args.log set from entity @s data.leMinions.stats.log
data modify storage le_minions:stats tree_args.log_test set from entity @s data.leMinions.stats.log_test
data modify storage le_minions:stats tree_args.leaves set from entity @s data.leMinions.stats.leaves
tag @s add leMinions.ui_dirty
return run function le_minions:minions/work/tree/plant
