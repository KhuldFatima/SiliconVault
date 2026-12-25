INCLUDE Irvine32.inc

.data

    choiceText BYTE 32 DUP(0)

.code

ReadChoice PROC

    mov edx, OFFSET choiceText
    mov ecx, 31
    call ReadString

    cmp eax, 1
    jne badInput

    movzx eax, choiceText
    sub eax, '0'

    cmp eax, 6
    ja badInput

    ret

badInput:

    mov eax, -1
    ret

ReadChoice ENDP

END