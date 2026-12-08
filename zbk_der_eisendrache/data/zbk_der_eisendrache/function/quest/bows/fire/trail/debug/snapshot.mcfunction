# Observe only: never create, move or retag the switch or change power.
$data modify storage zbk_der_eisendrache:power_trace samples append value {phase:"$(phase)",loaded:0b,marker:0b,lever:0b,lever_on:0b}
execute in minecraft:overworld store success storage zbk_der_eisendrache:power_trace samples[-1].loaded byte 1 if loaded 179 163 -65
execute in minecraft:overworld positioned 179.5 163.5 -64.5 store success storage zbk_der_eisendrache:power_trace samples[-1].marker byte 1 if entity @e[type=marker,tag=power_marker,distance=..0.1]
execute in minecraft:overworld store success storage zbk_der_eisendrache:power_trace samples[-1].lever byte 1 if block 179 163 -65 minecraft:lever
execute in minecraft:overworld store success storage zbk_der_eisendrache:power_trace samples[-1].lever_on byte 1 if block 179 163 -65 minecraft:lever[powered=true]
execute store result storage zbk_der_eisendrache:power_trace samples[-1].power int 1 run scoreboard players get #power power
execute in minecraft:overworld positioned 179.5 163.5 -64.5 run data modify storage zbk_der_eisendrache:power_trace samples[-1].entity set from entity @e[type=marker,tag=power_marker,distance=..0.1,limit=1]
