INCLUDE Irvine32.inc
INCLUDELIB crypt32.lib

CryptProtectData PROTO STDCALL :DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD,:DWORD

LocalFree PROTO STDCALL :DWORD

AskPaths PROTO :DWORD, :DWORD, :DWORD

.data

    srcName BYTE 260 DUP(0)
    dstName BYTE 260 DUP(0)

    plainBuf BYTE 4097 DUP(?)

    inBlob DWORD 0, OFFSET plainBuf
    outBlob DWORD 0,0

    countIO DWORD ?

    okMsg BYTE "Encryption successful. Original unchanged.",0
    badFile BYTE "Invalid file. Supported size: 1-4096 bytes.",0
    badCrypt BYTE "Windows encryption failed.",0
    badSave BYTE "Cannot create output. Check path or existing file.",0
    badWrite BYTE "Write incomplete. Do not use output.",0

.code

EncryptSample PROC USES ebx esi

    ; Request file paths

    invoke AskPaths, ADDR srcName, ADDR dstName, 0

    test eax, eax
    jnz pathsReady

    ret

pathsReady:

    ; Open original file

    mov edx, OFFSET srcName
    call OpenInputFile

    cmp eax, INVALID_HANDLE_VALUE
    je inputError

    mov ebx, eax

    ; Read file contents

    invoke ReadFile, ebx, ADDR plainBuf, 4097, ADDR countIO, 0

    mov esi, eax

    invoke CloseHandle, ebx

    test esi, esi
    jz inputError

    ; Validate file size

    mov eax, countIO

    test eax, eax
    jz inputError

    cmp eax, 4096
    ja inputError

    mov inBlob, eax

    ; Encrypt using Windows DPAPI

    invoke CryptProtectData, ADDR inBlob, 0, 0, 0, 0, 1, ADDR outBlob

    test eax, eax
    jz cryptoError

    ; Create encrypted output file

    mov esi, OFFSET badSave

    invoke CreateFile, ADDR dstName, GENERIC_WRITE, 0, 0, CREATE_NEW, FILE_ATTRIBUTE_NORMAL, 0

    cmp eax, INVALID_HANDLE_VALUE
    je releaseData

    mov ebx, eax
    mov esi, OFFSET badWrite

    ; Write encrypted data

    invoke WriteFile, ebx, outBlob[4], outBlob, ADDR countIO, 0

    test eax, eax
    jz closeOutput

    mov eax, countIO

    cmp eax, outBlob
    jne closeOutput

    mov esi, OFFSET okMsg

closeOutput:

    invoke CloseHandle, ebx

releaseData:

    invoke LocalFree, outBlob[4]

    mov edx, esi
    jmp reportResult

inputError:

    mov edx, OFFSET badFile
    jmp reportResult

cryptoError:

    mov edx, OFFSET badCrypt

reportResult:

    call WriteString
    call Crlf

    ret

EncryptSample ENDP

END