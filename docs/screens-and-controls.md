# Screen Sketches, Controls & Camera (Phase 1, Step 6)

Status: **Approved** (Phase 1, Step 6).
Target device: Android **landscape** (`20:9`, e.g. Realme Narzo 20 Pro `2400×1080`).
All layouts respect punch-hole/rounded-corner safe areas and use **`≥ 48 dp`** touch targets.

---

## 1. Camera rules
- **Exploration (Town, Biome, Dungeon):** **Fixed-angle third-person chase camera** (~`45°` downward tilt, smooth follow behind/above the player, **no manual camera rotation**). Keeps movement comfortable with one thumb and avoids wall-clipping headaches in dungeons.
- **Battle:** **Fixed 3/4 side-angle battle camera** (player pet lower-left facing right; enemy pet upper-right facing left). Subtle motion only on attack lunges, hits, swaps, and KOs — returns to the clean base angle after every action.
- **Pet detail screen:** Simple slow turntable preview (drag to spin optional later).

---

## 2. Exploration HUD (Town / `Sunlit Woods` / `Clockwork Hollow`)
```
+-------------------------------------------------------------------+
| [Sunlit Woods]  ● ● ●   50g              [Team] [Bag] [Map] [||]  |
|                                                                   |
|                                                                   |
|                          (3D world)                               |
|                     player + visible pets                         |
|                    + glowing forage nodes                         |
|                                                                   |
|    (   )                                             [ GATHER ]   |
|    ( O )  <- left-thumb virtual joystick    contextual button ->  |
+-------------------------------------------------------------------+
```
- **Left thumb:** Virtual joystick (fixed bottom-left zone with generous drag radius).
- **Right thumb:** Single **contextual button** that appears only when in range (`TALK`, `GATHER`, `REST`, `OPEN`, `ENTER`).
- **Top-left:** Current zone name, 3 team HP status dots, Gold.
- **Top-right:** `Team`, `Bag`, `Map`, Pause (`||`).
- **Touch encounters:** Walking into a roaming wild pet launches battle immediately (no random hidden encounters).

---

## 3. Battle Screen (3D turn-based)
```
+-------------------------------------------------------------------+
| [Skeletal Rat  Lv5  (Undead)]             Turn 3   ● ● ○   [Flag] |
| [██████░░░░ 48/92]  [Shield] [Burn]                               |
|                                          (Enemy 3D pet)           |
|                                                                   |
|        (Player 3D pet)                                            |
|                                                                   |
| [Sproutling Lv5 (Mystic)]   +---------------+---------------+ [S] |
| [█████████░ 96/108]         | Vine Tap 20/20| Sunbeam  5/5  | [W] |
| [Morning Dew] [+1 Atk]      | ▲1.25x Mystic | Support  Heal | [A] |
|                             +---------------+---------------+ [P] |
|  (wild only: [TAME 75%])    | Root Brace 10 | Petal P. 5/5  |     |
|                             | Setup +Def/Atk| ▲1.25x Heavy  |     |
|                             +---------------+---------------+     |
+-------------------------------------------------------------------+
```
- **Move buttons (2×2 grid, bottom-right):** Each button shows **Name**, **Type icon + matchup tag (`▲ 1.25×` / `▼ 0.65×`)**, **Job**, and **remaining uses (`5/5`)**.
  - **Long-press** any move button to see exact effect text and calculated damage range.
  - When a move hits `0` uses, it disables and displays a **`Basic Strike`** fallback chip (unlimited, `Power 12`, neutral).
- **Swap button (right edge):** Opens a slide-up strip showing the 2 reserve pets with HP bar, type icon, and matchup arrow vs the active enemy.
- **Tame button (wild encounters only):** Hidden in dungeon/boss/PvP fights; shows **`TAME — >50% HP`** when disabled or **`TAME 75%`** (exact chance) once the wild pet is `≤ 50%` HP. Tapping opens a quick Lure picker (`Basic` / `Sturdy`).
- **Flag (Forfeit) button:** Always shows a confirm popup (`Forfeit?`) to prevent accidental taps.
- **PvP (Phase 11):** Adds a **30s countdown ring** centered at the top.

---

## 4. Team, Pet Detail & Gear Screen
```
+-------------------------------------------------------------------+
| [< Back]     [● Forest Rabbit] [ Flame Sprite] [ Sproutling]      |
+------------------------+-----------------------+------------------+
|                        |  [Head]     [Acc.]    | Moves (4)        |
|    (3D Pet Preview)    |                       | - Quick Bite     |
|   Forest Rabbit  Lv5   |  [Weapon]  [Chest]    | - Thorn Leap ★   |
|   Beast · Common       |                       | - Crouch         |
|   HP 120  Atk 69       |  [Offhand]  [Leg]     | - Burrow Dash    |
|   Def 57  Spd 86       |                       |                  |
|                        |        [Boots]        | [Use Brew]       |
|   Genes: 79/100        |  (tap slot to equip   | [Swap w/ Pen]    |
|   HP 18 Atk 22 Def 14  |   or move from pet)   |                  |
|   Spd 25               |                       |                  |
+------------------------+-----------------------+------------------+
```
- Clear **`Genes: XX/100`** breakdown (`0–25` per stat) visible right on the pet card.
- **7 gear slots** shown clearly; tapping a slot opens filtered items (shows a small pet badge if currently worn by another pet — tapping equips & moves it in one step).
- **`Use Brew`** only exists here / in Bag (never in battle).

---

## 5. Shared 2-pane UI (Forge / Brewing Table / Shop / Bag)
```
+-------------------------------------------------------------------+
| [< Back]  [Forge]   Filters: [All] [Weapon] [Armor] [Acc.]   50g  |
+------------------------------------+------------------------------+
|  Wooden Sword      ✓ Craftable     |   Wooden Sword (Common)      |
|  Bronze Sword        Missing 2     |   Slot: Weapon  |  +6 Atk    |
|  Ember Blade         Missing 2     |                              |
|  Leather Helmet    ✓ Craftable     |   Ingredients:               |
|  Crystal Treads      Missing 1     |   Wood Timber   5 / 4  ✓     |
|                                    |   Soft Hide     2 / 1  ✓     |
|                                    |   Gold         50 / 15 ✓     |
|                                    |                              |
|                                    |          [ CRAFT ]           |
+------------------------------------+------------------------------+
```
One reusable layout powers **Forge**, **Brewing Table**, **Shop**, and **Bag** — cuts UI work dramatically.

---

## 6. Readability & accessibility rules
- **Color + Icon + Text** for type matchups (`▲ 1.25×` green, `▼ 0.65×` red, neutral plain) — never rely on color alone.
- **Tap anywhere** during battle animations speeds up or skips non-essential camera pauses (optional setting later).
- **One-handed safety:** Confirm popups on `Forfeit`, `Sell`, and `Release Pet`.
