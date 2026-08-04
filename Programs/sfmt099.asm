; Science Fair Microcomputer Trainer Manual
; Program   99
; Page      171
; Store random numbers for musical notes in memory


    tiy 0

l0:
    tia 0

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
    cia e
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
