#sound
$function le_minions:minions/work/sound {sound: "$(sound)"}

#animation
scoreboard players set @s leMinions.animation 15
tag @s remove leMinions.anim_place
tag @s remove leMinions.anim_break
$tag @s add leMinions.anim_$(animation)
$data modify entity @s data.leMinions.animation.cmd set value "function le_minions:minions/animation/$(animation) {x: \"$(x)\", y: \"$(y)\", z: \"$(z)\"}"

#break/place
$function le_minions:minions/work/finish/$(work) with storage le_minions:stats final_block
