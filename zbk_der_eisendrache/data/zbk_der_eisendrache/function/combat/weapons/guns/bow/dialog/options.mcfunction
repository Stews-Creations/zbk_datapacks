execute unless score #active zbk.de matches 1 run return 0
scoreboard players enable @s de_bow_give
data modify storage zbk:build_kit wonder_dialog.actions insert 1 value {"label":{"text":"Void Bow","color":"light_purple"},"action":{"type":"run_command","command":"trigger de_bow_give set 4"}}
data modify storage zbk:build_kit wonder_dialog.actions insert 1 value {"label":{"text":"Wolf Bow","color":"dark_aqua"},"action":{"type":"run_command","command":"trigger de_bow_give set 3"}}
data modify storage zbk:build_kit wonder_dialog.actions insert 1 value {"label":{"text":"Fire Bow","color":"gold"},"action":{"type":"run_command","command":"trigger de_bow_give set 2"}}
data modify storage zbk:build_kit wonder_dialog.actions insert 1 value {"label":{"text":"Electric Bow","color":"aqua"},"action":{"type":"run_command","command":"trigger de_bow_give set 1"}}
data modify storage zbk:build_kit wonder_dialog.actions insert 1 value {"label":{"text":"Base Bow","color":"yellow"},"action":{"type":"run_command","command":"trigger de_bow_give set 5"}}
