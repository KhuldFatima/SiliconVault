INCLUDE Irvine32.inc

ShowTitle PROTO
ReadChoice PROTO
PreviewFile PROTO
DisplayHardwareInfo PROTO
EncryptSample PROTO
DecryptSample PROTO
CheckFiles PROTO

.data

    options BYTE "1. CPU information",13,10
            BYTE "2. Hex preview (16 bytes)",13,10
            BYTE "3. Encrypt test.txt",13,10
            BYTE "4. Decrypt test.svlt",13,10
            BYTE "5. Verify file integrity",13,10
            BYTE "0. Exit",13,10
            BYTE "Choice: ",0

    invalidMsg BYTE "Please enter a number from 0 to 5.",0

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

    cmp eax, 3
    je encryptPage

    cmp eax, 4
    je decryptPage

    cmp eax, 5
    je comparePage

    mov edx, OFFSET invalidMsg
    call WriteString

    jmp pausePage

cpuPage:

    call DisplayHardwareInfo
    jmp pausePage

filePage:

    call PreviewFile
    jmp pausePage

encryptPage:

    call EncryptSample
    jmp pausePage

decryptPage:

    call DecryptSample
    jmp pausePage

comparePage:

    call CheckFiles

pausePage:

    call Crlf
    call WaitMsg
    jmp again

done:

    ret

RunMenu ENDP

END