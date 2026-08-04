; Science Fair Microcomputer Trainer Manual
; Program   9
; Page      36
; Use of CH and JUMP to display 0 & 1 alternately


    tia 1
    ch
    tia 0

l0:
    ao
    ch
    jump l0
