$execute store result score #grid_len leMinions.temp if data storage le_minions:stats get_grid.$(list)[]
execute unless score #grid_len leMinions.temp matches 1.. run return 0
$execute if score #grid_len leMinions.temp matches 1 run return run function le_minions:minions/work/select_block {id:0,list:"$(list)",work:"$(work)"}

# /random includes both endpoints. The last list index is one less than its length.
scoreboard players remove #grid_len leMinions.temp 1
execute store result storage le_minions:stats random.last_index int 1 run scoreboard players get #grid_len leMinions.temp
$data modify storage le_minions:stats select_block set value {list:"$(list)",work:"$(work)"}
function le_minions:minions/work/choose_random with storage le_minions:stats random
