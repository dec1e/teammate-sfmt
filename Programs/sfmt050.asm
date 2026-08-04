; Science Fair Microcomputer Trainer Manual
; Program   50
; Page      94
; Use of CY


    tiy 0
    ma
    cal cmpl
    tiy 1
    m+
    jump l0
    aiy f
    
l0:
    ma
    ao
    cy
    tiy e
    am
    tiy f
    tia 5
    am
    cal dspr

l1:
    jump l1
