; Science Fair Microcomputer Trainer Manual
; Program   12
; Page      43
; Display Hex Numbers in ascending order


    tia 0

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia 1
    ch
    
l2:
    ka
    jump l3
    jump l2

l3:
    ch
    jump l0
