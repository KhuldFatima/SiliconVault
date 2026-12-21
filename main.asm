INCLUDE Irvine32.inc

.data
    headerMsg    BYTE "=== SiliconVault: Stage 1 (Hardware Fingerprint) ===", 0
    vendorMsg    BYTE "CPU Vendor String : ", 0
    eaxMsg       BYTE "EAX (Signature)   : ", 0
    ebxMsg       BYTE "EBX (Features)    : ", 0
    ecxMsg       BYTE "ECX (Features)    : ", 0
    edxMsg       BYTE "EDX (Features)    : ", 0

    ; Buffer to hold the 12-character vendor ID + 1 null terminator
    vendorStr    BYTE 13 DUP(0)

    ; Variables to save the raw CPUID registers for Stage 2
    cpuSigEAX    DWORD ?
    cpuFeatEBX   DWORD ?
    cpuFeatECX   DWORD ?
    cpuFeatEDX   DWORD ?

.code
main PROC
    ; Print title
    mov  edx, OFFSET headerMsg
    call WriteString
    call Crlf
    call Crlf

    ; -------------------------------------------------
    ; PART A: Get the CPU Vendor String (CPUID Leaf 0)
    ; -------------------------------------------------
    mov  eax, 0                 ; Setting EAX = 0 asks CPUID for the vendor string
    cpuid                       ; Executes CPUID: fills EBX, EDX, ECX with ASCII text

    ; Note the unusual order Intel/AMD use: EBX, then EDX, then ECX
    mov  DWORD PTR [vendorStr + 0], ebx
    mov  DWORD PTR [vendorStr + 4], edx
    mov  DWORD PTR [vendorStr + 8], ecx

    mov  edx, OFFSET vendorMsg
    call WriteString
    mov  edx, OFFSET vendorStr
    call WriteString
    call Crlf
    call Crlf

    ; -------------------------------------------------
    ; PART B: Get the CPU Signature & Features (Leaf 1)
    ; -------------------------------------------------
    mov  eax, 1                 ; Setting EAX = 1 asks CPUID for processor info & features
    cpuid                       ; Overwrites EAX, EBX, ECX, EDX with hardware IDs

    ; Save the 4 registers into memory before WriteString/WriteHex changes them
    mov  cpuSigEAX,  eax
    mov  cpuFeatEBX, ebx
    mov  cpuFeatECX, ecx
    mov  cpuFeatEDX, edx

    ; Print EAX
    mov  edx, OFFSET eaxMsg
    call WriteString
    mov  eax, cpuSigEAX
    call WriteHex
    call Crlf

    ; Print EBX
    mov  edx, OFFSET ebxMsg
    call WriteString
    mov  eax, cpuFeatEBX
    call WriteHex
    call Crlf

    ; Print ECX
    mov  edx, OFFSET ecxMsg
    call WriteString
    mov  eax, cpuFeatECX
    call WriteHex
    call Crlf

    ; Print EDX
    mov  edx, OFFSET edxMsg
    call WriteString
    mov  eax, cpuFeatEDX
    call WriteHex
    call Crlf

    exit
main ENDP
END main