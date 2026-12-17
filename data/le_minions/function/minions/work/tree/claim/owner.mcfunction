# Positioned where the owner marker may be. #claim_unknown = 1 if this place is not loaded; #claim_found = 1 if the owner is here.
execute unless loaded ~ ~ ~ run return run scoreboard players set #claim_unknown leMinions.temp 1
execute as @e[type=marker,tag=leMinions.minion,distance=..0.6] if score @s leMinions.id = #claim_id leMinions.temp run scoreboard players set #claim_found leMinions.temp 1
