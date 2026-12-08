# Finished airborne targets must not intercept later combat or melee.
execute if score #total de_fc_done matches 3.. run kill @e[type=interaction,tag=de_fc_runtime]
