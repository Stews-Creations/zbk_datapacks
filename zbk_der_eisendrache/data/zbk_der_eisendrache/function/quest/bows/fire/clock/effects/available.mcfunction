# Called at the fixed landing position, only while the arrow is unclaimed.
execute if score #2 de_bow_owner matches 1.. run return run scoreboard players set #arrow de_fq_fx 0
scoreboard players add #arrow de_fq_fx 1
execute if score #arrow de_fq_fx matches 1 run playsound minecraft:block.fire.ambient master @a[distance=..12] ~ ~ ~ 0.45 1.1
scoreboard players operation #de_fq_particle temp = #arrow de_fq_fx
scoreboard players set #de_fq_interval temp 4
scoreboard players operation #de_fq_particle temp %= #de_fq_interval temp
execute if score #de_fq_particle temp matches 0 run particle minecraft:small_flame ~ ~ ~ 0.12 0.27 0.12 0.008 4 force @a[distance=..24]
execute if score #de_fq_particle temp matches 0 run particle minecraft:smoke ~ ~0.15 ~ 0.08 0.16 0.08 0.005 1 force @a[distance=..24]
execute if score #arrow de_fq_fx matches 60.. run scoreboard players set #arrow de_fq_fx 0
