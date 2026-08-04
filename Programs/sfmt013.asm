; Science Fair Microcomputer Trainer Manual
; Program   13
; Page      45
; Display Odd Hex Numbers in ascending order


    tia 1

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia 2
    ch
    
l2:
    ka
    jump l3
    jump l2

l3:
    ch
    jump l0
