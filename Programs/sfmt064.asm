; Science Fair Microcomputer Trainer Manual
; Program   64
; Page      112
; Hex subtraction 2 digits - 2 digits


    tiy 0
    ma
    tiy 4
    am
    tiy 1
    ma
    tiy 5

l0:
    am
    aiy e

l1:
    ma
    aiy 2
    m-
    jump l4
    
    am
    aiy d
    ciy 1
    jump l1
    
    tiy e
    am
    tiy f
    tia 0
    am
    cal dspr
    
    tiy 5
    ma
    ao

l3:
    jump l3
    
l4:
    am
    aiy f
    ciy 4
    jump l5
    
    ma
    aia f
    jump l0
    
l5:
    tia e
    ao
    tia 2
    cal timr
    cal rsto
    cal timr
    jump l5
