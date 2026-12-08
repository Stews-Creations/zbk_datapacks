kill @e[tag=de_fq_debris]
kill @e[tag=de_fq_falling_arrow]
scoreboard players set #clock de_fq_stage 2
scoreboard players set #2 de_bow_ready 1
execute as @e[type=marker,tag=de_fq_arrow_marker] at @s rotated as @s run function zbk_der_eisendrache:quest/bows/binding/display/sync with entity @s data

execute positioned 157.0 167.6 -110.5 run playsound minecraft:block.campfire.crackle master @a[distance=..16] ~ ~ ~ 0.7 0.9
