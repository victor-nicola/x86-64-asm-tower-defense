.section .data
.equ DEAD, -1
.equ EXAM, 0
.equ ASSIGNMENT, 1
.equ DEADLINE, 2
.equ MIDTERM, 3
.equ FINAL, 4
.equ WAVE_SIZE, 20
.equ WAVE_COUNT, 5
.equ WAVE_BONUS, 10
.equ BASE_START_HEALTH, 20

HEALTH: .byte 2, 5, 3, 20, 50
# lives the EEMCS base loses when an enemy of each type reaches it
BASE_DAMAGE: .byte 1, 1, 2, 3, 5
# coins awarded when a tower defeats an enemy of each type
KILL_REWARD: .byte 1, 2, 2, 5, 10

# enemies of the wave that is currently running (copied from wave_table by init_wave)
# mobs spawn from the last index down to index 0
waves: .byte EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM

wave_table:
    # wave 1
    .byte EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM, EXAM
    # wave 2
    .byte ASSIGNMENT, DEADLINE, ASSIGNMENT, DEADLINE, EXAM, ASSIGNMENT, DEADLINE, EXAM, EXAM, ASSIGNMENT, DEADLINE, EXAM, EXAM, EXAM, DEADLINE, EXAM, EXAM, EXAM, EXAM, EXAM
    # wave 3
    .byte MIDTERM, ASSIGNMENT, DEADLINE, ASSIGNMENT, DEADLINE, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, DEADLINE, EXAM, ASSIGNMENT, EXAM, DEADLINE, EXAM, ASSIGNMENT, EXAM, DEADLINE, EXAM, EXAM
    # wave 4
    .byte MIDTERM, MIDTERM, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, DEADLINE, MIDTERM, ASSIGNMENT, DEADLINE, ASSIGNMENT, DEADLINE, EXAM, ASSIGNMENT, EXAM, DEADLINE, EXAM
    # wave 5
    .byte FINAL, MIDTERM, MIDTERM, FINAL, MIDTERM, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, MIDTERM, DEADLINE, ASSIGNMENT, DEADLINE, ASSIGNMENT, DEADLINE, EXAM, EXAM

current_wave: .long 0 # index of the next wave to run (WAVE_COUNT once every wave is cleared)
base_health: .long BASE_START_HEALTH
mob_x: .space (WAVE_SIZE * 4)
mob_y: .space (WAVE_SIZE * 4)
mob_health: .space WAVE_SIZE
mob_direction: .space WAVE_SIZE
MOB_TILES_PER_SEC: .float 1.2
MS_PER_SEC: .float 1000.0
TURN_EPSILON: .float 1.0
current_mob_step: .float 0.0
current_turn_threshold: .float 2.0
last_update_time: .long 0
last_spawn_time: .long 0
SPAWN_INTERVAL: .long 1500
mob_index: .byte (WAVE_SIZE - 1)

.section .text

.global mob_x
.global mob_y
.global waves
.global spawn_mob
.global init_wave
.global update_mobs
.global WAVE_SIZE
.global mob_health
.global current_wave
.global base_health
.global KILL_REWARD
.global WAVE_COUNT
.global reset_mobs

.extern SDL_GetTicks

init_wave:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    subq $8, %rsp
    
    movb $(WAVE_SIZE - 1), mob_index(%rip)
    movl $0, last_spawn_time(%rip)
    call SDL_GetTicks@PLT
    movl %eax, last_update_time(%rip)

    # copy the enemies of wave current_wave (clamped to the last wave) into waves
    movl current_wave(%rip), %eax
    cmpl $WAVE_COUNT, %eax
    jb .wave_index_ok
    movl $(WAVE_COUNT - 1), %eax
.wave_index_ok:
    imull $WAVE_SIZE, %eax
    leaq wave_table(%rip), %rsi
    addq %rax, %rsi
    movq $0, %r15
    .copy_wave_loop:
        movb (%rsi, %r15, 1), %al
        movb %al, waves(, %r15, 1)
        incq %r15
        cmpq $WAVE_SIZE, %r15
        jl .copy_wave_loop

    movq $0, %r15
    .reset_pos_loop:
        movzbq waves(, %r15, 1), %rax
        movb $0, mob_health(, %r15, 1)

        # Initialize direction to DOWN (start moving down)
        movb $TILE_DOWN, mob_direction(, %r15, 1)

        movl $-1, %eax
        cvtsi2ss %eax, %xmm0
        movss %xmm0, mob_x(, %r15, 4)
        movss %xmm0, mob_y(, %r15, 4)

        incq %r15
        cmpq $WAVE_SIZE, %r15
        jl .reset_pos_loop

    addq $8, %rsp
    popq %r15
    movq %rbp, %rsp
    popq %rbp
    ret

