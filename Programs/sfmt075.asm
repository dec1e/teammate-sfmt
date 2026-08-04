; Science Fair Microcomputer Trainer Manual
; Program   75
; Page      130
; Decimal multiplication: 2 digits x 1 digit


    tia 0
    tiy 3
    am
    tiy 4
    am
    tiy 5
    am
    tiy 2
    ma

l0:

    ch
    tiy 1

l1:
    ma
    aiy 4
    ch
    ch
    cal dem+
    aiy c
    ciy f
    jump l1
    
    ch
    aia f
    cia 0
    jump l0
    
    tiy 3
    ma
    aia 8
    jump l3
    
    ma
    tiy f
    am
    tiy 4
    ma
    tiy e
    am
    cal dspr
    tiy 5
    ma
    ao

l2:
    jump l2
    
l3:
    tia c
    ao
    cal errs

l4:
    jump l4
    
