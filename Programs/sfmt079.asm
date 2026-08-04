; Science Fair Microcomputer Trainer Manual
; Program   79
; Page      138
; Transmit morse code from data stored in memory


l0:
    tiy 0
    ma

l1:
    cia f
    jump l2
    
    tia 9
    cal timr
    jump l0
    
l2:
    cia e
    jump l4
    
l3:
    jump l3
    
l4:
    cal sift
    jump l7
    
    cal sift
    jump l8
    
    ch
    tia 6

l5:
    cal timr
    ch

l6:
    aiy 1
    ma
    jump l1
    
l7:
    cal sift
    jump l9
    
    ch
    tia 2
    jump l5

l8:    
    cal lons
    jump l6
    
l9:
    cal shts
    jump l6
