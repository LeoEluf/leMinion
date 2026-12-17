$execute unless data storage le_minions:stats get_grid.$(list)[$(id)] run return 0

#get block from grid
$data modify storage le_minions:stats final_block set from storage le_minions:stats get_grid.$(list)[$(id)]

#set block from the stats copied by get_grid/start
data modify storage le_minions:stats final_block.count set from storage le_minions:stats get_grid.criteria.count
data modify storage le_minions:stats final_block.block set from storage le_minions:stats get_grid.criteria.block
$data modify storage le_minions:stats final_block.sound set from storage le_minions:stats get_grid.criteria.sounds.$(work)
$data modify storage le_minions:stats final_block.work set value "$(work)"
$data modify storage le_minions:stats final_block.animation set value "$(work)"
execute if data storage le_minions:stats get_grid{type:"3"} run data modify storage le_minions:stats final_block.soil set from storage le_minions:stats get_grid.criteria.soil
execute if data storage le_minions:stats final_block{work:"harvest"} run data modify storage le_minions:stats final_block.block set from storage le_minions:stats get_grid.criteria.ready
execute if data storage le_minions:stats final_block{work:"harvest"} if data storage le_minions:stats get_grid.criteria.after_harvest run data modify storage le_minions:stats final_block.after_harvest set from storage le_minions:stats get_grid.criteria.after_harvest
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.ready set from storage le_minions:stats get_grid.criteria.ready
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.grow2 set from storage le_minions:stats get_grid.criteria.grow2
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.grow3 set from storage le_minions:stats get_grid.criteria.grow3
execute if data storage le_minions:stats final_block{work:"plant"} run data modify storage le_minions:stats final_block.animation set value "place"
execute if data storage le_minions:stats final_block{work:"till"} run data modify storage le_minions:stats final_block.animation set value "break"
execute if data storage le_minions:stats final_block{work:"harvest"} run data modify storage le_minions:stats final_block.animation set value "break"
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.animation set value "place"

#finish
function le_minions:minions/work/finish/choose with storage le_minions:stats final_block
