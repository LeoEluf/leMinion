data modify entity @s data.leMinions.display.storage_full set value 1b
# A turned-off minion keeps its "Turned off" text; the full state shows again when it is turned on.
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/animation/idle
function le_minions:minions/display/no_time {text: "§cMy storage is full! :(§r"}
function le_minions:minions/animation/idle
