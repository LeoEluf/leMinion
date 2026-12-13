execute store result storage le_minions:stats export_stack.slot int 1 run scoreboard players get #export_empty leMinions.temp
scoreboard players set #export_existing leMinions.temp 0
function le_minions:minions/storage/export/prepare
