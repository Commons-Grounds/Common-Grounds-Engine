# Common Grounds Engine Architecture

## Current foundation
- **Godot 4** provides rendering, physics, scene lifecycle, audio and editor tooling.
- **Common Grounds object layer** introduces creator-facing concepts (CGWorld, CGModel, CGPart, CGInstance) without exposing engine internals as the permanent public API.
- **Runtime bootstrap** builds a small stylized test world and spawns a keyboard/mouse character controller.
- **Luau** is planned as the creator scripting language. It is not yet embedded or runnable.

## Layer boundaries
1. Experience content and scenes
2. Common Grounds runtime and object model
3. Godot platform services
4. Later: sandboxed Luau VM and multiplayer server-authoritative layer

Keep modules small and define API contracts before coupling the editor, runtime, and network code. Do not treat client state as trusted for multiplayer authority.
