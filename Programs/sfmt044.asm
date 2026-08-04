; Science Fair Microcomputer Trainer Manual
; Program   44
; Page      85
; Use of CAL RSTR


    tia 5
    tiy 0
    
l0:
    cal setr
    cal timr
    ciy 6
    jump l2
    
l1:
    jump l1
    
l2:
    cal rstr
    aiy 1
    ch
    ch
    jump l0
