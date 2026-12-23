.section .data
.extern window_width
.extern window_height
.extern game_ren
.extern SDL_RenderTexture
.extern SDL_DestroyTexture
.extern SDL_PollEvent
.extern SDL_RenderPresent
.extern SDL_SetRenderDrawBlendMode
.extern SDL_SetRenderDrawColor
.extern SDL_RenderFillRect
.extern SDL_RenderRect
.extern SDL_SetTextureColorMod
.extern SDL_SetTextureScaleMode
.extern SDL_ConvertEventToRenderCoordinates
.extern SDL_GetRenderOutputSize
.extern SDL_GetWindowSizeInPixels
.extern render_scene
.extern get_poker_hand
.extern destroy_hand_textures
.extern get_tower_type
.extern TOWER_DAMAGE
.extern coins
.extern draw_text_centered_colored
.extern sprintf

.extern .cards_x
.extern .card_y
.extern .card_w
.extern .card_h

close_button_path:   .asciz "../assets/upgrade-menu-buttons/close_icon.bmp"
upgrade_button_path: .asciz "../assets/upgrade-menu-buttons/upgrade-button.bmp"
upgrade1_path:       .asciz "../assets/upgrade-menu-buttons/upgrade1.bmp"
upgrade2_path:       .asciz "../assets/upgrade-menu-buttons/upgrade2.bmp"
upgrade3_path:       .asciz "../assets/upgrade-menu-buttons/upgrade3.bmp"
upgrade_panel_paths: .quad upgrade1_path, upgrade2_path, upgrade3_path

## Proportional panel and button properties (computed in update_upgrade_layout)
.menu_w: .long 960
.menu_h: .long 540
.menu_x: .long 0
.menu_y: .long 0

.close_button_w: .long 32
.close_button_h: .long 32
.close_button_x: .long 0
.close_button_y: .long 0

.upgrade_button_w: .long 256
.upgrade_button_h: .long 64
.upgrade_button_x: .long 0
.upgrade_button_y: .long 0

upgrade_button: .quad 0
close_button:   .quad 0
upgrade_panel_textures: .quad 0, 0, 0

# --- UPGRADE / POKER STATE ---
poker_textures_addr:       .quad 0 # Base address of the 5 texture pointers (card1..card5)
poker_hand_score:          .long 0 # Hand rank (0-9)
upg_tower_type:            .long 0 # 0=Otto, 1=Arash, 2=Victor, 3=Stefan
hand_dealt:                .byte 0 # 1 once a hand has been dealt in this visit
insufficient_coins_notice: .byte 0 # 1 if player clicked UPGRADE without enough coins

# Full upgrade price taxed on every deal / re-deal (lv1->10, lv2->20, lv3->15)
upgrade_costs: .long 10, 20, 15

upg_name_otto:   .asciz "Otto"
upg_name_arash:  .asciz "Arash"
upg_name_victor: .asciz "Victor"
upg_name_stefan: .asciz "Stefan"
upg_tower_names: .quad upg_name_otto, upg_name_arash, upg_name_victor, upg_name_stefan

upg_hdr_normal_fmt: .asciz "%s  Lv.%d/3  (Dmg %d -> %d)"
upg_hdr_ready_fmt:  .asciz "%s  Lv.%d -> %d READY! (Dmg %d)"
upg_hdr_max_fmt:    .asciz "%s  MAX Lv.3  (Dmg %d)  Bonus"

upg_sub_pre_lvl:    .asciz "Pair or better upgrades this tower"
upg_sub_pre_max:    .asciz "Win 10 x hand rank in bonus coins"
upg_sub_win_lvl:    .asciz "ESC / [X] keeps it | Click re-deals"
upg_sub_win_max:    .asciz "ESC / [X] collects | Click re-deals"
upg_sub_lose:       .asciz "Click UPGRADE to try again or [X]"
upg_cards_prompt:   .asciz "Click UPGRADE to deal 5 cards"

upg_warn_coins:     .asciz "Not enough coins to deal!"
upg_res_highcard:   .asciz "HIGH CARD - No Upgrade"
upg_res_lvl_fmt:    .asciz "%s -> Level %d Ready!"
upg_res_coins_fmt:  .asciz "%s -> +%d Coins Ready!"

upg_cost_deal_fmt:   .asciz "Cost: %d coins | You have: %d"
upg_cost_redeal_fmt: .asciz "Re-deal: %d coins | You have: %d"

