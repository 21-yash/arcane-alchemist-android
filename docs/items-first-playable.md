# Items, Gear, Brews & Recipes — First Playable (Phase 1, Step 4)

Status: **Approved** (Phase 1, Step 4). **Pets wear gear** (7 slots per pet; one item instance can only be equipped on one pet at a time; free to move between pets in town).
*Balance watch-out:* Per-pet gear multiplies total items needed for 3 pets (up to 21 slots), so keep recipe ingredient costs light when tuning in Phase 3/7.
Equipment names come verbatim from [CONTENT.md](../CONTENT.md).
All gear is **stats only** for now (`effects: []` reserved in data for Phase 7+).
All **brews** are used **outside battle only**.

---

## 1. Materials & plants (Biome 1 & Dungeon 1)

| ID | Name | Source | Used for |
|---|---|---|---|
| `mat_wood_timber` | Wood Timber | Biome 1 foraging (trees/stumps) | Starter weapon & lures |
| `mat_soft_hide` | Soft Hide | Biome 1 wild drops (`Forest Rabbit`, etc.) | Armor & boots |
| `mat_iron_scrap` | Iron Scrap | Biome 1 rocks & `Gear Pup` / Dungeon 1 | Weapons, helm, offhand |
| `mat_ember_shard` | Ember Shard | Biome 1 rare node & `Flame Sprite` | Ember gear & brew |
| `mat_core_shard` | Core Shard | Dungeon 1 enemies & boss chest | Uncommon upgrades & charm |
| `plant_sunleaf` | Sunleaf Herb | Biome 1 foraging (plants) | Healing brews & Basic Lure |
| `plant_dewcap` | Dewcap Mushroom | Biome 1 shaded spots & Dungeon 1 | Move-refresh & party brews |
| `plant_ember_moss` | Ember Moss | Biome 1 warm rocks & Dungeon 1 | Sturdy Lure & Ember gear |

Currency: **Gold** (earned from battles, quests, selling spare materials; used in town shop).

---

## 2. Gear (10 pieces, covers all 7 slots)

| Name (`CONTENT.md`) | Slot | Rarity | Stats | Source |
|---|---|---|---|---|
| **Wooden Sword** | weapon | Common | `+6 Atk` | Craft (Forge) / Shop |
| **Bronze Sword** | weapon | Uncommon | `+11 Atk` | Craft (Forge) |
| **Ember Blade** | weapon | Uncommon | `+13 Atk, +4 Spd` | Craft (Forge, needs `Core Shard`) |
| **Leather Helmet** | head | Common | `+10 HP, +4 Def` | Craft (Forge) / Shop |
| **Ember Helm** | head | Uncommon | `+18 HP, +6 Def` | Craft (Forge) |
| **Beast Hide Vest** | chest | Common | `+16 HP, +5 Def` | Craft (Forge) |
| **Wind Walker Pants** | leg | Uncommon | `+10 HP, +6 Spd` | Craft (Forge) |
| **Crystal Treads** | boots | Common | `+6 Spd` | Craft (Forge) / Shop |
| **Mechanical Gauntlet** | offhand | Uncommon | `+6 Atk, +6 Def` | Craft (Forge) / Dungeon drop |
| **Enchanted Charm** | accessory | Uncommon | `+12 HP, +4 Atk, +4 Def, +4 Spd` | Boss drop / Craft |

*Balance check:* A full Common starter set (`Wooden Sword`, `Leather Helmet`, `Beast Hide Vest`, `Crystal Treads`) adds **`+26 HP, +6 Atk, +9 Def, +6 Spd`** (~`+12%` to `+26%` at L1, ~`+10%` to `+15%` at L10). Filling all 7 slots with the best first-playable gear (`Ember Blade`, `Ember Helm`, `Beast Hide Vest`, `Wind Walker Pants`, `Crystal Treads`, `Mechanical Gauntlet`, `Enchanted Charm`) adds **`+56 HP, +23 Atk, +21 Def, +20 Spd`** — a clear, rewarding upgrade for clearing Dungeon 1 without breaking the 3–5 hit battle pace.

---

## 3. Brews & lures (outside battle only, except lures when taming)

| Name | Category | Effect | Stack max |
|---|---|---|---|
| **Minor Heal Tonic** | Brew | Restore `40%` max HP to 1 pet | 20 |
| **Party Rest Draught** | Brew | Restore `30%` max HP to all 3 team pets | 10 |
| **Amber Refresh Brew** | Brew | Restore `+4` uses to all 4 moves of 1 pet | 10 |
| **Full Restore Elixir** | Brew | Restore `100%` HP & full move uses to 1 pet (shop / dungeon chest) | 5 |
| **Basic Lure** | Lure | Used in battle on a weakened wild pet to tame (Common tier) | 20 |
| **Sturdy Lure** | Lure | Higher tame success bonus (deeper wild / higher-level pets) | 10 |

*(Town always offers a free full rest for HP and move uses so players can never get stuck.)*

---

## 4. Recipes (15 total for first playable)

### Forge (10 recipes — 2 also drop directly in Dungeon 1)
| Output | Ingredients | Gold |
|---|---|---|
| Wooden Sword | 4 Wood Timber, 1 Soft Hide | 15 |
| Bronze Sword | 6 Iron Scrap, 2 Wood Timber | 45 |
| Ember Blade | 4 Iron Scrap, 3 Ember Shard, 2 Core Shard | 80 |
| Leather Helmet | 3 Soft Hide, 2 Wood Timber | 15 |
| Ember Helm | 5 Iron Scrap, 3 Ember Shard | 55 |
| Beast Hide Vest | 6 Soft Hide, 2 Wood Timber | 25 |
| Wind Walker Pants | 5 Soft Hide, 2 Dewcap Mushroom, 1 Core Shard | 60 |
| Crystal Treads | 3 Soft Hide, 2 Iron Scrap | 20 |

### Forge (2 dungeon-tier recipes — also drop directly)
| Output | Ingredients | Gold |
|---|---|---|
| Mechanical Gauntlet | 5 Iron Scrap, 2 Core Shard | 65 |
| Enchanted Charm | 3 Core Shard, 2 Ember Shard, 2 Dewcap Mushroom | 90 |

### Brewing Table (5 recipes)
| Output | Ingredients | Gold |
|---|---|---|
| Minor Heal Tonic | 2 Sunleaf Herb | 5 |
| Party Rest Draught | 3 Sunleaf Herb, 2 Dewcap Mushroom | 15 |
| Amber Refresh Brew | 2 Dewcap Mushroom, 1 Ember Moss | 20 |
| Basic Lure | 2 Wood Timber, 2 Sunleaf Herb | 10 |
| Sturdy Lure | 3 Soft Hide, 2 Ember Moss, 1 Iron Scrap | 25 |

*(Count note: 10 Forge + 5 Brewing Table = **15 recipes** for first playable, out of ~40 planned for the full game. `Full Restore Elixir` is shop/chest-only for now.)*

---

## 5. Town shop (basic safety net)
- Sells `Wooden Sword` (40g), `Leather Helmet` (40g), `Crystal Treads` (45g), `Minor Heal Tonic` (20g), `Amber Refresh Brew` (45g), `Basic Lure` (25g), `Full Restore Elixir` (120g).
- Buys spare materials at `50%` value (never buys quest items).
