INCLUDE Irvine32.inc

.data

    vendorMsg BYTE "  Vendor           ",0

    vendorStr BYTE 13 DUP(0)

    m1 BYTE "  EAX  Signature   ",0
    m2 BYTE "  EBX  CPU info    ",0
    m3 BYTE "  ECX  Features    ",0
    m4 BYTE "  EDX  Features    ",0

    namesTable DWORD OFFSET m1, OFFSET m2,
                     OFFSET m3, OFFSET m4

    cpuData DWORD 4 DUP(?)

.code

DisplayHardwareInfo PROC USES ebx esi

    ; Retrieve CPU vendor

    xor eax, eax
    cpuid

    mov DWORD PTR vendorStr, ebx
    mov DWORD PTR vendorStr[4], edx
    mov DWORD PTR vendorStr[8], ecx

    ; Display manufacturer

    mov edx, OFFSET vendorMsg
    call WriteString

    mov edx, OFFSET vendorStr
    call WriteString

    call Crlf
    call Crlf

    ; Retrieve CPU signature and features

    mov eax, 1
    cpuid

    ; Store register values

    mov cpuData, eax
    mov cpuData[4], ebx
    mov cpuData[8], ecx
    mov cpuData[12], edx

    ; Initialize array index

    xor esi, esi

printReg:

    mov edx, namesTable[esi*4]

    call WriteString

    mov eax, cpuData[esi*4]

    call WriteHex
    call Crlf

    inc esi

    cmp esi, 4
    jb printReg

    ret

DisplayHardwareInfo ENDP

END