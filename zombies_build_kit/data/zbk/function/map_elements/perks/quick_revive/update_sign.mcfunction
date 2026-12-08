# === UPDATE QUICK REVIVE MACHINE SIGN ===
# Modify the block one blocks below (~ ~-1 ~)
# Place command block above sign and run command

data merge block ~ ~-1 ~ {allow_op_features:1b}
data modify block ~ ~-1 ~ front_text set value {messages:["",{ "text":"Purchase","color":"gold","click_event":{"action":"run_command","command":"/function zbk:map_elements/perks/quick_revive/buy"}},"",""]}