spawn_mob:
    pushq %rbp
    movq %rsp, %rbp

    cmpb $-1, mob_index(%rip)
    je .spawn_mob_end

    cmpb $(WAVE_SIZE - 1), mob_index(%rip)
    je .spawn_first_mob

    # time-based spawning using SDL ticks
    call SDL_GetTicks@PLT
    
    # check if enough time has passed since last spawn
    movl last_spawn_time(%rip), %ecx
    subl %ecx, %eax # current_time - last_spawn_time
    cmpl SPAWN_INTERVAL(%rip), %eax
    jb .spawn_mob_end # if less than interval skip spawn

    .spawn_first_mob:
    # update last spawn time
    call SDL_GetTicks@PLT
    movl %eax, last_spawn_time(%rip)

    .spawn_mob_logic:
        movss tile_height(%rip), %xmm0
        movl $2, %eax
        cvtsi2ss %eax, %xmm1
        divss %xmm1, %xmm0
        movss mob_h(%rip), %xmm2
        divss %xmm1, %xmm2
        subss %xmm2, %xmm0
        movzbq mob_index(%rip), %rax
        movss %xmm0, mob_y(, %rax, 4)

        # center mob horizontally in column 2: 2 * tile_width + tile_width/2 - mob_w/2
        movl $2, %eax
        cvtsi2ss %eax, %xmm0
        movss tile_width(%rip), %xmm1
        mulss %xmm1, %xmm0          # 2 * tile_width (left edge of column 2)
        movss tile_width(%rip), %xmm1
        movl $2, %eax
        cvtsi2ss %eax, %xmm2
        divss %xmm2, %xmm1          # tile_width / 2
        addss %xmm1, %xmm0          # 2 * tile_width + tile_width/2 (center of column 2)
        movss mob_w(%rip), %xmm1
        divss %xmm2, %xmm1          # mob_w / 2
        subss %xmm1, %xmm0          # subtract half mob width for centering
        movzbq mob_index(%rip), %rax
        movss %xmm0, mob_x(, %rax, 4)
        movzbq waves(, %rax, 1), %rdx
        movb HEALTH(, %rdx, 1), %cl
        movb %cl, mob_health(, %rax, 1)
        decb mob_index(%rip)

    .spawn_mob_end:
        movq %rbp, %rsp
        popq %rbp
        ret

update_mobs:
    pushq %rbp
    movq %rsp, %rbp
    
    pushq %r12
    pushq %r13

    # compute frame-rate-independent delta time (clamped to 50 ms)
    call SDL_GetTicks@PLT
    movl %eax, %ecx
    subl last_update_time(%rip), %ecx
    movl %eax, last_update_time(%rip)
    cmpl $50, %ecx
    jbe .dt_ok
    movl $50, %ecx
