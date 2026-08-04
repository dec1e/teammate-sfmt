; Science Fair Microcomputer Trainer Manual
; Program   58
; Page      103
; Turn on Binary LEDs in both directions at once, starting at the outside


l0:
    tia 5
    tiy 0
    ch
    tiy 6

l1:
    cal setr
    ch
    cal setr
    cal timr
    aiy 1
    ch
    aiy f
    ciy 2
    jump l1
    
l2:
    aiy 1
    ch
    aiy f
    ciy f
    jump l3
    
    jump l0

l3:
    cal rstr
    ch
    cal rstr
    ch
    cal timr
    ch
    jump l2
    
