$function le_minions:minions/work/filter_grid {filter_block: "$(filter_block)"}
$execute if score #grid_len leMinions.temp matches 0 run return run $(fail_cmd)
$execute if score #grid_len leMinions.temp matches 1 run return run function le_minions:minions/work/select_block {id: "0", work: "$(type)"}

# /random includes both endpoints. The last list index is one less than its length.
scoreboard players remove #grid_len leMinions.temp 1
execute store result storage le_minions:stats random.last_index int 1 run scoreboard players get #grid_len leMinions.temp
$data modify storage le_minions:stats select_block.work set value "$(type)"
function le_minions:minions/work/choose_random with storage le_minions:stats random
