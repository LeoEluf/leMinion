# Force-loading may finish after the load function returns.
execute in minecraft:overworld unless loaded 99999 -64 99999 run return run schedule function le_minions:bootstrap/transfer/prepare 1t replace
execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run setblock 99999 -64 99999 minecraft:yellow_shulker_box
execute in minecraft:overworld unless block 99999 -63 99999 minecraft:bedrock run setblock 99999 -63 99999 minecraft:bedrock
execute in minecraft:overworld if block 99999 -64 99999 minecraft:yellow_shulker_box run scoreboard players set #transfer_ready leMinions.temp 1
