; Science Fair Microcomputer Trainer Manual
; Program   20
; Page      53
; Electronic Dice - stops when key is released


l0:
    tia 1
    
l1:
    ao
    ch
    
l2:
    ka
    jump l2
    
    ch
    aia a

    jump l0
    
    aia 7
    jump l1
