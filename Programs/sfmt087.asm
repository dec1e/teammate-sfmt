; Science Fair Microcomputer Trainer Manual
; Program   87
; Page      149
; Reflex tester


    tia 0
    tiy f
    am
    tiy e
    am
    tiy 3
    am

l0:
    aiy f
    jump l2
    
l1:
    cal dspr
    cal timr
    tiy 3
    ma
    cal cmpl
    am
    cal sift
    cal setr

l2:
    tia 0
    cal timr
    ka
    jump l0
    
    tiy 3
    cia 3
    jump l7
    
    ma
    tiy e

l3:
    cia 0
    jump l4
    
    m-

l4:
    m-
    am

l5:
    cal dspr

l6:
    cal shts
    cia 7
    jump l1
    
    jump l6
    
l7:
    cia 0
    jump l5
    
    ma
    tiy f
    jump l3
