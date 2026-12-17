# Executor: minion marker. Resumes from the frozen timer: no action is replayed for the time spent off.
data remove entity @s data.leMinions.power_off
tag @s remove leMinions.power_off
function le_minions:minions/animation/reset
execute if data entity @s data.leMinions.display.storage_full run function le_minions:minions/animation/idle
function le_minions:minions/ui/action/power/on_display
execute as @a[tag=this_player,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5 1
tag @s add leMinions.ui_dirty
return 1
