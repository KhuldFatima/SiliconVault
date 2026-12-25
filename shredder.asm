INCLUDE Irvine32.inc

.data

    sample BYTE "SiliconVaultDemo"

    workBuf BYTE SIZEOF sample DUP(?)

    beforeMsg BYTE "Before (RAM sample):",0
    afterMsg BYTE "After:",0

    okMsg BYTE "PASS - All 16 bytes are zero. No files changed.",0
    failMsg BYTE "FAIL - Nonzero byte found.",0

.code

; Display hexadecimal memory contents

ShowBytes PROC USES esi ebx ecx

    mov esi, OFFSET workBuf
    mov ebx, 1
    mov ecx, SIZEOF workBuf

    call DumpMem
    call Crlf

    ret

ShowBytes ENDP


; Demonstrate memory clearing

RunShredDemo PROC USES esi edi

    ; Copy sample into working buffer

    cld

    mov esi, OFFSET sample
    mov edi, OFFSET workBuf
    mov ecx, SIZEOF sample

    rep movsb

    ; Display original contents

    mov edx, OFFSET beforeMsg
    call WriteString

    call ShowBytes

    ; Clear working buffer

    cld

    mov edi, OFFSET workBuf
    mov ecx, SIZEOF workBuf

    xor eax, eax

    rep stosb

    ; Display cleared contents

    mov edx, OFFSET afterMsg
    call WriteString

    call ShowBytes

    ; Verify all bytes are zero

    cld

    mov edi, OFFSET workBuf
    mov ecx, SIZEOF workBuf

    xor eax, eax

    repe scasb

    jne failed

    mov edx, OFFSET okMsg
    jmp report

failed:

    mov edx, OFFSET failMsg

report:

    call WriteString
    call Crlf

    ret

RunShredDemo ENDP

END