# Called at the explosion center, as the shooter; retain release eligibility.
execute unless score #gun_id stats matches 11 run return 0
execute unless score #is_explosive stats matches 1 run return 0
execute unless score @s de_ft_shot matches 1 run return 0
execute unless score #stage de_ft_state matches 1 run return 0
execute unless score @s id = #2 de_bow_owner run return 0
execute unless function zbk_der_eisendrache:quest/bows/fire/trail/checks/ready run return 0
execute if score #symbol de_fp_state matches 1 run return run function zbk_der_eisendrache:quest/bows/fire/trail/checks/blast_overlap {xmin:22700,xmax:22800,ymin:15500,ymax:15800,zmin:-9600,zmax:-9300}
execute if score #symbol de_fp_state matches 2 run return run function zbk_der_eisendrache:quest/bows/fire/trail/checks/blast_overlap {xmin:19400,xmax:19700,ymin:15400,ymax:15700,zmin:-2800,zmax:-2700}
execute if score #symbol de_fp_state matches 3 run return run function zbk_der_eisendrache:quest/bows/fire/trail/checks/blast_overlap {xmin:20300,xmax:20400,ymin:14900,ymax:15200,zmin:-1400,zmax:-1100}
return 0
