; Science Fair Microcomputer Trainer Manual
; Program   63
; Page      110
; Hex addition 2 digits + 2 digits


    tiy 4
    tia 0
    am
    tiy 5
    am
    tiy 6
    am
    tiy 1

l0:
    ma
    aiy 2
    m+
    jump l3
    
    aiy 3
    m+
    jump l4
    
    am

l1:
    aiy a
    ciy f
    jump l0
    
    tiy 6
    ma
    ao
    tiy 5
    ma
    tiy e
    am
    tiy 4
    ma
    tiy f
    am
    cal dspr

l2:
    jump l2
    
l3:
    aiy 3
    m+

l4:
    am
    aiy f
    ma
    aia 1
    am
    aiy 1
    jump l1
    jump l1
