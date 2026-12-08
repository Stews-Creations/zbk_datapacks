# Cleanup intentionally runs outside the active stage as well as during reset.
# Remove transient content and travelling orbs, leaving persistent placement available for reconstruction.

kill @e[tag=de_fb_runtime]
kill @e[tag=de_fb_orb]
scoreboard players set #active de_fb_state 0
