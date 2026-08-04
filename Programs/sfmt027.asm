; Science Fair Microcomputer Trainer Manual
; Program   27
; Page      62
; Load Zero into Memory


    tiy 0
    tia 0

l0:
    am
    aiy 1

l1:
    jump l1
    jump l0
