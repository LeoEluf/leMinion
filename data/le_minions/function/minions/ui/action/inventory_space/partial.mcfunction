execute store result score #inv_stack leMinions.temp run data get storage le_minions:ui inv_scan[0].count 1
execute if score #inv_stack leMinions.temp matches 64.. run return 0
scoreboard players set #inv_room leMinions.temp 64
scoreboard players operation #inv_room leMinions.temp -= #inv_stack leMinions.temp
scoreboard players operation #inv_partial leMinions.temp += #inv_room leMinions.temp
