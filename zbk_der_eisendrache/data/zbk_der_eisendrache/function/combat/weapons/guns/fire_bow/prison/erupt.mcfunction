particle minecraft:flame ~ ~0.4 ~ 0.6 0.5 0.6 0.08 35 force @a[distance=..48]
particle minecraft:smoke ~ ~0.6 ~ 0.5 0.5 0.5 0.04 16 force @a[distance=..48]
playsound minecraft:entity.generic.explode master @a[distance=..24] ~ ~ ~ 0.6 1.3
scoreboard players set #fire_lethal stats 1
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/pulse
# Bosses are restrained, not killed; surviving/immune ordinary victims are restored too.
scoreboard players operation #fire_link stats = @s de_fire_id
execute as @e[tag=de_fire_held] if score @s de_fire_id = #fire_link stats at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/prison/release
