scoreboard objectives add de_fm dummy
scoreboard players set #sixteen de_fm 16
# Preserve the previous saved mask before removing its old storage contents.
execute if data storage zbk_der_eisendrache:fire_mask cells unless data storage zbk_der_eisendrache:map_mask cells run data modify storage zbk_der_eisendrache:map_mask migrated set from storage zbk_der_eisendrache:fire_mask
execute if data storage zbk_der_eisendrache:map_mask migrated run function zbk_der_eisendrache:map_mask/migrate
