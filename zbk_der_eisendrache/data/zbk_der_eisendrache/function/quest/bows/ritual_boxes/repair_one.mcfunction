$execute if entity @s[nbt={item:{components:{"minecraft:item_model":"zbk_map_2:quest/bows/ritual_boxes/$(model)"}}}] run data modify entity @s item.components."minecraft:item_model" set value "zbk_der_eisendrache:quest/bows/ritual_boxes/$(model)"
# Restore visibility on recognized boxes, including models already repaired.
$execute if entity @s[nbt={item:{components:{"minecraft:item_model":"zbk_der_eisendrache:quest/bows/ritual_boxes/$(model)"}}}] run data merge entity @s {view_range:0.5f}
