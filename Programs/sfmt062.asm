; Science Fair Microcomputer Trainer Manual
; Program   62
; Page      108
; Display the average of numbers held in memory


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
    jump l6
    
    ch
    tia 0
    ch
    tiy f
    am

l1:
    tia e
    m-
    jump l3
    
    am

l2: 
    ch
    aia 1
    ch
    jump l1
    
l3:
    am
    tiy e
    ma
    aia f
    jump l5
    
    ch
    ao

l4:
    jump l4
    
l5:
    am
    tiy f
    jump l2
    
l6:
    m+
    jump l7
    
    jump l0
    
l7:
    ch
    tiy e
    ma
    aia 1
    am
    ch
    jump l0
