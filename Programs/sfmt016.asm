; Science Fair Microcomputer Trainer Manual
; Program   16
; Page      48
; Display Odd Decimal Numbers, once only


    tia 1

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
    
    aia b
    ch
    
l3:
    ka
    jump l4
    jump l3

l4:
    ch
    jump l0
