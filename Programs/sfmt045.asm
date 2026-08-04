; Science Fair Microcomputer Trainer Manual
; Program   45
; Page      86
; Use of CAL SHTS


    tia 4
    tiy 0
    
l0:
    cal shts
    cal setr
    cal timr
    cal rstr
    aiy 1
    ciy 6
    jump l0

l1:
    cal shts
    cal setr
    cal timr
    cal rstr
    aiy f
    ciy 0
    jump l1
    jump l0
