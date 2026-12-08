scoreboard players set #cd_repair_cell global 0
# Only copy a remaining barrier into an empty saved cell; never clear live blocks.
$execute in minecraft:overworld unless loaded $(x) $(y) $(z) run return run scoreboard players set #cd_repair_complete global 0
$execute in minecraft:overworld unless block $(x) $(y) $(z) minecraft:barrier run return 0
$execute in zbk:door_storage store success score #cd_repair_forced global run forceload query $(sx) $(sz)
$execute in zbk:door_storage run forceload add $(sx) $(sz)
$execute in zbk:door_storage unless loaded $(sx) $(sy) $(sz) run scoreboard players set #cd_repair_complete global 0
$execute in zbk:door_storage if block $(sx) $(sy) $(sz) minecraft:air run function zbk:map_elements/custom_door/reset/recovery/write_barrier {sx:$(sx),sy:$(sy),sz:$(sz)}
$execute if score #cd_repair_forced global matches 0 in zbk:door_storage run forceload remove $(sx) $(sz)
