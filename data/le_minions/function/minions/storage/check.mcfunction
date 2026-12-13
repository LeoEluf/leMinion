# Recompute when stock or capacity changes. Missing scores also cover existing minions.
function le_minions:minions/stats/get_stats
function le_minions:minions/stats/block_count
scoreboard players set @s leMinions.capacity 0
execute if score #items leMinions.temp <= #max_storage_work leMinions.temp run scoreboard players set @s leMinions.capacity 1
execute if score @s leMinions.capacity matches 0 unless data entity @s data.leMinions.display.storage_full run function le_minions:minions/storage/full
execute if score @s leMinions.capacity matches 1 if data entity @s data.leMinions.display.storage_full run function le_minions:minions/storage/not_full
