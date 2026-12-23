# x86-64 Assembly Tower-Defense Game (SDL3)

A real-time 2D graphical tower-defense game written entirely in **AT&T x86-64 GAS Assembly** for Linux, interfacing directly with **SDL3** and **SDL3_ttf** via the System V AMD64 ABI.

Built as a creative systems project for **CSE1400 Computer Organisation** at TU Delft (defending the EEMCS base against waves of `EXAM`, `ASSIGNMENT`, `DEADLINE`, `MIDTERM`, and `FINAL` enemies with a 5-card poker upgrade mechanic).

## Architecture & Low-Level Highlights
- **100% x86-64 Assembly (`src/*.s`):** No C wrapper code—application entry, main loop, rendering, input handling, and entity logic run directly in assembly.
- **System V AMD64 ABI & Stack Discipline:** Direct calls into C media libraries (`SDL_Init`, `SDL_CreateWindow`, `SDL_CreateRenderer`, `SDL_LoadBMP`, `SDL_RenderTexture`, `SDL_GetTicks`, `TTF_CreateRendererTextEngine`, `TTF_CreateText`) with manual 16-byte stack alignment, RIP-relative addressing, and callee-saved register preservation (`%rbp`, `%rbx`, `%r12`–`%r15`).
- **Data-Oriented Layout:** Flat Struct-of-Arrays buffers (`mob_x`, `mob_y`, `mob_health`, `mob_direction`) and a 16×9 byte-encoded tile map (`MAP_GRID`), compiled with non-executable stack annotations (`.section .note.GNU-stack,"",@progbits`).

## Module Breakdown
| File | Responsibility |
|---|---|
| `src/main.s` | SDL3/SDL3_ttf initialization, texture/asset loading, window setup |
| `src/game_loop.s` | 16×9 map grid, frame timing, input handling, and scene rendering |
| `src/mob_logic.s` | Multi-wave spawning, path traversal, base damage, and entity state arrays |
| `src/tower_logic.s` | Tower stats/costs, targeting, cooldowns, damage, kill rewards, and shot rendering |
| `src/render_poker.s` | 5-card poker hand rendering and layout geometry |
| `src/upgrade_menu.s` | Tower placement and poker-based upgrade menu logic |
| `src/menu.s` | Start/UI menu state transitions |
| `src/text_renderer.s` | Dynamic HUD text rendering via `SDL3_ttf` |
| `src/randomizer.s` | PRNG utilities for card draws and gameplay |

## Building & Running (Linux x86-64)
1. Clone with submodules (`SDL3` and `SDL3_ttf`):
   ```bash
   git clone --recursive https://github.com/victor-nicola/x86-64-asm-tower-defense.git
   cd x86-64-asm-tower-defense
   ```
   *(If already cloned without `--recursive`, run `git submodule update --init --recursive`.)*
2. Build `SDL3` (`lib/SDL/build_sdl`) and `SDL3_ttf` (`lib/SDL_ttf/build`) with CMake:
   ```bash
   cmake -S lib/SDL -B lib/SDL/build_sdl
   cmake --build lib/SDL/build_sdl -j"$(nproc)"

   cmake -S lib/SDL_ttf -B lib/SDL_ttf/build -DSDL3_DIR="$(pwd)/lib/SDL/build_sdl"
   cmake --build lib/SDL_ttf/build -j"$(nproc)"
   ```
   *(If system FreeType/HarfBuzz development headers are not installed, append `-DSDLTTF_VENDORED=ON` when configuring `lib/SDL_ttf`.)*
3. Assemble, link, and run:
   ```bash
   ./compile.sh
   ./run.sh
   ```

## How to Play
Exams, assignments and deadlines are marching down the path toward the **EEMCS building** in the bottom-left corner. Place TA towers along the path to defend it.

