INCLUDE Irvine32.inc

Welcome PROTO
ShowTitle PROTO
ShowMenu PROTO
ShowAbout PROTO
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
    p8 BYTE 19 DUP(' '),"ABOUT SILICONVAULT",0

    ; Page heading addresses

    pages DWORD OFFSET p1, OFFSET p2, OFFSET p3, OFFSET p4
          DWORD OFFSET p5, OFFSET p6, OFFSET p7, OFFSET p8

    ; Procedure address table

    actions DWORD OFFSET DisplayHardwareInfo, OFFSET PreviewFile
            DWORD OFFSET EncryptSample, OFFSET DecryptSample
            DWORD OFFSET CheckFiles, OFFSET ShowHistory
            DWORD OFFSET RunShredDemo, OFFSET ShowAbout

.code

RunMenu PROC USES ebx

    ; Show welcome screen once

    call Welcome

again:

    call ShowMenu
    call ReadChoice

    ; Exit option

    test eax, eax
    jz done

    ; Validate menu range

    cmp eax, 8
    ja invalidInput

    ; Save user selection

    mov ebx, eax

    call LogChoice

    ; Convert choice into array index

    dec ebx

    ; Display operation heading

    call ShowTitle

    mov edx, pages[ebx*4]

    call WriteString
    call Crlf
    call Crlf

    ; Execute selected procedure

    call DWORD PTR actions[ebx*4]

    jmp pausePage

invalidInput:

    call BadChoice

pausePage:

    call Crlf
    call WaitMsg

    jmp again

done:

    call CloseUI

    ret

RunMenu ENDP

END