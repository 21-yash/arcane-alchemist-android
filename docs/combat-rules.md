# Combat Rules (Phase 1, Step 2)

Status: **Approved (weak multiplier updated to `0.65×`).** Pending paper battle feel-test.
Source of truth for high-level decisions: [DESIGN.md](../DESIGN.md).

## 1. Turn flow
1. Both sides pick an action at the same time: **Move**, **Swap**, or **Forfeit**.
2. **Swaps happen first** (in Speed order of the outgoing pets, seeded coin flip if tied).
   - Incoming pet's entry ability triggers right after it enters.
3. **Moves resolve by Speed** (priority moves/abilities go before normal Speed; seeded
   coin flip on any Speed tie).
   - If the defender was knocked out before its turn, its move does not run; the owner
     picks a replacement pet before the next turn starts (no move used).
4. **End-of-turn effects** tick (e.g. Burn damage, guard expires).
5. **PvP timer:** 30s per pick. 1st timeout uses Basic Strike; 2 missed turns = forfeit.

## 2. Type chart (7-type balanced ring)
Every type has **1 strength** (`1.25×`) and **1 weakness** (`0.65×`); all other matchups
are neutral (`1.0×`). Adding new types later is a JSON data edit (no code changes).

```
Elemental > Mechanical > Beast > Mystic > Undead > Abyssal > Aeonic > Elemental
```

| Attacker | Strong (`1.25×`) | Weak (`0.65×`) | Why |
|---|---|---|---|
| Elemental | Mechanical | Aeonic | Fire melts, frost cracks, storms fry machines |
| Mechanical | Beast | Elemental | Steel and machines overpower flesh and claws |
| Beast | Mystic | Mechanical | Predators hunt woodland spirits and interrupt casting |
| Mystic | Undead | Beast | Spirit/sacred magic purifies skeletons and ghosts |
| Undead | Abyssal | Mystic | Already dead — no living soul for void to corrupt |
| Abyssal | Aeonic | Undead | Timeless void swallows time itself |
| Aeonic | Elemental | Abyssal | Over eons, fires burn out, storms fade, ice melts |

Moves carry their own type (`neutral` always deals `1.0×`). No same-type bonus (STAB) for now.

## 3. Stats & level scaling
Stats: **HP**, **Attack**, **Defence**, **Speed** (no Luck).

```
LevelScale(L) = 1 + 0.08 × (L - 1)
Stat(L)       = round_half_up(BaseStat × LevelScale(L)) + GearBonus
```

| Level | `LevelScale` | Equal pet (`Base 100 HP / 50 Atk / 50 Def / 50 Spd`) |
|---|---|---|
| 1 | `1.00×` | 100 HP, 50 Atk, 50 Def, 50 Spd |
| 10 | `1.72×` | 172 HP, 86 Atk, 86 Def, 86 Spd |
| 25 | `2.92×` | 292 HP, 146 Atk, 146 Def, 146 Spd |
| 50 | `4.92×` | 492 HP, 246 Atk, 246 Def, 246 Spd |

Rounding uses **half-up** (`floor(x + 0.5)`) so phone and headless server match identically.

## 4. Buff & debuff stages
Stat stages range from **`-2` to `+2`**:

| Stage | `-2` | `-1` | `0` | `+1` | `+2` |
|---|---|---|---|---|---|
| Multiplier | `0.65×` | `0.80×` | `1.00×` | `1.25×` | `1.50×` |

`EffAtk`, `EffDef`, and `EffSpd` stay decimal until the final damage rounding.

## 5. Damage formula (deterministic)
No random damage rolls.

```
Damage = max(1, round_half_up(MovePower × AttackerLevelScale × (EffAtk / EffDef) × TypeMult × ModMult))
```

- `AttackerLevelScale` = `LevelScale(AttackerLevel)`
- `ModMult` = product of active modifiers (e.g. Guard `0.5×`, ability reduction `0.7×`, etc.)

## 6. Move power tiers & hits to KO
Equal level, equal Atk/Def (`100 HP` at L1):

| Tier | Default Uses | Power | Strong (`1.25×`) | Neutral (`1.0×`) | Weak (`0.65×`) |
|---|---|---|---|---|---|
| Basic Strike | Unlimited | 12 | — | 12 dmg (**9 hits**) | — |
| Light | 20 | 20 | 25 dmg (**4 hits**) | 20 dmg (**5 hits**) | 13 dmg (**8 hits**) |
| Medium | 12 | 30 | 38 dmg (**3 hits**) | 30 dmg (**4 hits**) | 20 dmg (**5 hits**) |
| Heavy | 5 | 42 | 53 dmg (**2 hits**) | 42 dmg (**3 hits**) | 27 dmg (**4 hits**) |

## 7. Worked examples
- **Example 1 — L1, super-effective (`1.25×`):**
  `Flame Sprite` (`Atk 52`) uses Medium Elemental (`Power 30`) on `Gear Pup` (`HP 100, Def 48`):
  `30 × 1.00 × (52 / 48) × 1.25 = 40.625 → 41` damage (`59/100 HP` left).
- **Example 2 — L10, gear + buff + resisted (`0.65×`):**
  `Flame Sprite` (`Atk 90 + 12 gear = 102`, `+1` stage `= 127.5`) uses Medium Elemental (`Power 30`) on `Dustwing Moth` (`Aeonic`, `HP 172, Def 86`):
  `30 × 1.72 × (127.5 / 86) × 0.65 = 49.725 → 50` damage (`122/172 HP` left).
- **Example 3 — Boosted Heavy, super-effective (max single-hit check):**
  Equal L1 pets (`HP 100`), `+2` Atk (`1.50×`), Heavy (`42`), Strong (`1.25×`):
  `42 × 1.00 × 1.00 × 1.25 × 1.50 = 78.75 → 79` damage (`21/100 HP` left — still not a 1-shot).

## 8. Swap & status notes
- Swapping out resets that pet's own stat stages (`-2` to `+2`).
- Status/debuff effects left on the enemy (e.g. Burn, `-1 Def`) stay until the enemy swaps
  out or the duration runs out.
- **Burn:** Deals `round_half_up(0.08 × target_max_hp)` damage at end of turn for 2 turns
  **and reduces the Burned pet's Attack by `20%` (`0.80×`)** while active. Does not stack
  (re-applying refreshes duration) and never boosts the attacker.
- **First-turn / on-entry abilities:** Trigger only on the pet's first turn after entering
  and never stack. If the effect cannot apply (e.g. target is already Burned for
  `Warm Ember`), it does not re-apply or carry over to later turns.
- With `0.65×` weak, resisted **Light (`13`)** cleanly beats **Basic Strike (`12`)**.
- Innate per-stat variations (like Pokémon IVs) are approved in concept; final name,
  range, and PvP handling will be added here once decided in [DESIGN.md](../DESIGN.md).
