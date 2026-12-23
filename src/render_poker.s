.global .cards_x
.global .card_y
.global .card_w
.global .card_h

.section .data
.extern game_ren
.extern SDL_LoadBMP
.extern SDL_CreateTextureFromSurface
.extern SDL_DestroySurface
.extern SDL_DestroyTexture
.extern SDL_SetTextureScaleMode

.card_w: .long 88
.card_h: .long 124
.cards_x: .long 0,0,0,0,0
.card_y: .long 0

card1: .quad 0
card2: .quad 0
card3: .quad 0
card4: .quad 0
card5: .quad 0

.section .text
.global render_hand
.global destroy_hand_textures

# Free any previously loaded poker card textures and clear card1..card5
destroy_hand_textures:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    subq $8, %rsp # keep 16-byte stack alignment

    xorq %rbx, %rbx
.destroy_card_loop:
    cmpq $5, %rbx
    je .destroy_cards_done

    leaq card1(%rip), %rax
    movq (%rax, %rbx, 8), %rdi
    cmpq $0, %rdi
    je .next_destroy_card
    call SDL_DestroyTexture
    leaq card1(%rip), %rax
    movq $0, (%rax, %rbx, 8)
.next_destroy_card:
    incq %rbx
    jmp .destroy_card_loop

.destroy_cards_done:
    addq $8, %rsp
    popq %rbx
    movq %rbp, %rsp
    popq %rbp
    ret

# Load 5 card BMPs into crisp NEAREST textures (without flashing the screen) and return &card1
render_hand:
    pushq %rbp
    movq %rsp, %rbp
    subq $32, %rsp

    pushq %r12
    pushq %rbx

    movq %rdi, %r12

    # Destroy any prior hand textures before loading a fresh deal
    call destroy_hand_textures

    xorq %rbx, %rbx
.load_card_loop:
    cmpq $5, %rbx
    je .load_cards_done

    movq %r12, %rdi
    movq %rbx, %rdx
    imulq $32, %rdx
    addq %rdx, %rdi
    call SDL_LoadBMP
    movq %rax, -24(%rbp)
    cmpq $0, %rax
    je .next_load_card

    movq game_ren(%rip), %rdi
    movq -24(%rbp), %rsi
    call SDL_CreateTextureFromSurface
    leaq card1(%rip), %r9
    movq %rax, (%r9, %rbx, 8)

    cmpq $0, %rax
    je .free_card_surface
    movq %rax, %rdi
    xorl %esi, %esi # SDL_SCALEMODE_NEAREST
    call SDL_SetTextureScaleMode

.free_card_surface:
    movq -24(%rbp), %rdi
    call SDL_DestroySurface

.next_load_card:
    incq %rbx
    jmp .load_card_loop

.load_cards_done:
    leaq card1(%rip), %rax

    popq %rbx
    popq %r12

    addq $32, %rsp
    movq %rbp, %rsp
    popq %rbp
    ret

# this directive ensures the stack is not executable for security reasons
.section .note.GNU-stack,"",@progbits
