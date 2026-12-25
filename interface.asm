INCLUDE Irvine32.inc

; Macro for coloured text

Paint MACRO shade, msg

    mov eax, shade
    call SetTextColor

    mov edx, OFFSET msg
    call WriteString

ENDM

.data

    ruleLine BYTE "  ----------------------------------------------------",13,10,0

    brand BYTE "  SILICONVAULT                         FILE SECURITY",13,10,0

    sysLabel BYTE 13,10,"  INSPECT",13,10,0

    sysItems BYTE "    [1]  CPU information",13,10
             BYTE "    [2]  Hex preview (first 16 bytes)",13,10,0

    fileLabel BYTE 13,10,"  PROTECT",13,10,0

    fileItems BYTE "    [3]  Encrypt a file      (up to 4 KB)",13,10
              BYTE "    [4]  Decrypt a file      (up to 8 KB)",13,10
              BYTE "    [5]  Compare two files",13,10,0

    toolsLabel BYTE 13,10,"  SESSION & DEMO",13,10,0

    toolItems BYTE "    [6]  Activity history",13,10
              BYTE "    [7]  Shred demo          (RAM only)",13,10
              BYTE 13,10,"    [0]  Exit",13,10,0

    promptMsg BYTE "  Select [0-7] > ",0

    badMsg BYTE "  Invalid choice. Enter one digit from 0 to 7.",13,10,0

    byeMsg BYTE "  Session closed.",13,10,0

.code

; Display application header

ShowTitle PROC

    mov eax, lightGray
    call SetTextColor

    call Clrscr

    Paint lightBlue, ruleLine
    Paint lightCyan, brand
    Paint lightBlue, ruleLine

    mov eax, white
    call SetTextColor

    ret

ShowTitle ENDP


; Display complete main menu

ShowMenu PROC

    call ShowTitle

    Paint lightCyan, sysLabel
    Paint white, sysItems

    Paint lightCyan, fileLabel
    Paint white, fileItems

    Paint lightCyan, toolsLabel
    Paint white, toolItems

    Paint lightBlue, ruleLine
    Paint lightGreen, promptMsg

    mov eax, white
    call SetTextColor

    ret

ShowMenu ENDP


; Display invalid choice message

BadChoice PROC

    Paint lightRed, badMsg

    mov eax, lightGray
    call SetTextColor

    ret

BadChoice ENDP


; Display exit message

CloseUI PROC

    Paint lightGreen, byeMsg

    mov eax, lightGray
    call SetTextColor

    ret

CloseUI ENDP

END