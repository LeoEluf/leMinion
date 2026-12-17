# Balance of 2026-12-15 (docs/changelog/2026-12-15-*-rebalanceamento-controles.md). Runs once per marker, after catalog_1.
# Also runs for minions placed from items crafted before the update: install writes catalog_schema:1 on purpose.
# 1. Base action time: replaced only when the marker still has the old catalog value of its material, so a minion
#    whose item carried another value (admin or older custom item) keeps it.
# 2. changes/stats copies the new catalog entry (yield count, texts) and keeps the base time from step 1.
# 3. Installed fuel and storage upgrades take the new catalog values; efficiency and max_storage are recomputed.
#    Stock is never touched. If the new capacity is below the stored total, the minion only pauses (storage full)
#    until items are collected; nothing is deleted or dropped.
function le_minions:bootstrap/update/changes/catalog_2/time with entity @s data.leMinions
# As in catalog_1, a material missing from the catalog keeps its stats and the stage is not retried for it.
function le_minions:bootstrap/update/changes/stats with entity @s data.leMinions
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"1",kind:"storage"}
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"2",kind:"storage"}
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"10",kind:"fuel"}
function le_minions:bootstrap/update/changes/catalog_2/upgrade {slot:"11",kind:"fuel"}
function le_minions:bootstrap/update/changes/catalog_2/max_storage
function le_minions:bootstrap/update/changes/time_action
data modify entity @s data.leMinions.catalog_schema set value 2
scoreboard players reset @s leMinions.capacity
tag @s add leMinions.ui_dirty
return 1
