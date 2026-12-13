execute unless score @s leMinions.timer matches 0 run return 0
tag @s remove leMinions.minion_setup
scoreboard players operation @s leMinions.timer = @s leMinions.time_action

# Offset only the first action; subsequent cycles use the configured interval.
scoreboard players set #initial_phase leMinions.temp 0
scoreboard players operation #initial_phase leMinions.temp = @s leMinions.id
scoreboard players operation #initial_phase leMinions.temp %= #20 leMinions.temp
scoreboard players operation @s leMinions.timer += #initial_phase leMinions.temp
