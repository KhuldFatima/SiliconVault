INCLUDE Irvine32.inc

.data

    original BYTE "test.txt",0
    restored BYTE "restored.txt",0

    bufA BYTE 512 DUP(?)
    bufB BYTE 512 DUP(?)

    nA DWORD ?
    nB DWORD ?

    messages DWORD OFFSET sameMsg, OFFSET diffMsg, OFFSET errMsg

    sameMsg BYTE "MATCH - All bytes are identical.",0
    diffMsg BYTE "MISMATCH - Files differ.",0
    errMsg BYTE "ERROR - Cannot open or read both files.",0

.code

CheckFiles PROC USES ebx esi edi

    LOCAL hA:DWORD, hB:DWORD

    mov ebx, 2

    ; Open original file
    mov edx, OFFSET original
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je showResult

    mov hA, eax

    ; Open restored file
    mov edx, OFFSET restored
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je closeA

    mov hB, eax

nextBlock:

    ; Read original file
    invoke ReadFile, hA, ADDR bufA, 512, ADDR nA, 0

    test eax, eax
    jz closeBoth

    ; Read restored file
    invoke ReadFile, hB, ADDR bufB, 512, ADDR nB, 0

    test eax, eax
    jz closeBoth

    ; Compare number of bytes
    mov ecx, nA
    cmp ecx, nB

    jne different

    ; Check end of files
    test ecx, ecx
    jz identical

    ; Compare actual bytes
    mov esi, OFFSET bufA
    mov edi, OFFSET bufB

    cld
    repe cmpsb

    je nextBlock

different:

    mov ebx, 1
    jmp closeBoth

identical:

    xor ebx, ebx

closeBoth:

    invoke CloseHandle, hB

closeA:

    invoke CloseHandle, hA

showResult:

    mov edx, messages[ebx*4]

    call WriteString
    call Crlf

    mov eax, ebx

    ret

CheckFiles ENDP

END