upg_line_buf: .space 128

upg_f_half:    .float 0.5
upg_f_shadow:  .float 4.0
upg_y_line1:   .float 0.17
upg_y_line2:   .float 0.24
upg_y_cards:   .float 0.42
upg_y_line3:   .float 0.64
upg_y_line4:   .float 0.72

hand_name_0: .asciz "High Card"
hand_name_1: .asciz "Pair!"
hand_name_2: .asciz "Two Pair!"
hand_name_3: .asciz "Three of a Kind!"
hand_name_4: .asciz "Straight!"
hand_name_5: .asciz "Flush!"
hand_name_6: .asciz "Full House!"
hand_name_7: .asciz "Four of a Kind!"
hand_name_8: .asciz "Straight Flush!"
hand_name_9: .asciz "Royal Flush!"
hand_names:
    .quad hand_name_0, hand_name_1, hand_name_2, hand_name_3, hand_name_4
    .quad hand_name_5, hand_name_6, hand_name_7, hand_name_8, hand_name_9

.section .text
.extern SDL_LoadBMP
.extern SDL_CreateTextureFromSurface
.extern SDL_DestroySurface

# Compute proportional panel, buttons, and 5-card table geometry from window_width/window_height
update_upgrade_layout:
    # .menu_w = window_width * 76 / 100
    movl window_width(%rip), %eax
    imull $76, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    movl %eax, .menu_w(%rip)

    # .menu_h = window_height * 78 / 100
    movl window_height(%rip), %eax
    imull $78, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    movl %eax, .menu_h(%rip)

    # .menu_x = (window_width - .menu_w) / 2
    movl window_width(%rip), %eax
    subl .menu_w(%rip), %eax
    sarl $1, %eax
    movl %eax, .menu_x(%rip)

    # .menu_y = (window_height - .menu_h) / 2
    movl window_height(%rip), %eax
    subl .menu_h(%rip), %eax
    sarl $1, %eax
    movl %eax, .menu_y(%rip)

    # .close_button_w = .close_button_h = max(24, .menu_h * 6 / 100)
    movl .menu_h(%rip), %eax
    imull $6, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    cmpl $24, %eax
    jge .upg_close_sz_ok
    movl $24, %eax
.upg_close_sz_ok:
    movl %eax, .close_button_w(%rip)
    movl %eax, .close_button_h(%rip)

    movl .menu_x(%rip), %eax
    addl .menu_w(%rip), %eax
    subl .close_button_w(%rip), %eax
    movl %eax, .close_button_x(%rip)

    movl .menu_y(%rip), %eax
    movl %eax, .close_button_y(%rip)

    # .upgrade_button_h = .menu_h * 11 / 100, .upgrade_button_w = h * 4 (matches 256x64 art)
    movl .menu_h(%rip), %eax
    imull $11, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    movl %eax, .upgrade_button_h(%rip)
    shll $2, %eax
    movl %eax, .upgrade_button_w(%rip)

    # centered horizontally inside panel
    movl .menu_w(%rip), %eax
    subl .upgrade_button_w(%rip), %eax
    sarl $1, %eax
    addl .menu_x(%rip), %eax
    movl %eax, .upgrade_button_x(%rip)

    # .upgrade_button_y = .menu_y + .menu_h * 80 / 100
    movl .menu_h(%rip), %eax
    imull $80, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    addl .menu_y(%rip), %eax
    movl %eax, .upgrade_button_y(%rip)

    # 5-card slots: w1 = (.menu_h * 27 / 100) * 88 / 124, w2 = .menu_w * 12 / 100
    movl .menu_h(%rip), %eax
    imull $27, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    imull $88, %eax, %eax
    cltd
    movl $124, %ecx
    idivl %ecx
    movl %eax, %r8d # w1

    movl .menu_w(%rip), %eax
    imull $12, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    cmpl %eax, %r8d
    jle .upg_card_w_ok
    movl %eax, %r8d
.upg_card_w_ok:
    movl %r8d, .card_w(%rip)

    # .card_h = .card_w * 124 / 88
    movl %r8d, %eax
    imull $124, %eax, %eax
    cltd
    movl $88, %ecx
    idivl %ecx
    movl %eax, .card_h(%rip)

    # gap = .card_w / 7; total_w = 5 * .card_w + 4 * gap
    movl .card_w(%rip), %eax
    cltd
    movl $7, %ecx
    idivl %ecx
    movl %eax, %r9d # gap

    movl .card_w(%rip), %eax
    imull $5, %eax, %eax
    movl %r9d, %ecx
    shll $2, %ecx
    addl %ecx, %eax # total_w

    movl .menu_w(%rip), %ecx
    subl %eax, %ecx
    sarl $1, %ecx
    addl .menu_x(%rip), %ecx # x0

    # step = .card_w + gap
    movl .card_w(%rip), %edx
    addl %r9d, %edx

    leaq .cards_x(%rip), %r8
    xorq %r10, %r10
