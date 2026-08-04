; Science Fair Microcomputer Trainer Manual
; Program   46
; Page      87
; Use of CAL RSTO


    tiy 1
    ma
    tiy 0
    m-
    jump l1
    ao
    
l0:
    jump l0


l1:
    tiy 0

l2:
    tia e
    ao
    aiy 1
    tia 2
    cal timr
    cal rsto
    ciy a
    jump l4

l3:
    jump l3
    
l4:
    cal timr
    jump l2
