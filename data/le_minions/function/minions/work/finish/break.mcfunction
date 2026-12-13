#$particle cloud ~$(x) ~1 ~$(z) 0 0 0 0 10 normal

#remove block
$execute unless block ~$(x) ~$(y) ~$(z) $(block) run return 0
$execute store success score #block_changed leMinions.temp run setblock ~$(x) ~$(y) ~$(z) air
execute unless score #block_changed leMinions.temp matches 1 run return 0

#update item count
execute store result score #items leMinions.temp run data get entity @s data.leMinions.item_count
$scoreboard players add #items leMinions.temp $(count)
execute store result entity @s data.leMinions.item_count int 1 run scoreboard players get #items leMinions.temp

scoreboard players reset @s leMinions.capacity

#refresh ui
execute if data entity @s data.leMinions.ui{page: "items"} positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
