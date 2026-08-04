; Science Fair Microcomputer Trainer Manual
; Program   37
; Page      73
; Hex Subtraction with Decimal Conversion - One Digit - One Digit


    tiy 2
    tia 0
    am
    tiy 1
    ma
    tiy 0
    m-
    tiy 3
    am
    aia 6
    jump l1
    
l0:
    jump l0
    
l1:
    am
    tiy 2
    tia 1
    am
l2:
    jump l2

