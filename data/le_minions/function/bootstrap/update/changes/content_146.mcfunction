# Older wheat markers gain the generic seed field; never replace existing settings.
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run data modify entity @s data.leMinions.stats.seed_item set value "wheat_seeds"
data modify entity @s data.leMinions.content_schema set value 1
data modify entity @s data.leMinions.dp_version set from storage le_minions:stats dp_version.version
tag @s add leMinions.ui_dirty
return 1
