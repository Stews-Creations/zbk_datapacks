# Fire bow fireplace trail

After the [clock reveals a symbol](../symbols/README.md), start inside its bright ring and use the Base Bow to reach the matching fireplace in at most five shots. A valid landing or matching-fireplace hit counts as one shot, whether quick or charged; normal weapon ammunition costs still apply.

The first shot must start inside the selected ring. A hit on a saved map-mask cell with currently valid clearance creates a persistent volcanic waypoint using the same eight shard models and emergence poses as the charged Fire bow prison. The effect is cosmetic: it does not capture, damage or spread to enemies. Stand on the ground within one block of the latest waypoint to continue. Jumping from a valid starting position retains shot eligibility and the ready cue until landing. Landing outside the current point, advancing to a new waypoint, downing, losing ownership or enabling creative flight clears that eligibility. Small flames and orange dust appear beside the owner's aim while in a valid firing position or jumping from it. The cue follows the Electric Bow charged-spark placement: 0.3 blocks right, 0.15 below eye level and 0.65 forward, following the player's view. Nearby players can see the particles. Gameplay feedback uses particles and sounds without ready text, shot-count text or failure chat. Only the latest waypoint is eligible; old ones disappear. Before the first valid landing, the starting ring remains eligible.

Shots released outside the current firing position are ordinary combat shots and do not spend quest attempts. Void misses, enemy hits, wrong fireplaces and impacts without a valid masked landing also leave the count and latest waypoint unchanged. The release captures eligibility, but the count is committed only when a waypoint or the correct fireplace is accepted. After five valid waypoints without reaching the fireplace, the attempt clears and the owner must return to the same lit ring. The symbol and completed soul progress remain intact. Other weapons and players do not spend attempts. Downing or changing Fire ownership cancels an active route.

Building hits try a small fan of seven approach-side columns, up to 1.75 blocks back and half a block to either side, searching down at most 64 blocks for a saved mask cell with valid clearance. The original column is preferred, then nearby columns accommodate trim, uneven footing and slight changes in aim. The search stops at unloaded chunks or obstructing surfaces rather than passing through roofs or barriers. A short descending flame effect shows accepted wall hits, and the new fire point appears on the ground. The saved mask is read directly; no map generation runs during shots. Missing or incomplete mask coverage rejects landings without spending an attempt. Generate and review the mask before testing this step.

A direct hit or an explosion overlapping the matching fireplace finishes the shooting route on shots 1-5. The matching fireplace then emits continuous purple particles. The bound Fire quest owner must right-click or melee its interaction target within five blocks to complete the step; other players and spectators cannot complete it. Completion plays a global sound, removes the interaction target and places the broken Fire arrow item model inside that fireplace, with its base resting on the hearth behind the interaction target. The broken arrow and purple effect remain until the castle fireball explodes. The explosion removes the fireplace arrow and target, stops further purple particles, and prevents reconstruction after reload or chunk loading. Previously emitted particles fade naturally. Before the explosion, missing targets and placed arrow displays rebuild when their chunk loads, without duplicating the arrow or replaying completion. Finishing in three shots or fewer spawns one collectible Max Ammo in front of that fireplace; shots 4-5 complete without the bonus. The reward uses the core pickup, rotation and 30-second expiration behavior, and can be collected by any player. It is a guaranteed quest reward and does not consume the normal random-drop allowance. Repeated hits cannot duplicate it.

## Fixed destination mapping

| Clock symbol | Starting ring center | Fireplace backing block |
| --- | --- | --- |
| Two arrows | `159 162 -58` | `227 156 -95` |
| Cross | `126 135 -22` | `195 155 -28` |
| Three arrow rows | `140 160 -97` | `203 150 -13` |

Each fireplace accepts its three-block-wide, three-block-high backing-wall area centered on the supplied symbol block. No interaction entities are added to the rings or waypoints. The Base Bow explosion also accepts any overlap with this area: three blocks of radius for quick shots and four for charged shots, using the active weapon profile. Both terrain and enemy-hit explosions qualify. Corner misses outside the spherical blast radius do not count, and release eligibility is still required.

## State and lifecycle

