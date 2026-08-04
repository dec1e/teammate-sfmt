; Science Fair Microcomputer Trainer Manual
; Program   14
; Page      46
; Display Even Hex Numbers in ascending order, once only


    tia 2

l0:
    ao
    ch
    

l1:
    ka
    jump l1
    
    ch
    aia 2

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
