# DESIGN.md: Arcane Alchemist

This file is the source of truth for the game. Updated 2026-12-29.

## Decided

### Game
- 3D pet-collecting RPG for Android. New build; only pet names, types and equipment names
  come from the old Discord bot (CONTENT.md).
- Offline game. Only PvP and co-op bosses need internet. Online cheating must be prevented
  as far as is practical.
- Co-op bosses: live, 2-4 players, loot for everyone who joins. PvP: online, 1v1.
- Includes foraging, biomes, dungeons, crafting, brewing, taming, breeding and eggs, timed
  expeditions, daily quests, achievements. No trading.
- Smooth stylised low-poly art, not blocky.
- Portfolio and learning first; Play Store later if it turns out well.

### Combat
- Turn-based with 3D animation. Only pets fight; the player commands them.
- Team of 3 pets, one out. Swapping uses the turn.
- Player actions each turn: move, swap or forfeit.
- Brews are used outside battle only.
- No random skill activation. The player picks every move.
- Each pet equips 4 moves. Moves have different jobs (attack, defend, set up, support) and
  behave differently on different pets.
- Limited uses per move, Pokemon style; stronger moves have fewer uses. No Focus or energy.
- No single move should be strong enough to decide a fight.
- Stats: HP, Attack, Defence, Speed. No Luck.
- Pets have passive abilities with visible triggers and no dice rolls.
- Gear starts with stats only. Keep the rules able to support gear effects later.

## Undecided (ask the user; do not build on these)
| Item | Recommendation | Decide by |
|---|---|---|
| One ability per pet, pick 1 of 2, or two active | One; store abilities as a list | Phase 1 |
| When do move uses refill | Full for PvP and co-op; carry over in dungeons until town; brews restore some | Phase 1 |
| Signature move per pet | Yes, one of the moves it can equip | Phase 1 |
| Order of actions | Both pick at once, then resolve by Speed | Phase 1 |
| What happens with no uses left | A weak basic strike | Phase 1 |
| Type advantages | Beast > Mystic > Abyssal > Undead > Mechanical > Elemental > Beast; Aeonic neutral | Phase 1 |
| PvP rules | 30 seconds per pick, stats capped to a shared level | Phase 1 |
| Camera and screen | Landscape, third-person, fixed angle | Phase 1 |
| Size of finished game | 5 biomes, 5 dungeons, 20 pets, 4 co-op bosses, ~80 items, 40 recipes | Phase 1 |
| Size of first playable | 1 biome, 1 dungeon, 5 pets, 1 boss | Phase 1 |
| Gear effects | None yet; revisit after testing combat | Before Phase 7 |

## Ideas, not yet approved
Ability examples: Forest Rabbit acts first on the turn it swaps in; Stone Boar takes less
damage from the first hit after swapping in; Phantom Knight survives one knockout with 1 HP
once per battle; Moon Owl reveals the enemy's next move when it enters. Can also see Desktop/codes/arcane-alchemist/gamedata/skillTrees.js for examples.
Uses example: light move 20, medium 12, heavy 5.

## Systems
- Town: forge, brewing table, pet pen, shop, quest board, party lobby.
- Biomes: walkable maps with plants, ores, enemies, tameable pets; unlocked by level.
- Foraging: walk to a node and gather; nodes respawn on a timer.
- Encounters: visible enemies; touching one starts a battle.
- Crafting: materials make gear and lures. Brewing: plants make potions and brews.
- Gear slots: weapon, head, chest, leg, boots, offhand, accessory.
- Taming: weaken a wild pet, then use a lure.
- Pets: type, rarity, level, moves, ability, evolution, gender.
- Breeding: two compatible pets give an egg that hatches on a timer.
- Expeditions: idle pets leave for hours and return with materials.
- Dungeons: hand-built modular rooms ending in a boss.
- Quests: story, daily, weekly, achievements. Economy: gold and materials only.
- Defeat: return to town, nothing lost.

## Technical
- Godot 4.7, GDScript, Compatibility renderer. Online server is the same project headless,
  and keeps only accounts and rankings.
- Offline timers use the phone clock and pause if it was set back.
- Anti-cheat: encrypted, tamper-checked save; encrypted game files in release builds (needs
  custom export templates); server checks every pet and item before online fights and
  recalculates stats. A determined person can still crack an offline game.