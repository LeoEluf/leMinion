scoreboard players remove @s leMinions.animation 1
execute if score @s leMinions.animation matches 1 run return run function le_minions:minions/animation/reset
# place and break return at once while animations are off; skip the stored-command call as well.
execute unless score .animation leMinions.config matches 1 run return 0
# Frame 14 rotates toward the target and needs the stored coordinates. Frames 13 to 5 only set poses.
execute if score @s leMinions.animation matches 14 run return run function le_minions:run_cmd with entity @s data.leMinions.animation
execute if score @s leMinions.animation matches 5..13 if entity @s[tag=leMinions.anim_break] run return run function le_minions:minions/animation/break_pose
execute if score @s leMinions.animation matches 5..13 if entity @s[tag=leMinions.anim_place] run return run function le_minions:minions/animation/place_pose
# An animation started before the frame tags existed still uses the stored command.
execute if score @s leMinions.animation matches 5..13 run function le_minions:run_cmd with entity @s data.leMinions.animation
