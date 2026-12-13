# Create item
$data merge storage le_minions:ui {head_item:{Slot:5b, id:"stick",count:1,components:{"item_model":"player_head","minecraft:custom_data":{leMinions:{empty:1b}},"lore":[$(layout),'','§7Time For Action: §b$(time_action_txt)s§r','§7Max Storage: §b$(max_storage)/960§r']}}}
data modify storage le_minions:ui head_item.components.profile set from entity @s data.leMinions.stats.profile
$data modify storage le_minions:ui head_item.components.item_name set value '§b$(name) Minion§r'

$execute if data entity @s data.leMinions.efficiency unless data entity @s data.leMinions{efficiency:0} run data modify storage le_minions:ui head_item.components.lore[-2] set value '§7Time For Action: §b$(time_action_txt)s (-$(efficiency)%)§r'

# Present only status values that actually exist on this minion.
execute if data entity @s data.leMinions.stats.level run data modify storage le_minions:ui head_item.components.lore append value '§7Level: §b?'
execute if data entity @s data.leMinions.stats.level store result score #head_level leMinions.temp run data get entity @s data.leMinions.stats.level 1
execute if data entity @s data.leMinions.stats.level store result storage le_minions:ui head.level int 1 run scoreboard players get #head_level leMinions.temp
execute if data entity @s data.leMinions.stats.level run function le_minions:minions/ui/pages/root/models/minion_head/head_level with storage le_minions:ui head
execute if data entity @s data.leMinions.display.storage_full run data modify storage le_minions:ui head_item.components.lore append value '§cStopped: storage full§r'
execute unless data entity @s data.leMinions.display.storage_full if data entity @s data.leMinions.display.space run data modify storage le_minions:ui head_item.components.lore append value '§eWaiting for work space§r'
execute unless data entity @s data.leMinions.display.storage_full unless data entity @s data.leMinions.display.space if entity @s[tag=leMinions.working] run data modify storage le_minions:ui head_item.components.lore append value '§aStatus: working§r'
execute unless entity @s[tag=leMinions.working] run data modify storage le_minions:ui head_item.components.lore append value '§cStatus: paused§r'

# Seed control only for crops with a distinct seed resource.
execute if data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/minion_head/seeds
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/minion_head/seeds

# Set item
data modify storage le_minions:ui mask[{Slot:5b}] set from storage le_minions:ui head_item

# Clean up
data remove storage le_minions:ui head
data remove storage le_minions:ui head_item
scoreboard players reset #time_action leMinions.temp