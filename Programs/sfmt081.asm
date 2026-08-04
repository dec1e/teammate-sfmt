; Science Fair Microcomputer Trainer Manual
; Program   81
; Page      142
; Turn on binary LEDs with accompanying musical notes


    tia 0
    ch
    tia 3
    tiy 0

l0:
    cal setr
    cal sund
    aia 1
    ch
    cal timr
    ch
    cal rstr
    aiy 1
    ciy 6
    jump l0
    
l1:
    cal setr
    cal sund
    aia f
    ch
    cal timr
    ch
    cal rstr
    aiy f
    ciy 0
    jump l1
    
    jump l0
