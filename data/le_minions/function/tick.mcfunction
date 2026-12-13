execute unless score #transfer_ready leMinions.temp matches 1 run return 0

execute as @e[tag=leMinions.minion_setup,tag=!leMinions.minion,type=marker] at @s run function le_minions:minions/new/start with entity @s data

#minion marker
execute as @e[tag=leMinions.minion,type=marker] at @s run function le_minions:minions/main_marker

#display
execute as @e[tag=leMinions.minion_display,type=text_display,scores={leMinions.timer=1..}] run function le_minions:minions/display/loop

#config
execute as @a[scores={leMinions.config=1..}] at @s run function le_minions:config/trigger

#miscellaneous
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{leMinions:{}}}}}]
clear @a *[custom_data~{leMinions:{}}]
scoreboard players enable @a leMinions.config
