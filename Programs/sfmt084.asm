; Science Fair Microcomputer Trainer Manual
; Program   84
; Page      146
; Guessing game: odd/even numbers


l0:
    aiy 1
    ka
    jump l0
    
    cy
    ciy 0
    jump l0
    
    cal rsto
    tiy 0
    am
    cal shts

l1:
    aiy 1
    ka
    jump l1
    
    cy
    ciy 1
    jump l1
    
    tiy 0
    m+
    am
    cal sift
    jump l2
    
    cal lons

l2:
    cal lons
    ma
    ao
    jump l0
