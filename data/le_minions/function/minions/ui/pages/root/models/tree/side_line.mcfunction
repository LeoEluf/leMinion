# Arguments: side (key in data.leMinions.trees) and name (shown).
$execute unless data entity @s data.leMinions.trees.$(side) run return run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7$(name): §bwaiting to plant§r'
$execute if data entity @s data.leMinions.trees.$(side){state:"sapling"} run return run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7$(name): §bsapling growing§r'
$data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7$(name): §bharvesting logs§r'
