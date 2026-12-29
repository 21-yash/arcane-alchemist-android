# First 5 Pets (Phase 1, Step 3)

Status: **Finalized (after paper battle tuning).** Ready for Phase 3 simulator checks.
Source of pet names & types: [CONTENT.md](../CONTENT.md).
Combat math & type chart: [combat-rules.md](combat-rules.md).

All 5 pets are **Common** base forms that evolve into Uncommon forms later. Every pet's
base stats sum to **250** (`HP + Atk + Def + Spd`). ★ marks the pet's signature move.

Type slice covered by these 5 pets:
`Flame Sprite (Elemental) > Gear Pup (Mechanical) > Forest Rabbit (Beast) > Sproutling (Mystic) > Skeletal Rat (Undead)`

---

## 1. Forest Rabbit (`beast`, Common)
Evolves to: `Dire Wolf` (Uncommon). Role: fast skirmisher.
- **Base stats:** `HP 90 | Atk 52 | Def 43 | Spd 65` (total 250)
- **Ability — `Quick Entry`:** Acts first (priority) only on its first turn after entering battle; does not stack or carry over.

| Move | Type | Job | Tier | Power | Uses | Effect |
|---|---|---|---|---|---|---|
| Quick Bite | beast | attack | Light | 20 | 20 | Deals damage |
| Thorn Leap ★ | beast | attack | Medium | 28 | 12 | Deals `1.2×` damage if target is below 50% HP |
| Crouch | neutral | defend | — | — | 10 | Halves incoming damage this turn; raises own Speed `+1` |
| Burrow Dash | beast | attack | Heavy | 40 | 5 | Deals damage; lowers own Defence `-1` after attacking |

## 2. Flame Sprite (`elemental`, Common)
Evolves to: `Pyre Elemental` (Uncommon). Role: burst striker & Burn user.
- **Base stats:** `HP 88 | Atk 58 | Def 44 | Spd 60` (total 250)
- **Ability — `Warm Ember`:** Only on its first turn after entering, if it hits a **non-Burned** target with a damaging Elemental move, it applies **Burn** (`8%` target max HP at end of turn and `-20%` Attack on the target for 2 turns). Does not stack, re-burn an already-Burned target, or carry over past the first turn.

| Move | Type | Job | Tier | Power | Uses | Effect |
|---|---|---|---|---|---|---|
| Spark | elemental | attack | Light | 20 | 20 | Deals damage |
| Cinder Flare ★ | elemental | attack | Medium | 28 | 12 | Applies Burn for 2 turns |
| Heat Shield | elemental | defend | — | — | 8 | Halves incoming damage this turn; raises own Attack `+1` |
| Pyre Burst | elemental | attack | Heavy | 42 | 5 | If target is Burned, deals `1.2×` damage and consumes Burn |

## 3. Sproutling (`mystic`, Common)
Evolves to: `Grove Guardian` (Uncommon). Role: support, healer, setup.
- **Base stats:** `HP 108 | Atk 44 | Def 54 | Spd 44` (total 250)
- **Ability — `Morning Dew`:** Heals itself for `3%` max HP at the end of each turn it stays in battle (rounded half-up).

| Move | Type | Job | Tier | Power | Uses | Effect |
|---|---|---|---|---|---|---|
| Vine Tap | mystic | attack | Light | 20 | 20 | Deals damage |
| Sunbeam Bloom ★ | mystic | support | — | — | 5 | Heals active pet `25%` max HP and clears Burn/debuffs |
| Root Brace | mystic | set up | — | — | 10 | Raises own Defence `+1` and Attack `+1` |
| Petal Pulse | mystic | attack | Heavy | 38 | 5 | Heals `25%` of damage dealt |

## 4. Skeletal Rat (`undead`, Common)
Evolves to: `Bone Hound` (Uncommon). Role: debuffer & life-drain attrition.
- **Base stats:** `HP 92 | Atk 50 | Def 48 | Spd 60` (total 250)
- **Ability — `Gnaw Scavenger`:** Heals `10%` of damage dealt by Undead attacks.

| Move | Type | Job | Tier | Power | Uses | Effect |
|---|---|---|---|---|---|---|
| Bone Nip | undead | attack | Light | 20 | 20 | Deals damage |
| Rattle Hex ★ | undead | set up | — | — | 10 | Lowers enemy Defence `-1` and Speed `-1` |
| Grave Guard | neutral | defend | — | — | 10 | Halves incoming damage this turn; heals `10%` max HP |
| Soul Fang | undead | attack | Medium | 28 | 12 | Heals `25%` of damage dealt (stacks with `Gnaw Scavenger`) |

## 5. Gear Pup (`mechanical`, Common)
Evolves to: `Steel Hound` (Uncommon). Role: sturdy shield tank.
- **Base stats:** `HP 112 | Atk 46 | Def 56 | Spd 36` (total 250)
- **Ability — `Scrap Shield`:** Enters battle with a barrier worth `15%` max HP that absorbs damage before HP (does not stack with any existing shield; caps at `15%`).

| Move | Type | Job | Tier | Power | Uses | Effect |
|---|---|---|---|---|---|---|
| Bolt Snap | mechanical | attack | Light | 20 | 20 | Deals damage |
| Overwind ★ | mechanical | set up | — | — | 10 | Raises own Defence `+1` and Speed `+1` |
| Steel Shell | mechanical | defend | — | — | 5 | Halves incoming damage this turn; heals `15%` max HP |
| Piston Slam | mechanical | attack | Heavy | 42 | 5 | Ignores enemy Defence buffs |

---

## Minor edge-case notes for Phase 3 rules
- **Burn** ticks at end of turn for `round_half_up(0.08 × target_max_hp)`. `Flame Sprite`'s `Warm Ember` gives `2` turns of Burn starting on the hit turn, so the first tick happens at the end of that same turn.
- **Scrap Shield** absorbs hit damage first; any leftover damage hits HP. (Does not block Burn HP loss — or decide after testing.)
- **Burrow Dash** lowers own Defence `-1` *after* its attack resolves.
- **Basic Strike** (fallback when a move has 0 uses left): `neutral`, `Power 12`, unlimited uses.
