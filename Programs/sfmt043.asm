; Science Fair Microcomputer Trainer Manual
; Program   43
; Page      84
; Use of CIY and CAL SETR


    tia 5
    tiy 6
    
l0:
    cal setr
    cal timr
    aiy f
    ciy f
    jump l0

l1:
    jump l1
