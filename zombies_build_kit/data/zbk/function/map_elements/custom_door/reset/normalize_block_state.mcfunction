# Legacy saved block displays use Name/Properties; Minecraft 26.3 uses id/properties.
# Retain explicit modern fields if a mixed-format entry already supplies them.
execute unless data storage zbk:temp restore_bds[0].block_state.id run data modify storage zbk:temp restore_bds[0].block_state.id set from storage zbk:temp restore_bds[0].block_state.Name
execute unless data storage zbk:temp restore_bds[0].block_state.properties if data storage zbk:temp restore_bds[0].block_state.Properties run data modify storage zbk:temp restore_bds[0].block_state.properties set from storage zbk:temp restore_bds[0].block_state.Properties
data remove storage zbk:temp restore_bds[0].block_state.Name
data remove storage zbk:temp restore_bds[0].block_state.Properties
