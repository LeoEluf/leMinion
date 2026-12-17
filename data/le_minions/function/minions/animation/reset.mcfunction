# Executor: minion marker. "at @s" anchors the armor stand search and its tp to the marker, whatever position the
# caller used (a caller positioned at a tree spot once moved the stand there; fixed 2026-12-15 19:50).
scoreboard players reset @s leMinions.animation
data remove entity @s data.leMinions.animation
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute at @s as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run data merge entity @s {Pose:{Head:[0f,0f,0f],LeftArm:[0f,0f,345f],RightArm:[0f,0f,15f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f],Body:[0f,0f,0f]}}
execute at @s as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run tp @s ~ ~ ~
tag @s remove leMinions.anim_break
tag @s remove leMinions.anim_place
