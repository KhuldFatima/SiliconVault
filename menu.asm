INCLUDE Irvine32.inc

ShowTitle PROTO
ReadChoice PROTO
PreviewFile PROTO
DisplayHardwareInfo PROTO
EncryptSample PROTO
DecryptSample PROTO
CheckFiles PROTO
LogChoice PROTO
ShowHistory PROTO
RunShredDemo PROTO

.data

    options BYTE "1. CPU information",13,10
            BYTE "2. Hex preview (16 bytes)",13,10
            BYTE "3. Encrypt test.txt",13,10
            BYTE "4. Decrypt test.svlt",13,10
            BYTE "5. Verify file integrity",13,10
            BYTE "6. Activity history",13,10
            BYTE "7. Shred demo (RAM only)",13,10
            BYTE "0. Exit",13,10
            BYTE "Choice: ",0

    invalidMsg BYTE "Please enter a number from 0 to 7.",0

.code

RunMenu PROC

again:

    call ShowTitle

    mov edx, OFFSET options
    call WriteString

    call ReadChoice
    call LogChoice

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

    cmp eax, 6
    je historyPage

    cmp eax, 7
    je demoPage

    mov edx, OFFSET invalidMsg
    call WriteString

    jmp pausePage

demoPage:

    call RunShredDemo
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
    jmp pausePage

historyPage:

    call ShowHistory

pausePage:

    call Crlf
    call WaitMsg
    jmp again

done:

    ret

RunMenu ENDP

END