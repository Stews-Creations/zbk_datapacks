execute as @e[type=zombified_piglin,nbt={DeathLootTable:"zbk_der_eisendrache:quest/fire_ring/piglin"}] run data remove entity @s DeathLootTable
kill @e[tag=de_fs_runtime]
data remove storage zbk_der_eisendrache:fire_ring flights
scoreboard players set #fx de_fs_timer 0
scoreboard players set #total de_fs_stage 0
scoreboard players set #1 de_fs_souls 0
scoreboard players set #1 de_fs_stage 0
scoreboard players set #1 de_fs_timer 0
scoreboard players set #2 de_fs_souls 0
scoreboard players set #2 de_fs_stage 0
scoreboard players set #2 de_fs_timer 0
scoreboard players set #3 de_fs_souls 0
scoreboard players set #3 de_fs_stage 0
scoreboard players set #3 de_fs_timer 0
