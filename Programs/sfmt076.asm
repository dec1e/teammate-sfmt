; Science Fair Microcomputer Trainer Manual
; Program   76
; Page      132
; Decimal division: 2 digits / 1 digit


    tiy c
    tia 1
    cal chng
    tia 0
    tiy b

l5:
    am
    aiy 1
    ciy 0
    jump l5

    tiy 8
    ma
    ch
    tiy 9
    ma
    tiy e
    am

l0:
    tiy a
    ma
    tiy e
    cal dem-
    ma
    cia 0
    jump l2
    
l1:
    cal chng
    cal dem+
    aiy 1
    ch
    ch
    cal chng
    jump l0
    
l2:
    tia 0
    am
    ch
    cia 0
    jump l4
    
    tiy a
    ma
    tiy e
    cal dem+
    tia 0
    am
    cal ends

l3:
    jump l3
    
l4:
    aia f
    ch
    jump l1
