; Science Fair Microcomputer Trainer Manual
; Program   26
; Page      61
; Use of CAL TIMR


    tia 5
    ch
    tiy 0

l0:
    ma
    ao
    ch
    cal timr
    ch
    aiy 1

l1:
    jump l1
    jump l0
