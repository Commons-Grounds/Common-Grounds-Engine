# Luau Runtime Integration

Luau is the planned creator-facing scripting language for Common Grounds.

**Status: integration groundwork only.** This repository does not yet embed or execute Luau. Godot does not ship with a native Luau runtime; a maintained binding/native extension and an explicit sandbox/security design are prerequisites before creator scripts are enabled.

## Integration contract (draft)
- Creator scripts must execute in a restricted environment, never with unrestricted OS or filesystem access.
- Engine APIs should be exposed through a versioned Common Grounds API, not raw Godot objects.
- Runtime errors should be surfaced with script name, line, and readable diagnostics.
- Server-authoritative gameplay must not trust client script results.
- The API contract and runtime implementation will be covered by automated tests before public use.

See the roadmap for planned milestones.
