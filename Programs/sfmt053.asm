; Science Fair Microcomputer Trainer Manual
; Program   53
; Page      97
; Turn on Alternate Binary LEDs from left to right


    tia 5
    tiy 6
    
l0:
    cal setr
    cal timr
    aiy e
    ciy e
    jump l0
    
l1:
    jump l1
