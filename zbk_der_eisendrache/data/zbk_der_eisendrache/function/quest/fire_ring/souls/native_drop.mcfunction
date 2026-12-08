# The native death item carries the actual credited player's UUID.
function zbk_der_eisendrache:quest/fire_ring/souls/native_owner with entity @s Item.components."minecraft:custom_data"
kill @s
