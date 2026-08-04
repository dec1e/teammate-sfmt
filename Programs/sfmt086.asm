; Science Fair Microcomputer Trainer Manual
; Program   86
; Page      148
; Guess the number game


l0:
    aiy 1
    ka
    jump l0
    
l1:
    ka
    jump l1
    
l2:
    ka
    jump l3
    
    jump l2
    
l3:
    cal shts
    m+
    ao
    cy
    ciy f
    jump l5
    
    cal ends

l4:
    jump l4
    
l5:
    ma
    cia 0
    jump l1
    
    cal errs

l6:
    jump l6
