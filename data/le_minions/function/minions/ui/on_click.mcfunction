# Only a vanished button from the active mask can dispatch its stored command.
$execute unless data entity @s data.leMinions.ui{page:"$(menu_page)"} run return 0
$execute unless score @s leMinions.ui_revision matches $(revision) run return 0
$execute unless score @s leMinions.id matches $(minion_id) run return 0
$execute if data block ~ ~ ~ Items[{Slot:$(menu_slot)b}] run return 0
function le_minions:minions/ui/get_player with storage le_minions:ui click_button
scoreboard players set #inv_cached leMinions.temp -1
execute if entity @a[tag=this_player] run function le_minions:run_cmd with storage le_minions:ui click_button
tag @a[tag=this_player] remove this_player
