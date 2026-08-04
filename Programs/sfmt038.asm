; Science Fair Microcomputer Trainer Manual
; Program   38
; Page      74
; Hex Addition with Decimal Conversion - One Digit + One Digit = Two Digits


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
    tiy 3
    aia 6
    jump l7

l2:
    am
    aia 6
    jump l4
    
    tiy 2
    tia 1
    am
    
l3:
    jump l3

l4:
    am
    
l5:
    tiy 2
    tia 2
    am
    
l6:
    jump l6
    
l7:
    aia 6
    am
    aia 6
    jump l8
    jump l5
    
l8:
    am
    tiy 2
    tia 3
    am
    
l9:
    jump l9
