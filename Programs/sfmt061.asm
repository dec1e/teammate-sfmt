; Science Fair Microcomputer Trainer Manual
; Program   61
; Page      107
; Accumulate and Display Total Contents of 50-5d


    tiy e
    tia 0
    am
    tiy f
    am
    tiy 0
    ma

l0:
    aiy 1
    ciy e
    jump l2
    
    ao
    cal dspr

l1:
    jump l1
    
l2:
    m+
    jump l3
    
    jump l0
    
l3:
    ch
    tiy e
    ma
    aia 1
    am
    ch
    jump l0
    
