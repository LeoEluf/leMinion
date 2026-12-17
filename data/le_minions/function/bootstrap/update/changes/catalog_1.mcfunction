# Content refresh, not a state migration: copies the current catalog entry (layout text, wood fields, sounds) into
# data.leMinions.stats. changes/stats keeps the marker's own base time, so only the old oak base (300) is replaced.
# Stock, item_count, upgrades, the wood side and any running tree cycle (data.leMinions.tree, with its x/z) stay as they are.
execute if data entity @s data.leMinions{type:"4",material:"oak",stats:{time_action:300}} run data modify entity @s data.leMinions.stats.time_action set value 200
function le_minions:bootstrap/update/changes/stats with entity @s data.leMinions
function le_minions:bootstrap/update/changes/time_action
# A material missing from the catalog keeps its old stats; the refresh is not retried for it.
data modify entity @s data.leMinions.catalog_schema set value 1
tag @s add leMinions.ui_dirty
return 1
