; Science Fair Microcomputer Trainer Manual
; Program   96
; Page      165
; Memory tester


    tia 0
    ch
    tiy 0

l0:
    ka
    jump l0
    
l1:
    ka
    jump l2
    
    jump l1
    
l2:
    cal cmpl
    m+
    cia f
    jump l5
    
    ma
    ao
    cal shts
    ch
    aia 1
    ch
    aiy 1
    ciy f
    jump l0
    cal ends
    
l3:
    ch
    ao

l4:
    jump l4
    
l5:
    cal errs
    jump l3
    
