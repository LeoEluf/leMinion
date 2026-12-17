# Executor: minion marker turned on again. Restores the message of a pause that is still recorded, if any.
execute if data entity @s data.leMinions.display.storage_full run return run function le_minions:minions/display/no_time {text:"§cMy storage is full! :(§r"}
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/display/no_time with entity @s data.leMinions.display.tree_wait
execute if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/work/get_grid/space/not_enough
function le_minions:minions/display/reset
