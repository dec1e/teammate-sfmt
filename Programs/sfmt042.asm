; Science Fair Microcomputer Trainer Manual
; Program   42
; Page      81
; Division - One Digit Divided by One Digit


    tiy 2
    tia 0
    am
    tiy 0
    ma
    ch

l0:
    tiy 1
    ma
    tiy 0
    m-
    jump l1
    am
    tiy 2
    ma
    aia 1
    am
    jump l0
    
l1:
    ch
    am
    
l2:
    jump l2
