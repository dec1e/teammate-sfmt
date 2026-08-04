; Science Fair Microcomputer Trainer Manual
; Program   31
; Page      66
; Decimal Counting in Descending Order


    tia 3
    tiy 0
    am
    ch
    tia 9
    ch

l0:
    ka
    jump l0

l1:
    ka
    jump l2
    jump l1
    
l2:     
    ch

l3:
    ao
    ch
    ma
    cal timr
    am
    ch
    aia f
    
    jump l3
    tia 9
    jump l3
