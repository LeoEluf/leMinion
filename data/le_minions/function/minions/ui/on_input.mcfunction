# A player can insert an item without taking a menu icon.
execute unless entity @a[tag=this_player] store result score #ui_players leMinions.temp if entity @a[distance=..10]
execute unless entity @a[tag=this_player] if score #ui_players leMinions.temp matches 1 run tag @p[distance=..10] add this_player

execute if entity @a[tag=this_player] if data entity @s data.leMinions.ui{page:"root"} run function le_minions:minions/ui/models/root/check

function le_minions:minions/ui/return
function le_minions:minions/ui/refresh
tag @a[tag=this_player] remove this_player
