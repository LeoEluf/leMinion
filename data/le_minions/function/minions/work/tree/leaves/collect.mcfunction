# Executor: wood minion marker. Argument: sapling (this species' sapling id). Items tagged leMinions.leaf_drop are the
# drops of this minion's own leaves, spawned in this tick (leaves/harvest).
# Saplings go to the stock as their own product, up to the free space (max_storage - item_count). The stock is
# changed first (storage/change); only after it succeeds are the same units removed from the item entities.
# Sticks, apples and the saplings that do not fit stay on the ground as normal drops.
scoreboard players set #leaf_total leMinions.temp 0
$execute as @e[type=item,tag=leMinions.leaf_drop] if items entity @s contents $(sapling) run function le_minions:minions/work/tree/leaves/count
execute unless score #leaf_total leMinions.temp matches 1.. run return 0
execute store result score #leaf_free leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #leaf_free leMinions.temp -= #stock_used leMinions.temp
scoreboard players operation #leaf_total leMinions.temp < #leaf_free leMinions.temp
execute unless score #leaf_total leMinions.temp matches 1.. run return 0
data modify storage le_minions:stats leaf_change set value {}
$data modify storage le_minions:stats leaf_change.id set value "$(sapling)"
execute store result storage le_minions:stats leaf_change.delta int 1 run scoreboard players get #leaf_total leMinions.temp
scoreboard players set #leaf_credited leMinions.temp 0
execute store result score #leaf_credited leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats leaf_change
data remove storage le_minions:stats leaf_change
execute unless score #leaf_credited leMinions.temp matches 1 run return 0
$execute as @e[type=item,tag=leMinions.leaf_drop] if items entity @s contents $(sapling) if score #leaf_total leMinions.temp matches 1.. run function le_minions:minions/work/tree/leaves/take
return 1
