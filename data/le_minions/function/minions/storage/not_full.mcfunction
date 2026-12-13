data remove entity @s data.leMinions.display.storage_full
execute if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/work/get_grid/space/not_enough
function le_minions:minions/display/reset
function le_minions:minions/animation/reset
