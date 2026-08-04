; Science Fair Microcomputer Trainer Manual
; Program   100
; Page      173
; "Rat Bashing" game


    tia 0
    cal chng
    tiy e

l0:
    ma
    cy
    cal setr
    cy
    ch
    tiy f

l1:
    ka
    jump l5
    
    ch
    ka
    jump l4
    
    m-
    cia 0
    jump l2
    
    cal shts
    cal chng
    aia 1
    ao
    cal chng

l2:
    ma
    cy
    cal rstr
    cy
    aiy f
    jump l6
    
    cal ends

l3:
    jump l3
    

l4:
    ch
    jump l1
    
l5:
    tia 0
    cal timr
    
    aiy f
    jump l1
    
    ch
    jump l2
    
l6:
    ka
    jump l0
    
    jump l6
