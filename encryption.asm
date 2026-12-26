INCLUDE Irvine32.inc
INCLUDELIB crypt32.lib

CryptProtectData PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD

CryptUnprotectData PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD

LocalFree PROTO STDCALL :DWORD

AskPaths PROTO :DWORD,:DWORD,:DWORD

; File size limits

PLAIN_LIMIT EQU 1048576
SEALED_LIMIT EQU 1114112

.data?

    bufferData BYTE (SEALED_LIMIT+1) DUP(?)

.data

    srcName BYTE 260 DUP(0)
    dstName BYTE 260 DUP(0)

    inBlob DWORD 0, OFFSET bufferData
    outBlob DWORD 0,0

    countIO DWORD ?

    openErr BYTE "Cannot open input. Check the path and permissions.",0
    readErr BYTE "Could not read the input file.",0
    emptyErr BYTE "The input file is empty.",0
    largeErr BYTE "File exceeds the selected operation's size limit.",0
    cryptoErr BYTE "Windows could not process this file.",0
    saveErr BYTE "Cannot create output. Choose a new writable path.",0
    writeErr BYTE "Incomplete write. Do not use this output.",0

    encOK BYTE "Encryption successful. Original unchanged.",0
    decOK BYTE "Decryption successful.",0

.code

; Shared encryption and decryption procedure

ProcessFile PROC USES ebx esi edi, decryptMode:DWORD

    ; Request input and output paths

    invoke AskPaths, ADDR srcName, ADDR dstName, 0

    test eax, eax
    jz finished

    ; Select file size limit

    mov edi, PLAIN_LIMIT

    cmp decryptMode, 0
    je openSource

    mov edi, SEALED_LIMIT

openSource:

    ; Open selected file

    mov esi, OFFSET openErr

    mov edx, OFFSET srcName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je showError

    mov ebx, eax

    ; Read one extra byte to detect oversized files

    lea ecx, [edi+1]

    invoke ReadFile, ebx, ADDR bufferData, ecx, ADDR countIO, 0

    mov esi, eax

    invoke CloseHandle, ebx

    test esi, esi

    mov esi, OFFSET readErr
    jz showError

    ; Detect empty file

    mov esi, OFFSET emptyErr
    mov eax, countIO

    test eax, eax
    jz showError

    ; Detect oversized file

    mov esi, OFFSET largeErr

    cmp eax, edi
    ja showError

    mov inBlob, eax

    ; Select encryption or decryption

    mov esi, OFFSET cryptoErr

    cmp decryptMode, 0
    jne unseal

    ; Encryption

    invoke CryptProtectData, ADDR inBlob, 0, 0, 0, 0, 1, ADDR outBlob

    jmp checkResult

unseal:

    ; Decryption

    invoke CryptUnprotectData, ADDR inBlob, 0, 0, 0, 0, 1, ADDR outBlob

checkResult:

    test eax, eax
    jz showError

    ; Validate output size

    mov esi, OFFSET largeErr

    cmp outBlob, SEALED_LIMIT
    ja releaseData

    ; Create a new output file

    mov esi, OFFSET saveErr

    invoke CreateFile, ADDR dstName, GENERIC_WRITE, 0, 0, CREATE_NEW, FILE_ATTRIBUTE_NORMAL, 0

    cmp eax, INVALID_HANDLE_VALUE
    je releaseData

    mov ebx, eax

    ; Write processed data

    mov esi, OFFSET writeErr

    invoke WriteFile, ebx, outBlob[4], outBlob, ADDR countIO, 0

    test eax, eax
    jz closeOutput

    mov eax, countIO

    cmp eax, outBlob
    jne closeOutput

    ; Select success message

    mov esi, OFFSET encOK

    cmp decryptMode, 0
    je closeOutput

    mov esi, OFFSET decOK

closeOutput:

    invoke CloseHandle, ebx

releaseData:

    invoke LocalFree, outBlob[4]

    cmp esi, OFFSET encOK
    je success

    cmp esi, OFFSET decOK
    je success

showError:

    mov eax, lightRed
    jmp display

success:

    mov eax, lightGreen

display:

    call SetTextColor

    mov edx, esi
    call WriteString
    call Crlf

    mov eax, white
    call SetTextColor

finished:

    ret

ProcessFile ENDP


; Encryption entry procedure

EncryptSample PROC

    invoke ProcessFile, 0

    ret

EncryptSample ENDP

END