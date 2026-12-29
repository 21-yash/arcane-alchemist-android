# ROADMAP.md: Arcane Alchemist

Only work on the phase marked CURRENT. If it reveals a need from a later phase, name it
and stop. When a phase is complete, report: what was created, structure, how to run and
test it, tests performed, decisions needing approval. After the user confirms, mark it
DONE and mark the next one CURRENT.

## Phase 0: Setup
**Status:** DONE
- Godot 4.7 export templates, Android SDK command-line tools, JDK 17, debug keystore
- Project, Git, .gitignore, folder structure
- Test scene: lit cube, camera, label with FPS, renderer, device model
- **Exit:** the test scene runs on the phone
- **Do not build:** any gameplay

## Phase 1: Design freeze
**Status:** CURRENT
- Settle every "Undecided" item in DESIGN.md (see AGENTS.md "How to run Phase 1")
- Pet stat and move sheets, gear sheet, recipes, biome and enemy lists
- Screen sketches, controls, one approved art sample
- **Exit:** user approves every sheet; no open rule questions
- **Do not build:** game code

## Phase 2: Risk test
**Status:** PENDING
- Character walking in a dungeon room with the sample art and touch controls
- Messages between the phone and a headless server on the laptop
- **Exit:** 30 fps for 10 minutes; messages survive a network drop

## Phase 3: Rules core
**Status:** PENDING
- Content schemas and validator
- Turns, move uses, abilities, types, effects, swapping, loot, seeded randomness
- Battle simulator and tests
- **Exit:** tests pass; 1,000 simulated battles with no stuck fights
- **Do not build:** graphics

## Phase 4: Saves and content
**Status:** PENDING
- Versioned, protected save; inventory; pet ownership; content loading
- **Exit:** close mid-action and update the app; nothing lost

## Phase 5: Battles in 3D
**Status:** PENDING
- Battle screen, camera, animations, effects, controls
- **Exit:** a full fight is playable on the phone

## Phase 6: Exploration
**Status:** PENDING
- Town, first biome, movement, foraging, encounters
- **Exit:** walk out, gather, fight, return

## Phase 7: Making and pets
**Status:** PENDING
- Crafting, brewing, gear, taming, levels
- **Exit (first playable):** someone else plays 30 minutes unaided

## Phase 8: Deeper pets
**Status:** PENDING
- Evolution, breeding, eggs, expeditions
- **Exit:** timers survive app close; a clock set back gives no reward

## Phase 9: Dungeons and bosses
**Status:** PENDING
- Dungeon rooms, solo boss fights
- **Exit:** first dungeon can be cleared and replayed

## Phase 10: Co-op bosses
**Status:** PENDING
- Headless server, accounts, lobby, 2-4 player fights, reconnect, loot
- Choose hosting
- **Exit:** 4 players finish, one reconnects; illegal gear is refused

## Phase 11: PvP
**Status:** PENDING
- Matchmaking, stat cap, ranking
- **Exit:** 50 matches between two phones with matching results

## Phase 12: Guidance
**Status:** PENDING
- Story, daily and weekly quests, achievements, tutorial
- **Exit:** a new player finishes the tutorial unaided

## Phase 13: Full content
**Status:** PENDING
- Remaining biomes, pets, bosses, items
- **Exit:** every item obtainable; no dominant build in simulation

## Phase 14: Release
**Status:** PENDING
- Performance, sound, settings, fixes, encrypted export templates, signing, store files
- **Exit:** a week of testers with no crash or lost save

## Notes
Phase 0 committed as fd12ef5 in C:\arcane-alchemist; Phase 1 doc updates committed as
91a14ca. Backed up to private GitHub repo origin
(https://github.com/21-yash/arcane-alchemist-android.git). Old copy at
D:\arcane-alchemist-android deleted.