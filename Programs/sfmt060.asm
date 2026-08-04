; Science Fair Microcomputer Trainer Manual
; Program   60
; Page      106
; Count frequency of numbers less than 6 stored in memory


    tia 0
    ch
    tiy 0

l0:
    ma
    aia a
    jump l1
    
    ch
    aia 1
    ch

l1:
    aiy 1
    ciy f
    jump l0
    
    ch
    ao

l2:
    jump l2
