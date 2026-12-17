# Executor: minion marker at its own position. The barrel is ~ ~-1 ~.
# Players inside their own interaction range tagged this marker earlier in the tick (player/reach/scan).
scoreboard players set #nearby leMinions.temp 0
execute if entity @s[tag=leMinions.player_near] run scoreboard players set #nearby leMinions.temp 1
tag @s remove leMinions.player_near

# Schema, legacy stock and flag mirrors are cached until #schema_rev changes (minions/schema_gate).
execute unless score @s leMinions.schema_rev = #schema_rev leMinions.temp unless function le_minions:minions/schema_gate run return fail
execute if entity @s[tag=leMinions.removing] run return run function le_minions:minions/ui/action/remove/finish

# Barrel protection also gives migration and UI refreshes a valid container.
execute unless block ~ ~-1 ~ barrel[facing=up] run function le_minions:minions/barrel
execute unless block ~ ~-1 ~ barrel[facing=up] run return fail

# Identify missing icons caused by automation before interpreting clicks.
execute positioned ~ ~-1 ~ as @e[type=hopper_minecart,distance=..1] positioned ~ ~1 ~ run function le_minions:minions/ui/block_transfer/hopper_minecart
execute if block ~ ~-2 ~ hopper positioned ~ ~-2 ~ run function le_minions:minions/ui/block_transfer/hopper
execute if block ~ ~-3 ~ hopper positioned ~ ~-3 ~ run function le_minions:minions/ui/block_transfer/hopper

# Read the live inventory before background work can request a new page.
execute if score #nearby leMinions.temp matches 1 run function le_minions:minions/check_player/is_close
execute if score #nearby leMinions.temp matches 0 run function le_minions:minions/check_player/background
execute unless entity @s[tag=leMinions.working] run return 0

execute if entity @s[tag=leMinions.minion_setup] run function le_minions:minions/while_setup

execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
# A turned-off minion (tag leMinions.power_off, ui/action/power/) skips animation, work and export; the timer stays frozen.
execute if entity @s[tag=!leMinions.power_off] if score @s leMinions.animation matches 1.. run function le_minions:minions/animation/frame
execute if entity @s[tag=!leMinions.power_off] if score @s leMinions.capacity matches 1 run function le_minions:minions/can_work

# Each exporting minion uses its own maintenance phase, so exports spread across eight ticks.
execute if entity @s[tag=leMinions.export,tag=!leMinions.power_off] if score @s leMinions.maintenance = #maintenance leMinions.temp positioned ~ ~-2 ~ run function le_minions:minions/storage/export/start

# Rebuild the menu only while a player can reach it; the dirty tag waits otherwise.
execute if score #nearby leMinions.temp matches 1 if entity @s[tag=leMinions.ui_dirty] positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh
