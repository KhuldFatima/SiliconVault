INCLUDE Irvine32.inc

.data

    heading BYTE "SiliconVault | File Security", 0

.code

ShowTitle PROC

    call Clrscr

    mov eax, lightCyan
    call SetTextColor

    mov edx, OFFSET heading
    call WriteString
    call Crlf

    mov eax, lightGray
    call SetTextColor

    ret

ShowTitle ENDP

END