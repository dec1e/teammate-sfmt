; Science Fair Microcomputer Trainer Manual
; Program   54
; Page      98
; Turn on Binary LEDs One at a time from left to right


    tia 5
    tiy 6
    
l0:
    cal setr
    cal timr
    ciy 0
    jump l2
    
l1:
    jump l1
    
l2:
    cal rstr
    aiy f
    jump l0
