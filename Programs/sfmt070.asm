; Science Fair Microcomputer Trainer Manual
; Program   70
; Page      121
; Use of CAL SIFT


    tia 0
    ch
    tiy 0

l0:
    ma
    cal sift
    jump l1
    
    ch
    aia 1
    ch
    
l1:
    aiy 1
    ciy f
    jump l0
    
    ch
    tiy f
    am
    ao

l2:
    jump l2
