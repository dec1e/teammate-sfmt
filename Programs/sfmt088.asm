; Science Fair Microcomputer Trainer Manual
; Program   88
; Page      151
; "Blackjack" card game


l0:
    aiy 1
    ka
    jump l0
    
    cy
    tiy 0
    am
    cal shts

l1:
    ka
    jump l2
    
    jump l1
    
l2:
    aiy 1
    ka
    jump l2
    
    cy
    tiy 1
    am

l3:
    ao
    cal shts

l4:
    ka
    jump l5
    
    jump l4
    
l5:
    aiy 1
    ka
    jump l5
    
    cia 0
    jump l7
    
    cy
    ma
    tiy 1
    m-
    jump l8
    
    cal ends

l6:
    jump l6
    
l7:
    cy
    tiy 1
    m+
    jump l8
    
    am
    jump l3
    
l8:
    cal errs

l9:
    jump l9
