; Science Fair Microcomputer Trainer Manual
; Program   40
; Page      78
; Decimal Multiplication


    tiy 2
    tia 0
    am
    tiy 3
    am
    tiy 0
    ma
    ch

l0:
    ch
    aia f
    jump l2
     
l1:
    jump l1
    
l2:
    ch
    tiy 1
    ma
    tiy 3
    m+
    jump l3
    am
    aia 6
    jump l4
    jump l0

l3:
    aia 6
    
l4:
    am
    tiy 2
    ma
    aia 1
    am
    jump l0
