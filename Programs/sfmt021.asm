; Science Fair Microcomputer Trainer Manual
; Program   21
; Page      54
; Electronic Dice - stops when key is pressed


l0:
    tia 1
    
l1:
    ao
    ch
    
    ka
    jump l3

l2:
    jump l2
    
l3:
    ch
    aia a

    jump l0
    
    aia 7
    jump l1
