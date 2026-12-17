execute if entity @s[tag=leMinions.removing] run return 0
execute unless data entity @s data.leMinions{stats_schema:1} run function le_minions:bootstrap/update/get_version with storage le_minions:stats dp_version
execute unless data entity @s data.leMinions{stats_schema:1} run return fail
execute unless data entity @s data.leMinions{ui_schema:2} run function le_minions:bootstrap/update/changes/ui_27
execute unless data entity @s data.leMinions{ui_schema:2} run return fail
execute unless data entity @s data.leMinions{content_schema:1} run function le_minions:bootstrap/update/changes/content_146
execute unless data entity @s data.leMinions{content_schema:1} run return fail
execute unless data entity @s data.leMinions{release_schema:1} run function le_minions:bootstrap/update/changes/release_15
execute unless data entity @s data.leMinions{release_schema:1} run return fail
# catalog_schema: absent → 1 (catalog_1, content refresh) → 2 (catalog_2, balance of 2026-12-15).
execute unless data entity @s data.leMinions{catalog_schema:1} unless data entity @s data.leMinions{catalog_schema:2} run function le_minions:bootstrap/update/changes/catalog_1
execute unless data entity @s data.leMinions{catalog_schema:1} unless data entity @s data.leMinions{catalog_schema:2} run return fail
execute if data entity @s data.leMinions{catalog_schema:1} run function le_minions:bootstrap/update/changes/catalog_2
