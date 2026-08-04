; Science Fair Microcomputer Trainer Manual
; Program   29
; Page      64
; Load F-0 into Memory


    tiy 0
    tia F

l0:
    am
    aia F
    aiy 1

l1:
    jump l1
    jump l0
