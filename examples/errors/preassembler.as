; preassembler.as - errors found by the pre-assembler (macro definitions and line length).
; When the pre-assembler finds errors no .am file is kept and the later stages do not run.

mcro mov
mcroend
mcro 1bad
mcroend
mcro bad-name
mcroend
mcro
mcroend
mcro ok extra
mcroend
mcro ok
        inc r1
mcroend
mcro ok
mcroend
mcro abcdefghijklmnopqrstuvwxyz0123456789
mcroend
        ok extra
        mov r1, r2      ; this comment makes the line longer than eighty characters......
ok:     stop
