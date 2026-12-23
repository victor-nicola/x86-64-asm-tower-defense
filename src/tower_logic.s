.section .data
.equ TOWER_TYPES, 4
.equ FIRST_TOWER_TILE, 2 # MAP_GRID code of the first tower type (TILE_OTTO)
.equ MAX_TOWERS, 50
.equ SHOT_DURATION_MS, 120 # how long a shot stays visible

# tower stats, indexed by tower type (OTTO, ARASH, VICTOR, STEFAN)
tower_cost:     .long 10, 15, 15, 20
TOWER_DAMAGE:   .byte 1, 2, 1, 3            # multiplied by the tower upgrade level
TOWER_RANGE:    .float 2.5, 1.5, 3.5, 2.0   # in tiles
TOWER_COOLDOWN: .long 700, 900, 500, 1500   # milliseconds between shots

# shot colors (r, g, b, padding)
SHOT_COLOR: .byte 255, 80, 80, 0
            .byte 255, 220, 60, 0
            .byte 80, 220, 255, 0
            .byte 220, 90, 255, 0

HALF: .float 0.5

# per tower state, indexed like tower_x / tower_y
tower_last_shot: .space (MAX_TOWERS * 4) # SDL_GetTicks() of the last shot (0 = never shot)
shot_target_x:   .space (MAX_TOWERS * 4) # center of the mob that was hit, in pixels
shot_target_y:   .space (MAX_TOWERS * 4)

.section .text
.global update_towers
.global render_shots
.global tower_cost
.global TOWER_DAMAGE
.global get_tower_type
.global reset_tower_shots

.extern SDL_GetTicks
.extern SDL_SetRenderDrawColor
.extern SDL_RenderLine

# get_tower_type(index in %rdi) -> tower type in %rax (TOWER_TYPES if the tile is not a tower)
get_tower_type:
    # tower type = MAP_GRID[tower_y * GRID_COLS + tower_x] - FIRST_TOWER_TILE
    movzbl tower_y(, %rdi, 1), %ecx
    movq $GRID_COLS, %rax
    mull %ecx
    movzbl tower_x(, %rdi, 1), %ecx
    addq %rcx, %rax
    leaq MAP_GRID(%rip), %rcx
    movzbq (%rcx, %rax, 1), %rax
    subq $FIRST_TOWER_TILE, %rax
    cmpq $TOWER_TYPES, %rax
    jb .tower_type_ok
    movq $TOWER_TYPES, %rax
.tower_type_ok:
    ret

update_towers:
    pushq %rbp
    movq %rsp, %rbp

    # save callee-saved registries
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp # keep the stack 16-byte aligned

    call SDL_GetTicks@PLT
    movl %eax, %r15d # current time in ms

    movq $0, %r12 # tower index
    .update_tower_loop:
        movzbq towers_index(%rip), %rax
        cmpq %rax, %r12
        jge .update_towers_end

        movq %r12, %rdi
        call get_tower_type
        movq %rax, %r13 # tower type
        cmpq $TOWER_TYPES, %r13
        jae .next_tower_update

        # wait for the cooldown of this tower type (fire immediately if never shot)
        movl tower_last_shot(, %r12, 4), %ecx
        cmpl $0, %ecx
        je .tower_ready_to_fire
        movl %r15d, %eax
        subl %ecx, %eax
        cmpl TOWER_COOLDOWN(, %r13, 4), %eax
        jb .next_tower_update

        .tower_ready_to_fire:
        # tower position = center of the tile it stands on, in tiles
        movzbl tower_x(, %r12, 1), %eax
        cvtsi2ss %eax, %xmm2
        addss HALF(%rip), %xmm2
        movzbl tower_y(, %r12, 1), %eax
        cvtsi2ss %eax, %xmm3
        addss HALF(%rip), %xmm3

        # squared range, in tiles
        movss TOWER_RANGE(, %r13, 4), %xmm5
        mulss %xmm5, %xmm5

        # look for the oldest alive mob in range (mobs spawn from the last index down,
        # so the highest alive index is the one furthest along the path)
        movl $(WAVE_SIZE - 1), %r14d
        .find_target_loop:
            movss mob_x(, %r14, 4), %xmm0
            xorps %xmm1, %xmm1
            comiss %xmm1, %xmm0
            jb .next_target # skip if mob_x < 0 (not spawned / destroyed)

            movsbl mob_health(, %r14, 1), %eax
            cmpl $0, %eax
            jle .next_target # skip dead mobs

            # dx = (mob_x + mob_w / 2) / tile_width - tower_x
            movss mob_w(%rip), %xmm1
            mulss HALF(%rip), %xmm1
            addss %xmm1, %xmm0
            divss tile_width(%rip), %xmm0
            subss %xmm2, %xmm0
            mulss %xmm0, %xmm0

            # dy = (mob_y + mob_h / 2) / tile_height - tower_y
            movss mob_y(, %r14, 4), %xmm1
            movss mob_h(%rip), %xmm4
            mulss HALF(%rip), %xmm4
            addss %xmm4, %xmm1
            divss tile_height(%rip), %xmm1
            subss %xmm3, %xmm1
            mulss %xmm1, %xmm1

            # dx^2 + dy^2 <= range^2
            addss %xmm1, %xmm0
            comiss %xmm5, %xmm0
            jbe .fire_at_target

        .next_target:
            decl %r14d
            cmpl $0, %r14d
            jge .find_target_loop

        jmp .next_tower_update # nothing in range

        .fire_at_target:
            movl %r15d, tower_last_shot(, %r12, 4)

            # remember the mob center so render_shots can draw the shot
            movss mob_w(%rip), %xmm1
            mulss HALF(%rip), %xmm1
            addss mob_x(, %r14, 4), %xmm1
            movss %xmm1, shot_target_x(, %r12, 4)

            movss mob_h(%rip), %xmm1
            mulss HALF(%rip), %xmm1
            addss mob_y(, %r14, 4), %xmm1
            movss %xmm1, shot_target_y(, %r12, 4)

            # damage = TOWER_DAMAGE[type] * tower level
            movzbl TOWER_DAMAGE(, %r13, 1), %eax
            movzbl tower_upgrade_level(, %r12, 1), %ecx
            imull %ecx, %eax

            movsbl mob_health(, %r14, 1), %ecx
            subl %eax, %ecx
            cmpl $0, %ecx
            jg .mob_survived

            # the mob was defeated: remove it and pay the reward for its type
            movb $-1, mob_health(, %r14, 1)
            movl $-1, %eax
            cvtsi2ss %eax, %xmm0
            movss %xmm0, mob_x(, %r14, 4)
            movss %xmm0, mob_y(, %r14, 4)

            movzbq waves(, %r14, 1), %rax
            movzbl KILL_REWARD(, %rax, 1), %eax
            addl %eax, coins(%rip)
            jmp .next_tower_update

        .mob_survived:
            movb %cl, mob_health(, %r14, 1)

        .next_tower_update:
            incq %r12
            jmp .update_tower_loop

    .update_towers_end:
        addq $8, %rsp

        # restore callee-saved registries
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbx
        movq %rbp, %rsp
        popq %rbp
        ret

