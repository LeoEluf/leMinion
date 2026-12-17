data modify storage le_minions:stats get_grid set value {place:[],harvest:[],till:[],grow:[],criteria:{},check:"check"}
data modify storage le_minions:stats get_grid.y set from entity @s data.leMinions.pos.y
# Read the marker once per scan; the 24 cell checks and select_block use these copies.
data modify storage le_minions:stats get_grid.criteria set from entity @s data.leMinions.stats
data modify storage le_minions:stats get_grid.type set from entity @s data.leMinions.type
# Last cell changed by place or break (types 1 and 2); absent on minions that have not acted since 2026-12-15.
data modify storage le_minions:stats get_grid.last set from entity @s data.leMinions.last_work
execute if data storage le_minions:stats get_grid{type:"1"} run data modify storage le_minions:stats get_grid.check set value "cell_1"
execute if data storage le_minions:stats get_grid{type:"2"} run data modify storage le_minions:stats get_grid.check set value "cell_2"
execute if data storage le_minions:stats get_grid{type:"3"} run data modify storage le_minions:stats get_grid.check set value "type_3"
scoreboard players set #grid_valid leMinions.temp 0
function le_minions:minions/work/get_grid/scan with storage le_minions:stats get_grid
function le_minions:minions/work/get_grid/end