### Controls
| Input | Action |
|---|---|
| `O` / `A` / `V` / `S` | Pick up (or switch to) a tower to place: **Otto**, **Arash**, **Victor** or **Stefan** (usable before and during waves; a green/red preview shows valid tiles) |
| Left click (holding a tower) | Place the tower on the highlighted tile |
| `Esc` or Right click (holding a tower) | Cancel placement |
| `Space` | Start the next wave |
| Left click on a placed tower | Open its upgrade menu (either the top or bottom half of the tower) |
| `Esc` (nothing held) | Open the pause menu (**Play** / `Esc` resumes, **Exit** quits) |
| `R` (Game Over / Victory) | Restart the game |

### Towers & placement
- **Otto, Victor and Stefan** are two tiles tall and stand on **grass** tiles (their upper half may overlap an unoccupied grass or path tile directly above them, so rows right below the path are placeable).
- **Arash** stands **on the path** itself (enemy routing uses an immutable `PATH_GRID`, so placing Arash on corners won't break enemy movement).
- Clicking the top row automatically snaps the 2-tile tower into rows 0–1 so the sprite stays fully on screen. Tiles can only hold one tower, and you must have enough coins to pick up and place a tower.
- Each tower automatically targets the furthest enemy along the path within range and deals `damage × level`.

| Tower | Key | Cost | Damage (× level) | Range (tiles) | Cooldown | Placement |
|---|---|---|---|---|---|---|
| **Otto** | `O` | 10 | 1 | 2.5 | 0.7 s | Grass (2 tall) |
| **Arash** | `A` | 15 | 2 | 1.5 | 0.9 s | Path |
| **Victor** | `V` | 15 | 1 | 3.5 | 0.5 s | Grass (2 tall) |
| **Stefan** | `S` | 20 | 3 | 2.0 | 1.5 s | Grass (2 tall) |

### Waves & lives
- You start with **25 coins** and **20 base lives**, displayed across the top HUD alongside the current wave (`Wave`, `Lives`, `Coins`).
- Press `Space` to start the next wave (5 waves total, 20 enemies per wave, spawning every 1.5 seconds).
- Defeating an enemy pays its kill reward. Clearing a wave awards a **+10 coin** bonus and advances to the next wave.
- If an enemy reaches the EEMCS building, the base loses lives equal to that enemy's damage.
- Losing all 20 lives triggers **Game Over**; clearing all 5 waves triggers **Victory**. Press `R` to restart or `Esc` for the pause menu.
- You can pick up and place new towers both before and during active waves.

| Enemy | Health | Base Damage | Kill Reward |
|---|---|---|---|
| Exam | 2 | 1 | 1 coin |
| Assignment | 5 | 1 | 2 coins |
| Deadline | 3 | 2 | 2 coins |
| Midterm | 20 | 3 | 5 coins |
| Final | 50 | 5 | 10 coins |

### Upgrading with poker
1. Click a placed tower (either its top or bottom half) to open its tinted upgrade menu showing its name, level bar, current/next damage, deal cost, and your coin balance.
2. Click **UPGRADE** to deal a random 5-card poker hand directly onto the upgrade table. **Every deal and re-deal is taxed the full upgrade price immediately**, as if you rejected the previous hand and paid again:
   - Level 1 → 2: **10 coins** per deal
   - Level 2 → 3: **20 coins** per deal
   - Level 3 (coin gamble): **15 coins** per deal
3. The 5 dealt cards stay visible on the panel along with the hand result and live level bar so you can either accept it (close the menu with **X** or `Esc`) or pay full price to re-deal:
   - **High card**: nothing happens.
   - **Pair or better**: the tower goes up one level (max level 3), shown on the map by its 3-segment gold level bar.
   - **Tower already at level 3**: you collect bonus coins on close, `10 × hand rank`.

Hand ranks, from worst to best: high card (0), pair (1), two pair (2), three of a kind (3), straight (4), flush (5), full house (6), four of a kind (7), straight flush (8), royal flush (9).
