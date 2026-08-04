; Science Fair Microcomputer Trainer Manual
; Program   80
; Page      140
; Countdown timer (max 7mins 59secs)


    tiy 0
    ma
    tiy f
    am
    ch
    tiy 1
    ma
    tiy e
    am
    cal chng
    tia 9
    ch
    tiy 2
    ma

l0:
    ao

l1:
    cal dspr
    ch
    cal timr
    ch
    cia 0
    jump l3
    
    cal chng
    cia 0
    jump l4
    
    ch
    cia 0
    jump l6
    
    ao
    cal dspr
    cal ends

l2:
    jump l2

l3:
    aia f
    ao
    jump l1
    
l4:
    aia f

l5:
    am
    cal chng
    tia 9
    jump l0
    
l6:
    aia f
    am
    ch
    tia 5
    jump l5
    
