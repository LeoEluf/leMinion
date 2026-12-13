execute if score .text_display leMinions.config matches -1 run scoreboard players set .text_display_temp leMinions.config -1
execute if score .text_display leMinions.config matches 1 run scoreboard players set .text_display_temp leMinions.config 1
scoreboard players set .text_display leMinions.config 1

function le_minions:minions/display/no_time {text: ""}

scoreboard players operation .text_display leMinions.config = .text_display_temp leMinions.config
scoreboard players reset .text_display_temp leMinions.config