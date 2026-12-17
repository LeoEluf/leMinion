# Click hint at the end of the slot 23 lore; clears the temporary model storage.
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value ''
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e| Click to change the side§r'
data remove storage le_minions:ui tree_side
