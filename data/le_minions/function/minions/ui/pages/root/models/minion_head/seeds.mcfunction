data modify storage le_minions:ui head_item.components."minecraft:custom_data".leMinions.cmd set value "function le_minions:minions/ui/action/toggle_seeds"
execute unless data entity @s data.leMinions{ignore_seeds:1b} run data modify storage le_minions:ui head_item.components.lore append value '§aSeeds: ON §e| Click to toggle§r'
execute if data entity @s data.leMinions{ignore_seeds:1b} run data modify storage le_minions:ui head_item.components.lore append value '§cSeeds: OFF §e| Click to toggle§r'
