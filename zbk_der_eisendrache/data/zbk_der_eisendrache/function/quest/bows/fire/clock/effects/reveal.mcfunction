# One positional reveal burst at the arrow landing, not at each broken wall block.
playsound minecraft:item.firecharge.use master @a[distance=..20] ~ ~ ~ 0.9 0.8
playsound minecraft:entity.blaze.shoot master @a[distance=..20] ~ ~ ~ 0.45 0.7
particle minecraft:flame ~ ~ ~ 0.22 0.35 0.22 0.025 28 force @a[distance=..32]
particle minecraft:smoke ~ ~0.2 ~ 0.2 0.3 0.2 0.015 12 force @a[distance=..32]
scoreboard players set #arrow de_fq_fx 0
