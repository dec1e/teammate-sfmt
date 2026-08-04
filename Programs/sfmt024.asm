; Science Fair Microcomputer Trainer Manual
; Program   24
; Page      59
; Use of M+ to add to displayed numbers


    tiy 0
    tia 0

l0:
    am
    ao

l1:
    ka
    jump l1
    m+
    ch

l2:
    ka
    jump l3
    jump l2

l3:
    ch
    jump l0
