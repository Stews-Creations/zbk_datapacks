# Half-block travel, with two collision samples. A blocked skull waits until expiry.
execute positioned ^ ^ ^0.25 unless block ~ ~ ~ #zbk:raycast_pass run return 0
execute positioned ^ ^ ^0.5 unless loaded ~ ~ ~ run return 0
execute positioned ^ ^ ^0.5 unless block ~ ~ ~ #zbk:raycast_pass run return 0
scoreboard players set #void_captured stats 0
execute as @e[tag=de_void_candidate,distance=..3,sort=nearest,limit=1] at @s run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/try_capture
execute if score #void_captured stats matches 1 run return 0
tp @s ^ ^ ^0.5 ~ ~
execute at @s as @e[tag=de_void_candidate,distance=..3,sort=nearest,limit=1] at @s run function zbk_der_eisendrache:combat/weapons/guns/void_bow/target/try_capture
