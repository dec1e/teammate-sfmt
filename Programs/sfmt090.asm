; Science Fair Microcomputer Trainer Manual
; Program   90
; Page      154
; Guess a random number game


    tia 0
    ch

l0:

    aiy 1
    ka
    jump l0
    
    cal shts
    cy
    tiy 0

l1:
    am

l2:
    ka
    jump l3
    
    jump l2
    
l3:
    ka
    jump l3
    
    cal shts
    m+
    cia 0
    jump l4
    
    cal ends

l4:
    cia 8
    jump l5
    
    cal errs

l5:
    ch
    aia 1
    ao
    ch
    jump l1
