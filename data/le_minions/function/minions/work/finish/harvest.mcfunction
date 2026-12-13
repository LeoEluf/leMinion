# Reuse the standard success check, stock credit and deferred UI refresh.
$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~-1 ~ $(soil) run return 0
execute if data entity @s data.leMinions.stats{harvest_mode:"reset"} run return run function le_minions:minions/work/finish/reset with storage le_minions:stats final_block
function le_minions:minions/work/finish/break with storage le_minions:stats final_block
