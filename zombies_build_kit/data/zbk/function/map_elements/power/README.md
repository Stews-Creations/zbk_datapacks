# Power

A persistent `power_marker` inside the lever block registers a switch with the shared power system. Turning a registered switch on activates power, lamps, powered doors and power-on events. The Build Kit Power Switch places a registered switch and a separate authoring marker.

Initialization resets power and registered levers. Lever synchronization preserves wall, floor or ceiling mounting and facing, regardless of the supporting block material. Unregistered decorative levers are untouched. A lever without a power marker does not activate or reset with the power system.

To register an existing map lever whose marker is missing, aim directly at it from within six blocks and run `/function zbk:map_elements/power/management/bind_target`. This adds a persistent marker without replacing surrounding blocks, avoids duplicate markers and synchronizes the lever with current power state. It does not change unrelated levers. Right-click its marker with the Build Manager to open Bound Power Lever controls. Remove Binding unregisters the nearest manually bound lever within six blocks and preserves the lever, surrounding build and current global power state. The same action is available as `/function zbk:map_elements/power/management/unbind_nearest`. Structure-created power switches retain their separate structure deletion controls.

While power is on, loaded powered doors that have not opened receive the active state. This includes doors whose chunks load after activation and custom powered doors whose linked sign and corner load at different times. Purchase tags prevent repeated opening effects.
