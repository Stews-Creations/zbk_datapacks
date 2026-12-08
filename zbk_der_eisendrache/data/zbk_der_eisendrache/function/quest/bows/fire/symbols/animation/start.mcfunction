kill @e[tag=de_fp_clock_symbol]
scoreboard players set #revealed de_fp_state 0
scoreboard players set #spin de_fp_state 40
function zbk_der_eisendrache:quest/bows/fire/clock/display/ensure_wheel
function zbk_der_eisendrache:quest/bows/fire/symbols/animation/path
execute positioned 158.55 168.5 -110.5 run playsound minecraft:block.piston.extend master @a[distance=..24] ~ ~ ~ 0.7 0.6
