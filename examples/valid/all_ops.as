; all_ops.as - every operation of the assignment, in every addressing mode it accepts.
; Also shows .data, .string, .entry, .extern, comments and empty lines.

        .entry  MAIN
        .entry  LIST
        .extern EXTFN
        .extern EXTVAL

MAIN:   mov     #-5, r1
        mov     LIST, VAL
        mov     r2, r3
        cmp     #7, #-7
        cmp     VAL, EXTVAL
        cmp     r0, #0
        add     #1048575, r4
        add     EXTVAL, r5
        sub     #-1048576, VAL
        sub     r6, r7
        lea     STR, r1
        lea     LIST, EXTVAL

        clr     r2
        clr     VAL
        not     r3
        inc     COUNT
        dec     r4
LOOP:   jmp     &NEXT
        bne     LOOP
        jsr     EXTFN
NEXT:   jsr     &LOOP
        red     r5
        red     VAL
        prn     #42
        prn     STR
        prn     r6
        rts
END:    stop

; data image: placed after the code
STR:    .string "abc, def"
LIST:   .data   6, -9, +15, 0
VAL:    .data   8388607, -8388608
COUNT:  .data   0
EMPTY:  .string ""
