# Remove only a nearby manually bound switch; never delete a structure or map blocks.
execute unless entity @e[type=marker,tag=power_marker,tag=!power_runtime_marker,tag=!power_build_marker,distance=..6] run return run tellraw @s {text:"No bound power lever within six blocks.",color:"red"}
kill @e[type=marker,tag=power_marker,tag=!power_runtime_marker,tag=!power_build_marker,distance=..6,sort=nearest,limit=1]
tellraw @s {text:"Power binding removed. The lever and surrounding blocks were kept.",color:"gold"}
