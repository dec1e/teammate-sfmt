; Science Fair Microcomputer Trainer Manual
; Program   17
; Page      49
; Repeated display of Even Decimal Numbers, in ascending order


    tia 2

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia 8

    jump l5
    
    aia a

l2:
    ch

l3:    
    ka
    jump l4
    jump l3

l4:
    ch
    jump l0
    
l5:
    tia 0
    jump l2
