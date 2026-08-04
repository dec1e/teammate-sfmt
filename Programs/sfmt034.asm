; Science Fair Microcomputer Trainer Manual
; Program   34
; Page      70
; Hex to Decimal Conversion (A-F)


    tiy 1
    tia 1
    am
    tiy 0
    ma
    aia 6
    tiy 2
    am
l0:
    jump l0
