# A deposited real stack has no button token. In multiplayer it remains recoverable in its original slot.
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0
execute store result score #ui_players leMinions.temp if entity @a[distance=..10]
execute if score #ui_players leMinions.temp matches 2.. run data modify entity @s data.leMinions.ui.input_ambiguous set value 1b
execute if score #ui_players leMinions.temp matches 2.. run tellraw @a[distance=..10] {text:"Take back the items you placed. The minion could not identify who deposited them.",color:"yellow"}
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0

execute if score #ui_players leMinions.temp matches 1 run tag @p[distance=..10] add this_player
execute if entity @a[tag=this_player] if data entity @s data.leMinions.ui{page:"root"} run function le_minions:minions/ui/pages/root/models/upgrades/check

function le_minions:minions/ui/flush_input
function le_minions:minions/ui/refresh
tag @a[tag=this_player] remove this_player
