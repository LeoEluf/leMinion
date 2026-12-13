execute unless score .text_display leMinions.config matches 1 run return fail

scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
$execute as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run scoreboard players set @s leMinions.timer $(time)
$execute as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run data merge entity @s {text:'$(text)'}
