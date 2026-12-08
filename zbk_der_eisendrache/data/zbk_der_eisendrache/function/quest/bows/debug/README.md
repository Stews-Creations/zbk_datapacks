# Bow debug dialogs

Open the hidden operator menu as a player in the overworld with Der Eisendrache active:

```mcfunction
/function zbk_der_eisendrache:debug_bows
```

Choose Electric or Fire, then a test action. Each bow page uses short labels in two columns of 150-pixel buttons, with Back and Close controls. There are no links from regular gameplay or Build Kit menus. The command uses normal operator function permissions; hiding the menu is not a separate permission system. Every action rechecks player, map and dimension context, including clicks from an already-open dialog.

Electric offers Base Bow, bonfires, wall panels, soul pots/charged fires, reforging, empty ritual box, charged ritual box, upgraded weapon and weather-vane animation controls. Tests use existing Electric map placements. The charged-box shortcut also gives the Base Bow and plays the usual completion cue.

Soul pots and reforging prepare their exact stage even after a later test. Both clear later pot, reforging and ritual-box state using the normal reset path, which recovers pending bow deposits. Soul pots starts with empty pots; reforging starts with completed pots and a fresh reforging sequence.

Fire offers Base Bow, clock-wall restart, a fresh ten-second rocket-rock window, airborne rings, ring souls, clock symbol, fireplace trail, fireplace interaction, descending fireball, full-arrow pickup/empty box, charged box, ring preview controls and upgraded weapon.

Stage actions invoke the existing gameplay test functions at the caller's position. Their existing shared progress changes, ownership, teleportation, points and weapon grants still apply. Weapon-only grants and visual previews do not complete quest steps. The clock-wall action restarts Fire's quest; the rocket action binds Fire and resets the rock and later steps before opening its window. Neither command starts a rocket launch. The numeric dispatcher accepts only the listed action IDs; unknown IDs do nothing.

## Test destinations and map mask

Step buttons teleport to the authored test area before preparing that stage: Electric bonfire viewing platform, wall-run room, first soul pot, reforging arrow or ritual box; Fire rocket rock, jump pad, soul ring, clock, fireplace, fireball or box. Fireplace-trail setup selects its random symbol first, then teleports into the matching starting ring. Positions are fixed for this map and do not depend on markers being loaded at the caller's old location. Existing stage shortcuts retain their own teleports. Weapon grants and ring visibility previews keep the player in place.

The root menu's Map mask ON/OFF button controls the existing shared particle preview. Turning it on displays saved mask cells to nearby players for two minutes; turning it off stops further particles. It does not regenerate, clear, or stop generation of the saved mask. The menu refreshes after toggling, and its status is refreshed whenever reopened.
