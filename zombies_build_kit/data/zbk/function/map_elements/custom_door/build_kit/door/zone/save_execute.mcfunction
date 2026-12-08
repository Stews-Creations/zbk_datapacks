# Stage first so a failed source read cannot replace the saved snapshot.
# Reserved staging strip: same X/Y as the door slot, Z shifted by -4096.
scoreboard players set #cd_save_ok global 0
$execute in zbk:door_storage run forceload add $(storage_x) -4096 $(storage_end_x) $(stage_end_z)
# Make the first staging block differ from the source, ensuring a successful clone has a nonzero result.
$execute in minecraft:overworld if block $(min_x) $(min_y) $(min_z) minecraft:barrier in zbk:door_storage run setblock $(storage_x) $(storage_y) -4096 minecraft:stone
$execute in minecraft:overworld unless block $(min_x) $(min_y) $(min_z) minecraft:barrier in zbk:door_storage run setblock $(storage_x) $(storage_y) -4096 minecraft:barrier
$execute store success score #cd_save_ok global run clone from minecraft:overworld $(min_x) $(min_y) $(min_z) $(max_x) $(max_y) $(max_z) to zbk:door_storage $(storage_x) $(storage_y) -4096 replace force
$execute if score #cd_save_ok global matches 1 run function zbk:map_elements/custom_door/build_kit/door/zone/save_commit {storage_x:$(storage_x),storage_y:$(storage_y),storage_z:$(storage_z),storage_end_x:$(storage_end_x),storage_end_y:$(storage_end_y),storage_end_z:$(storage_end_z),stage_end_z:$(stage_end_z)}
$execute in zbk:door_storage run forceload remove $(storage_x) -4096 $(storage_end_x) $(stage_end_z)
