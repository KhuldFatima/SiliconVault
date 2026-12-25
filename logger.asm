INCLUDE Irvine32.inc

.data

    history BYTE 10 DUP(0)

    nextSlot DWORD 0
    usedSlots DWORD 0

    titleMsg BYTE "Recent requests (oldest first)",0
    emptyMsg BYTE "No requests yet.",0

    a1 BYTE "CPU information",0
    a2 BYTE "File preview",0
    a3 BYTE "Encryption",0
    a4 BYTE "Decryption",0
    a5 BYTE "Integrity check",0

    labelsTable DWORD OFFSET a1, OFFSET a2,
                      OFFSET a3, OFFSET a4, OFFSET a5

.code

; Store selected operation
LogChoice PROC USES eax edx

    cmp eax, 1
    jb skipLog

    cmp eax, 5
    ja skipLog

    mov edx, nextSlot
    mov history[edx], al

    inc edx

    cmp edx, 10
    jb saveSlot

    ; Return to first position
    xor edx, edx

saveSlot:

    mov nextSlot, edx

    cmp usedSlots, 10
    jae skipLog

    inc usedSlots

skipLog:

    ret

LogChoice ENDP

; Display activity history
ShowHistory PROC USES esi edi

    mov edx, OFFSET titleMsg
    call WriteString
    call Crlf

    mov edi, usedSlots

    test edi, edi
    jnz hasItems

    mov edx, OFFSET emptyMsg
    call WriteString

    ret

hasItems:

    xor esi, esi

    cmp edi, 10
    jb printItem

    mov esi, nextSlot

printItem:

    movzx eax, history[esi]
    dec eax

    mov edx, labelsTable[eax*4]

    call WriteString
    call Crlf

    inc esi

    cmp esi, 10
    jb advance

    xor esi, esi

advance:

    dec edi
    jnz printItem

    ret

ShowHistory ENDP

END