# pages/root/models/storage_progress.mcfunction
data modify storage le_minions:ui stock_progress set value {bar:"■■■■■■■■■■",filled:"",empty:"■■■■■■■■■■",color:"§a",percent:0,segments:0}

execute store result score #storage_used leMinions.temp run data get storage le_minions:ui stock_summary.used 1
execute store result score #storage_capacity leMinions.temp run data get storage le_minions:ui stock_summary.capacity 1
execute unless score #storage_capacity leMinions.temp matches 1.. run return 0

scoreboard players operation #storage_percent leMinions.temp = #storage_used leMinions.temp
scoreboard players operation #storage_percent leMinions.temp *= #100 leMinions.temp
scoreboard players operation #storage_percent leMinions.temp /= #storage_capacity leMinions.temp

execute if score #storage_percent leMinions.temp matches 80..99 run data modify storage le_minions:ui stock_progress.color set value "§e"
execute if score #storage_percent leMinions.temp matches 100.. run data modify storage le_minions:ui stock_progress.color set value "§c"

scoreboard players operation #storage_segments leMinions.temp = #storage_percent leMinions.temp
scoreboard players operation #storage_segments leMinions.temp /= #10 leMinions.temp
scoreboard players operation #storage_segments leMinions.temp < #10 leMinions.temp

execute store result storage le_minions:ui stock_progress.percent int 1 run scoreboard players get #storage_percent leMinions.temp
execute store result storage le_minions:ui stock_progress.segments int 1 run scoreboard players get #storage_segments leMinions.temp

function le_minions:minions/ui/pages/root/models/storage_management/progress_segments with storage le_minions:ui stock_progress
function le_minions:minions/ui/pages/root/models/storage_management/progress_line with storage le_minions:ui stock_progress
data remove storage le_minions:ui stock_progress