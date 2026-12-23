; plain.as - a program with no .entry and no .extern: only plain.am and plain.ob are created.

        mov     #10, r0
AGAIN:  dec     r0
        cmp     r0, #0
        bne     &AGAIN
        prn     #-1
        stop
