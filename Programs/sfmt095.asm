; Science Fair Microcomputer Trainer Manual
; Program   95
; Page      163
; "Slot machine" game


l0:
    tiy d

l1:
    ma
    aia 1
    am
    aiy 1
    ao
    cal dspr
    ciy 0
    jump l1
    
    cy
    ka
    cia 1
    jump l0
    
l3:
    tiy e
    ma
    aia 1
    am
    tiy d
    ma
    aia 1
    am
    ao
    cal dspr
    tia f
    ka
    cia 2
    jump l3
    
l4:
    ma
    aia 1
    am
    ao
    tia f
    ka
    cia 3
    jump l4
    
l5:
    ma
    aiy 1
    m-
    cia 0
    jump l6
    
    cal ends

l6:
    ciy f
    jump l5
    
    cal dspr

l7:
    jump l7
    
