execute unless entity @s[tag=leMinions.removing] unless data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1} run function le_minions:bootstrap/update/check
execute unless data entity @s data.leMinions.stock run function le_minions:minions/storage/migrate
execute unless data entity @s data.leMinions.stock run return fail
execute if entity @s[tag=leMinions.removing] run return run function le_minions:minions/ui/action/remove/finish

# Barrel protection also gives migration and UI refreshes a valid container.
execute unless block ~ ~-1 ~ barrel[facing=up] run function le_minions:minions/barrel
execute unless block ~ ~-1 ~ barrel[facing=up] run return fail

# Identify missing icons caused by automation before interpreting clicks.
execute positioned ~ ~-1 ~ as @e[type=hopper_minecart,distance=..1] positioned ~ ~1 ~ run function le_minions:minions/ui/block_transfer/hopper_minecart
execute if block ~ ~-2 ~ hopper positioned ~ ~-2 ~ run function le_minions:minions/ui/block_transfer/hopper
execute if block ~ ~-3 ~ hopper positioned ~ ~-3 ~ run function le_minions:minions/ui/block_transfer/hopper

# Read the live inventory before background work can request a new page.
execute store result score #nearby leMinions.temp if entity @p[distance=..10]
execute if score #nearby leMinions.temp matches 1 run function le_minions:minions/check_player/is_close
execute if score #nearby leMinions.temp matches 0 run function le_minions:minions/check_player/background
execute unless entity @s[tag=leMinions.working] run return 0

execute if entity @s[tag=leMinions.minion_setup] run function le_minions:minions/while_setup

execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute if score @s leMinions.animation matches 1.. run function le_minions:minions/animation/loop
execute if score @s leMinions.capacity matches 1 run function le_minions:minions/can_work

execute if score #maintenance leMinions.temp matches 0 if data entity @s data.leMinions{export_stock:1b} if data entity @s data.leMinions.stock[0] positioned ~ ~-2 ~ run function le_minions:minions/storage/export/start

execute if score #nearby leMinions.temp matches 0 unless data entity @s data.leMinions.ui{page:"root"} positioned ~ ~-1 ~ run return run function le_minions:minions/check_player/is_far
execute if entity @s[tag=leMinions.ui_dirty] positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