.upg_cards_x_loop:
    movl %ecx, (%r8, %r10, 4)
    addl %edx, %ecx
    incq %r10
    cmpq $5, %r10
    jl .upg_cards_x_loop

    # .card_y = .menu_y + .menu_h * 33 / 100
    movl .menu_h(%rip), %eax
    imull $33, %eax, %eax
    cltd
    movl $100, %ecx
    idivl %ecx
    addl .menu_y(%rip), %eax
    movl %eax, .card_y(%rip)
    ret

# render_upgrade_menu(current_level=%rdi, tower_idx=%rsi) -> poker_hand_score (or 10*score if level>=3)
render_upgrade_menu:
    pushq %rbp
    movq %rsp, %rbp
    subq $168, %rsp
    pushq %rbx
    pushq %r12
    pushq %r15
    # 168 + 24 = 192 bytes -> %rsp is 16-byte aligned before every call
    # -16..-1(%rbp):   scratch SDL_FRect
    # -144..-17(%rbp): SDL_Event (128 bytes)
    # -152(%rbp):      current tower level (1..3)
    # -160(%rbp):      clicked tower index
    movq %rdi, -152(%rbp)
    movq %rsi, -160(%rbp)

    # Reset poker/menu state on each open
    movq $0, poker_textures_addr(%rip)
    movl $0, poker_hand_score(%rip)
    movb $0, hand_dealt(%rip)
    movb $0, insufficient_coins_notice(%rip)

    # Resolve clicked tower type (0=Otto, 1=Arash, 2=Victor, 3=Stefan)
    movq -160(%rbp), %rdi
    call get_tower_type
    cmpq $4, %rax
    jb .upg_type_ok
    xorq %rax, %rax
.upg_type_ok:
    movl %eax, upg_tower_type(%rip)

    call update_upgrade_layout

    # Load close button texture (NEAREST scale mode)
    movq $0, close_button(%rip)
    leaq close_button_path(%rip), %rdi
    call SDL_LoadBMP
    movq %rax, %rbx
    cmpq $0, %rbx
    je .upg_load_btn
    movq game_ren(%rip), %rdi
    movq %rbx, %rsi
    call SDL_CreateTextureFromSurface
    movq %rax, close_button(%rip)
    cmpq $0, %rax
    je .upg_free_close_surf
    movq %rax, %rdi
    xorl %esi, %esi
    call SDL_SetTextureScaleMode
.upg_free_close_surf:
    movq %rbx, %rdi
    call SDL_DestroySurface

.upg_load_btn:
    movq $0, upgrade_button(%rip)
    leaq upgrade_button_path(%rip), %rdi
    call SDL_LoadBMP
    movq %rax, %rbx
    cmpq $0, %rbx
    je .upg_load_panels
    movq game_ren(%rip), %rdi
    movq %rbx, %rsi
    call SDL_CreateTextureFromSurface
    movq %rax, upgrade_button(%rip)
    cmpq $0, %rax
    je .upg_free_btn_surf
    movq %rax, %rdi
    xorl %esi, %esi
    call SDL_SetTextureScaleMode
.upg_free_btn_surf:
    movq %rbx, %rdi
    call SDL_DestroySurface

.upg_load_panels:
    # Preload all 3 level-bar panel textures so winning a hand immediately updates the yellow bar
    xorq %r12, %r12
.upg_panel_load_loop:
    movq $0, upgrade_panel_textures(, %r12, 8)
    movq upgrade_panel_paths(, %r12, 8), %rdi
    call SDL_LoadBMP
    movq %rax, %rbx
    cmpq $0, %rbx
    je .upg_next_panel_load
    movq game_ren(%rip), %rdi
    movq %rbx, %rsi
    call SDL_CreateTextureFromSurface
    movq %rax, upgrade_panel_textures(, %r12, 8)
    cmpq $0, %rax
    je .upg_free_panel_surf
    movq %rax, %rdi
    xorl %esi, %esi
    call SDL_SetTextureScaleMode
