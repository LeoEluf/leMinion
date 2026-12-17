tag @a[tag=this_player] remove this_player
function le_minions:minions/ui/read_input
execute if data storage le_minions:ui in[0] run return run function le_minions:minions/ui/on_input
data remove entity @s data.leMinions.ui.input_ambiguous
tag @s remove leMinions.ui_ambiguous

# Read candidate buttons from the committed mask without writing a probe into the barrel.
data modify storage le_minions:ui click_queue set from storage le_minions:ui previous
function le_minions:minions/ui/click_loop
execute if entity @s[tag=leMinions.working] run function le_minions:minions/ui/refresh
