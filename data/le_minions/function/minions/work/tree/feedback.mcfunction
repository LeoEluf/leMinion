# Executor: wood minion marker. Reuses work/finish/choose for the configured sound and the arm animation.
# The block change already happened in minions/work/tree/; work/finish/tree is the no-op dispatch target.
$data modify storage le_minions:stats final_block set value {x:$(x),y:$(y),z:$(z),work:"tree",animation:"$(animation)"}
$data modify storage le_minions:stats final_block.sound set from entity @s data.leMinions.stats.sounds.$(sound)
function le_minions:minions/work/finish/choose with storage le_minions:stats final_block
return 1
