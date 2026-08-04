; Science Fair Microcomputer Trainer Manual
; Program   68
; Page      119
; Use of CAL ERRS


    tiy 0

l0:
    tia e
    ao
    cal errs
    cal rsto
    aiy 1
    ciy 5
    jump l2
    
l1:
    jump l1
    
l2:
    tia 0
    cal timr
    jump l0

    
