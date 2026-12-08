# Ritual box model repair

Older worlds can retain invisible manually placed box displays referencing `zbk_map_2` models. Stand downstairs so all four boxes are loaded, then run:

```mcfunction
/function zbk_der_eisendrache:quest/bows/ritual_boxes/repair_models
```

This repairs the four known legacy model IDs and restores `view_range:0.5f` on recognized current box models. A saved value of zero hides a box even when its model ID is correct. The command acts only on existing `de_bow_box` item displays in the overworld. Positions, rotations, tags and quest progress remain unchanged. Repeating it is safe. Unloaded boxes must be loaded before running it. Install the matching Der Eisendrache resource pack.
