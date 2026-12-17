# Argument: dir. Moves data.leMinions.trees.<dir> to data.leMinions.tree.
$data modify entity @s data.leMinions.tree set from entity @s data.leMinions.trees.$(dir)
$data remove entity @s data.leMinions.trees.$(dir)
execute unless function le_minions:minions/work/tree/parked run data remove entity @s data.leMinions.trees
return 1
