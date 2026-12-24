INCLUDE Irvine32.inc

.data

    askPath BYTE "File path (without quotes): ", 0
    pathBuf BYTE 260 DUP(0)

    sampleBytes BYTE 16 DUP(0)

    failedMsg BYTE "Could not open or read file.", 0
    emptyMsg BYTE "File is empty.", 0

.code

PreviewFile PROC USES esi ebx

    ; Ask user for file path
    mov edx, OFFSET askPath
    call WriteString

    mov edx, OFFSET pathBuf
    mov ecx, 259
    call ReadString

    ; Open selected file
    mov edx, OFFSET pathBuf
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je failed

    mov ebx, eax

    ; Read first 16 bytes
    mov edx, OFFSET sampleBytes
    mov ecx, 16
    call ReadFromFile

    jc readFailed

    mov esi, eax

    ; Close file
    mov eax, ebx
    call CloseFile

    ; Check for empty file
    test esi, esi
    jz noBytes

    ; Display hexadecimal bytes
    mov ecx, esi
    mov esi, OFFSET sampleBytes
    mov ebx, 1
    call DumpMem

    ret

readFailed:

    mov eax, ebx
    call CloseFile

failed:

    mov edx, OFFSET failedMsg
    jmp printMsg

noBytes:

    mov edx, OFFSET emptyMsg

printMsg:

    call WriteString
    call Crlf

    ret

PreviewFile ENDP

END