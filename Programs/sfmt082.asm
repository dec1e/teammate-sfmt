; Science Fair Microcomputer Trainer Manual
; Program   82
; Page      144
; Morse code input controller


l0:
    ka
    jump l0
    
    cia 0
    jump l1
    
    cal shts

l1:
    cia 1
    jump l0
    
    cal lons
    jump l0
