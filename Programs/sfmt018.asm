; Science Fair Microcomputer Trainer Manual
; Program   18
; Page      50
; Repeated display of Decimal Numbers, in descending order


    tia 9

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia f

    jump l2
    
    tia 9

l2:
    ch

l3:    
    ka
    jump l4
    jump l3

l4:
    ch
    jump l0
