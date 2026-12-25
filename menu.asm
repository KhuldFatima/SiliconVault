INCLUDE Irvine32.inc

ShowTitle PROTO
ShowMenu PROTO
BadChoice PROTO
CloseUI PROTO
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

    p1 BYTE "  CPU INFORMATION",0
    p2 BYTE "  HEX PREVIEW",0
    p3 BYTE "  ENCRYPT  /  Choose a new output name (.svlt)",0
    p4 BYTE "  DECRYPT  /  Choose a new output name",0
    p5 BYTE "  COMPARE  /  Select two existing files",0
    p6 BYTE "  SESSION HISTORY",0
    p7 BYTE "  SHRED DEMO  /  RAM only",0

    pages DWORD OFFSET p1, OFFSET p2, OFFSET p3, OFFSET p4
          DWORD OFFSET p5, OFFSET p6, OFFSET p7

.code

RunMenu PROC USES ebx

again:

    ; Display main menu

    call ShowMenu
    call ReadChoice

    ; Check exit option

    test eax, eax
    jz done

    ; Validate choice

    cmp eax, 7
    ja invalidInput

    ; Preserve selected option

    mov ebx, eax

    call LogChoice

    ; Display separate operation screen

    call ShowTitle

    mov edx, pages[ebx*4-4]
    call WriteString
    call Crlf
    call Crlf

    ; Select functionality

    cmp ebx, 1
    je cpuPage

    cmp ebx, 2
    je filePage

    cmp ebx, 3
    je encryptPage

    cmp ebx, 4
    je decryptPage

    cmp ebx, 5
    je comparePage

    cmp ebx, 6
    je historyPage

    call RunShredDemo
    jmp pausePage

invalidInput:

    call BadChoice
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

    call CloseUI

    ret

RunMenu ENDP

END