; Science Fair Microcomputer Trainer Manual
; Program   89
; Page      153
; "Make-a-Match" game


l0:
    ka
    jump l0
    
    cal shts
    cy
    ma
    ao
    cy
    
l1:
    ka
    jump l2
    
    jump l1
    
l2:
    ka
    jump l2
    
    cy
    m-
    cia 0
    jump l5
    
    cal ends

l3:
    ma
    ao

l4:
    ka
    jump l0
    
    jump l4
    
l5:
    cal errs
    jump l3
