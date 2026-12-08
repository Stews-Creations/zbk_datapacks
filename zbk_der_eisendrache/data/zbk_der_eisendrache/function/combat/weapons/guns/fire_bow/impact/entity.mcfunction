execute unless score #active zbk.de matches 1 run return 0
execute unless score #gun_id stats matches 17 run return 0
execute unless score #fire_pending stats matches 1 run return 0
tag @s add raycast_hit
execute as @a if score @s id = #player stats run scoreboard players set @s raycast_distance 10001
execute at @s run function zbk_der_eisendrache:combat/weapons/guns/fire_bow/impact/create
# Fire owns the full impact, including immunity; never add generic bow splash.
function zbk:global/events/request/complete {result:1}
