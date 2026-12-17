# Executor: wood minion marker after a step succeeded. Removes a pause message, if any.
execute unless data entity @s data.leMinions.display.tree_wait run return 0
data remove entity @s data.leMinions.display.tree_wait
function le_minions:minions/display/reset
function le_minions:minions/animation/reset
tag @s add leMinions.ui_dirty
return 0
