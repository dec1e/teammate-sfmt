; Science Fair Microcomputer Trainer Manual
; Program   22
; Page      56
; Use of TIY, AIY and AM to store data in memory


    tiy 0

l0:    
    ka
    jump l0
    ao

l1:
    ka
    jump l2    
    jump l1

l2:
    am
    aiy 1
    
l3:
    jump l3
    jump l0
