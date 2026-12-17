# Read only the two counters; copying data.leMinions would also copy the stored menu.
execute store result score #items leMinions.temp run data get entity @s data.leMinions.item_count
execute store result score #max_storage leMinions.temp run data get entity @s data.leMinions.max_storage
