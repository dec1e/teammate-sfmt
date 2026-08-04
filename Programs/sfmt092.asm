; Science Fair Microcomputer Trainer Manual
; Program   92
; Page      157
; Sharp shooter game


    tia 6
    
l0:
    tiy 0
    am
    ma
    cy
    cal setr
    
l1:
    ka
    ka
    ka
    ka
    ka
    ka
    jump l3
    
    tiy 0
    m-
    cia 0
    jump l4
    
    cal ends
    ma
    cy
    cal setr

l2:
    jump l2
    
l3:
    aiy f
    jump l1
    
    tiy 0

l4:
    ma
    cy
    cal rstr

l5:
    ka
    jump l6
    
    jump l5
    
l6:
    cy
    aia f
    jump l0
    
    cal errs

l7:
    jump l7
    
