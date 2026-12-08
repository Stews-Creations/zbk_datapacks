execute unless data storage zbk_der_eisendrache:fire_quest {fixed_broken:1b,fixed_saved:1b} run return 0
execute unless loaded 158 168 -111 run return 0
execute in zbk:door_storage unless loaded 0 64 -1056 run return 0
scoreboard players set #de_fq_restored temp 0
execute store success score #de_fq_restored temp run clone from zbk:door_storage 0 64 -1056 0 66 -1054 158 167 -112 replace force
execute if score #de_fq_restored temp matches 1 run data remove storage zbk_der_eisendrache:fire_quest fixed_broken
