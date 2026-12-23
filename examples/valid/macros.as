; macros.as - macros (including an empty one), entries, externals, relative jumps.
; Compare with macros.am to see the expanded source (comments and empty lines removed).

mcro    load_pair
        mov     ARR, r1
        mov     ARR, r2
mcroend

mcro swap
        mov     r1, r3
        mov     r2, r1
        mov     r3, r2
mcroend

mcro nothing
mcroend

        .entry  START
        .entry  MSG
        .extern PRINT

        load_pair
START:  cmp     r1, r2
        bne     &DONE
        swap
        nothing
        inc     COUNT
        jsr     PRINT
DONE:   prn     COUNT
        jmp     PRINT
        stop

ARR:    .data   3, 1, 2
COUNT:  .data   0
MSG:    .string "sorted"
