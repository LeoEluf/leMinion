# pages/root/models/storage_progress_line.mcfunction
$data modify storage le_minions:ui mask[{Slot:24b}].components."minecraft:lore" insert 1 value '$(color)$(filled)§8$(empty)  $(color)$(percent)%§r'