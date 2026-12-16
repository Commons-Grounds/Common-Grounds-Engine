# Common Grounds Engine

**A creator-first, stylized 3D game engine foundation** for Common Grounds. This project uses Godot 4 as its rendering and physics foundation while developing a distinct Common Grounds runtime and creator API.

> Early prototype: the project currently contains a bootable demo world and a starter player controller. Luau, multiplayer, and the full creator editor are planned—not implemented yet.

## Run it
1. Install a current stable Godot 4 release.
2. Clone this repository.
3. Open the repository's project.godot in Godot.
4. Press F6/F5 to run the demo.

Controls: WASD move, mouse look, Space jump, Esc release cursor, left-click recapture cursor.

## Project map
- runtime/ — startup scene and player controller
- engine/objects/ — first Common Grounds object prototypes
- engine/world/ — world root API
- scripting/luau/ — integration plan and runtime contract
- docs/ — architecture and roadmap

## Development
See docs/ARCHITECTURE.md and docs/ROADMAP.md. CI runs a headless editor import and startup smoke check.
