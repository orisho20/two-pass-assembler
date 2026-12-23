; firstpass.as - syntax errors found by the first pass.

1LABEL: stop
LA_B:   stop
ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefgh: stop
mov:    stop
r3:     stop
EMPTY:
DUP:    stop
DUP:    stop
LBL :   stop
LBL2:stop
        .data
        .data   1,,2
        .data   1, 2,
        .data   , 1
        .data   1 2
        .data   3.5
        .data   8388608
        .string
        .string abc
        .string "abc
        foo     r1
        mov     r1
        mov     r1, r2, r3
        add,    #3, r1
        mov     r1 r2
        mov     r1, #5
        lea     #1, r2
        jmp     r1
        prn     #1048576
        prn     #abc
        stop    r1
        rts     extra
        .entry
        .extern X Y
        mov     r1, r2 stop
        jmp     &
        inc     5x
        lea     L#, r1
        .entry  9a
