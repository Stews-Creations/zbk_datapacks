scoreboard players set #cd_save_ok global 0
$execute in zbk:door_storage run forceload add $(storage_x) $(storage_z) $(storage_end_x) $(storage_end_z)
$clone from zbk:door_storage $(storage_x) $(storage_y) -4096 $(storage_end_x) $(storage_end_y) $(stage_end_z) to zbk:door_storage $(storage_x) $(storage_y) $(storage_z) replace force
# A byte-for-byte block comparison also accepts an unchanged snapshot.
$execute in zbk:door_storage if blocks $(storage_x) $(storage_y) -4096 $(storage_end_x) $(storage_end_y) $(stage_end_z) $(storage_x) $(storage_y) $(storage_z) all run scoreboard players set #cd_save_ok global 1
$execute in zbk:door_storage run forceload remove $(storage_x) $(storage_z) $(storage_end_x) $(storage_end_z)
