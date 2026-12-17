execute as @p[tag=this_player] at @s run playsound minecraft:block.ender_chest.open master @s ~ ~ ~ 1 1.5 1

# A stale icon may request more than remains; use the current stock.
execute unless entity @p[tag=this_player] run return 0
# A shift-clicked menu icon is not real inventory cargo.
clear @p[tag=this_player] *[custom_data~{leMinions:{}}]
scoreboard players set #available leMinions.temp 0
$execute store result score #available leMinions.temp run data get entity @s data.leMinions.stock[{id:"$(item)"}].count 1
execute unless score #available leMinions.temp matches 1.. run return 0
$data modify storage le_minions:ui stock_delivery set value {item:"$(item)"}
# Collect all (#inv_cached 0 or 1) measures the inventory once per product; a single click always measures.
execute unless score #inv_cached leMinions.temp matches 1 run function le_minions:minions/ui/action/inventory_space/start
execute if score #inv_cached leMinions.temp matches 0 run scoreboard players set #inv_cached leMinions.temp 1
$scoreboard players set #to_take leMinions.temp $(count)
scoreboard players operation #to_take leMinions.temp < #available leMinions.temp
scoreboard players operation #to_take leMinions.temp < #inv_free leMinions.temp
scoreboard players operation #to_take leMinions.temp < #64 leMinions.temp
execute unless score #to_take leMinions.temp matches 1.. run return 0
execute store result storage le_minions:ui stock_delivery.take int 1 run scoreboard players get #to_take leMinions.temp
execute store result score #given leMinions.temp run function le_minions:minions/ui/action/deliver_item with storage le_minions:ui stock_delivery
execute unless score #given leMinions.temp matches 1.. run return fail
execute if score #inv_cached leMinions.temp matches 1 run scoreboard players operation #inv_free leMinions.temp -= #to_take leMinions.temp
return run scoreboard players get #to_take leMinions.temp
