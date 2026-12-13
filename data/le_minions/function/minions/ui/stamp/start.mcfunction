scoreboard players add @s leMinions.ui_revision 1
data modify storage le_minions:ui stamp_context set value {}
execute store result storage le_minions:ui stamp_context.minion_id int 1 run scoreboard players get @s leMinions.id
execute store result storage le_minions:ui stamp_context.revision int 1 run scoreboard players get @s leMinions.ui_revision
data modify storage le_minions:ui stamp_context.menu_page set from entity @s data.leMinions.ui.page

data modify storage le_minions:ui stamp_queue set from storage le_minions:ui current
data modify storage le_minions:ui current set value []
function le_minions:minions/ui/stamp/loop
