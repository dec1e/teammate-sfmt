; Science Fair Microcomputer Trainer Manual
; Program   77
; Page      134
; Add together decimal values in memory


    tia 0
    tiy c

l0:
    am
    aiy 1
    ciy 0
    jump l0
    
    tiy c
    ma

l1:
    cy
    ma
    tiy f
    cal dem+
    tiy c
    ma
    aia 1
    am
    cia c
    jump l1
    
    tiy f
    ma
    ao
    ch
    tiy d
    ma
    tiy f
    am
    cal dspr
    ch
    am

l2:
    jump l2
