; Science Fair Microcomputer Trainer Manual
; Program   83
; Page      145
; Metronome


l0:
    tiy 0
    ma
    cia 0
    jump l1
    
    jump l0
    
l1:
    cia 1
    jump l4
    
l2:
    ch
    cal shts

l3:
    tiy 1
    ma
    cal timr
    ch
    aia f
    cia 0
    jump l2
    
    jump l0
    
l4:
    ch
    tia a
    cal sund
    jump l3
