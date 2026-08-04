; Science Fair Microcomputer Trainer Manual
; Program   15
; Page      47
; Display Decimal Numbers in ascending order, once only


    tia 0

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia 7

l2:
    jump l2
    
    aia a
    ch
    
l3:
    ka
    jump l4
    jump l3

l4:
    ch
    jump l0
