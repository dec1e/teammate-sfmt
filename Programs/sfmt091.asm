; Science Fair Microcomputer Trainer Manual
; Program   91
; Page      155
; Guess the number in 50 game


    tiy 1
    tia 0
    am

l0:
    tiy 0
    ka
    jump l0
    
    m-
    cia 0
    jump l2
    
    cal ends

l1:
    jump l1
    
l2:
    cal shts
    aia d
    jump l3
    
    cal lons

l3:
    aia 3
    aia 2
    cal lons
    tiy 1
    ma
    aia 1
    am
    ao

l4:
    ka
    jump l0
    
    jump l4