.dt_ok:
    cvtsi2ss %ecx, %xmm0
    divss MS_PER_SEC(%rip), %xmm0
    mulss tile_height(%rip), %xmm0
    mulss MOB_TILES_PER_SEC(%rip), %xmm0
    movss %xmm0, current_mob_step(%rip)
    addss TURN_EPSILON(%rip), %xmm0
    movss %xmm0, current_turn_threshold(%rip)

    xorl %r13d, %r13d # count of active alive mobs
    movl $(WAVE_SIZE - 1), %r12d
    .update_mob_pos:
        # check bounds
        cmpl $0, %r12d
        jl .next_mob
        cmpl $WAVE_SIZE, %r12d
        jge .next_mob

        # check if mob is active (positive coordinates and health)
        movss mob_x(, %r12, 4), %xmm0
        xorps %xmm1, %xmm1
        comiss %xmm1, %xmm0
        jb .next_mob # skip if mob_x < 0 (destroyed/inactive)

        # also check health
        movb mob_health(, %r12, 1), %al
        cmpb $0, %al
        jle .next_mob # skip if health <= 0 (dead)

        incl %r13d

        # get mob center position
        movss mob_x(, %r12, 4), %xmm2
        movss mob_w(%rip), %xmm4
        movl $2, %eax
        cvtsi2ss %eax, %xmm6
        divss %xmm6, %xmm4
        addss %xmm4, %xmm2 # mob center x
        
        movss mob_y(, %r12, 4), %xmm3
        movss mob_h(%rip), %xmm4
        divss %xmm6, %xmm4
        addss %xmm4, %xmm3 # mob center y
        
        # calculate which tile the mob center is in
        movss %xmm2, %xmm0
        movss tile_width(%rip), %xmm1
        divss %xmm1, %xmm0
        cvttss2si %xmm0, %r9d
        
        movss %xmm3, %xmm0
        movss tile_height(%rip), %xmm1
        divss %xmm1, %xmm0
        cvttss2si %xmm0, %ecx

        # guard against out-of-bounds grid indices
        cmpl $0, %r9d
        jl .destroy_mob
        cmpl $GRID_COLS, %r9d
        jge .destroy_mob
        cmpl $0, %ecx
        jl .destroy_mob
        cmpl $GRID_ROWS, %ecx
        jge .destroy_mob
        
        # calculate tile center
        cvtsi2ss %r9d, %xmm0
        movss tile_width(%rip), %xmm1
        mulss %xmm1, %xmm0
        movss tile_width(%rip), %xmm1
        divss %xmm6, %xmm1
        addss %xmm1, %xmm0 # tile center x
        
        cvtsi2ss %ecx, %xmm5
        movss tile_height(%rip), %xmm1
        mulss %xmm1, %xmm5
        movss tile_height(%rip), %xmm1
        divss %xmm6, %xmm1
        addss %xmm1, %xmm5 # tile center y
        
        # check if mob is close to tile center
        movb mob_direction(, %r12, 1), %r8b
        movss current_turn_threshold(%rip), %xmm7
        
        cmpb $TILE_DOWN, %r8b
        je .check_y_center
        
        cmpb $TILE_LEFT, %r8b
        je .check_x_center
        
        cmpb $TILE_RIGHT, %r8b
        je .check_x_center
        
        jmp .move_current_direction
        
        .check_y_center:
            movss %xmm3, %xmm1
            subss %xmm5, %xmm1
            mulss %xmm1, %xmm1
            sqrtss %xmm1, %xmm1
            
            comiss %xmm7, %xmm1
            ja .move_current_direction
            
            jmp .check_tile_and_change
        
        .check_x_center:
            movss %xmm2, %xmm1
            subss %xmm0, %xmm1
            mulss %xmm1, %xmm1
            sqrtss %xmm1, %xmm1
            
            comiss %xmm7, %xmm1
            ja .move_current_direction

            jmp .check_tile_and_change
        
        .check_tile_and_change:
            # get current tile type from PATH_GRID (never overwritten by Arash)
            movq $GRID_COLS, %rax
            mull %ecx
            addq %r9, %rax
            leaq PATH_GRID(%rip), %rdi
            movzbq (%rdi, %rax, 1), %rax
            
            # check tile type and change direction if needed
            cmpq $TILE_STOP, %rax
            je .mob_reached_base
            
            cmpq $TILE_LEFT, %rax
            je .set_left_and_move
            
            cmpq $TILE_RIGHT, %rax
            je .set_right_and_move
            
            cmpq $TILE_DOWN, %rax
            je .set_down_and_move
            # if same direction continue moving
        
        .move_current_direction:
            movzbq mob_direction(, %r12, 1), %r8
            
            cmpq $TILE_DOWN, %r8
            je .move_down
            
            cmpq $TILE_LEFT, %r8
            je .move_left
            
            cmpq $TILE_RIGHT, %r8
            je .move_right
            
            jmp .move_down
            
        .set_left_and_move:
            cmpb $TILE_LEFT, mob_direction(, %r12, 1)
            je .move_left
            # snap y to tile center when turning horizontally
            movss %xmm5, %xmm1
            movss mob_h(%rip), %xmm4
            divss %xmm6, %xmm4
            subss %xmm4, %xmm1
            movss %xmm1, mob_y(, %r12, 4)
            movb $TILE_LEFT, mob_direction(, %r12, 1)
            jmp .move_left
            
        .set_right_and_move:
            cmpb $TILE_RIGHT, mob_direction(, %r12, 1)
            je .move_right
            # snap y to tile center when turning horizontally
            movss %xmm5, %xmm1
            movss mob_h(%rip), %xmm4
            divss %xmm6, %xmm4
            subss %xmm4, %xmm1
            movss %xmm1, mob_y(, %r12, 4)
            movb $TILE_RIGHT, mob_direction(, %r12, 1)
            jmp .move_right
            
        .set_down_and_move:
            cmpb $TILE_DOWN, mob_direction(, %r12, 1)
            je .move_down
            # snap x to tile center when turning vertically
            movss %xmm0, %xmm1
            movss mob_w(%rip), %xmm4
            divss %xmm6, %xmm4
            subss %xmm4, %xmm1
            movss %xmm1, mob_x(, %r12, 4)
            movb $TILE_DOWN, mob_direction(, %r12, 1)
            jmp .move_down

        .move_down:
            movss current_mob_step(%rip), %xmm1
            movss mob_y(, %r12, 4), %xmm0
            addss %xmm1, %xmm0
            movss %xmm0, mob_y(, %r12, 4)
            jmp .next_mob

        .move_left:
            movss current_mob_step(%rip), %xmm1
            movss mob_x(, %r12, 4), %xmm0
            subss %xmm1, %xmm0
            movss %xmm0, mob_x(, %r12, 4)
            jmp .next_mob

        .move_right:
            movss current_mob_step(%rip), %xmm1
            movss mob_x(, %r12, 4), %xmm0
            addss %xmm1, %xmm0
            movss %xmm0, mob_x(, %r12, 4)
            jmp .next_mob

        .mob_reached_base:
            # the enemy got to EEMCS: the base loses lives based on the enemy type
            movzbq waves(, %r12, 1), %rax
            movzbl BASE_DAMAGE(, %rax, 1), %eax
            subl %eax, base_health(%rip)
            cmpl $0, base_health(%rip)
            jge .destroy_mob
            movl $0, base_health(%rip)

        .destroy_mob:
            # mark mob as completely inactive
            movl $-1, %eax
            cvtsi2ss %eax, %xmm0
            movss %xmm0, mob_x(, %r12, 4)
            movss %xmm0, mob_y(, %r12, 4)
            # set health to dead state
            movb $-1, mob_health(, %r12, 1)
            decl %r13d
            jmp .next_mob

        .next_mob:
            decl %r12d
            cmpl $0, %r12d
            jge .update_mob_pos

    # if all mobs have been spawned and none remain alive, end the wave
    cmpb $-1, mob_index(%rip)
    jne .update_mob_end
    cmpl $0, %r13d
    jg .update_mob_end
    movb $0, in_wave(%rip)

    # Do not advance the wave or pay the bonus if the base fell on the last mob
    cmpl $0, base_health(%rip)
    jle .update_mob_end

    # wave cleared: move on to the next wave and pay the wave bonus
    incl current_wave(%rip)
    addl $WAVE_BONUS, coins(%rip)

    .update_mob_end:
        popq %r13
        popq %r12
        movq %rbp, %rsp
        popq %rbp
        ret

# reset_mobs: restore base health, wave index, spawn state, and mob arrays on restart
reset_mobs:
    pushq %rbp
    movq %rsp, %rbp

    movl $BASE_START_HEALTH, base_health(%rip)
    movl $0, current_wave(%rip)
    movb $(WAVE_SIZE - 1), mob_index(%rip)
    movl $0, last_spawn_time(%rip)

    xorq %rcx, %rcx
    movl $-1, %eax
    cvtsi2ss %eax, %xmm0
.reset_mobs_loop:
    movss %xmm0, mob_x(, %rcx, 4)
    movss %xmm0, mob_y(, %rcx, 4)
    movb $0, mob_health(, %rcx, 1)
    movb $TILE_DOWN, mob_direction(, %rcx, 1)
    incq %rcx
    cmpq $WAVE_SIZE, %rcx
    jl .reset_mobs_loop

    movq %rbp, %rsp
    popq %rbp
    ret

# this directive ensures the stack is not executable for security reasons
.section .note.GNU-stack,"",@progbits
