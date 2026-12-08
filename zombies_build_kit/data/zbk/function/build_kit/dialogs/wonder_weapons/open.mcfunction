scoreboard players set @s ui_wonder 0
scoreboard players enable @s ui_wonder
data modify storage zbk:build_kit wonder_dialog set value {"type":"minecraft:multi_action","title":"Wonder Weapons","external_title":"Wonder Weapons","body":[{"type":"minecraft:plain_message","contents":"Choose a wonder weapon to equip."}],"actions":[{"label":{"text":"Ray Gun","color":"aqua"},"action":{"type":"run_command","command":"trigger give_ray_gun set 1"}},{"label":{"text":"Back","color":"white"},"action":{"type":"show_dialog","dialog":"zbk:player_tools/weapons"}}],"exit_action":{"label":{"text":"Close","color":"white"}},"columns":2,"pause":false}
function zbk:build_kit/events/wonder_weapons_open
function zbk:build_kit/dialogs/wonder_weapons/show with storage zbk:build_kit
data remove storage zbk:build_kit wonder_dialog
