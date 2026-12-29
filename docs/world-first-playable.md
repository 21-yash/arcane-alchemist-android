# First Biome, Dungeon, Boss, Taming & Progression (Phase 1, Step 5)

Status: **Approved** (Phase 1, Step 5).
Designed for ~**30 minutes** of first-playable gameplay (Phase 7 exit target).
Pet sheets: [pets-first-5.md](pets-first-5.md). Items & recipes: [items-first-playable.md](items-first-playable.md).

---

## 1. Town hub — `Amberleaf Town`
- **Free Rest Fountain:** heals HP and refills all move uses for every owned pet.
- **Forge** (craft gear), **Brewing Table** (brews & lures), **Shop** (basic stock & sell), **Pet Pen** (manage team of 3, view GVs & gear, store extras).
- Gates lead to **Sunlit Woods** (open immediately) and **Clockwork Hollow** (open at any time, marked **Recommended Level 5**).

### New-player starter kit
- Pick **1 starter pet** (Level 1): `Forest Rabbit`, `Flame Sprite`, or `Sproutling`.
- Start with **`2 × Basic Lure`**, **`2 × Minor Heal Tonic`**, and **`50 Gold`** so the player can tame 2 more pets in `Sunlit Woods` within the first 10 minutes.

---

## 2. Biome 1 — `Sunlit Woods` (Levels 1–6)
Visible roaming wild pets (touch to start a battle; respawn in **2 min**).
Visible foraging nodes (walk close and tap Gather; respawn in **5 min**, offline clock, pauses if clock moves backward).

| Zone | Wild pets (levels) | Foraging nodes | Drops / Gold |
|---|---|---|---|
| **Entry Path** | `Forest Rabbit` (L1–2) | `Sunleaf Herb`, `Wood Timber` | Soft Hide, 12–18g |
| **Sunlit Meadow** | `Forest Rabbit` (L2–3), `Sproutling` (L2–4) | `Sunleaf Herb`, `Wood Timber` | Soft Hide, Sunleaf, 16–25g |
| **Ember Rocks** | `Flame Sprite` (L3–5) | `Ember Moss`, `Iron Scrap`, rare `Ember Shard` | Ember Shard, 22–32g |
| **Ruin Courtyard** | `Skeletal Rat` (L3–5), `Gear Pup` (L4–6) | `Dewcap Mushroom`, `Iron Scrap` | Iron Scrap, Soft Hide, 25–38g |

---

## 3. Dungeon 1 — `Clockwork Hollow` (Recommended Level 5–8)
5 hand-built modular rooms (~10–12 minutes per run). Move uses carry over between rooms;
defeat returns you to town with **nothing lost**.

| Room | Contents |
|---|---|
| 1. **Entry Hall** | 1 patrol: `Skeletal Rat` (L5) |
| 2. **Scrap Workshop** | 1 patrol: `Gear Pup` (L5) + chest (`3 Iron Scrap`, `1 Core Shard`, `40g`) |
| 3. **Rest Alcove** | One-use **Healing Spring** per run (`+50%` HP and `+3` move uses to all 3 team pets) |
| 4. **Warden's Gate** | Mini-fight (2-pet enemy team): `Skeletal Rat` (L6) + `Gear Pup` (L6) |
| 5. **Boss Chamber** | Solo boss: **`Iron Colossus`** (`Mechanical`, Rare, Level 8) |

### Boss — `Iron Colossus` (`Mechanical`, Rare, Level 8, untameable)
- **Base stats (before boss HP boost):** `HP 120 | Atk 50 | Def 58 | Spd 34`
- **Boss scaling (`L8`, `LevelScale = 1.56×`, `1.6×` Boss HP):**
  **`300 HP | 78 Atk | 90 Def | 53 Spd`** *(no GVs on dungeon bosses)*
- **Ability — `Scrap Shield`:** starts with a barrier worth `15%` max HP (`45` shield).
- **Moves (4):** `Bolt Snap` (Light 20), `Overwind` (Setup `+1 Def/+1 Spd`), `Steel Shell` (Defend + heal `15%` max HP, `3` uses for boss so it doesn't stall), `Piston Slam` (Heavy 42, ignores enemy Def buffs — **telegraphed 1 turn before? Optional polish later**).
- **Clear rewards:** `3–4 Core Shard`, `5 Iron Scrap`, `150g`, and **first clear guarantees `1 × Enchanted Charm`** (replays: `50%` chance for `Mechanical Gauntlet` or `Enchanted Charm`).

*Math check (L6 `LevelScale = 1.40` — `Flame Sprite` with `Wooden Sword` `+6 Atk` → `87 Atk`, `123 HP`, `62 Def`):*
- `Cinder Flare` (`1.25×` Elemental > Mechanical): `28 × 1.40 × (87/90) × 1.25 = 47` dmg (+ `24` Burn/turn!)
- `Pyre Burst` vs Burned target: `42 × 1.40 × (87/90) × 1.25 × 1.2 = 85` dmg
- Boss `Piston Slam` → `Flame Sprite` (`0.65×`): `54` dmg vs `123 HP` (3-hit KO)
- Boss `Piston Slam` → `Forest Rabbit` (`Def 60`, `1.25×`): `106` dmg vs `126 HP` (huge danger! Forces smart swapping)

---

## 4. Taming rules (wild encounters only)
- Wild pet must be at **`≤ 50%` HP** before a Lure can be thrown.
- Taming uses the player's turn; on failure, the Lure is consumed and the wild pet attacks.
- Exact percentage shown **before** confirming:

| Lure | At `50%` HP | At `35%` HP | At `≤ 20%` HP |
|---|---|---|---|
| **Basic Lure** | `50%` | `75%` | **`100%`** |
| **Sturdy Lure** (`+25%`) | `75%` | **`100%`** | **`100%`** |

- Bosses and Dungeon enemies are **untameable** in Dungeon 1 (wild Biome 1 pets only).
- Caught pets keep their exact **rolled GVs (`0–25` per stat)**. If the team already has 3 pets, the new pet goes straight to the **Pet Pen** in town.

---

## 5. XP & level curve (scales cleanly to L50)
```
XP_to_next(L) = 40 × L + 10 × L²
XP_per_enemy  = 20 + 10 × EnemyLevel   (Boss gives 150 bonus XP)
```

| Level jump | XP needed | Approx wild fights |
|---|---|---|
| L1 → L2 | `50` | 2 |
| L2 → L3 | `120` | 3 |
| L3 → L4 | `210` | 4 |
| L4 → L5 | `320` | 6 |
| L5 → L6 | `450` | 7 *(~1 dungeon run covers L5→L6!)* |
| L10 → L11 | `1,400` | — |
| L49 → L50 | `25,970` | — |

- **Team XP split:** Pets that entered the fight get `100%` XP; living reserve pets get `50%`; knocked-out pets get `0%`.
- **Total time to clear first playable:** ~15–20 min in `Sunlit Woods` (reach L5, tame 2 pets, craft starter gear) + ~10 min in `Clockwork Hollow` (beat `Iron Colossus` at L6–7) = **~30 minutes**.
