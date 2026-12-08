# Fire fireplace symbols

After all three [soul rings](../../../fire_ring/README.md) deliver their fireballs, the bound Fire quest owner returns to the revealed clock. Melee the clock interaction or right-click it within 4.5 blocks to reveal one randomly chosen glowing orange fireplace symbol. Other players, downed players, spectators and early interactions cannot reveal it. The choice persists across repeated interactions and chunk unloading until the Fire quest resets.

The clock cue appears at `158.79 169.14 -110.5`, facing west. The fixed fireplace displays always show stone-textured versions of the same three symbols while DE is active. They sit 0.015 blocks in front of the backing block, on the west face for both arrow signs and the north face for the cross. These are thin cosmetic item models; no terrain, fire or lava is placed. Native geometry follows the supplied rune silhouettes, with no text label or outline.

| Symbol | Fireplace backing block | Player approach |
| --- | --- | --- |
| Arrow over two triangles and line | `227 156 -95` | Facing east |
| Three arrow rows | `203 150 -13` | Facing east |
| Flared cross | `195 155 -28` | Facing south |

## Test shortcut

Run in overworld chat with Der Eisendrache active:

```mcfunction
function zbk_der_eisendrache:quest/bows/fire/symbols/management/test
```

This includes the existing Fire test setup, Base Bow, 5,000 points and unlocked jump pads, then completes all three soul rings and darkens them. It prepares the original clock when its chunk loads using the existing wall snapshot and reveal. Invalid or unsaved wall layouts are never blindly replaced. Approach the clock and interact to select a symbol. A match does not need to be running.

## State and lifecycle

`#symbol de_fp_state` is zero before interaction, then 1-3 for the chosen symbol. `#test_clock` tracks deferred clock preparation for the shortcut. Displays and the interaction are derived runtime entities tagged `de_fp_runtime`; missing pieces rebuild when their fixed chunks load. Fire-ring initialization resets this downstream selection, so clock/rock/ring resets and provider cleanup clear it too. Fireplace coordinates remain fixed in the display functions.

The matching resource pack supplies three original native models under `quest/bows/fire/fireplace/symbol_1` through `symbol_3`. Custom-model-data tint keeps the fireplace glyph natural gray stone and makes the selected clock glyph orange. Refresh with F3+T. Client appearance, placement and melee reach still need an in-map check.

Fireplace glyphs use continuous stone-texture UVs and world lighting. The red in the reference images was an annotation, not the intended material.

On clock interaction, the separate six-spoke wheel spins twice over two seconds and slows to a stop before revealing the selected symbol. The stained-glass frame remains still. The clock cue uses a bright orange material at full display brightness, without an outline; fireplace symbols remain natural stone. Reset cancels the spin and hides the cue.

## Selected ring

When the wheel stops and the symbol is revealed, its matching completed ring returns to bright animated orange. The other two remain dark. Cross selects `126 135 -22` (ring 3); three arrow rows select `140 160 -97` (ring 1); two arrows select `159 162 -58` (ring 2). The selected ring reconstructs bright when its chunk loads, even with the clock unloaded. Soul counts remain complete and no airborne interaction hitboxes return. Reset clears the selection.

The selected ring begins the [five-shot fireplace trail](../trail/README.md). Completing that route in at most three shots awards a collectible Max Ammo.
