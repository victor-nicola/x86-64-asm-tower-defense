.section .data
.equ TILE_GRASS, 0
.equ TILE_DOWN, 1
.equ TILE_OTTO, 2
.equ TILE_ARASH, 3
.equ TILE_VICTOR, 4
.equ TILE_STEFAN, 5
.equ TILE_BASE, 6
.equ TILE_BLOCKED, 7
.equ TILE_BLOCKED_ARASH, 8
.equ TILE_RIGHT, 11
.equ TILE_LEFT, 12
.equ TILE_STOP, 13

.equ GRID_COLS, 16
.equ GRID_ROWS, 9
.equ MAP_SIZE, (GRID_COLS * GRID_ROWS)
MAP_GRID:
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_STOP,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_BASE,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS

# immutable navigation copy so placing Arash on path tiles never breaks enemy routing
PATH_GRID:
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_RIGHT, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_LEFT,  TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_DOWN,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_STOP,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS
    .byte TILE_GRASS, TILE_GRASS, TILE_BASE,  TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS, TILE_GRASS

.equ TOWER_Y_CENTER_BMP, 48
.equ TOWER_X_CENTER_BMP, 16
.equ MAX_TOWERS, 50

tower_x: .space MAX_TOWERS
tower_y: .space MAX_TOWERS
towers_index: .byte 0
tower_upgrade_level: .byte 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1


tiles: .quad 0
       .quad 0
       .quad 0
       .quad 0
       .quad 0
       .quad 0
       .quad 0

tile_width: .float 0
tile_height: .float 0

tower_h: .float 0

base_w: .float 0
base_h: .float 0

base_w_percentage: .float 1.5
base_h_percentage: .float 1.5

cursor_surface: .quad 0
cursor: .quad 0
placing_tower: .byte -1 # -1=none, 0=Otto, 1=Arash, 2=Victor, 3=Stefan
mouse_x: .float -1.0
mouse_y: .float -1.0

mob_h: .float 0
mob_w: .float 0
mob_h_center: .float 0
mob_w_center: .float 0
mob_h_percentage: .float 0.75
mob_w_percentage: .float 0.75

in_wave: .byte 0
game_over: .byte 0 # 0=playing, 1=defeat, 2=victory

coins: .long 25
coins_text_format: .asciz "Coins: %d"
coins_text: .space 32
coins_x: .float 0
coins_y: .float 0

lives_text_format: .asciz "Lives: %d"
lives_text: .space 32
wave_text_format: .asciz "Wave: %d/%d"
wave_text: .space 32
game_over_title: .asciz "GAME OVER"
game_over_sub:   .asciz "Press R to Restart  |  ESC for Menu"
victory_title:   .asciz "VICTORY!"
victory_sub:     .asciz "Press R to Play Again  |  ESC for Menu"
hud_y_factor: .float 0.25
hud_tower_col: .float 0.25
hud_wave_col: .float 5.4
hud_lives_col: .float 9.4
hud_coins_col: .float 13.0
overlay_half:      .float 0.5
overlay_title_row: .float 3.8
overlay_sub_row:   .float 4.6

# on-board 3-segment tower level bar constants
badge_x_off: .float 0.24
badge_y_off: .float 0.88
badge_w_fac: .float 0.52
badge_h_fac: .float 0.09
badge_pad:   .float 2.0
badge_four:  .float 4.0
badge_three: .float 3.0

hud_towers_hint: .asciz "[OAVS] Towers"
place_otto_text: .asciz "Place: Otto"
place_arash_text: .asciz "Place: Arash"
place_victor_text: .asciz "Place: Victor"
place_stefan_text: .asciz "Place: Stefan"
place_tower_texts: .quad place_otto_text
                   .quad place_arash_text
                   .quad place_victor_text
                   .quad place_stefan_text

# enemy sprites, indexed by mob type (EXAM, ASSIGNMENT, DEADLINE, MIDTERM, FINAL)
.equ ENEMY_TYPES, 5
enemy_exam_path:       .asciz "../assets/enemies/paper.bmp"
enemy_assignment_path: .asciz "../assets/enemies/assignment.bmp"
enemy_deadline_path:   .asciz "../assets/enemies/deadline.bmp"
enemy_midterm_path:    .asciz "../assets/enemies/midterm.bmp"
enemy_final_path:      .asciz "../assets/enemies/endterm.bmp"

enemy_paths: .quad enemy_exam_path
             .quad enemy_assignment_path
             .quad enemy_deadline_path
             .quad enemy_midterm_path
             .quad enemy_final_path

enemy_textures: .quad 0, 0, 0, 0, 0
# width / height of each sprite, used to keep the aspect ratio when drawing
enemy_aspect: .float 1.0, 1.0, 1.0, 1.0, 1.0

.section .text
.global game_loop
.global render_scene
.global tile_width
.global tile_height
.global mob_h
.global mob_w
.global mob_h_center
.global mob_w_center
.global GRID_COLS
.global GRID_ROWS
.global MAP_GRID
.global PATH_GRID
.global coins
.global TILE_STOP
.global TILE_LEFT
.global TILE_RIGHT
.global TILE_DOWN
.global in_wave
.global tower_x
.global tower_y
.global towers_index
.global tower_upgrade_level
.include "src/upgrade_menu.s"
.section .text

update_layout_metrics:
    # Recompute tile, base, and mob dimensions from window_width / window_height
    movl window_width(%rip), %eax
    cvtsi2ss %eax, %xmm0
    movl $GRID_COLS, %ecx
    cvtsi2ss %ecx, %xmm1
    divss %xmm1, %xmm0
    movss %xmm0, tile_width(%rip)

    movl window_height(%rip), %eax
    cvtsi2ss %eax, %xmm0
    movl $GRID_ROWS, %ecx
    cvtsi2ss %ecx, %xmm1
    divss %xmm1, %xmm0
    movss %xmm0, tile_height(%rip)

    # calculate base width
    movss tile_width(%rip), %xmm0
    movss base_w_percentage(%rip), %xmm1
    mulss %xmm1, %xmm0
    movss %xmm0, base_w(%rip)

    # calculate base height
    movss tile_height(%rip), %xmm0
    movss base_h_percentage(%rip), %xmm1
    mulss %xmm1, %xmm0
    movss %xmm0, base_h(%rip)

    # calculate mob height
    movss tile_height(%rip), %xmm0
    movl $2, %eax
    cvtsi2ss %eax, %xmm1
    divss %xmm1, %xmm0
    movss %xmm0, mob_h_center(%rip)
    movss tile_height(%rip), %xmm0
    movss mob_h_percentage(%rip), %xmm1
    mulss %xmm1, %xmm0
    movss %xmm0, mob_h(%rip)

    # calculate mob width
    movss tile_width(%rip), %xmm0
    movl $2, %eax
    cvtsi2ss %eax, %xmm1
    divss %xmm1, %xmm0
    movss %xmm0, mob_w_center(%rip)
    movss tile_width(%rip), %xmm0
    movss mob_w_percentage(%rip), %xmm1
    mulss %xmm1, %xmm0
    movss %xmm0, mob_w(%rip)
    ret

