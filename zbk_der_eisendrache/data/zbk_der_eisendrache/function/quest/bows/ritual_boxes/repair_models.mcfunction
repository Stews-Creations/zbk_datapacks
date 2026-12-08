# Update only existing legacy box models; preserve placement, tags and quest state.
execute in minecraft:overworld as @e[type=item_display,tag=de_bow_box] if data entity @s item.components."minecraft:item_model" run function zbk_der_eisendrache:quest/bows/ritual_boxes/repair_one {model:"fire"}
execute in minecraft:overworld as @e[type=item_display,tag=de_bow_box] if data entity @s item.components."minecraft:item_model" run function zbk_der_eisendrache:quest/bows/ritual_boxes/repair_one {model:"lightning"}
execute in minecraft:overworld as @e[type=item_display,tag=de_bow_box] if data entity @s item.components."minecraft:item_model" run function zbk_der_eisendrache:quest/bows/ritual_boxes/repair_one {model:"wolf"}
execute in minecraft:overworld as @e[type=item_display,tag=de_bow_box] if data entity @s item.components."minecraft:item_model" run function zbk_der_eisendrache:quest/bows/ritual_boxes/repair_one {model:"void"}
