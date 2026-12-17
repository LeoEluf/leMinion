# The only slot layout; models below replace or prepend active controls.
function le_minions:minions/ui/pages/default_page

#Storage
function le_minions:minions/ui/pages/root/models/upgrades/storage/check {slot:"1"}
function le_minions:minions/ui/pages/root/models/upgrades/storage/check {slot:"2"}

#Fuel
function le_minions:minions/ui/pages/root/models/upgrades/fuel/check {slot:"10"}
function le_minions:minions/ui/pages/root/models/upgrades/fuel/check {slot:"11"}

#Upgrades
data modify storage le_minions:ui mask[{Slot:19b}] set value {Slot:19b,id:"minecraft:stick",components:{"minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:item_name":"§aUpgrade slot","minecraft:lore":["§7Coming soon"],"item_model":"minecraft:green_stained_glass_pane"}}
data modify storage le_minions:ui mask[{Slot:20b}] set value {Slot:20b,id:"minecraft:stick",components:{"minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:item_name":"§aUpgrade slot","minecraft:lore":["§7Coming soon"],"item_model":"minecraft:green_stained_glass_pane"}}

#Head
data modify storage le_minions:ui mask[{Slot:5b}] set value {Slot:5b,id:"stick",components:{"item_model":"player_head","minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:item_name":"§bMinion"}}
data modify storage le_minions:ui head.efficiency set from entity @s data.leMinions.efficiency
data modify storage le_minions:ui head.max_storage set from entity @s data.leMinions.max_storage
data modify storage le_minions:ui head.name set from entity @s data.leMinions.stats.name
data modify storage le_minions:ui head.layout set from entity @s data.leMinions.stats.layout
execute store result score #time_action leMinions.temp run data get entity @s data.leMinions.time_action 10
scoreboard players operation #time_action leMinions.temp /= #20 leMinions.temp
execute store result storage le_minions:ui head.time_action float 0.1 run scoreboard players get #time_action leMinions.temp
data modify storage le_minions:ui head.time_action_txt set string storage le_minions:ui head.time_action 0 -1
function le_minions:minions/ui/pages/root/models/minion_head/init with storage le_minions:ui head

#Power (slot 6): ON/OFF button with the status lines
function le_minions:minions/ui/pages/root/models/power/button

#Planting side (wood minions only; slot 23 is a filler icon for the other types)
execute if data entity @s data.leMinions{type:"4"} run function le_minions:minions/ui/pages/root/models/tree/side

#Items Display
data modify storage le_minions:ui mask[{Slot:13b}] set value {Slot:13b,id:"stick",components:{"minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:tooltip_display":{hide_tooltip:true},"item_model":"minecraft:white_stained_glass_pane"}}
data modify storage le_minions:ui mask[{Slot:14b}] set value {Slot:14b,id:"stick",components:{"minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:tooltip_display":{hide_tooltip:true},"item_model":"minecraft:white_stained_glass_pane"}}
data modify storage le_minions:ui mask[{Slot:15b}] set value {Slot:15b,id:"stick",components:{"minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:tooltip_display":{hide_tooltip:true},"item_model":"minecraft:white_stained_glass_pane"}}
function le_minions:minions/ui/pages/root/models/items_display/start

#Storage Management
function le_minions:minions/ui/pages/root/models/storage_management/storage_controls

#Storage Summary
data modify storage le_minions:ui stock_summary set value {used:0,capacity:64}
data modify storage le_minions:ui stock_summary.used set from entity @s data.leMinions.item_count
data modify storage le_minions:ui stock_summary.capacity set from entity @s data.leMinions.max_storage
execute store result score #summary_free leMinions.temp run data get storage le_minions:ui stock_summary.capacity 1
execute store result score #summary_used leMinions.temp run data get storage le_minions:ui stock_summary.used 1
scoreboard players operation #summary_free leMinions.temp -= #summary_used leMinions.temp
execute if score #summary_free leMinions.temp matches ..0 run scoreboard players set #summary_free leMinions.temp 0
execute store result storage le_minions:ui stock_summary.free int 1 run scoreboard players get #summary_free leMinions.temp
function le_minions:minions/ui/pages/root/models/storage_management/summary with storage le_minions:ui stock_summary
function le_minions:minions/ui/pages/root/models/storage_management/progress
data remove storage le_minions:ui stock_summary

#Remove Minion
data modify storage le_minions:ui mask[{Slot:26b}] set value {Slot:26b,id:"stick",components:{"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/remove/start"}},"item_model":"bedrock","minecraft:item_name":"§cPickup Minion","minecraft:lore":["§7Returns the minion and its contents.","","§e| Click to pickup"]}}