; secondpass.as - errors found by the second pass: the syntax is valid,
; but the symbols do not resolve. (These are reported only when the first pass found no errors.)

        .extern EXT
        .entry  EXT
        .entry  MISSING
MAIN:   mov     UNDEF, r1
        jmp     &EXT
        jmp     &DATA
        stop
DATA:   .data   1
