data modify storage le_minions:stats get_grid set value {place:[],harvest:[],till:[],grow:[],criteria:{}}
data modify storage le_minions:stats get_grid.y set from entity @s data.leMinions.pos.y
data modify storage le_minions:stats get_grid.criteria.block set from entity @s data.leMinions.stats.block
scoreboard players set #grid_valid leMinions.temp 0
function le_minions:minions/work/get_grid/scan with storage le_minions:stats get_grid
function le_minions:minions/work/get_grid/end
