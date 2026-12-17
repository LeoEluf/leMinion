# Executor: minion marker. Stops work, export, work sounds and animations; the timer keeps its current value.
data modify entity @s data.leMinions.power_off set value 1b
tag @s add leMinions.power_off
# An arm animation in progress goes back to the rest pose; idle shows the minion sitting.
function le_minions:minions/animation/reset
function le_minions:minions/animation/idle
function le_minions:minions/ui/action/power/off_display
execute as @a[tag=this_player,limit=1] at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.8 1
tag @s add leMinions.ui_dirty
return 1
