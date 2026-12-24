INCLUDE Irvine32.inc

ShowTitle PROTO
ReadChoice PROTO
PreviewFile PROTO
DisplayHardwareInfo PROTO

.data

    options BYTE "1. CPU information", 13, 10
            BYTE "2. Hex preview (16 bytes)", 13, 10
            BYTE "0. Exit", 13, 10
            BYTE "Choice: ", 0

    invalidMsg BYTE "Please enter 0, 1 or 2.", 0

.code

RunMenu PROC

again:

    call ShowTitle

    mov edx, OFFSET options
    call WriteString

    call ReadChoice

    cmp eax, 0
    je done

    cmp eax, 1
    je cpuPage

    cmp eax, 2
    je filePage

    ; Invalid input
    mov edx, OFFSET invalidMsg
    call WriteString

    jmp pausePage

cpuPage:

    call DisplayHardwareInfo
    jmp pausePage

filePage:

    call PreviewFile

pausePage:

    call Crlf
    call WaitMsg
    jmp again

done:

    ret

RunMenu ENDP

END