# Barrel protection also gives migration and UI refreshes a valid container.
execute if block ~ ~-1 ~ hopper positioned ~ ~-1 ~ run data remove block ~ ~ ~ Items[{components:{"minecraft:custom_data":{leMinions:{}}}}]
execute unless block ~ ~-1 ~ barrel[facing=up] run function le_minions:minions/barrel

function le_minions:minions/update/check with storage le_minions:stats dp_version

execute if entity @s[tag=leMinions.minion_setup] run function le_minions:minions/while_setup

# Restore menu items taken by hoppers before processing player clicks.
execute positioned ~ ~-1 ~ as @e[type=hopper_minecart,distance=..1] positioned ~ ~1 ~ run function le_minions:minions/ui/block_transfer/hopper_minecart
execute if block ~ ~-2 ~ hopper positioned ~ ~-2 ~ run function le_minions:minions/ui/block_transfer/hopper
execute if block ~ ~-3 ~ hopper positioned ~ ~-3 ~ run function le_minions:minions/ui/block_transfer/hopper

execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute if score @s leMinions.animation matches 1.. run function le_minions:minions/animation/loop
execute if score @s leMinions.capacity matches 1 run function le_minions:minions/can_work

execute if entity @p[distance=..10] run return run function le_minions:minions/check_player/is_close
execute unless data entity @s data.leMinions.ui{page:"root"} positioned ~ ~-1 ~ run function le_minions:minions/check_player/is_far
