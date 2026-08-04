; Science Fair Microcomputer Trainer Manual
; Program   97
; Page      167
; Store random numbers (0-9) in memory


    tiy 0

l0:
    tia f

l1:
    aia 1
    ch
    ka
    jump l3
    
    ch
    ao
    ch

l2:
    ka
    jump l5
    
    jump l2
    
l3:
    ch

l4:
    cia 9
    jump l1
    
    jump l0
    
l5:
    ch
    am
    aiy 1
    ciy 0
    jump l4
    
    cal ends

l6:
    jump l6
    
