scoreboard players remove @s leMinions.animation 1
execute if score @s leMinions.animation matches 1 run return run function le_minions:minions/animation/reset
execute if score @s leMinions.animation matches 5..14 run function le_minions:run_cmd with entity @s data.leMinions.animation
