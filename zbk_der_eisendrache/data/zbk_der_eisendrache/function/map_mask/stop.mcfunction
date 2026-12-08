execute unless score #active zbk.de matches 1 run return 0
scoreboard players set #running de_fm 0
tellraw @s {text:"Scan stopped. Saved surfaces remain available for preview.",color:"yellow"}
