; Science Fair Microcomputer Trainer Manual
; Program   52
; Page      96
; Turn on Alternate Binary LEDs from right to left


    tia 5
    tiy 0
    
l0:
    cal setr
    cal timr
    aiy 2
    ciy 8
    jump l0
    
l1:
    jump l1
