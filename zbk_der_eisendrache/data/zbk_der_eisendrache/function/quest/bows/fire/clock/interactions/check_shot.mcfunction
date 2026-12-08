# Called at an actual solid-block ray sample, as the shooter.
execute unless score #active zbk.de matches 1 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #clock de_fq_stage matches 0 run return 0
scoreboard players set #de_fq_weapon temp -1
execute if score @s active_weapon matches 0 run scoreboard players operation #de_fq_weapon temp = @s gun_1
execute if score @s active_weapon matches 1 run scoreboard players operation #de_fq_weapon temp = @s gun_2
execute if score @s active_weapon matches 2 run scoreboard players operation #de_fq_weapon temp = @s gun_3
execute unless score #de_fq_weapon temp matches 11..12 unless score #de_fq_weapon temp matches 17..19 run return 0
# Match only the nine hardcoded wall cells; point coordinates are sampled from the bow ray.
execute align xyz unless predicate zbk_der_eisendrache:fire_clock_wall run return 0
execute if data storage zbk_der_eisendrache:fire_quest placed run return 0
execute if data storage zbk_der_eisendrache:fire_quest fixed_broken run return 0
execute unless data storage zbk_der_eisendrache:fire_quest fixed_saved run function zbk_der_eisendrache:quest/bows/fire/clock/wall/save
execute unless data storage zbk_der_eisendrache:fire_quest fixed_saved run return 0
execute unless loaded 158 168 -111 run return 0
execute in zbk:door_storage unless loaded 0 64 -1056 run return 0
execute positioned 158.98 168.5 -110.5 rotated 90 0 run function zbk_der_eisendrache:quest/bows/fire/clock/animations/reveal
scoreboard players set @s raycast_distance 10001
# Stop upgraded-bow effects from creating an impact after the quest consumes this shot.
scoreboard players set #electric_storm_pending stats 0
scoreboard players set #electric_orb_pending stats 0
scoreboard players set #fire_pending stats 0
scoreboard players set #wolf_pending stats 0
scoreboard players set #void_pending stats 0
return 1
