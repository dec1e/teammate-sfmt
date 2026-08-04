; Science Fair Microcomputer Trainer Manual
; Program   74
; Page      128
; Sort contents of 50-5e in ascending order


    tiy f
    tia 2
    am

l0:

    cal chng
    tiy 0
    ma
    ch
    tiy 0

l1:
    ma
    cal cmpl
    aiy 1
    m+
    jump l3
    
    ma
    aiy f
    am
    aiy 1
    ch
    aiy 1
    am

l2:
    ch
    cal chng
    aia 1
    jump l4
    
    cal chng
    jump l1
    
l3:
    ma
    ch
    aiy 1
    ch
    jump l2
    
l4:
    tiy f
    ma
    aia 1
    jump l5
    
    am
    jump l0
    
l5:
    cal ends

l6:
    jump l6
    
