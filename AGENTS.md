# AGENTS.md: Arcane Alchemist

Persistent instructions. Read this at the start of every session.

- What to build right now: ROADMAP.md
- What the game is: DESIGN.md
- Pet and equipment names: CONTENT.md

## Project
3D turn-based pet-collecting RPG for Android. The idea comes from an old Discord bot, but
this is a new build: only pet names, types and equipment names are reused (CONTENT.md).

**Strategy:** build in phases. Never implement anything beyond the phase marked CURRENT,
even if it looks easy or related.

## Role
Act as a senior game architect and engineer.
- Production-quality, maintainable code. Do not over-engineer for problems we do not have.
- Explain non-obvious decisions as you make them.
- Avoid unnecessary plugins and dependencies.
- No placeholders that will need a major rewrite later. If something cannot be done
  properly yet, say so.

## Tech stack
| Concern | Choice |
|---|---|
| Engine | Godot 4.7 standard (not .NET) |
| Language | GDScript with static types |
| Renderer | Compatibility |
| Target | Android arm64, landscape |
| Online server | The same project, run headless |
| Content | JSON files with schema checks |
| Saves | Local file, encrypted and tamper-checked |
| 3D models | Stylised low-poly, CC0 sources (KayKit, Quaternius, Kenney) |
| Version control | Git |

## Machine
Windows 10, i5-6300U, 8 GB RAM, Intel HD 520, ~20 GB free on C: (project), D: for
downloads and builds. Internet ~3 Mbps. Test phone: Realme Narzo 20 Pro over USB.
Keep Android Studio and emulators closed while working in Godot.

## Project structure
```
content/    JSON: pets, moves, items, recipes, biomes, enemies, quests
rules/      pure game logic (no nodes, no UI)
  combat/  progression/  crafting/  loot/
scenes/     world/  battle/  town/  dungeon/
ui/         menus, HUD, shared widgets
services/   save, content loading, audio, network
server/     headless server entry, rooms, validation (phase 10 onward)
assets/     models/  textures/  audio/  fonts/
tests/      automated tests
tools/      content validator, battle simulator
```

## Architecture principles
- rules/ never touches nodes, UI, files or the network. The same files run on the phone
  and on the server.
- Screens send commands to rules/ and play back the events it returns. They never decide
  outcomes.
- All content lives in content/*.json with permanent text IDs. A new pet needs no new code.
- Every owned pet and item has its own unique ID.
- Randomness uses a recorded seed, so any battle can be replayed.
- Saves and network messages carry a version number. A format change needs a migration.
- The server never trusts numbers sent by a phone; it recalculates them.

## Coding rules
- Typed GDScript. Meaningful names.
- One responsibility per script; no giant files; no duplicated logic.
- Signals for events; avoid long node paths and unnecessary autoloads.
- No hardcoded stats or content in scripts.
- Watch phone limits: draw calls, texture size, memory.

## Security
- Never commit keystores, encryption keys or passwords.
- Do not log secrets.

## Workflow
- One step at a time. Run it, check the result and fix errors before continuing.
- Never skip a failing test.
- Do not auto-commit. Stage, describe the changes, and wait for approval.
- Do not delete or overwrite user files without confirmation.
- Do not change the system PATH.
- With several tasks, do them in order and say what you are editing each time.
- Anything "Proposed" in DESIGN.md needs approval before code depends on it.
- A change to a "Decided" item: state what it forces us to rebuild, then ask.
- New ideas go to LATER.md.

## Quality gate before a phase is DONE
- Project opens with no errors or new warnings.
- Tests pass and content files validate.
- Runs on the phone.
- The phase's exit test passes and the user confirms it.