render_shots:
    pushq %rbp
    movq %rsp, %rbp

    # save callee-saved registries
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15

    subq $16, %rsp
    # 4 for the shot origin x (-36 to -33)
    # 4 for the shot origin y (-40 to -37)

    call SDL_GetTicks@PLT
    movl %eax, %r15d # current time in ms

    movq $0, %r12 # tower index
    .render_shot_loop:
        movzbq towers_index(%rip), %rax
        cmpq %rax, %r12
        jge .render_shots_end

        # only draw shots fired in the last SHOT_DURATION_MS
        movl tower_last_shot(, %r12, 4), %eax
        cmpl $0, %eax
        je .next_shot
        movl %r15d, %ecx
        subl %eax, %ecx
        cmpl $SHOT_DURATION_MS, %ecx
        jae .next_shot

        movq %r12, %rdi
        call get_tower_type
        movq %rax, %r13 # tower type
        cmpq $TOWER_TYPES, %r13
        jae .next_shot

        # SDL_SetRenderDrawColor(renderer, r, g, b, 255) with the color of this tower type
        leaq SHOT_COLOR(%rip), %rax
        movzbl (%rax, %r13, 4), %esi
        movzbl 1(%rax, %r13, 4), %edx
        movzbl 2(%rax, %r13, 4), %ecx
        movl $255, %r8d
        movq game_ren(%rip), %rdi
        call SDL_SetRenderDrawColor

        # the shot starts in the middle of the two tiles tall tower sprite:
        # x = (tower_x + 0.5) * tile_width, y = tower_y * tile_height
        movzbl tower_x(, %r12, 1), %eax
        cvtsi2ss %eax, %xmm0
        addss HALF(%rip), %xmm0
        mulss tile_width(%rip), %xmm0
        movss %xmm0, -36(%rbp)

        movzbl tower_y(, %r12, 1), %eax
        cvtsi2ss %eax, %xmm0
        mulss tile_height(%rip), %xmm0
        movss %xmm0, -40(%rbp)

        # draw 3 parallel lines (x offset -1, 0, 1) so the shot is easy to see
        movq $-1, %r14
        .shot_line_loop:
            cvtsi2ssq %r14, %xmm4

            movss -36(%rbp), %xmm0
            addss %xmm4, %xmm0
            movss -40(%rbp), %xmm1
            movss shot_target_x(, %r12, 4), %xmm2
            addss %xmm4, %xmm2
            movss shot_target_y(, %r12, 4), %xmm3

            # SDL_RenderLine(renderer, x1, y1, x2, y2);
            movq game_ren(%rip), %rdi
            call SDL_RenderLine

            incq %r14
            cmpq $1, %r14
            jle .shot_line_loop

        .next_shot:
            incq %r12
            jmp .render_shot_loop

    .render_shots_end:
        addq $16, %rsp

        # restore callee-saved registries
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        movq %rbp, %rsp
        popq %rbp
        ret

# reset_tower_shots: zero tower_last_shot for all tower slots on restart
reset_tower_shots:
    pushq %rbp
    movq %rsp, %rbp
    xorq %rcx, %rcx
.reset_shots_loop:
    movl $0, tower_last_shot(, %rcx, 4)
    incq %rcx
    cmpq $MAX_TOWERS, %rcx
    jl .reset_shots_loop
    movq %rbp, %rsp
    popq %rbp
    ret

# this directive ensures the stack is not executable for security reasons
.section .note.GNU-stack,"",@progbits
