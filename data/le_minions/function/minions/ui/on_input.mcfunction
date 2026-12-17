# A deposited real stack has no button token. In multiplayer it remains recoverable in its original slot.
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0
# Candidates are the players whose own block_interaction_range reaches this barrel.
function le_minions:player/reach/tag_reachers
execute store result score #ui_players leMinions.temp if entity @a[tag=leMinions.reacher]
execute if score #ui_players leMinions.temp matches 2.. run data modify entity @s data.leMinions.ui.input_ambiguous set value 1b
execute if score #ui_players leMinions.temp matches 2.. run tag @s add leMinions.ui_ambiguous
execute if score #ui_players leMinions.temp matches 2.. run tellraw @a[tag=leMinions.reacher] {text:"Take back the items you placed. The minion could not identify who deposited them.",color:"yellow"}
execute if score #ui_players leMinions.temp matches 1 run tag @a[tag=leMinions.reacher] add this_player
tag @a[tag=leMinions.reacher] remove leMinions.reacher
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0

execute if entity @a[tag=this_player] if data entity @s data.leMinions.ui{page:"root"} run function le_minions:minions/ui/pages/root/models/upgrades/check

function le_minions:minions/ui/flush_input
function le_minions:minions/ui/refresh
tag @a[tag=this_player] remove this_player
