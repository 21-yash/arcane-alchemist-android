# DESIGN.md: Arcane Alchemist

## Decided
- Offline game. Only PvP and co-op bosses need internet.
- Turn-based combat with 3D animation. Only pets fight; the player commands them.
- Only ONE pet per player fights at a time.
- Co-op bosses: live, 2-4 players, loot for everyone who joins. PvP: online, 1v1.
- Includes breeding and eggs, timed expeditions, daily quests, achievements. No trading.
- Pet names, pet types and equipment names come from CONTENT.md.
- Smooth stylised low-poly art, not blocky. Android only.
- Portfolio and learning first; Play Store later if it turns out well.

## Proposed (not yet approved)
- Team of 3 pets: one out, two in reserve. Swapping uses the turn.
- One action per turn: a pet move, a swap or a brew.
- Moves cost Focus: gain 3 per turn, hold up to 6.
- Both sides pick at once; order by Speed.
- An effect left on an enemy stays after swapping, so another pet can use it.
- Type cycle: Beast > Mystic > Abyssal > Undead > Mechanical > Elemental > Beast.
  Aeonic is neutral.
- PvP: 30 seconds per pick, stats capped to a shared level.
- Co-op: each player has one pet out; a disconnected player's pet guards.
- Landscape, third-person camera at a fixed angle.
- Final size: 5 biomes, 5 dungeons, 4 co-op bosses, ~80 items, 40 recipes.
  First playable: 1 biome, 1 dungeon, 5 pets, 1 boss.
- Pet count at release: start with 20 of the names in CONTENT.md, add the rest later.

## Gear (proposed)
Worn by the player; applies to whichever pet is out.
| Slot | Effect on commands |
|---|---|
| weapon | Adds an effect to the pet's attacks; one command of your own |
| head | Shows what the enemy intends to do |
| chest | Ward that absorbs damage on your pet |
| leg | How many brews you can carry into a fight |
| boots | Cheaper swaps; turn order |
| offhand | A limited-use defensive command |
| accessory | Bends one Focus rule |

## Systems
- Town: forge, brewing table, pet pen, shop, quest board, party lobby.
- Biomes: walkable maps with plants, ores, enemies, tameable pets; unlocked by level.
- Foraging: walk to a node and gather; nodes respawn on a timer.
- Encounters: visible enemies; touching one starts a battle.
- Crafting: materials make gear and lures. Brewing: plants make potions and brews.
- Taming: weaken a wild pet, then use a lure.
- Pets: type, rarity, level, up to 3 moves, 1 passive, evolution.
- Breeding: two compatible pets give an egg that hatches on a timer.
- Expeditions: idle pets leave for hours and return with materials.
- Dungeons: hand-built modular rooms ending in a boss.
- Quests: story, daily, weekly, achievements. Economy: gold and materials only.
- Defeat: return to town, nothing lost.

## Technical
- Online server keeps only accounts and rankings.
- Offline timers use the phone clock and pause if it was set back.
- Anti-cheat: encrypted, tamper-checked save; encrypted game files in release builds
  (needs custom export templates); server checks every pet and item before online fights.
  A determined person can still crack an offline game.