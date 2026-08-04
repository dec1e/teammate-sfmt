; Science Fair Microcomputer Trainer Manual
; Program   23
; Page      58
; Use of MA to display memory contents


    tiy 0

l0:    
    ma
    ch

l1:
    ka
    jump l1

l2:
    ka
    jump l3
    jump l2

l3:
    ch
    ao
    aiy 1
    
l4:
    jump l4
    jump l0
