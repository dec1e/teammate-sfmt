; Science Fair Microcomputer Trainer Manual
; Program   25
; Page      60
; Use of M- to reduce a displayed value


    tiy 0
    tia F

l0:
    am
    ao

l1:
    ka
    jump l1
    m-

l2:
    jump l2
    ch
    
l3:
    ka
    jump l4
    jump l3

l4:
    ch
    jump l0
