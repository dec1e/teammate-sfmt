; Science Fair Microcomputer Trainer Manual
; Program   28
; Page      63
; Load 0-F into Memory


    tiy 0
    tia 0

l0:
    am
    aia 1
    aiy 1

l1:
    jump l1
    jump l0
