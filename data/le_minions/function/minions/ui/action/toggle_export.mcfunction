execute if data entity @s data.leMinions{export_stock:1b} run execute as @p[tag=this_player] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5 1
execute if data entity @s data.leMinions{export_stock:1b} run tag @s remove leMinions.export
execute if data entity @s data.leMinions{export_stock:1b} run return run data remove entity @s data.leMinions.export_stock

execute as @p[tag=this_player] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1 1
data modify entity @s data.leMinions.export_stock set value 1b
tag @s add leMinions.export
