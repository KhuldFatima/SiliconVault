INCLUDE Irvine32.inc

.data

    choiceText BYTE 32 DUP(0)

.code

ReadChoice PROC

    mov edx, OFFSET choiceText
    mov ecx, 31

    call ReadString

    ; Accept only one character

    cmp eax, 1
    jne badInput

    ; Convert ASCII into integer

    movzx eax, choiceText

    sub eax, '0'

    ; Validate range

    cmp eax, 8
    ja badInput

    ret

badInput:

    mov eax, -1

    ret

ReadChoice ENDP

END