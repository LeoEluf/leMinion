data remove entity @s data.leMinions.display.storage_full
execute if entity @s[tag=leMinions.power_off] run function le_minions:minions/animation/reset
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/animation/idle
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/work/tree/rewait
execute if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/work/get_grid/space/not_enough
function le_minions:minions/display/reset
function le_minions:minions/animation/reset
