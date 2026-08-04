; Science Fair Microcomputer Trainer Manual
; Program   55
; Page      99
; Turn on Binary LEDs One at a time in both directions (1)


    tia 0
    tiy 0
    
l0:
    cal setr
    cal timr
    cal rstr
    aia 1

l1:
    jump l1
    
    aiy 1
    ciy 6
    jump l0
    
l2:
    cal setr
    cal timr
    cal rstr
    aia 1

l3:
    jump l3
    aiy f
    ciy 0
    jump l2
    jump l0
