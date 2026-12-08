# Custom doors

Custom doors are reusable across maps. Persistent `custom_door_1` corner markers store saved display data; `custom_door_sign` markers own purchase settings and link to door zones through `custom_door_id`. Sign UI entities are associated with their marker through `cd_sign_uid`.

## Lifecycle and ownership

`on_load` creates objectives and calls `initialize`. Initialization resets loaded sign markers, restores their saved block and item displays, recreates purchase UI, and resets floating emitters. Purchased doors also restore their saved blocks. Build Kit authoring lives under `build_kit/management/custom_door` and `custom_door_sign` and calls this runtime module for restoration and UI updates.

| Folder | Responsibility |
| --- | --- |
| `reset/` | Restore saved zones and runtime displays |
| `management/` | Create and update purchase UI |
| `buy/` | Purchase, linked opening, and UI removal |
| `animations/` | Animate opening and clean up door displays |
| `float/` | Floating presentation and particles |

## Verified zone saves

Saving first clones the live door into a staging strip in `zbk:door_storage` at the door slot's X/Y and Z=-4096. Only a successful staging copy is committed to the normal slot, and its blocks are compared before saved metadata or display lists are replaced. Failed source reads leave the previous snapshot untouched and report a failed save. Unchanged snapshots and intentionally empty, display-only zones remain valid. The staging strip is reserved for door saves.

## Saved block-state compatibility

Restoration accepts legacy saved block displays using `Name` and `Properties`, converting the working copy to Minecraft 26.3 `id` and `properties` fields. Slab, stair and other block properties are preserved. Modern saved entries remain unchanged, and persistent marker data is not rewritten. Reload rebuilds affected door displays from their existing saved geometry.

## Display ranges

Restored block and item displays use `view_range:0.35f`. Purchase text uses `view_range:0.125f`, matching wall-gun labels. These are range multipliers, not distances in blocks; effective visibility depends on client entity-distance settings.

The summon functions apply the model range whenever a saved door is restored, including reset and reload. Sign creation and updates apply the text range. Saved geometry and transformations remain the source of truth, while these rendering defaults are owned by the runtime module. Manually changed display ranges are replaced when those entities are rebuilt. Ordinary blocks in a door zone retain normal chunk rendering.

Continuous floating-door particles are sent only to players within 22.4 blocks of the zone center emitter (64 blocks multiplied by 0.35). The particle macro is skipped when no player is in that radius. This fixed server-side distance does not scale with client entity-distance settings, so it approximates rather than exactly follows the model visibility range. Placement and one-shot opening effects retain their existing behavior.

## Highlight updates

Each tick marks the nearest eligible door corner for every player holding the Build Manager. It then processes nearby corners followed by already-active corners that are no longer nearby. All players' proximity tags remain available until both passes finish, preserving linked-pair highlighting while either corner is near a builder and clearing stale highlights after builders leave or switch items. Idle, unhighlighted corners no longer invoke the per-corner helper. Gameplay opening and floating effects retain their timing.

Builder proximity uses a direct main-hand check for a stick with `build_manager:true`. It is recomputed every tick before linked-door highlight decisions.

## Editor and animation folders

`build_kit/door/` and `build_kit/sign/` own their respective editors and Build Manager handlers. Animation block clearing lives in `animations/clearing/`; layer movement lives in `animations/layers/`. Highlighting, saved-zone storage, and scratch-state ordering remain owned by the corresponding editor operations.

## Recover missing barrier snapshots

If a custom door loses its visible displays on opening but its barrier collision remains, an empty saved block snapshot can be the cause. Stand within eight blocks of its first corner and run `/function zbk:map_elements/custom_door/management/repair_barriers`. The nearest door is selected. This copies only remaining barrier blocks within its saved zone into empty snapshot cells; live blocks and existing saved blocks are preserved. It cannot recover blocks that are already missing. Reload after repair, then test opening the door again.

For a map-wide pass, run `/function zbk:map_elements/custom_door/management/repair_all_barriers`. It attempts one loaded first-corner marker per tick and remembers fully checked markers for that pass. If any source or snapshot cells are unavailable, the door stays eligible for retry. Attempts rotate so a partial door does not prevent other doors from being checked. Walk through other areas to include unloaded doors. The repair pass survives reload; running the command again starts a new pass. `/function zbk:map_elements/custom_door/management/repair_barriers_status` reports checked doors and recovered cells. This recovery requires the barrier blocks to remain in the live door zone; already-missing blocks cannot be reconstructed this way.
