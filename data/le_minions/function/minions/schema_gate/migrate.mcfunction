# A failed migration is retried once per eight ticks, on the marker's own phase, instead of every tick.
execute if entity @s[tag=leMinions.migration_pending] unless score @s leMinions.maintenance = #maintenance leMinions.temp run return 0
function le_minions:bootstrap/update/check
execute if data entity @s data.leMinions{stats_schema:1,ui_schema:2,content_schema:1,release_schema:1,catalog_schema:2} run return run tag @s remove leMinions.migration_pending
tag @s add leMinions.migration_pending
return 0
