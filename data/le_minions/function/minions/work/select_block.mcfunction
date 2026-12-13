$execute unless data storage le_minions:stats get_grid.$(list)[$(id)] run return 0

#get block from grid
$data modify storage le_minions:stats final_block set from storage le_minions:stats get_grid.$(list)[$(id)]

#set block as marker stats block
data modify storage le_minions:stats final_block.count set from entity @s data.leMinions.stats.count
data modify storage le_minions:stats final_block.block set from entity @s data.leMinions.stats.block
$data modify storage le_minions:stats final_block.sound set from entity @s data.leMinions.stats.sounds.$(work)
$data modify storage le_minions:stats final_block.work set value "$(work)"
$data modify storage le_minions:stats final_block.animation set value "$(work)"
execute if data entity @s data.leMinions{type:"3"} run data modify storage le_minions:stats final_block.soil set from entity @s data.leMinions.stats.soil
execute if data storage le_minions:stats final_block{work:"harvest"} run data modify storage le_minions:stats final_block.block set from entity @s data.leMinions.stats.ready
execute if data storage le_minions:stats final_block{work:"harvest"} if data entity @s data.leMinions.stats.after_harvest run data modify storage le_minions:stats final_block.after_harvest set from entity @s data.leMinions.stats.after_harvest
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.ready set from entity @s data.leMinions.stats.ready
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.grow2 set from entity @s data.leMinions.stats.grow2
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.grow3 set from entity @s data.leMinions.stats.grow3
execute if data storage le_minions:stats final_block{work:"plant"} run data modify storage le_minions:stats final_block.animation set value "place"
execute if data storage le_minions:stats final_block{work:"till"} run data modify storage le_minions:stats final_block.animation set value "break"
execute if data storage le_minions:stats final_block{work:"harvest"} run data modify storage le_minions:stats final_block.animation set value "break"
execute if data storage le_minions:stats final_block{work:"grow"} run data modify storage le_minions:stats final_block.animation set value "place"

#finish
function le_minions:minions/work/finish/choose with storage le_minions:stats final_block