`#stage de_ft_state` is ready (0), attempting (1), awaiting fireplace interaction (2), or complete (3). `#shots` stores the current attempt count, `#owner` its stable player ID, `#reward` prevents duplicate bonuses, and `#epoch` invalidates stale unloaded runtime entities. `de_ft_shot` captures release eligibility and is cleared when that shot ends. The current Base Bow resolves its curved ray synchronously; any future asynchronous projectile must carry its own eligibility snapshot.

Storage `zbk_der_eisendrache:fire_trail anchor` retains the latest waypoint position. Loaded presentation reconstructs from it. The stage works without an active match, with the DE provider active. Resetting the symbols or an earlier Fire stage clears route progress, effects and unclaimed quest rewards. The existing symbol test shortcut prepares this stage after interacting with the clock.

Refresh the matching DE resource pack for the volcanic shard models. In-map testing should confirm the one-block standing tolerance, terrain access and fireplace target bounds on each route.

## Direct test setup

```mcfunction
function zbk_der_eisendrache:quest/bows/fire/trail/management/test
```

Run as a player in the overworld with DE active. This binds Fire, gives the Base Bow and 5,000 points, unlocks jump pads, completes all ring objectives and randomly selects a revealed symbol without requiring clock interaction or its spin. The selected ring lights up and chat names its coordinates and destination. The five-shot attempt starts empty; repeated use resets the route and picks a new random symbol.

## Map mask

See the [map mask commands](../../../../map_mask/README.md) for generation and shared preview. The saved mask controls valid trail landings and downward building-hit searches.

## Power diagnostics

`function zbk_der_eisendrache:quest/bows/fire/trail/debug/trace_test` runs the normal test shortcut and records the castle lever and power marker before, immediately after, and 1, 20 and 100 ticks later. Results print once after five seconds and remain in `zbk_der_eisendrache:power_trace samples`. Each snapshot includes chunk availability, lever state, global power and the marker's identity and tags when present. The diagnostic does not repair or modify power; only the normal quest shortcut changes gameplay. Use it while reproducing an ordering problem, not during ordinary play.

## Fireplace interaction test

Run `function zbk_der_eisendrache:quest/bows/fire/trail/management/test_fireplace` to skip directly to the cross fireplace interaction. It binds Fire, prepares the preceding objectives, resets the trail and any previously placed arrow, selects the cross symbol and teleports the player in front of its purple effect. Right-click or melee to place the broken Fire arrow. Repeating the command resets this test without awarding Max Ammo or printing a fireplace-ready message.

## Castle fireball and full arrow

Placing the broken arrow lowers the castle fireball from Y 180.5 to Y 167 over about 2.7 seconds. The Fire owner can right-click or melee it within five blocks. It rises 3 blocks and expands over 30 ticks, then bursts with global sound and cosmetic explosion particles; terrain and players are not damaged. The full Fire arrow floats down from the explosion for about 1.7 seconds, surrounded by small flames and orange dust. Those particles continue after landing. It becomes collectible on the courtyard floor at `159.5 163.32 -57.5`. Interacting with that arrow completes its pickup once.

`#orb_state de_ft_state` stores high (0), descending (1), interactable (2), rising (3), arrow available (4), or arrow collected (5). Height and animation time persist in `#orb_y` and `#orb_time`. Missing displays and targets reconstruct without replaying rewards. State 5 unlocks the [Fire ritual box](../ritual_box/README.md), where the bound owner places the arrow, collects souls and exchanges the Base Bow. Reset clears the arrow and restores the fireball size and height.

Run `function zbk_der_eisendrache:quest/bows/fire/trail/management/test_orb` to prepare the quest, complete the fireplace interaction, and watch the descent from the courtyard. The waiting interaction moves with the fireball to Y 165.5; the burst is at Y 170. The ground arrow position stays unchanged.

The landed arrow pickup interaction is 1 block wide and 1 block tall. The waiting fireball retains its 3-by-3 interaction. Existing loaded arrow targets adopt the smaller size on the next quest tick.

Run `function zbk_der_eisendrache:quest/bows/fire/trail/management/test_arrow` to collect the full quest arrow immediately and teleport to the empty downstairs Fire box.
