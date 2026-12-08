scoreboard players set #running de_fm 0
scoreboard players set #limit de_fm 1
tellraw @a {text:"Mask scan reached its safety limit; saved preview is partial. Use mask/status for counts.",color:"yellow"}
