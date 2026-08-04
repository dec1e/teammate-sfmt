; Science Fair Microcomputer Trainer Manual
; Program   72
; Page      124
; Use of CAL DEM-


    tia 0
    tiy a
    
l0:
    am
    aiy 1
    ciy 0
    jump l0
    
    tiy 6
    ma
    tiy b
    ch
    tiy 7
    ma
    tiy c
    am

l1:
    aiy d
    ma
    aiy 3
    ch
    ch
    cal dem-
    ma
    ciy b
    jump l3
    
    cia 0
    jump l5
    
    ch
    am

l2:
    ch
    jump l1

l3:    
    cia 1
    jump l6
    
    tia e
    ao
    cal errs

l4:
    jump l4

l5:    
    ch
    aia f
    am
    jump l2

l6:    
    cal ends
    
l7:
    jump l7
    
