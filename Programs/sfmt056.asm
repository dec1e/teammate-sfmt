; Science Fair Microcomputer Trainer Manual
; Program   56
; Page      101
; Turn on Binary LEDs One at a time in both directions (2)


    tia 5
    ch
    tiy 0
    tia 0
    
l0:
    cal setr
    ao
    ch
    cal timr
    ch
    cal rstr
    aia 1
    aiy 1
    ciy 6
    jump l0

l1:
    cal setr
    ao
    ch
    cal timr
    ch
    cal rstr
    aia f
    aiy f
    ciy 0   
    jump l1
    
    jump l0
