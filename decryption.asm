INCLUDE Irvine32.inc

ProcessFile PROTO :DWORD

.code

; Decryption entry procedure

DecryptSample PROC

    invoke ProcessFile, 1

    ret

DecryptSample ENDP

END