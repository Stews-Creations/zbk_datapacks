function zbk_der_eisendrache:combat/weapons/guns/fire_bow/effects/configure
scoreboard players set @s de_fire_mode 1
scoreboard players operation @s de_fire_hold = #fire_hold stats
function zbk_der_eisendrache:combat/weapons/guns/fire_bow/visuals/spawn

scoreboard players operation @s de_fire_next = #fire_chain_next stats
scoreboard players operation @s de_fire_until = #fire_chain_until stats
