# Executor: minion marker. "at @s" anchors the text display search to the marker, whatever position the caller used.
execute unless score .text_display leMinions.config matches 1 run return fail

scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute at @s as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run scoreboard players reset @s leMinions.timer
$execute at @s as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run data merge entity @s {text:"$(text)"}
