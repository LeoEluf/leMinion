$execute unless items block ~ ~ ~ container.$(slot) * if score #export_empty leMinions.temp matches -1 run scoreboard players set #export_empty leMinions.temp $(slot)
$execute unless items block ~ ~ ~ container.$(slot) $(id) run return 0
$execute if data block ~ ~ ~ Items[{Slot:$(slot)b}].components run return 0
$execute store result score #export_existing leMinions.temp run data get block ~ ~ ~ Items[{Slot:$(slot)b}].count 1
execute if score #export_existing leMinions.temp matches 1..63 run function le_minions:minions/storage/export/prepare
