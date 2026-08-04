; Science Fair Microcomputer Trainer Manual
; Program   57
; Page      102
; Turn on Binary LEDs in both directions at once, starting in the center


l0:
    tia 5
    tiy 3
    ch
    tiy 3
    
l1:
    ch
    cal setr
    cal timr
    aiy 1
    ch
    aiy f
    ciy f
    jump l3

l2:    
    aiy 1
    ch
    aiy f
    ciy 2
    jump l4
    
    jump l0

l3:
    cal setr
    jump l1

l4:
    cal rstr
    ch
    cal rstr
    ch
    cal timr
    ch
    jump l2
