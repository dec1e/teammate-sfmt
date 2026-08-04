; Science Fair Microcomputer Trainer Manual
; Program   98
; Page      169
; Guessing musical notes


    tia 5
    cal chng
    tia 0
    ch
    tiy 0

l0:
    ma
    cal sund

l1:
    ka
    jump l1
    
l2:
    ka
    jump l3
    
    jump l2
    
l3:
    cal sund
    cal cmpl
    m+
    cia f
    jump l6
    
    ch
    aia 1
    ch
    cal chng
    cal timr
    cal chng
    aiy 1
    ciy f
    jump l0
    
    cal ends

l4:
    ch
    ao

l5:
    jump l5
    
l6:
    cal errs
    jump l4
    
