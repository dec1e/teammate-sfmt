; Science Fair Microcomputer Trainer Manual
; Program   78
; Page      136
; Calculate decimal averages in memory


    tia 0
    tiy c
    am
    tiy b
    am
    tiy a
    am

l0:
    cy
    ma
    tiy c
    cal dem+
    tiy a
    ma
    aia 1
    am
    cia a
    jump l0
    
    tiy c
    ma
    aia b
    jump l3
    
    tiy b
    ma

l1:
    ao
    cal ends

l2:
    jump l2
    
l3:
    tiy b
    ma
    aia 1
    ch
    ch
    jump l1
