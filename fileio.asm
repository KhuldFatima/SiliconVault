INCLUDE Irvine32.inc

.data

    firstMsg BYTE "Input file: ",0
    newMsg BYTE "New output file: ",0
    secondMsg BYTE "File to compare: ",0
    cancelMsg BYTE "Cancelled. Use 1-258 characters per path.",0

    askPath BYTE "File path (without quotes): ",0
    pathBuf BYTE 260 DUP(0)

    sampleBytes BYTE 16 DUP(0)

    failedMsg BYTE "Could not open or read file.",0
    emptyMsg BYTE "File is empty.",0

.code

; Accept input and output paths

AskPaths PROC USES esi edi, firstPtr:DWORD, secondPtr:DWORD, compareMode:DWORD

    mov esi, firstPtr
    mov edi, secondPtr

    mov edx, OFFSET firstMsg
    call WriteString

    mov edx, esi
    mov ecx, 259
    call ReadString

    test eax, eax
    jz cancelPaths

    cmp eax, 259
    jae cancelPaths

    mov edx, OFFSET newMsg

    cmp compareMode, 0
    je askSecond

    mov edx, OFFSET secondMsg

askSecond:

    call WriteString

    mov edx, edi
    mov ecx, 259
    call ReadString

    test eax, eax
    jz cancelPaths

    cmp eax, 259
    jae cancelPaths

    mov eax, 1
    ret

cancelPaths:

    mov edx, OFFSET cancelMsg
    call WriteString
    call Crlf

    xor eax, eax
    ret

AskPaths ENDP


; Display first 16 bytes of selected file

PreviewFile PROC USES esi ebx

    mov edx, OFFSET askPath
    call WriteString

    mov edx, OFFSET pathBuf
    mov ecx, 259
    call ReadString

    mov edx, OFFSET pathBuf
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je failed

    mov ebx, eax

    mov edx, OFFSET sampleBytes
    mov ecx, 16
    call ReadFromFile

    jc readFailed

    mov esi, eax

    mov eax, ebx
    call CloseFile

    test esi, esi
    jz noBytes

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