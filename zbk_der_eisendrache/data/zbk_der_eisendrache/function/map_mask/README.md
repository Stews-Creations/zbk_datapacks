# Map mask

Run `/function zbk_der_eisendrache:map_mask/generate` as a player in the overworld. This replaces the previous mask, scans from all three ring centers and enables a two-minute green particle preview. It does not change blocks or quest progress. The saved cells are used by the Fire bow fireplace trail for landing checks and bounded downward building-hit searches. It scans connected ground from the existing three seed locations, not necessarily every accessible area of the map.

The scan follows four-way connected surfaces with one-block rises or drops, clear headroom, slabs, stairs and thin snow. Player clearance uses its own block tag rather than weapon-ray transparency: fences, walls, trapdoors and full snow layers block clearance. Stone slabs and cobbled-deepslate stairs remain valid footing. It rejects liquids, fences and walls. Barriers and light blocks are forbidden as footing and block both feet and head clearance, even though weapon rays can pass through them. Regenerate existing masks after changing these boundaries or scan rules. Ordinary wooden and iron door blocks are traversable for mask generation whether open or closed; doors are never accepted as footing. This does not open doors or change movement collision. Custom purchase-door walls made of ordinary blocks still obstruct the scan. Walkable scenery can still be included, and jumps, custom solid-block doors or larger drops can disconnect valid routes. Review before adopting the mask.

Four saved cells expand per tick, with one unloaded candidate retried per tick. Unloaded edges wait until approached; no chunks are force-loaded. Limits are 12,000 accepted surfaces, 60,000 tested positions and 192 walking steps from a seed. A stopped or capped scan is partial. `map_mask/status` reports saved, queued and waiting counts, running state and the safety-limit flag.

Use `/function zbk_der_eisendrache:map_mask/preview` to refresh the preview, `map_mask/hide` to hide it, or `map_mask/stop` to stop scanning while retaining results. Preview visits up to four players per tick, emitting up to 64 saved surfaces near each. Particles are visible to all nearby players, with one shared two-minute timer. Players elsewhere in the overworld get a local preview too.

Persistent storage `zbk_der_eisendrache:map_mask` holds coordinate-keyed accepted cells, visited positions, work queues and spatial preview buckets. No entity is created per cell. Reload and quest resets preserve the mask and pending scan. Scanning has no work when stopped; preview expires automatically. Actual route coverage and server impact must be checked on the authored map.

## Inspect saved coordinates

Use `/data get storage zbk_der_eisendrache:map_mask cells` to print accepted coordinates in chat. Large results may be truncated. Reload migrates saved data from the former storage automatically when no new mask exists.
