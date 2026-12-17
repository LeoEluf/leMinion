# Executor: wood minion marker. Pauses the current step and explains why, once per reason.
# Arguments: code (int) and text (no quotes). Stored in data.leMinions.display.tree_wait for the menu and storage/not_full.
$execute if data entity @s data.leMinions.display.tree_wait{code:$(code)} run return 0
$data modify entity @s data.leMinions.display.tree_wait set value {code:$(code),text:"$(text)"}
$function le_minions:minions/display/no_time {text:"$(text)"}
function le_minions:minions/animation/idle
tag @s add leMinions.ui_dirty
return 0
