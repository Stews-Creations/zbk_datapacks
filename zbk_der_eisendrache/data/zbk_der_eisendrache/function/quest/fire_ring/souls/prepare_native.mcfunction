# Retain authored custom loot. Wrap default piglin rewards for native death credit.
execute if data entity @s DeathLootTable unless data entity @s {DeathLootTable:"minecraft:entities/zombified_piglin"} run return 0
data merge entity @s {DeathLootTable:"zbk_der_eisendrache:quest/fire_ring/piglin"}