# resolve_tower_placement(col=%edi, row=%esi, tower_idx=%edx)
# Returns: %eax = 1 (valid), 0 (invalid in-bounds), -1 (out of bounds)
#          %edx = resolved base row (1..GRID_ROWS-1)
# Preserves %edi (col). Leaf function.
resolve_tower_placement:
    cmpl $0, %edi
    jl .rtp_oob
    cmpl $GRID_COLS, %edi
    jge .rtp_oob
    cmpl $0, %esi
    jl .rtp_oob
    cmpl $GRID_ROWS, %esi
    jge .rtp_oob

    # Snap top-row clicks/hovers (row 0) to row 1 so the 2-tile tower fits on screen
    cmpl $0, %esi
    jne .rtp_row_ok
    movl $1, %esi

.rtp_row_ok:
    movl %esi, %r8d # save resolved_row

    # base_idx = resolved_row * GRID_COLS + col
    movl %r8d, %eax
    imull $GRID_COLS, %eax, %eax
    addl %edi, %eax
    movslq %eax, %rax
    leaq MAP_GRID(%rip), %r9
    movzbl (%r9, %rax, 1), %ecx # base_tile

    cmpl $1, %edx # tower_idx == 1 -> Arash (path tower)
    je .rtp_check_arash_base

    # Grass tower (Otto, Victor, Stefan): base must be TILE_GRASS
    cmpb $TILE_GRASS, %cl
    jne .rtp_invalid
    jmp .rtp_check_head

.rtp_check_arash_base:
    # Arash: base must be raw unoccupied path
    cmpb $TILE_DOWN, %cl
    je .rtp_check_head
    cmpb $TILE_RIGHT, %cl
    je .rtp_check_head
    cmpb $TILE_LEFT, %cl
    je .rtp_check_head
    cmpb $TILE_STOP, %cl
    je .rtp_check_head
    jmp .rtp_invalid

.rtp_check_head:
    # Head tile at (col, resolved_row - 1) must be unoccupied grass or raw unoccupied path
    subq $GRID_COLS, %rax
    movzbl (%r9, %rax, 1), %ecx
    cmpb $TILE_GRASS, %cl
    je .rtp_valid
    cmpb $TILE_DOWN, %cl
    je .rtp_valid
    cmpb $TILE_RIGHT, %cl
    je .rtp_valid
    cmpb $TILE_LEFT, %cl
    je .rtp_valid
    cmpb $TILE_STOP, %cl
    je .rtp_valid

.rtp_invalid:
    xorl %eax, %eax
    movl %r8d, %edx
    ret

.rtp_valid:
    movl $1, %eax
    movl %r8d, %edx
    ret

.rtp_oob:
    movl $-1, %eax
    xorl %edx, %edx
    ret

