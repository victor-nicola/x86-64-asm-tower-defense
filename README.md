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
| `src/mob_logic.s` | Wave spawning, path traversal, health, and entity state arrays |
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
2. Build `lib/SDL` into `lib/SDL/build_sdl` and `lib/SDL_ttf` into `lib/SDL_ttf/build` with CMake.
3. Assemble, link, and run:
   ```bash
   ./compile.sh
   ./run.sh
   ```
