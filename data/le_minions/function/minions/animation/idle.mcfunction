execute unless score .animation leMinions.config matches 1 run return fail

scoreboard players reset @s leMinions.animation
data remove entity @s data.leMinions.animation
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run data merge entity @s {Pose:{Head:[20f,0f,0f],LeftArm:[0f,0f,0f],RightArm:[0f,0f,0f],LeftLeg:[270f,0f,0f],RightLeg:[270f,0f,0f],Body:[0f,0f,0f]}}
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run tp @s ~ ~-0.3 ~