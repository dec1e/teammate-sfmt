; Science Fair Microcomputer Trainer Manual
; Program   66
; Page      116
; Hex division: 2 digits / 1 digit


    tiy 8
    ma
    tiy c
    am
    tiy 9
    ma
    tiy d
    am
    tia 0
    tiy b
    am

l0:
    ch

l1:
    tiy a
    ma
    tiy d
    m-
    jump l5
    
l3:
    am
    ch
    aia 1
    jump l4
    
    jump l0
    
l4:
    ch
    tiy b
    ma
    aia 1
    am
    jump l1
    
l5:
    am
    tiy c
    ma
    aia f
    jump l3
    
    tiy a
    ma
    tiy d
    m+
    am
    ao
    ch
    tiy c
    am
    tiy e
    am
    tiy b
    ma
    tiy f
    am
    cal dspr

l6:
    jump l6

