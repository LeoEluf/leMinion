# Argument: dir of data.leMinions.tree. Moves it to data.leMinions.trees.<dir> unless that side already has a cycle.
$execute if data entity @s data.leMinions.trees.$(dir) run return fail
$data modify entity @s data.leMinions.trees.$(dir) set from entity @s data.leMinions.tree
data remove entity @s data.leMinions.tree
return 1
