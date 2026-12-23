INCLUDE Irvine32.inc

.data
    headerMsg BYTE "=== SiliconVault: Stage 1 (Hardware Fingerprint) ===", 0
    vendorMsg BYTE "CPU Vendor String : ", 0
    eaxMsg    BYTE "EAX (Signature)   : ", 0
    ebxMsg    BYTE "EBX (CPU Info)    : ", 0
    ecxMsg    BYTE "ECX (Features)    : ", 0
    edxMsg    BYTE "EDX (Features)    : ", 0

    vendorStr BYTE 13 DUP(0)

    cpuSigEAX  DWORD ?
    cpuFeatEBX DWORD ?
    cpuFeatECX DWORD ?
    cpuFeatEDX DWORD ?

.code

DisplayHardwareInfo PROC USES ebx

    ; Display heading
    mov edx, OFFSET headerMsg
    call WriteString
    call Crlf
    call Crlf

    ; Retrieve CPU vendor
    mov eax, 0
    cpuid

    mov DWORD PTR [vendorStr + 0], ebx
    mov DWORD PTR [vendorStr + 4], edx
    mov DWORD PTR [vendorStr + 8], ecx

    mov edx, OFFSET vendorMsg
    call WriteString

    mov edx, OFFSET vendorStr
    call WriteString
    call Crlf
    call Crlf

    ; Retrieve processor information
    mov eax, 1
    cpuid

    mov cpuSigEAX, eax
    mov cpuFeatEBX, ebx
    mov cpuFeatECX, ecx
    mov cpuFeatEDX, edx

    ; Display EAX
    mov edx, OFFSET eaxMsg
    call WriteString
    mov eax, cpuSigEAX
    call WriteHex
    call Crlf

    ; Display EBX
    mov edx, OFFSET ebxMsg
    call WriteString
    mov eax, cpuFeatEBX
    call WriteHex
    call Crlf

    ; Display ECX
    mov edx, OFFSET ecxMsg
    call WriteString
    mov eax, cpuFeatECX
    call WriteHex
    call Crlf

    ; Display EDX
    mov edx, OFFSET edxMsg
    call WriteString
    mov eax, cpuFeatEDX
    call WriteHex
    call Crlf

    ret

DisplayHardwareInfo ENDP

END