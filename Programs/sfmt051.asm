; Science Fair Microcomputer Trainer Manual
; Program   51
; Page      95
; Turn on Binary LEDs from right to left


    tia 5
    tiy 0
    
l0:
    cal setr
    cal timr
    aiy 1
    ciy 7
    jump l0
    
l1:
    jump l1