.upg_free_panel_surf:
    movq %rbx, %rdi
    call SDL_DestroySurface
.upg_next_panel_load:
    incq %r12
    cmpq $3, %r12
    jl .upg_panel_load_loop

.upg_menu_loop:
    # 1. Draw the underlying game scene
    call render_scene

    # 2. Draw pause-menu dark tint overlay across the entire viewport
    movq game_ren(%rip), %rdi
    movl $1, %esi # SDL_BLENDMODE_BLEND
    call SDL_SetRenderDrawBlendMode

    movq game_ren(%rip), %rdi
    xorl %esi, %esi
    xorl %edx, %edx
    xorl %ecx, %ecx
    movl $127, %r8d
    call SDL_SetRenderDrawColor

    movl $0, -16(%rbp)
    movl $0, -12(%rbp)
    movl window_width(%rip), %eax
    cvtsi2ssl %eax, %xmm0
    movss %xmm0, -8(%rbp)
    movl window_height(%rip), %eax
    cvtsi2ssl %eax, %xmm0
    movss %xmm0, -4(%rbp)
    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    movq game_ren(%rip), %rdi
    xorl %esi, %esi # SDL_BLENDMODE_NONE
    call SDL_SetRenderDrawBlendMode

    # 3. Pick effective yellow bar texture (lights up next bar immediately when Pair+ is held!)
    movq -152(%rbp), %rax
    cmpq $1, %rax
    jge .upg_lvl_min_ok
    movq $1, %rax
.upg_lvl_min_ok:
    cmpq $3, %rax
    jle .upg_lvl_max_ok
    movq $3, %rax
.upg_lvl_max_ok:
    cmpb $0, hand_dealt(%rip)
    je .upg_draw_panel
    cmpl $1, poker_hand_score(%rip)
    jl .upg_draw_panel
    cmpq $3, %rax
    jge .upg_draw_panel
    incq %rax

