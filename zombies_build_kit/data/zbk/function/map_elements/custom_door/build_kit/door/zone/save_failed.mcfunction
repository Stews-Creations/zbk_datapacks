tellraw @p {text:"Door save failed: blocks could not be copied and verified. Previous saved settings and displays were kept. Load the full door area and retry.",color:"red"}
tag @e[tag=cd_save_self] remove cd_save_self
tag @e[tag=cd_save_partner] remove cd_save_partner
tag @e[tag=cd_save_target] remove cd_save_target
return 0
