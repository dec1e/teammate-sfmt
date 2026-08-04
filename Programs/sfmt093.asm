; Science Fair Microcomputer Trainer Manual
; Program   93
; Page      159
; Speed counting in hex


    tia 0
    ch
    tiy f

l0:
    ka
    jump l1
    
    jump l7
    
l1:
    ma
    ao
    tia f
    cal timr
    ka
    jump l5
    
l2:
    m+
    cia 0
    jump l6
    
    ch
    aia 1
    ch
    cal lons

l3:
    aiy f
    jump l0
    
    ch
    ao
    cal ends

l4:
    jump l4
    

l5:
    tia 0
    cal timr
    ka
    jump l6
    
    jump l2
    
l6:
    cal shts
    jump l3
    
l7:
    cal rsto
    jump l0
    
