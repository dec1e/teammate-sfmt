; Science Fair Microcomputer Trainer Manual
; Program   65
; Page      114
; Hex multiplication: 2 digits x 1 digit


    tiy 5
    tia 0

l0:
    am
    aiy f
    ciy 2
    jump l0
    
    ma

l1:
    cia 0
    jump l3
    
l2:
    jump l2
    
l3:
    aia f
    ch
    tiy 1

l4:
    ma
    aiy 4
    m+
    jump l6
    
    am

l5:
    aiy b
    ciy f
    jump l4
    
    ch
    jump l1
    
l6:
    am
    aiy f
    tia 1
    m+
    jump l7
    
    am
    aiy 1
    jump l5
    
    jump l5
    
l7:
    am
    aiy f
    tia 1
    m+
    am
    tiy 5
    jump l5
