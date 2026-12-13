# Never replace real stacks with a menu mask.
function le_minions:minions/ui/read_input
execute if data storage le_minions:ui in[0] run return fail

data modify storage le_minions:ui mask set from storage le_minions:ui current
function le_minions:minions/ui/get_mask with entity @s data.leMinions.ui
data modify storage le_minions:ui current set from storage le_minions:ui mask
function le_minions:minions/ui/load_page
tag @s remove leMinions.ui_dirty
