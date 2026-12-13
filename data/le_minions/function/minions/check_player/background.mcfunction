# Derive the phase lazily for minions already installed before this objective existed.
execute unless score @s leMinions.maintenance matches 0..7 run function le_minions:minions/check_player/set_phase
execute if score @s leMinions.maintenance = #maintenance leMinions.temp positioned ~ ~-1 ~ run function le_minions:minions/ui/return_unclaimed
