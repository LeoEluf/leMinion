# Executor: minion marker that is turned on. One status line, in the order the old head lore used.
execute if data entity @s data.leMinions.display.storage_full run return run data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7Status: §cstopped, storage full§r'
execute if data entity @s data.leMinions.display.space run return run data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7Status: §ewaiting for work space§r'
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/ui/pages/root/models/power/status_wait with entity @s data.leMinions.display.tree_wait
execute unless entity @s[tag=leMinions.working] run return run data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7Status: §cpaused§r'
data modify storage le_minions:ui mask[{Slot:6b}].components."minecraft:lore" append value '§7Status: §aworking§r'
