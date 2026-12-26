INCLUDE Irvine32.inc

; Reusable coloured text macro

Paint MACRO shade, msg

    mov eax, shade
    call SetTextColor

    mov edx, OFFSET msg
    call WriteString

ENDM

.data

    ; Application branding

    lineMsg BYTE "  ----------------------------------------------------",13,10,0

    brand BYTE 14 DUP(' '),"SILICONVAULT - FILE SECURITY",13,10,0


    ; Welcome screen

    projectTitle BYTE 20 DUP(' '),"COAL LAB PROJECT",13,10,0

    descOne BYTE 8 DUP(' '),"File Encryption & Integrity Verification",13,10,0

    author BYTE 22 DUP(' '),"Khuld Fatima",13,10,0

    school BYTE 23 DUP(' '),"2025CYS69",13,10,0

    nextMsg BYTE 14 DUP(' '),"Press any key to continue...",13,10,0


    ; About section

    aboutAuthor BYTE "  Khuld Fatima  2025CYS69",13,10,13,10,0

    details BYTE "  Built with MASM x86 and Irvine32",13,10,13,10
            BYTE "  Protection    Windows DPAPI (current user)",13,10
            BYTE "  CPU info      CPUID for display only",13,10
            BYTE "  Comparison    Byte by byte",13,10
            BYTE "  Shred demo    Clears a 16-byte RAM buffer",13,10
            BYTE "  History       Last 10 requests this session",13,10,0


    ; Main menu sections

    inspectMsg BYTE 13,10,"  INSPECT",13,10,0

    inspectList BYTE "    [1]  CPU information",13,10
                BYTE "    [2]  Hex preview (first 16 bytes)",13,10,0

    protectMsg BYTE 13,10,"  PROTECT",13,10,0

    protectList BYTE "    [3]  Encrypt a file      (up to 1 MiB)",13,10
                BYTE "    [4]  Decrypt a file      (up to 1088 KiB)",13,10
                BYTE "    [5]  Compare two files",13,10,0

    toolsMsg BYTE 13,10,"  SESSION & DEMO",13,10,0

    toolsList BYTE "    [6]  Activity history",13,10
              BYTE "    [7]  Shred demo          (RAM only)",13,10
              BYTE "    [8]  About SiliconVault",13,10,13,10
              BYTE "    [0]  Exit",13,10,0


    ; User prompts

    promptMsg BYTE "  Select [0-8] > ",0

    badMsg BYTE "  Enter one digit from 0 to 8.",13,10,0

    byeMsg BYTE "  Session closed.",13,10,0

.code


; Application header

ShowTitle PROC

    mov eax, lightGray
    call SetTextColor

    call Clrscr

    Paint lightBlue, lineMsg
    Paint lightCyan, brand
    Paint lightBlue, lineMsg

    mov eax, white
    call SetTextColor

    ret

ShowTitle ENDP


; Welcome screen

Welcome PROC

    call ShowTitle

    call Crlf

    Paint lightBlue, projectTitle

    call Crlf

    Paint lightGray, descOne

    call Crlf

    Paint white, author
    Paint lightGray, school

    call Crlf

    Paint lightBlue, lineMsg

    call Crlf

    Paint lightGray, nextMsg

    call ReadChar

    ret

Welcome ENDP


; About section

ShowAbout PROC

    Paint white, aboutAuthor
    Paint lightGray, details

    ret

ShowAbout ENDP


; Main menu

ShowMenu PROC

    call ShowTitle

    Paint lightBlue, inspectMsg
    Paint white, inspectList

    Paint lightBlue, protectMsg
    Paint white, protectList

    Paint lightBlue, toolsMsg
    Paint white, toolsList

    Paint lightBlue, lineMsg

    Paint white, promptMsg

    ret

ShowMenu ENDP


; Invalid input handling

BadChoice PROC

    Paint lightRed, badMsg

    mov eax, lightGray
    call SetTextColor

    ret

BadChoice ENDP


; Application exit

CloseUI PROC

    Paint lightGray, byeMsg

    ret

CloseUI ENDP

END