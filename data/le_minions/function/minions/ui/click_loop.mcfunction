execute unless data storage le_minions:ui click_queue[0] run return 0
execute unless entity @s[tag=leMinions.working] run return 0
data modify storage le_minions:ui click_button set from storage le_minions:ui click_queue[0].components."minecraft:custom_data".leMinions
data remove storage le_minions:ui click_queue[0]
execute if data storage le_minions:ui click_button.cmd if data storage le_minions:ui click_button.revision run function le_minions:minions/ui/on_click with storage le_minions:ui click_button
data remove storage le_minions:ui click_button
function le_minions:minions/ui/click_loop
