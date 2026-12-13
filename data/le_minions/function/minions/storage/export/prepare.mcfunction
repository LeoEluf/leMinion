scoreboard players set #export_move leMinions.temp 64
scoreboard players operation #export_move leMinions.temp -= #export_existing leMinions.temp
scoreboard players operation #export_move leMinions.temp < #export_limit leMinions.temp
execute store result storage le_minions:stats export_stack.delta int -1 run scoreboard players get #export_move leMinions.temp
scoreboard players operation #export_existing leMinions.temp += #export_move leMinions.temp
execute store result storage le_minions:stats export_stack.count int 1 run scoreboard players get #export_existing leMinions.temp
function le_minions:minions/storage/export/insert with storage le_minions:stats export_stack
