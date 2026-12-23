.section .data
text_half: .float 0.5
text_shadow_off: .float 2.0

.section .text
.global draw_text
.global draw_text_centered_colored

# draw_text(string, x, y)
draw_text:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp
    # 8 for the string pointer (-8 to -1)
    # 4 for the x (-12 to -9)
    # 4 for the y (-16 to -13)

    movq %rdi, -8(%rbp) # string
    movss %xmm0, -12(%rbp) # x
    movss %xmm1, -16(%rbp) # y

    movq game_text(%rip), %rdi
    movq -8(%rbp), %rsi
    movq $0, %rdx
    call TTF_SetTextString

    movq game_text(%rip), %rdi
    movss -12(%rbp), %xmm0
    movss -16(%rbp), %xmm1
    call TTF_DrawRendererText

    addq $16, %rsp
    movq %rbp, %rsp
    popq %rbp
    ret

# draw_text_centered_colored(str=%rdi, r=%esi, g=%edx, b=%ecx, center_x=%xmm0, y=%xmm1)
draw_text_centered_colored:
    pushq %rbp
    movq %rsp, %rbp
    subq $48, %rsp

    movq %rdi, -8(%rbp)
    movss %xmm0, -12(%rbp)
    movss %xmm1, -16(%rbp)
    movl %esi, -20(%rbp)
    movl %edx, -24(%rbp)
    movl %ecx, -28(%rbp)
    movl $0, -32(%rbp)
    movl $0, -36(%rbp)

    movq game_text(%rip), %rdi
    movq -8(%rbp), %rsi
    xorq %rdx, %rdx
    call TTF_SetTextString

    movq game_text(%rip), %rdi
    leaq -32(%rbp), %rsi
    leaq -36(%rbp), %rdx
    call TTF_GetTextSize

    # draw_x = center_x - 0.5 * text_w
    cvtsi2ssl -32(%rbp), %xmm0
    mulss text_half(%rip), %xmm0
    movss -12(%rbp), %xmm1
    subss %xmm0, %xmm1
    movss %xmm1, -40(%rbp)

    # dark drop shadow (+2, +2)
    movq game_text(%rip), %rdi
    movl $25, %esi
    movl $15, %edx
    movl $10, %ecx
    movl $220, %r8d
    call TTF_SetTextColor

    movq game_text(%rip), %rdi
    movss -40(%rbp), %xmm0
    addss text_shadow_off(%rip), %xmm0
    movss -16(%rbp), %xmm1
    addss text_shadow_off(%rip), %xmm1
    call TTF_DrawRendererText

    # main colored text
    movq game_text(%rip), %rdi
    movl -20(%rbp), %esi
    movl -24(%rbp), %edx
    movl -28(%rbp), %ecx
    movl $255, %r8d
    call TTF_SetTextColor

    movq game_text(%rip), %rdi
    movss -40(%rbp), %xmm0
    movss -16(%rbp), %xmm1
    call TTF_DrawRendererText

    # restore default white color for HUD text
    movq game_text(%rip), %rdi
    movl $255, %esi
    movl $255, %edx
    movl $255, %ecx
    movl $255, %r8d
    call TTF_SetTextColor

    addq $48, %rsp
    movq %rbp, %rsp
    popq %rbp
    ret

# this directive ensures the stack is not executable for security reasons
.section .note.GNU-stack,"",@progbits
