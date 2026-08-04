; Science Fair Microcomputer Trainer Manual
; Program   33
; Page      68
; Hex Addition (2) - One Digit + One Digit = Two Digit


    tiy 2
    tia 0
    am
    tiy 0
    ma
    tiy 1
    m+
    jump l2

l0:
    tiy 3
    am

l1:
    jump l1
    
l2:
    ch
    tiy 2
    tia 1
    am
    ch
    jump l0
