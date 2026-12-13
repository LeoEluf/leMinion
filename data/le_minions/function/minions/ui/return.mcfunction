execute unless data storage le_minions:ui in[0] run return 1
execute if entity @p[tag=this_player,distance=..10] at @p[tag=this_player,distance=..10] run return run function le_minions:minions/ui/drop_input
execute positioned ~ ~1 ~ run return run function le_minions:minions/ui/drop_input
