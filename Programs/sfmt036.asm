; Science Fair Microcomputer Trainer Manual
; Program   36
; Page      72
; Decimal Addition - One Digit + One Digit = Two Digit


    tiy 2
    tia 0
    am
    tiy 0
    ma
    tiy 1
    m+
    jump l1
    tiy 3
    am
    aia 6
    jump l2
    
l0:
    jump l0
    
l1:
    aia 6
    tiy 3
    
l2:
    am
    tiy 2
    tia 1
    am
    
l3:
    jump l3

    
