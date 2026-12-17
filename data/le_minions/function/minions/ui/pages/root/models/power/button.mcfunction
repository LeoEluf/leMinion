# Executor: minion marker building the root mask. Slot 6, next to the minion head (slot 5).
# The status lines that used to sit in the head lore are shown here.
execute unless entity @s[tag=leMinions.power_off] run data modify storage le_minions:ui mask[{Slot:6b}] set value {Slot:6b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:lime_dye","minecraft:item_name":'§aMinion: ON§r',"minecraft:lore":[],"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/toggle_power"}}}}
execute if entity @s[tag=leMinions.power_off] run data modify storage le_minions:ui mask[{Slot:6b}] set value {Slot:6b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:red_dye","minecraft:item_name":'§cMinion: OFF§r',"minecraft:lore":[],"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/toggle_power"}}}}

execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/ui/pages/root/models/power/off_lore
function le_minions:minions/ui/pages/root/models/power/status
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value ''
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7Turning it off stops production, tree growth, harvest, chest export and work sounds and animations.'
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7The menu, collecting and pickup keep working.'
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value ''
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§e| Click to turn off§r'
