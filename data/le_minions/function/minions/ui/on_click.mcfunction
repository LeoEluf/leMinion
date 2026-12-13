execute unless entity @a[tag=this_player,distance=..10] run return run function le_minions:minions/ui/refresh
function le_minions:run_cmd with storage le_minions:ui in[0].components."minecraft:custom_data".leMinions

execute if entity @s[tag=leMinions.working] run function le_minions:minions/ui/refresh
tag @a[tag=this_player] remove this_player
