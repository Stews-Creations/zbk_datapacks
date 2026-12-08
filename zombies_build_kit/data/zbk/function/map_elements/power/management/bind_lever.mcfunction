execute align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[type=marker,tag=power_marker,distance=..0.7] run summon marker ~ ~ ~ {Tags:["power_marker"]}
function zbk:map_elements/power/management/place_lever
tellraw @s {text:"Power lever registered. Flip it on to activate power; reload will reset it.",color:"green"}