render_scene:
    pushq %rbp
    movq %rsp, %rbp

    # allocate locals first so callee-saved registers do not overlap -16(%rbp)..-1(%rbp)
    subq $48, %rsp
    # 16 for the sprite props (-16 to -1)
    # 8 for the base pos (-24 to -17)
    # 4 for tower height (-29 to -26)
    # 4 for aux height (-33 to -30)
    # 4 for aux y (-37 to -34)
    # 1 for tower code (-38)

    # save callee-saved registries (stored at -56(%rbp) and -64(%rbp), keeps 16-byte alignment)
    pushq %r12
    pushq %r13

    movl $0, -33(%rbp)
    movl $0, -37(%rbp)

    # draw frame with opaque black clear color
    movq game_ren(%rip), %rdi
    movl $0, %esi
    movl $0, %edx
    movl $0, %ecx
    movl $255, %r8d
    call SDL_SetRenderDrawColor

    # SDL_RenderClear(renderer);
    movq game_ren(%rip), %rdi
    call SDL_RenderClear

    movss tile_width(%rip), %xmm0
    movss %xmm0, -8(%rbp) # w

    movss tile_height(%rip), %xmm0
    movss %xmm0, -4(%rbp) # h

    movss tile_height(%rip), %xmm1
    movq $2, %rax
    cvtsi2ss %rax, %xmm0
    mulss %xmm0, %xmm1
    movss %xmm1, -29(%rbp)

    movq $0, %r12 # row
    movl $0, -12(%rbp) # y
    .row_loop:
        movq $0, %r13 # col
        movl $0, -16(%rbp) # x
        .col_loop:
            # get tile value
            movq $GRID_COLS, %rax
            mulq %r12
            addq %r13, %rax
            leaq MAP_GRID(%rip), %rdi
            movzbq (%rdi, %rax, 1), %rax
            movb %al, -38(%rbp)

            cmpb $TILE_BASE, %al
            je draw_base

            cmpb $TILE_ARASH, %al
            je draw_arash

            cmpb $TILE_OTTO, %al
            jl continue_testing

            cmpb $TILE_STEFAN, %al
            jle draw_tower

            continue_testing:
                cmpb $TILE_BLOCKED, %al
                je draw_grass

                cmpb $TILE_BLOCKED_ARASH, %al
                je draw_path

                cmpb $TILE_LEFT, %al
                je draw_path

                cmpb $TILE_RIGHT, %al
                je draw_path

                cmpb $TILE_DOWN, %al
                je draw_path

                cmpb $TILE_STOP, %al
                je draw_path

                movq tiles(, %rax, 8), %rsi
                jmp render_texture

            draw_path:
                movq tiles + (8 * TILE_DOWN)(%rip), %rsi
                jmp render_texture

            draw_grass:
                movq tiles + (8 * TILE_GRASS)(%rip), %rsi
                jmp render_texture

            draw_arash:
                movq tiles + (8 * TILE_DOWN)(%rip), %rsi
                jmp render_tower

            draw_tower:
                movq tiles + (8 * TILE_GRASS)(%rip), %rsi
                jmp render_tower

            render_tower:
                movq game_ren(%rip), %rdi
                movq $0, %rdx # we want all of the tile to be rendered
                leaq -16(%rbp), %rcx # where we want to render it
                call SDL_RenderTexture

                movss -12(%rbp), %xmm0
                movss %xmm0, -37(%rbp)
                movss -4(%rbp), %xmm1
                subss %xmm1, %xmm0
                movss %xmm0, -12(%rbp)

                movss -4(%rbp), %xmm0
                movss %xmm0, -33(%rbp)

                movss -29(%rbp), %xmm0
                movss %xmm0, -4(%rbp)

                movzbq -38(%rbp), %rax
                movq tiles(, %rax, 8), %rsi
                jmp render_texture

            draw_base:
                # save base position
                movss -16(%rbp), %xmm0
                movss %xmm0, -24(%rbp)

                movss -12(%rbp), %xmm0
                movss %xmm0, -20(%rbp)

                movq tiles + (8 * TILE_GRASS)(%rip), %rsi
                jmp render_texture

            render_texture:
                movq game_ren(%rip), %rdi
                movq $0, %rdx # we want all of the tile to be rendered
                leaq -16(%rbp), %rcx # where we want to render it
                call SDL_RenderTexture

                cmpl $0, -33(%rbp)
                je next_col

                movss -33(%rbp), %xmm0
                movss %xmm0, -4(%rbp)

                movss -37(%rbp), %xmm0
                movss %xmm0, -12(%rbp)

                movl $0, -33(%rbp)
                movl $0, -37(%rbp)

            next_col:
                incq %r13 # update column
                movss -8(%rbp), %xmm0 # update x
                movss -16(%rbp), %xmm1
                addss %xmm1, %xmm0
                movss %xmm0, -16(%rbp)

            cmpb $GRID_COLS, %r13b
            jl .col_loop

        incq %r12 # update row
        movss -4(%rbp), %xmm0 # update y
        movss -12(%rbp), %xmm1
        addss %xmm1, %xmm0
        movss %xmm0, -12(%rbp)

        cmpb $GRID_ROWS, %r12b
        jl .row_loop

    # get base position
    movss -24(%rbp), %xmm0
    movss %xmm0, -16(%rbp)

    movss base_w(%rip), %xmm0
    movl $2, %eax
    cvtsi2ss %eax, %xmm1
    divss %xmm1, %xmm0

    movss tile_width(%rip), %xmm2
    movl $2, %eax
    cvtsi2ss %eax, %xmm1
    divss %xmm1, %xmm2

    movss -16(%rbp), %xmm3
    subss %xmm0, %xmm3
    addss %xmm2, %xmm3
    movss %xmm3, -16(%rbp)

    movss tile_height(%rip), %xmm0
    movss -20(%rbp), %xmm1
    addss %xmm1, %xmm0
    movss base_h(%rip), %xmm2
    subss %xmm2, %xmm0
    movss %xmm0, -12(%rbp)

    movss base_w(%rip), %xmm0
    movss %xmm0, -8(%rbp) # w

    movss base_h(%rip), %xmm0
    movss %xmm0, -4(%rbp) # h

    movq game_ren(%rip), %rdi
    movq tiles + (8 * TILE_BASE)(%rip), %rsi
    movq $0, %rdx # we want all of the tile to be rendered
    leaq -16(%rbp), %rcx # where we want to render it
    call SDL_RenderTexture

    # Draw 3-segment gold level badges at the base of each placed tower
    xorq %r12, %r12
