# Executor: wood minion marker; #minion_id holds its ID; tree_args.dir is the side of this cycle. Releases the claim and forgets the cycle.
# Blocks are left as they are: remaining non-persistent leaves decay by themselves once no log supports them.
function le_minions:minions/work/tree/claim/release_own
data remove entity @s data.leMinions.tree
tag @s add leMinions.ui_dirty
return 0
