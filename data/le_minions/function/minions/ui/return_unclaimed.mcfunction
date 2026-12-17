function le_minions:minions/ui/read_input
execute unless data storage le_minions:ui in[0] run data remove entity @s data.leMinions.ui.input_ambiguous
execute unless data storage le_minions:ui in[0] run tag @s remove leMinions.ui_ambiguous
execute unless data storage le_minions:ui in[0] run return 1
execute if data entity @s data.leMinions.ui.input_ambiguous run return fail
tag @a[tag=this_player] remove this_player
tag @s add leMinions.ui_dirty
return run function le_minions:minions/ui/flush_input
