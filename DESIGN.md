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
- Size of finished game: 5 biomes, 5 dungeons, 20 pets, 4 co-op bosses, ~80 items,
  40 recipes.
- Camera and screen: Android **landscape**, fixed-angle third-person chase camera in
  exploration (no manual rotation), fixed 3/4 side camera in battle. See
  docs/screens-and-controls.md.

### Combat
- Turn-based with 3D animation. Only pets fight; the player commands them.
- Team of 3 pets, one out. Swapping uses the turn.
- Player actions each turn: move, swap, or forfeit (plus **Tame** in wild encounters
  only, using a Lure).
- Brews are used outside battle only.
- No random skill activation. The player picks every move.
- Each pet equips 4 moves. Moves have different jobs (attack, defend, set up, support) and
  behave differently on different pets.
- Limited uses per move, Pokemon style; stronger moves have fewer uses. No Focus or energy.
- No single move should be strong enough to decide a fight.
- Stats: HP, Attack, Defence, Speed. No Luck.
- Pets have passive abilities with visible triggers and no dice rolls.
- One active ability per pet, stored as a list in data so more can be added later without
  rewrites.
- Each pet has 1 signature move; it is one of the moves it can equip (takes one of the 4
  slots).
- Move uses refill fully for PvP and co-op; carry over in dungeons and wild trips until
  a free rest in town. Brews restore some uses between fights.
- Order of actions: both sides pick at once; swaps happen first, then moves resolve by
  Speed (seeded coin flip on a Speed tie; priority moves and abilities still override
  normal Speed).
- When a move has no uses left, the pet can use a weak neutral basic strike (unlimited
  uses, no self-damage).
- PvP rules: 30 seconds per turn pick, all pets scaled to a shared level cap, no extra
  forfeit penalty beyond a loss, 1st timeout uses weak basic strike, 2 missed turns =
  auto-forfeit.
- Type chart: single 7-type ring where every type has 1 strength and 1 weakness:
  Elemental > Mechanical > Beast > Mystic > Undead > Abyssal > Aeonic > Elemental.
  New types will be added in future updates (data-driven JSON).
- Type multipliers: 1.25x strong, 1.0x neutral, 0.65x weak. Moves carry their own type;
  no same-type bonus (STAB) for now.
- Damage and stats: deterministic (no random damage roll). See docs/combat-rules.md for
  exact formulas, rounding, buff stages, and worked examples.
- Swapping out resets that pet's own stat stages (buffs/debuffs). Effects left on the
  enemy (e.g. Burn, stat drops) stay until the enemy swaps out or the duration ends.
- First 5 pets finalized (subject to Phase 3 simulator checks): Forest Rabbit, Flame
  Sprite, Sproutling, Skeletal Rat, Gear Pup — see docs/pets-first-5.md.
- "First turn" / "on entry" abilities trigger only on the first turn after entering and
  do not stack (e.g. Warm Ember won't burn an already-Burned pet).
- Burn deals 8% max HP/turn for 2 turns and lowers the Burned pet's Attack by 20%
  (does not boost the attacker).
- Each pet has **Genes (GVs — Genetic Values)**, `0-25` per stat (`100` max total),
  rolled once when created, tamed, or hatched (never during battle). Real GVs apply in
  all modes including PvP (Pokemon-style). Provisional scaling: `+0.5%` per GV (`+12.5%`
  max at 25). *Phase 10 security note:* an offline save can't prove how a GV was earned
  (server can only check `0-25`); revisit cheat prevention before Phase 10.
- First playable world, dungeon (`Clockwork Hollow`), boss (`Iron Colossus`, L8, untameable),
  taming rules (`<=50%` HP, exact `%` shown, guaranteed at `<=20%` Basic / `<=35%` Sturdy),
  and XP curve (`40*L + 10*L^2`, `100%` fought / `50%` reserve / `0%` KO'd) approved — see
  docs/world-first-playable.md.
- Gear starts with stats only. **Pets wear gear** (7 slots per pet; each item instance
  can only be equipped on one pet at a time). Keep the rules able to support gear
  effects later.

## Undecided (ask the user; do not build on these)
| Item | Recommendation | Decide by |
|---|---|---|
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