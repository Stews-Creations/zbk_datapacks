scoreboard objectives add de_fq_stage dummy
scoreboard objectives add de_fq_timer dummy
# Retained only to restore existing prototype placements safely.
scoreboard objectives add de_fq_walls dummy
scoreboard objectives add de_fq_broken dummy
execute if data storage zbk_der_eisendrache:fire_quest placed in zbk:door_storage run forceload add 0 -1040
# Fixed 1x3x3 snapshot, separate from both prototype and Electric snapshots.
execute in zbk:door_storage run forceload add 0 -1056

scoreboard objectives add de_fq_fx dummy
