; Science Fair Microcomputer Trainer Manual
; Program   94
; Page      161
; Gunfight game


    tia f
    cal timr

l0:
    ch

l1:
    ka
    jump l2
    
    jump l7
    
l2:
    tia 3
    cal timr
    ch
    aia f
    jump l0
    
    tiy 3
    cal setr
    tiy 6

l3:
    ka
    jump l3
    
    cia 4
    jump l4
    
    jump l5
    
l4:
    cia 7
    jump l3
    
    tiy 0

l5:
    cal setr
    cal ends

l6:
    jump l6
    
l7:
    tiy 5
    cia 4
    jump l8
    
    jump l9
    
l8:
    cia 7
    jump l1
    
    tiy 1
l9:
    cal setr
    cal errs

l10:
    jump l10

