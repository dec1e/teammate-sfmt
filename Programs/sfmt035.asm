; Science Fair Microcomputer Trainer Manual
; Program   35
; Page      71
; Hex to Decimal Conversion (0-F)


    tiy 0
    tia 0
    am
    
l0:
    ka
    jump l0
    
    tiy 1
    am
    aia 6
    jump l2

l1:
    jump l1
    
l2:
    am
    tiy 0
    tia 1
    am

l3:
    jump l3