.upg_draw_panel:
    subq $1, %rax
    movq upgrade_panel_textures(, %rax, 8), %rsi
    cmpq $0, %rsi
    je .upg_draw_close

    cvtsi2ssl .menu_x(%rip), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .menu_y(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    cvtsi2ssl .menu_w(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    cvtsi2ssl .menu_h(%rip), %xmm0
    movss %xmm0, -4(%rbp)
    movq game_ren(%rip), %rdi
    xorq %rdx, %rdx
    leaq -16(%rbp), %rcx
    call SDL_RenderTexture

.upg_draw_close:
    movq close_button(%rip), %rsi
    cmpq $0, %rsi
    je .upg_draw_line1
    cvtsi2ssl .close_button_x(%rip), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .close_button_y(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    cvtsi2ssl .close_button_w(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    cvtsi2ssl .close_button_h(%rip), %xmm0
    movss %xmm0, -4(%rbp)
    movq game_ren(%rip), %rdi
    xorq %rdx, %rdx
    leaq -16(%rbp), %rcx
    call SDL_RenderTexture

.upg_draw_line1:
    # Line 1: Tower name, level, and damage progression
    movl upg_tower_type(%rip), %eax
    movq upg_tower_names(, %rax, 8), %rdx # tower name
    movzbl TOWER_DAMAGE(, %rax, 1), %r12d # base damage

    movq -152(%rbp), %rcx # base_level
    cmpq $3, %rcx
    jge .upg_hdr_max

    # cur_dmg = base_dmg * base_level, next_dmg = base_dmg * (base_level + 1)
    movl %r12d, %r8d
    imull %ecx, %r8d # cur_dmg
    leal 1(%ecx), %r9d
    imull %r12d, %r9d # next_dmg

    cmpb $0, hand_dealt(%rip)
    je .upg_hdr_normal
    cmpl $1, poker_hand_score(%rip)
    jl .upg_hdr_normal

    # Upgrade ready header (mint-green)
    leaq upg_line_buf(%rip), %rdi
    leaq upg_hdr_ready_fmt(%rip), %rsi
    # %rdx = tower name, %ecx = base_level, %r8d = next_level, %r9d = next_dmg
    leal 1(%ecx), %r8d
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    movl $130, %esi
    movl $255, %edx
    movl $145, %ecx
    jmp .upg_render_line1

.upg_hdr_normal:
    leaq upg_line_buf(%rip), %rdi
    leaq upg_hdr_normal_fmt(%rip), %rsi
    # %rdx = tower name, %ecx = base_level, %r8d = cur_dmg, %r9d = next_dmg
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    movl $255, %esi
    movl $250, %edx
    movl $235, %ecx
    jmp .upg_render_line1

.upg_hdr_max:
    # MAX Lv.3 header (gold)
    movl %r12d, %ecx
    imull $3, %ecx, %ecx # max damage = base_dmg * 3
    leaq upg_line_buf(%rip), %rdi
    leaq upg_hdr_max_fmt(%rip), %rsi
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    movl $255, %esi
    movl $230, %edx
    movl $110, %ecx

.upg_render_line1:
    cvtsi2ssl .menu_w(%rip), %xmm0
    mulss upg_f_half(%rip), %xmm0
    cvtsi2ssl .menu_x(%rip), %xmm2
    addss %xmm2, %xmm0
    cvtsi2ssl .menu_h(%rip), %xmm1
    mulss upg_y_line1(%rip), %xmm1
    cvtsi2ssl .menu_y(%rip), %xmm2
    addss %xmm2, %xmm1
    call draw_text_centered_colored

    # Line 2: Clear rule or next-step instruction
    cmpb $0, hand_dealt(%rip)
    jne .upg_line2_dealt

    cmpq $3, -152(%rbp)
    jge .upg_line2_pre_max
    leaq upg_sub_pre_lvl(%rip), %rdi
    jmp .upg_render_line2
.upg_line2_pre_max:
    leaq upg_sub_pre_max(%rip), %rdi
    jmp .upg_render_line2

.upg_line2_dealt:
    cmpl $1, poker_hand_score(%rip)
    jl .upg_line2_lose
    cmpq $3, -152(%rbp)
    jge .upg_line2_win_max
    leaq upg_sub_win_lvl(%rip), %rdi
    jmp .upg_render_line2
.upg_line2_win_max:
    leaq upg_sub_win_max(%rip), %rdi
    jmp .upg_render_line2
.upg_line2_lose:
    leaq upg_sub_lose(%rip), %rdi

.upg_render_line2:
    movl $245, %esi
    movl $235, %edx
    movl $215, %ecx
    cvtsi2ssl .menu_w(%rip), %xmm0
    mulss upg_f_half(%rip), %xmm0
    cvtsi2ssl .menu_x(%rip), %xmm2
    addss %xmm2, %xmm0
    cvtsi2ssl .menu_h(%rip), %xmm1
    mulss upg_y_line2(%rip), %xmm1
    cvtsi2ssl .menu_y(%rip), %xmm2
    addss %xmm2, %xmm1
    call draw_text_centered_colored

    # 4. Draw the 5-card poker table area inside the panel
    movq game_ren(%rip), %rdi
    movl $1, %esi # SDL_BLENDMODE_BLEND
    call SDL_SetRenderDrawBlendMode

    cmpb $0, hand_dealt(%rip)
    jne .upg_draw_dealt_cards

    # Draw 5 empty translucent card slots before the first deal
    xorq %r12, %r12
.upg_empty_slot_loop:
    leaq .cards_x(%rip), %rax
    cvtsi2ssl (%rax, %r12, 4), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .card_y(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    cvtsi2ssl .card_w(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    cvtsi2ssl .card_h(%rip), %xmm0
    movss %xmm0, -4(%rbp)

    movq game_ren(%rip), %rdi
    movl $45, %esi
    movl $25, %edx
    movl $25, %ecx
    movl $110, %r8d
    call SDL_SetRenderDrawColor

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    movq game_ren(%rip), %rdi
    movl $255, %esi
    movl $235, %edx
    movl $200, %ecx
    movl $95, %r8d
    call SDL_SetRenderDrawColor

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderRect

    incq %r12
    cmpq $5, %r12
    jl .upg_empty_slot_loop

    movq game_ren(%rip), %rdi
    xorl %esi, %esi
    call SDL_SetRenderDrawBlendMode

    leaq upg_cards_prompt(%rip), %rdi
    movl $255, %esi
    movl $242, %edx
    movl $220, %ecx
    cvtsi2ssl .menu_w(%rip), %xmm0
    mulss upg_f_half(%rip), %xmm0
    cvtsi2ssl .menu_x(%rip), %xmm2
    addss %xmm2, %xmm0
    cvtsi2ssl .card_h(%rip), %xmm1
    mulss upg_y_cards(%rip), %xmm1
    cvtsi2ssl .card_y(%rip), %xmm2
    addss %xmm2, %xmm1
    call draw_text_centered_colored
    jmp .upg_draw_line3

.upg_draw_dealt_cards:
    cmpq $0, poker_textures_addr(%rip)
    je .upg_cards_blend_off

    xorq %r12, %r12
.upg_card_draw_loop:
    # Drop shadow behind each card (+4, +4)
    leaq .cards_x(%rip), %rax
    cvtsi2ssl (%rax, %r12, 4), %xmm0
    addss upg_f_shadow(%rip), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .card_y(%rip), %xmm0
    addss upg_f_shadow(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    cvtsi2ssl .card_w(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    cvtsi2ssl .card_h(%rip), %xmm0
    movss %xmm0, -4(%rbp)

    movq game_ren(%rip), %rdi
    movl $20, %esi
    movl $10, %edx
    movl $10, %ecx
    movl $130, %r8d
    call SDL_SetRenderDrawColor

    movq game_ren(%rip), %rdi
    leaq -16(%rbp), %rsi
    call SDL_RenderFillRect

    # Draw actual card texture
    movq poker_textures_addr(%rip), %rax
    movq (%rax, %r12, 8), %rsi
    cmpq $0, %rsi
    je .upg_next_card_draw

    leaq .cards_x(%rip), %rax
    cvtsi2ssl (%rax, %r12, 4), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .card_y(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    movq game_ren(%rip), %rdi
    xorq %rdx, %rdx
    leaq -16(%rbp), %rcx
    call SDL_RenderTexture

.upg_next_card_draw:
    incq %r12
    cmpq $5, %r12
    jl .upg_card_draw_loop

.upg_cards_blend_off:
    movq game_ren(%rip), %rdi
    xorl %esi, %esi
    call SDL_SetRenderDrawBlendMode

.upg_draw_line3:
    # Line 3: Warning (not enough coins) OR dealt hand outcome banner
    cmpb $0, insufficient_coins_notice(%rip)
    je .upg_line3_check_dealt

    leaq upg_warn_coins(%rip), %rdi
    movl $255, %esi
    movl $230, %edx
    movl $90, %ecx
    jmp .upg_render_line3

.upg_line3_check_dealt:
    cmpb $0, hand_dealt(%rip)
    je .upg_draw_line4

    movl poker_hand_score(%rip), %eax
    cmpl $0, %eax
    jg .upg_line3_win

    leaq upg_res_highcard(%rip), %rdi
    movl $255, %esi
    movl $230, %edx
    movl $90, %ecx
    jmp .upg_render_line3

.upg_line3_win:
    cmpl $9, %eax
    jbe .upg_hand_idx_ok
    movl $9, %eax
.upg_hand_idx_ok:
    movq hand_names(, %rax, 8), %rdx

    cmpq $3, -152(%rbp)
    jge .upg_line3_win_coins

    movl -152(%rbp), %ecx
    incl %ecx
    leaq upg_line_buf(%rip), %rdi
    leaq upg_res_lvl_fmt(%rip), %rsi
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    movl $130, %esi
    movl $255, %edx
    movl $145, %ecx
    jmp .upg_render_line3

.upg_line3_win_coins:
    imull $10, %eax, %ecx
    leaq upg_line_buf(%rip), %rdi
    leaq upg_res_coins_fmt(%rip), %rsi
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    movl $255, %esi
    movl $230, %edx
    movl $95, %ecx

.upg_render_line3:
    cvtsi2ssl .menu_w(%rip), %xmm0
    mulss upg_f_half(%rip), %xmm0
    cvtsi2ssl .menu_x(%rip), %xmm2
    addss %xmm2, %xmm0
    cvtsi2ssl .menu_h(%rip), %xmm1
    mulss upg_y_line3(%rip), %xmm1
    cvtsi2ssl .menu_y(%rip), %xmm2
    addss %xmm2, %xmm1
    call draw_text_centered_colored

.upg_draw_line4:
    # Line 4: Cost & live player coin balance (save cost in %r12d for button dimming)
    movq -152(%rbp), %rax
    subq $1, %rax
    cmpq $2, %rax
    jbe .upg_cost_idx_ok
    movq $2, %rax
.upg_cost_idx_ok:
    movl upgrade_costs(, %rax, 4), %r12d

    leaq upg_line_buf(%rip), %rdi
    cmpb $0, hand_dealt(%rip)
    je .upg_cost_use_deal
    leaq upg_cost_redeal_fmt(%rip), %rsi
    jmp .upg_cost_format
.upg_cost_use_deal:
    leaq upg_cost_deal_fmt(%rip), %rsi
.upg_cost_format:
    movl %r12d, %edx
    movl coins(%rip), %ecx
    xorl %eax, %eax
    call sprintf

    leaq upg_line_buf(%rip), %rdi
    cmpl %r12d, coins(%rip)
    jl .upg_cost_unaffordable
    movl $255, %esi
    movl $250, %edx
    movl $235, %ecx
    jmp .upg_render_line4
.upg_cost_unaffordable:
    movl $255, %esi
    movl $230, %edx
    movl $100, %ecx

.upg_render_line4:
    cvtsi2ssl .menu_w(%rip), %xmm0
    mulss upg_f_half(%rip), %xmm0
    cvtsi2ssl .menu_x(%rip), %xmm2
    addss %xmm2, %xmm0
    cvtsi2ssl .menu_h(%rip), %xmm1
    mulss upg_y_line4(%rip), %xmm1
    cvtsi2ssl .menu_y(%rip), %xmm2
    addss %xmm2, %xmm1
    call draw_text_centered_colored

    # 5. Draw centered UPGRADE button (dimmed if player cannot afford next deal)
    movq upgrade_button(%rip), %rdi
    cmpq $0, %rdi
    je .upg_poll_loop

    cmpl %r12d, coins(%rip)
    jl .upg_btn_dim
    movl $255, %esi
    movl $255, %edx
    movl $255, %ecx
    jmp .upg_btn_set_mod
.upg_btn_dim:
    movl $130, %esi
    movl $130, %edx
    movl $130, %ecx
.upg_btn_set_mod:
    call SDL_SetTextureColorMod

    cvtsi2ssl .upgrade_button_x(%rip), %xmm0
    movss %xmm0, -16(%rbp)
    cvtsi2ssl .upgrade_button_y(%rip), %xmm0
    movss %xmm0, -12(%rbp)
    cvtsi2ssl .upgrade_button_w(%rip), %xmm0
    movss %xmm0, -8(%rbp)
    cvtsi2ssl .upgrade_button_h(%rip), %xmm0
    movss %xmm0, -4(%rbp)
    movq game_ren(%rip), %rdi
    movq upgrade_button(%rip), %rsi
    xorq %rdx, %rdx
    leaq -16(%rbp), %rcx
    call SDL_RenderTexture

.upg_poll_loop:
    leaq -144(%rbp), %rdi
    call SDL_PollEvent
    testb %al, %al
    je .upg_show_frame

    # Convert mouse/touch coordinates from window space to render pixels
    movq game_ren(%rip), %rdi
    leaq -144(%rbp), %rsi
    call SDL_ConvertEventToRenderCoordinates

    # Close upgrade menu on window quit
    cmpl $0x100, -144(%rbp)
    je .upg_close_menu

    # Handle dynamic window resize while upgrade menu is open
    cmpl $0x206, -144(%rbp)
    je .upg_handle_resize
    cmpl $0x207, -144(%rbp)
    je .upg_handle_resize

    # Close upgrade menu on ESC
    cmpl $0x300, -144(%rbp)
    jne .upg_check_mouse
    cmpb $0, -107(%rbp) # ignore key repeat (offset 37 from -144)
    jne .upg_poll_loop
    cmpl $0x0000001b, -116(%rbp)
    je .upg_close_menu
    cmpl $41, -120(%rbp) # SDL_SCANCODE_ESCAPE
    je .upg_close_menu
    jmp .upg_poll_loop

.upg_handle_resize:
    movq game_ren(%rip), %rdi
    leaq window_width(%rip), %rsi
    leaq window_height(%rip), %rdx
    call SDL_GetRenderOutputSize
    testb %al, %al
    je .upg_resize_fallback
    cmpl $0, window_width(%rip)
    jle .upg_resize_fallback
    cmpl $0, window_height(%rip)
    jg .upg_resize_apply
.upg_resize_fallback:
    movq game_win(%rip), %rdi
    leaq window_width(%rip), %rsi
    leaq window_height(%rip), %rdx
    call SDL_GetWindowSizeInPixels
    testb %al, %al
    je .upg_poll_loop
    cmpl $0, window_width(%rip)
    jle .upg_poll_loop
    cmpl $0, window_height(%rip)
    jle .upg_poll_loop
.upg_resize_apply:
    call update_layout_metrics
    call update_upgrade_layout
    jmp .upg_poll_loop

.upg_check_mouse:
    cmpl $0x401, -144(%rbp)
    jne .upg_poll_loop

    cmpb $1, -120(%rbp) # left mouse button
    jne .upg_poll_loop

    movss -116(%rbp), %xmm0
    cvttss2si %xmm0, %eax
    movss -112(%rbp), %xmm0
    cvttss2si %xmm0, %ecx

    # Test close [X] button hit box
    movl .close_button_x(%rip), %r8d
    addl .close_button_w(%rip), %r8d
    movl .close_button_y(%rip), %edx
    addl .close_button_h(%rip), %edx
    cmpl .close_button_x(%rip), %eax
    jl .upg_check_upgrade_btn
    cmpl %r8d, %eax
    jg .upg_check_upgrade_btn
    cmpl .close_button_y(%rip), %ecx
    jl .upg_check_upgrade_btn
    cmpl %edx, %ecx
    jg .upg_check_upgrade_btn
    jmp .upg_close_menu

.upg_check_upgrade_btn:
    movl .upgrade_button_x(%rip), %r8d
    addl .upgrade_button_w(%rip), %r8d
    movl .upgrade_button_y(%rip), %edx
    addl .upgrade_button_h(%rip), %edx
    cmpl .upgrade_button_x(%rip), %eax
    jl .upg_poll_loop
    cmpl %r8d, %eax
    jg .upg_poll_loop
    cmpl .upgrade_button_y(%rip), %ecx
    jl .upg_poll_loop
    cmpl %edx, %ecx
    jg .upg_poll_loop

    jmp .upg_button_clicked

.upg_show_frame:
    movq game_ren(%rip), %rdi
    call SDL_RenderPresent
    jmp .upg_menu_loop

.upg_button_clicked:
    # Full upgrade price taxed on every deal / re-deal (lv1->10, lv2->20, lv3->15)
    movq -152(%rbp), %rax
    subq $1, %rax
    cmpq $2, %rax
    jbe .upg_click_cost_ok
    movq $2, %rax
.upg_click_cost_ok:
    movl upgrade_costs(, %rax, 4), %ecx

    cmpl %ecx, coins(%rip)
    jl .upg_not_enough_coins

    movb $0, insufficient_coins_notice(%rip)
    subl %ecx, coins(%rip)

    call get_poker_hand
    # RAX = Hand Score (0-9), R15 = &card1 texture array
    movq %r15, poker_textures_addr(%rip)
    movl %eax, poker_hand_score(%rip)
    movb $1, hand_dealt(%rip)
    jmp .upg_poll_loop

.upg_not_enough_coins:
    movb $1, insufficient_coins_notice(%rip)
    jmp .upg_poll_loop

.upg_close_menu:
    # Destroy UI textures and dealt poker card textures
    movq close_button(%rip), %rdi
    cmpq $0, %rdi
    je .upg_destroy_btn
    call SDL_DestroyTexture
    movq $0, close_button(%rip)

.upg_destroy_btn:
    movq upgrade_button(%rip), %rdi
    cmpq $0, %rdi
    je .upg_destroy_panels
    call SDL_DestroyTexture
    movq $0, upgrade_button(%rip)

.upg_destroy_panels:
    xorq %r12, %r12
.upg_destroy_panel_loop:
    movq upgrade_panel_textures(, %r12, 8), %rdi
    cmpq $0, %rdi
    je .upg_next_destroy_panel
    call SDL_DestroyTexture
    movq $0, upgrade_panel_textures(, %r12, 8)
.upg_next_destroy_panel:
    incq %r12
    cmpq $3, %r12
    jl .upg_destroy_panel_loop

    call destroy_hand_textures
    movq $0, poker_textures_addr(%rip)

    # Return 0 if no hand was dealt; else score (or 10 * score if tower is already level 3)
    xorl %eax, %eax
    cmpb $0, hand_dealt(%rip)
    je .upg_return

    movl poker_hand_score(%rip), %eax
    cmpq $3, -152(%rbp)
    jl .upg_return
    imull $10, %eax, %eax

.upg_return:
    popq %r15
    popq %r12
    popq %rbx
    addq $168, %rsp
    movq %rbp, %rsp
    popq %rbp
    ret

# this directive ensures the stack is not executable for security reasons
.section .note.GNU-stack,"",@progbits