.render_tower_badges:
    movzbq towers_index(%rip), %rax
    cmpq %rax, %r12
    jge .after_tower_badges

    # Save tower level (1..3) at -44(%rbp)
    movzbl tower_upgrade_level(, %r12, 1), %eax
    movl %eax, -44(%rbp)

    # bx = (tower_x[i] + 0.24) * tile_width -> -24(%rbp)
    movzbl tower_x(, %r12, 1), %eax
    cvtsi2ssl %eax, %xmm0
    addss badge_x_off(%rip), %xmm0
    mulss tile_width(%rip), %xmm0
    movss %xmm0, -24(%rbp)
    movss %xmm0, -16(%rbp)

    # by = (tower_y[i] + 0.88) * tile_height -> -20(%rbp)
    movzbl tower_y(, %r12, 1), %eax
    cvtsi2ssl %eax, %xmm0
    addss badge_y_off(%rip), %xmm0
    mulss tile_height(%rip), %xmm0
    movss %xmm0, -20(%rbp)
    movss %xmm0, -12(%rbp)

    # bw = tile_width * 0.52 -> -8(%rbp); seg_w = (bw - 8.0) / 3.0 -> -36(%rbp)
    movss tile_width(%rip), %xmm0
    mulss badge_w_fac(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    subss badge_four(%rip), %xmm0
    subss badge_four(%rip), %xmm0
    divss badge_three(%rip), %xmm0
    movss %xmm0, -36(%rbp)

    # bh = tile_height * 0.09 -> -4(%rbp); seg_h = bh - 4.0 -> -40(%rbp)
    movss tile_height(%rip), %xmm0
    mulss badge_h_fac(%rip), %xmm0
    movss %xmm0, -4(%rbp)
    subss badge_four(%rip), %xmm0
    movss %xmm0, -40(%rbp)

    # Dark frame backing matching upgrade1/2/3.bmp
    movq game_ren(%rip), %rdi
    movl $34, %esi
    movl $32, %edx
    movl $52, %ecx
    movl $255, %r8d
    call SDL_SetRenderDrawColor

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    # Draw 3 segments inside the frame
    xorq %r13, %r13
.badge_seg_loop:
    movq game_ren(%rip), %rdi
    cmpl -44(%rbp), %r13d
    jge .badge_seg_empty
    # Gold filled segment matching upgrade1/2/3.bmp yellow bar
    movl $251, %esi
    movl $242, %edx
    movl $54, %ecx
    movl $255, %r8d
    jmp .badge_seg_color
.badge_seg_empty:
    movl $18, %esi
    movl $16, %edx
    movl $24, %ecx
    movl $255, %r8d
.badge_seg_color:
    call SDL_SetRenderDrawColor

    # seg_x = bx + 2.0 + r13 * (seg_w + 2.0)
    movss -36(%rbp), %xmm0
    addss badge_pad(%rip), %xmm0
    cvtsi2ssl %r13d, %xmm1
    mulss %xmm1, %xmm0
    addss -24(%rbp), %xmm0
    addss badge_pad(%rip), %xmm0
    movss %xmm0, -16(%rbp)

    movss -20(%rbp), %xmm0
    addss badge_pad(%rip), %xmm0
    movss %xmm0, -12(%rbp)

    movss -36(%rbp), %xmm0
    movss %xmm0, -8(%rbp)
    movss -40(%rbp), %xmm0
    movss %xmm0, -4(%rbp)

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    incq %r13
    cmpq $3, %r13
    jl .badge_seg_loop

    incq %r12
    jmp .render_tower_badges
.after_tower_badges:

    movl $(WAVE_SIZE - 1), %r12d
    .render_mobs:
        # check if mob is alive before rendering
        movss mob_x(, %r12, 4), %xmm0
        xorps %xmm1, %xmm1
        comiss %xmm1, %xmm0
        jb .skip_dead_mob # skip if mob_x < 0 (dead)

        # check mob health
        movzbq mob_health(, %r12, 1), %rax
        cmpb $0, %al
        jle .skip_dead_mob # skip if health <= 0 (dead)

        # pick the sprite for this mob's type (clamped to a valid type)
        movzbq waves(, %r12, 1), %rax
        cmpq $ENEMY_TYPES, %rax
        jb .enemy_type_ok
        xorq %rax, %rax
    .enemy_type_ok:
        movq enemy_textures(, %rax, 8), %rsi
        cmpq $0, %rsi
        je .skip_dead_mob # sprite failed to load, nothing to draw

        # h = mob_h, w = mob_h * aspect (keeps the sprite proportions)
        movss mob_h(%rip), %xmm1
        movss %xmm1, -4(%rbp) # h
        movss enemy_aspect(, %rax, 4), %xmm0
        mulss %xmm1, %xmm0
        movss %xmm0, -8(%rbp) # w

        # x = mob_x + mob_w / 2 - w / 2 (center the sprite on the mob)
        movl $2, %ecx
        cvtsi2ss %ecx, %xmm2
        movss mob_w(%rip), %xmm1
        subss %xmm0, %xmm1
        divss %xmm2, %xmm1
        addss mob_x(, %r12, 4), %xmm1
        movss %xmm1, -16(%rbp) # x

        movss mob_y(, %r12, 4), %xmm0
        movss %xmm0, -12(%rbp) # y

        movq game_ren(%rip), %rdi
        movq $0, %rdx # whole texture
        leaq -16(%rbp), %rcx
        call SDL_RenderTexture

        .skip_dead_mob:
            decl %r12d
            cmpl $0, %r12d
            jge .render_mobs

    # draw active tower shot lines on top of the map and mobs
    call render_shots

    # Draw snapped translucent ghost preview while holding a tower
    cmpb $0, game_over(%rip)
    jne .after_ghost_preview
    movsbl placing_tower(%rip), %edx
    cmpl $0, %edx
    jl .after_ghost_preview
    cmpl $4, %edx
    jge .after_ghost_preview

    xorps %xmm2, %xmm2
    movss mouse_x(%rip), %xmm0
    comiss %xmm2, %xmm0
    jb .after_ghost_preview
    movss mouse_y(%rip), %xmm1
    comiss %xmm2, %xmm1
    jb .after_ghost_preview

    divss tile_width(%rip), %xmm0
    cvttss2si %xmm0, %edi
    divss tile_height(%rip), %xmm1
    cvttss2si %xmm1, %esi
    call resolve_tower_placement
    cmpl $0, %eax
    jl .after_ghost_preview

    # Save validity in %r13d, resolved_row in %r12d, and x = col * tile_width in -16(%rbp)
    movl %eax, %r13d
    movl %edx, %r12d
    cvtsi2ssl %edi, %xmm0
    mulss tile_width(%rip), %xmm0
    movss %xmm0, -16(%rbp)

    # Also treat as invalid if player can no longer afford the held tower
    movsbq placing_tower(%rip), %rax
    movl tower_cost(, %rax, 4), %ecx
    cmpl %ecx, coins(%rip)
    jge .ghost_afford_ok
    xorl %r13d, %r13d
.ghost_afford_ok:

    # Draw green (valid) or red (invalid) translucent highlight on the base tile
    movq game_ren(%rip), %rdi
    movl $1, %esi # SDL_BLENDMODE_BLEND
    call SDL_SetRenderDrawBlendMode

    movq game_ren(%rip), %rdi
    cmpl $1, %r13d
    jne .ghost_color_invalid
    movl $80, %esi
    movl $230, %edx
    movl $100, %ecx
    movl $85, %r8d
    jmp .ghost_set_color
.ghost_color_invalid:
    movl $235, %esi
    movl $65, %edx
    movl $65, %ecx
    movl $95, %r8d
.ghost_set_color:
    call SDL_SetRenderDrawColor

    cvtsi2ssl %r12d, %xmm0
    mulss tile_height(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    movss tile_width(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    movss tile_height(%rip), %xmm0
    movss %xmm0, -4(%rbp)

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    movq game_ren(%rip), %rdi
    xorl %esi, %esi # SDL_BLENDMODE_NONE
    call SDL_SetRenderDrawBlendMode

    # Compute 2-tile sprite rect: y = (resolved_row - 1) * tile_height, h = 2 * tile_height
    movl %r12d, %eax
    decl %eax
    cvtsi2ssl %eax, %xmm0
    mulss tile_height(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    movss tile_width(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    movss -29(%rbp), %xmm0
    movss %xmm0, -4(%rbp)

    # Load held tower texture into %r12
    movsbq placing_tower(%rip), %rax
    addq $2, %rax
    movq tiles(, %rax, 8), %r12
    cmpq $0, %r12
    je .after_ghost_preview

    movq %r12, %rdi
    movl $1, %esi # SDL_BLENDMODE_BLEND
    call SDL_SetTextureBlendMode

    movq %r12, %rdi
    movl $155, %esi
    call SDL_SetTextureAlphaMod

    movq %r12, %rdi
    cmpl $1, %r13d
    jne .ghost_tex_invalid
    movl $210, %esi
    movl $255, %edx
    movl $210, %ecx
    jmp .ghost_tex_set_mod
.ghost_tex_invalid:
    movl $255, %esi
    movl $110, %edx
    movl $110, %ecx
.ghost_tex_set_mod:
    call SDL_SetTextureColorMod

    movq game_ren(%rip), %rdi
    movq %r12, %rsi
    xorl %edx, %edx
    leaq -16(%rbp), %rcx
    call SDL_RenderTexture

    # Restore full opacity & neutral color mod for placed towers
    movq %r12, %rdi
    movl $255, %esi
    movl $255, %edx
    movl $255, %ecx
    call SDL_SetTextureColorMod

    movq %r12, %rdi
    movl $255, %esi
    call SDL_SetTextureAlphaMod

.after_ghost_preview:

    # Compute HUD row y = tile_height * 0.25
    movss tile_height(%rip), %xmm0
    mulss hud_y_factor(%rip), %xmm0
    movss %xmm0, coins_y(%rip)

    # Tower selection / hotkeys HUD (top-left)
    movsbl placing_tower(%rip), %eax
    cmpl $0, %eax
    jl .hud_show_hint
    cmpl $4, %eax
    jge .hud_show_hint
    movq place_tower_texts(, %rax, 8), %rdi
    jmp .hud_draw_tower_status
.hud_show_hint:
    leaq hud_towers_hint(%rip), %rdi
.hud_draw_tower_status:
    movss tile_width(%rip), %xmm0
    mulss hud_tower_col(%rip), %xmm0
    movss coins_y(%rip), %xmm1
    call draw_text

    # Wave HUD: Wave: (min(current_wave + 1, WAVE_COUNT)) / WAVE_COUNT
    movl current_wave(%rip), %edx
    incl %edx
    cmpl $WAVE_COUNT, %edx
    jbe .hud_wave_ok
    movl $WAVE_COUNT, %edx
.hud_wave_ok:
    movl $WAVE_COUNT, %ecx
    leaq wave_text(%rip), %rdi
    leaq wave_text_format(%rip), %rsi
    xorl %eax, %eax
    call sprintf

    leaq wave_text(%rip), %rdi
    movss tile_width(%rip), %xmm0
    mulss hud_wave_col(%rip), %xmm0
    movss coins_y(%rip), %xmm1
    call draw_text

    # Lives HUD
    leaq lives_text(%rip), %rdi
    leaq lives_text_format(%rip), %rsi
    movl base_health(%rip), %edx
    xorl %eax, %eax
    call sprintf

    leaq lives_text(%rip), %rdi
    movss tile_width(%rip), %xmm0
    mulss hud_lives_col(%rip), %xmm0
    movss coins_y(%rip), %xmm1
    call draw_text

    # Coins HUD
    leaq coins_text(%rip), %rdi
    leaq coins_text_format(%rip), %rsi
    movl coins(%rip), %edx
    xorl %eax, %eax
    call sprintf

    leaq coins_text(%rip), %rdi
    movss tile_width(%rip), %xmm0
    mulss hud_coins_col(%rip), %xmm0
    movss coins_y(%rip), %xmm1
    call draw_text

    # Draw end-of-game overlay if defeated (1) or victorious (2)
    cmpb $0, game_over(%rip)
    je .render_scene_done

    movq game_ren(%rip), %rdi
    movl $1, %esi # SDL_BLENDMODE_BLEND
    call SDL_SetRenderDrawBlendMode

    movq game_ren(%rip), %rdi
    movl $0, %esi
    movl $0, %edx
    movl $0, %ecx
    movl $160, %r8d
    call SDL_SetRenderDrawColor

    movl $0, -16(%rbp)
    movl $0, -12(%rbp)
    movl window_width(%rip), %eax
    cvtsi2ss %eax, %xmm0
    movss %xmm0, -8(%rbp)
    movl window_height(%rip), %eax
    cvtsi2ss %eax, %xmm0
    movss %xmm0, -4(%rbp)
    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    movq game_ren(%rip), %rdi
    xorl %esi, %esi # SDL_BLENDMODE_NONE
    call SDL_SetRenderDrawBlendMode

    cmpb $2, game_over(%rip)
    je .draw_victory_overlay

    # Defeat overlay (two centered shadowed lines)
    leaq game_over_title(%rip), %rdi
    movl $255, %esi
    movl $95, %edx
    movl $95, %ecx
    cvtsi2ssl window_width(%rip), %xmm0
    mulss overlay_half(%rip), %xmm0
    movss tile_height(%rip), %xmm1
    mulss overlay_title_row(%rip), %xmm1
    call draw_text_centered_colored

    leaq game_over_sub(%rip), %rdi
    movl $255, %esi
    movl $250, %edx
    movl $235, %ecx
    cvtsi2ssl window_width(%rip), %xmm0
    mulss overlay_half(%rip), %xmm0
    movss tile_height(%rip), %xmm1
    mulss overlay_sub_row(%rip), %xmm1
    call draw_text_centered_colored
    jmp .render_scene_done

.draw_victory_overlay:
    # Victory overlay (two centered shadowed lines)
    leaq victory_title(%rip), %rdi
    movl $255, %esi
    movl $230, %edx
    movl $95, %ecx
    cvtsi2ssl window_width(%rip), %xmm0
    mulss overlay_half(%rip), %xmm0
    movss tile_height(%rip), %xmm1
    mulss overlay_title_row(%rip), %xmm1
    call draw_text_centered_colored

    leaq victory_sub(%rip), %rdi
    movl $255, %esi
    movl $250, %edx
    movl $235, %ecx
    cvtsi2ssl window_width(%rip), %xmm0
    mulss overlay_half(%rip), %xmm0
    movss tile_height(%rip), %xmm1
    mulss overlay_sub_row(%rip), %xmm1
    call draw_text_centered_colored

.render_scene_done:
    # restore callee-saved registries before releasing local frame
    popq %r13
    popq %r12

    addq $48, %rsp

    movq $0, %rax # success
    movq %rbp, %rsp
    popq %rbp
    ret

game_loop:
    pushq %rbp
    movq %rsp, %rbp

    subq $144, %rsp
    # 128 for the SDL_Event union (-128 to -1)
    # 1 for is placing tower flag (-129)
    # 8 for clicked tower index (-144 to -137)
    pushq %r14
    pushq %rbx

    movb $-1, placing_tower(%rip)

    call update_layout_metrics

    movq $0, %r14
    load_tiles_loop:
        # load the base tile
        movq tiles_paths(, %r14, 8), %rdi
        call SDL_LoadBMP
        movq %rax, tiles(, %r14, 8)
        movq %rax, %rbx # save surface to destroy later

        cmp $0, %rax
        je .game_loop_cleanup

        movq %rbx, %rdi
        movl $1, %esi
        movl $0x00000000, %edx
        call SDL_SetSurfaceColorKey

        movq game_ren(%rip), %rdi
        movq tiles(, %r14, 8), %rsi
        call SDL_CreateTextureFromSurface
        movq %rax, tiles(, %r14, 8)

        cmp $0, %rax
        je .game_loop_cleanup

        movq tiles(, %r14, 8), %rdi
        movl $0, %esi
        call SDL_SetTextureScaleMode

        movq %rbx, %rdi
        call SDL_DestroySurface

        incq %r14
        cmpq $7, %r14
        jl load_tiles_loop

    # load the enemy sprites (they carry their own alpha channel, so no color key)
    movq $0, %r14
    load_enemies_loop:
        movq enemy_paths(, %r14, 8), %rdi
        call SDL_LoadBMP
        movq %rax, %rbx # surface
        cmpq $0, %rax
        je .next_enemy_texture # missing sprite: mob is simply not drawn

        # aspect = surface->w / surface->h (SDL_Surface: w at +8, h at +12)
        cvtsi2ssl 8(%rbx), %xmm0
        cvtsi2ssl 12(%rbx), %xmm1
        divss %xmm1, %xmm0
        movss %xmm0, enemy_aspect(, %r14, 4)

        movq game_ren(%rip), %rdi
        movq %rbx, %rsi
        call SDL_CreateTextureFromSurface
        movq %rax, enemy_textures(, %r14, 8)

        movq %rbx, %rdi
        call SDL_DestroySurface

    .next_enemy_texture:
        incq %r14
        cmpq $ENEMY_TYPES, %r14
        jl load_enemies_loop

    .main_loop:
        # drain all queued input/window events before rendering a frame
        leaq -128(%rbp), %rdi # place to put the SDL_Event
        call SDL_PollEvent
        testb %al, %al # check if SDL_PollEvent returned false (no event)
        je .render_frame # queue drained -> update & render one frame

        # convert mouse/touch coordinates from window space to render pixels
        movq game_ren(%rip), %rdi
        leaq -128(%rbp), %rsi
        call SDL_ConvertEventToRenderCoordinates

        # check if the event type is SDL_EVENT_QUIT
        cmpl $0x100, -128(%rbp)
        je .game_loop_cleanup

        # handle window resize / pixel size change dynamically
        cmpl $0x206, -128(%rbp)
        je .handle_window_resize
        cmpl $0x207, -128(%rbp)
        je .handle_window_resize

        # check if the event type is SDL_EVENT_KEY_DOWN
        cmpl $0x300, -128(%rbp)
        je .test_key

        # track mouse position for live tower placement ghost preview
        cmpl $0x400, -128(%rbp)
        je .handle_mouse_motion

        # check if the event type is SDL_EVENT_MOUSE_BUTTON_DOWN
        cmpl $0x401, -128(%rbp)
        jne .main_loop

        # update stored mouse coordinates from click event
        movss -100(%rbp), %xmm0
        movss %xmm0, mouse_x(%rip)
        movss -96(%rbp), %xmm0
        movss %xmm0, mouse_y(%rip)

        # right-click cancels active tower placement
        cmpb $3, -104(%rbp)
        je .right_click_cancel

        # the button value is stored with a 24 byte offset from the SDL_Event address
        cmpb $1, -104(%rbp) # if the left mouse button was pressed
        jne .main_loop

        # ignore board clicks on game over / victory screen
        cmpb $0, game_over(%rip)
        jne .main_loop

        # If currently placing a tower, skip upgrade menu check and place directly
        cmpb $-1, placing_tower(%rip)
        jne .place_tower

        # Guard negative coordinates before cvttss2si (truncates -0.5 -> 0)
        xorps %xmm2, %xmm2
        movss -100(%rbp), %xmm0
        comiss %xmm2, %xmm0
        jb .main_loop
        movss -96(%rbp), %xmm1
        comiss %xmm2, %xmm1
        jb .main_loop

        # 1. Calculate Grid X (R8D = Grid_X)
        divss tile_width(%rip), %xmm0
        cvttss2si %xmm0, %r8d

        # 2. Calculate Grid Y (R9D = Grid_Y)
        divss tile_height(%rip), %xmm1
        cvttss2si %xmm1, %r9d

        # 3. Loop through all placed towers (match either base tile or head tile above it)
        movzbl towers_index(%rip), %r10d # R10D = total number of towers
        movq $0, %r11                    # R11 = tower loop index (i)

        .tower_click_loop:
            cmpq %r10, %r11
            jge .main_loop               # Done looping, no tower clicked

            movzbl tower_x(, %r11, 1), %eax  # Load tower_x[i]
            cmpl %r8d, %eax                  # Compare tower_x[i] with Grid_X
            jne .next_tower                  # Not X match, check next tower

            movzbl tower_y(, %r11, 1), %eax  # Load tower_y[i] (base tile)
            cmpl %r9d, %eax
            je .call_upgrade_menu
            decl %eax                        # Also match tower_y[i] - 1 (head tile)
            cmpl %r9d, %eax
            je .call_upgrade_menu

        .next_tower:
            incq %r11                        # Next tower index (i++)
            jmp .tower_click_loop

        .handle_mouse_motion:
            movss -100(%rbp), %xmm0
            movss %xmm0, mouse_x(%rip)
            movss -96(%rbp), %xmm0
            movss %xmm0, mouse_y(%rip)
            jmp .main_loop

        .right_click_cancel:
            cmpb $-1, placing_tower(%rip)
            jne .reset_place_tower
            jmp .main_loop

        .call_upgrade_menu:
            # Save tower index (R11 is caller-saved and will be clobbered by the call)
            movq %r11, -144(%rbp)

            # Get current upgrade level and pass clicked tower index as Arg 2
            movzbl tower_upgrade_level(, %r11, 1), %eax
            movq %rax, %rdi                  # Arg 1 (RDI) = current level
            movq %r11, %rsi                  # Arg 2 (RSI) = tower index

            # Call the menu
            call render_upgrade_menu         # Returns poker hand level (or coins if level 3) in RAX

            # Restore tower index
            movq -144(%rbp), %r11

            # See if hand is better than a high card
            cmpq $0, %rax
            jle dont_increase_tower_level
            cmpb $3, tower_upgrade_level(, %r11, 1)
            jae add_money
            incb tower_upgrade_level(, %r11, 1) # Store new level back into the array
            jmp .main_loop

            add_money:
                # Tower is already level 3: award coins based on the poker hand
                addl %eax, coins(%rip)

            dont_increase_tower_level:
            jmp .main_loop

        .handle_window_resize:
            movq game_ren(%rip), %rdi
            leaq window_width(%rip), %rsi
            leaq window_height(%rip), %rdx
            call SDL_GetRenderOutputSize
            testb %al, %al
            je .resize_fallback_pixels
            cmpl $0, window_width(%rip)
            jle .resize_fallback_pixels
            cmpl $0, window_height(%rip)
            jg .resize_apply

        .resize_fallback_pixels:
            movq game_win(%rip), %rdi
            leaq window_width(%rip), %rsi
            leaq window_height(%rip), %rdx
            call SDL_GetWindowSizeInPixels
            testb %al, %al
            je .main_loop
            cmpl $0, window_width(%rip)
            jle .main_loop
            cmpl $0, window_height(%rip)
            jle .main_loop

        .resize_apply:
            call update_layout_metrics
            jmp .main_loop

        .test_key:
            # ignore auto-repeat key events (repeat is at offset 37 -> -91(%rbp))
            cmpb $0, -91(%rbp)
            jne .main_loop

            # scancode is at offset 24 (-104(%rbp)), keycode is at offset 28 (-100(%rbp))
            movl -104(%rbp), %ecx
            movl -100(%rbp), %eax

            # fold uppercase ASCII 'A'..'Z' to lowercase so Caps Lock / Shift never blocks hotkeys
            cmpl $0x41, %eax
            jl .key_case_ok
            cmpl $0x5a, %eax
            jg .key_case_ok
            orl $0x20, %eax
        .key_case_ok:

            # On Game Over / Victory, only R (restart) and ESC (menu) are active
            cmpb $0, game_over(%rip)
            je .test_key_playing

            cmpl $0x00000072, %eax # 'r'
            je .do_restart_game
            cmpl $0, %eax
            je .check_scancode_r
            cmpl $0x80, %eax
            jb .test_game_over_esc
        .check_scancode_r:
            cmpl $21, %ecx # SDL_SCANCODE_R
            jne .test_game_over_esc
        .do_restart_game:
            call reset_game
            jmp .main_loop

        .test_game_over_esc:
            cmpl $0x0000001b, %eax # esc key
            je .do_game_over_menu
            cmpl $41, %ecx # SDL_SCANCODE_ESCAPE
            jne .main_loop
        .do_game_over_menu:
            call render_menu
            cmpq $-1, %rax
            je .game_loop_cleanup
            jmp .main_loop

        .test_key_playing:
            # Space starts the next wave when not already in a wave
            cmpl $0x00000020, %eax
            je .start_wave
            cmpl $44, %ecx # SDL_SCANCODE_SPACE
            je .start_wave

            # Tower hotkeys work both between waves and during waves, and allow direct switching
            cmpl $0x0000006f, %eax # 'o'
            je .place_otto_init

            cmpl $0x00000061, %eax # 'a'
            je .place_arash_init

            cmpl $0x00000076, %eax # 'v'
            je .place_victor_init

            cmpl $0x00000073, %eax # 's'
            je .place_stefan_init

            # Fallback to letter scancodes when keycode is 0 or non-ASCII (e.g. non-Latin IME/layout)
            cmpl $0, %eax
            je .test_non_ascii_scancodes
            cmpl $0x80, %eax
            jb .test_reset_place_tower
        .test_non_ascii_scancodes:
            cmpl $18, %ecx # SDL_SCANCODE_O
            je .place_otto_init
            cmpl $4, %ecx # SDL_SCANCODE_A
            je .place_arash_init
            cmpl $25, %ecx # SDL_SCANCODE_V
            je .place_victor_init
            cmpl $22, %ecx # SDL_SCANCODE_S
            je .place_stefan_init

            .test_reset_place_tower:
                cmpl $0x0000001b, %eax # esc key
                je .handle_esc_playing
                cmpl $41, %ecx # SDL_SCANCODE_ESCAPE
                jne .main_loop

            .handle_esc_playing:
                cmpb $-1, placing_tower(%rip)
                jne .reset_place_tower

                call render_menu

                cmpq $-1, %rax # if we need to quit the game
                je .game_loop_cleanup

                jmp .main_loop

            .start_wave:
                cmpb $1, in_wave(%rip)
                je .main_loop
                cmpl $WAVE_COUNT, current_wave(%rip)
                jge .main_loop

                movb $1, in_wave(%rip)
                call init_wave
                jmp .main_loop

        .place_otto_init:
            movq $TILE_OTTO, %rax
            jmp .place_tower_init

        .place_arash_init:
            movq $TILE_ARASH, %rax
            jmp .place_tower_init

        .place_victor_init:
            movq $TILE_VICTOR, %rax
            jmp .place_tower_init

        .place_stefan_init:
            movq $TILE_STEFAN, %rax
            jmp .place_tower_init

        .place_tower_init:
            subq $2, %rax # adjust index for cursor array (0..3)
            # do not pick up a tower the player cannot afford
            movl tower_cost(, %rax, 4), %ecx
            cmpl %ecx, coins(%rip)
            jl .main_loop

            movb %al, placing_tower(%rip)

            # Seed mouse_x/mouse_y immediately so the ghost preview appears before moving the mouse
            leaq mouse_x(%rip), %rdi
            leaq mouse_y(%rip), %rsi
            call SDL_GetMouseState
            movq game_ren(%rip), %rdi
            movss mouse_x(%rip), %xmm0
            movss mouse_y(%rip), %xmm1
            leaq mouse_x(%rip), %rsi
            leaq mouse_y(%rip), %rdx
            call SDL_RenderCoordinatesFromWindow

            movsbq placing_tower(%rip), %rax
            movq cursors_paths(, %rax, 8), %rdi
            call SDL_LoadBMP
            movq %rax, %rbx

            # Keep placement active even if the optional OS cursor fails to load
            cmpq $0, %rax
            je .main_loop

            movq %rbx, %rdi
            movl $1, %esi
            movl $0x00000000, %edx
            call SDL_SetSurfaceColorKey

            # destroy any previous custom cursor before replacing
            movq cursor(%rip), %rdi
            cmpq $0, %rdi
            je .create_new_cursor
            call SDL_DestroyCursor
            movq $0, cursor(%rip)

        .create_new_cursor:
            movq %rbx, %rdi
            movl $TOWER_X_CENTER_BMP, %esi
            movl $TOWER_Y_CENTER_BMP, %edx
            call SDL_CreateColorCursor
            movq %rax, cursor(%rip)

            movq %rbx, %rdi
            call SDL_DestroySurface

            movq cursor(%rip), %rdi
            cmpq $0, %rdi
            jne .apply_new_cursor
            call SDL_GetDefaultCursor
            movq %rax, %rdi
        .apply_new_cursor:
            call SDL_SetCursor
            jmp .main_loop

        .place_tower:
            # prevent exceeding MAX_TOWERS
            cmpb $MAX_TOWERS, towers_index(%rip)
            jae .main_loop

            # guard negative coordinates before cvttss2si (truncates -0.5 -> 0)
            xorps %xmm2, %xmm2
            movss -100(%rbp), %xmm0
            comiss %xmm2, %xmm0
            jb .main_loop
            movss -96(%rbp), %xmm1
            comiss %xmm2, %xmm1
            jb .main_loop

            divss tile_width(%rip), %xmm0
            cvttss2si %xmm0, %edi # col
            divss tile_height(%rip), %xmm1
            cvttss2si %xmm1, %esi # raw row
            movsbl placing_tower(%rip), %edx
            call resolve_tower_placement
            cmpl $1, %eax
            jne .main_loop

            # %edi = col, %edx = resolved_row (1..8)
            movl %edi, %r9d
            movl %edx, %r10d

            # Verify the player can still afford this tower before placing and deducting
            movsbq placing_tower(%rip), %r8
            movl tower_cost(, %r8, 4), %r11d
            cmpl %r11d, coins(%rip)
            jl .reset_place_tower
            subl %r11d, coins(%rip)

            # Compute base_idx = resolved_row * GRID_COLS + col
            movl %r10d, %eax
            imull $GRID_COLS, %eax, %eax
            addl %r9d, %eax
            movslq %eax, %rax
            leaq MAP_GRID(%rip), %rdx

            # Mark head tile (col, resolved_row - 1) as TILE_BLOCKED (grass) or TILE_BLOCKED_ARASH (path)
            subq $GRID_COLS, %rax
            cmpb $TILE_GRASS, (%rdx, %rax, 1)
            je .place_grass_head
            movb $TILE_BLOCKED_ARASH, (%rdx, %rax, 1)
            jmp .place_set_base
        .place_grass_head:
            movb $TILE_BLOCKED, (%rdx, %rax, 1)

        .place_set_base:
            addq $GRID_COLS, %rax
            movb placing_tower(%rip), %cl
            addb $2, %cl # adjust from cursor index (0..3) to tile code (2..5)
            movb %cl, (%rdx, %rax, 1)

            movzbq towers_index(%rip), %rax
            movb %r9b, tower_x(, %rax, 1)
            movb %r10b, tower_y(, %rax, 1)
            movb $1, tower_upgrade_level(, %rax, 1)
            incb towers_index(%rip)

            jmp .reset_place_tower

        .reset_place_tower:
            call SDL_GetDefaultCursor
            movq %rax, %rdi
            call SDL_SetCursor

            movq cursor(%rip), %rdi
            cmpq $0, %rdi
            je .clear_placing_flag
            call SDL_DestroyCursor
            movq $0, cursor(%rip)

        .clear_placing_flag:
            movb $-1, placing_tower(%rip)
            jmp .main_loop

        .render_frame:
            cmpb $1, in_wave(%rip)
            jne .skip_wave_update

            call update_mobs
            call spawn_mob
            call update_towers

            # Check defeat (base_health <= 0) or victory (all waves cleared)
            cmpl $0, base_health(%rip)
            jg .check_victory
            movb $0, in_wave(%rip)
            movb $1, game_over(%rip)
            jmp .skip_wave_update

        .check_victory:
            cmpb $0, in_wave(%rip)
            jne .skip_wave_update
            cmpl $WAVE_COUNT, current_wave(%rip)
            jl .skip_wave_update
            movb $2, game_over(%rip)

            .skip_wave_update:
                call render_scene
                # SDL_RenderPresent(renderer);
                movq game_ren(%rip), %rdi
                call SDL_RenderPresent
                jmp .main_loop

    .game_loop_cleanup:
        # the user closed the window
        # cleanup
        movq $0, %r14
        cleanup_tiles_loop:
            movq tiles(, %r14, 8), %rdi
            cmpq $0, %rdi
            je .cleanup_enemies

            call SDL_DestroyTexture

            incq %r14
            cmpq $7, %r14
            jl cleanup_tiles_loop

        .cleanup_enemies:
        movq $0, %r14
        cleanup_enemies_loop:
            movq enemy_textures(, %r14, 8), %rdi
            cmpq $0, %rdi
            je .next_enemy_cleanup
            call SDL_DestroyTexture
            movq $0, enemy_textures(, %r14, 8)
        .next_enemy_cleanup:
            incq %r14
            cmpq $ENEMY_TYPES, %r14
            jl cleanup_enemies_loop

        .cleanup_cursor:
            movq cursor(%rip), %rdi
            cmpq $0, %rdi
            je .game_loop_end
            call SDL_DestroyCursor
            movq $0, cursor(%rip)

        jmp .game_loop_end

    .game_loop_end:
        popq %rbx
        popq %r14
        addq $144, %rsp # deallocate stack space
        movq $0, %rax # success
        movq %rbp, %rsp
        popq %rbp
        ret

# reset_game: restore MAP_GRID, towers, coins, mobs, cursor, and game state for a new run
reset_game:
    pushq %rbp
    movq %rsp, %rbp

    # restore MAP_GRID from immutable PATH_GRID
    leaq PATH_GRID(%rip), %rsi
    leaq MAP_GRID(%rip), %rdi
    xorq %rcx, %rcx
.restore_map_loop:
    movb (%rsi, %rcx, 1), %al
    movb %al, (%rdi, %rcx, 1)
    incq %rcx
    cmpq $MAP_SIZE, %rcx
    jl .restore_map_loop

    # clear placed towers and reset upgrade levels to 1
    movb $0, towers_index(%rip)
    xorq %rcx, %rcx
.reset_levels_loop:
    movb $1, tower_upgrade_level(, %rcx, 1)
    incq %rcx
    cmpq $MAX_TOWERS, %rcx
    jl .reset_levels_loop

    call reset_tower_shots
    call reset_mobs

    movl $25, coins(%rip)
    movb $0, in_wave(%rip)
    movb $0, game_over(%rip)
    movb $-1, placing_tower(%rip)

    # restore default cursor and free any active custom cursor
    call SDL_GetDefaultCursor
    movq %rax, %rdi
    call SDL_SetCursor

    movq cursor(%rip), %rdi
    cmpq $0, %rdi
    je .reset_game_end
    call SDL_DestroyCursor
    movq $0, cursor(%rip)

.reset_game_end:
    movq %rbp, %rsp
    popq %rbp
    ret
