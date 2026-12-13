# Keep the legacy transfer position so existing worlds can reuse the staging block.
scoreboard players set #transfer_ready leMinions.temp 0
execute in minecraft:overworld run forceload add 99999 99999
function le_minions:bootstrap/transfer/prepare
