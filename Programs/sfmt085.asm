; Science Fair Microcomputer Trainer Manual
; Program   85
; Page      147
; Guessing game: large or small


    tiy 0
    
l0:
    ma
    aia 8
    jump l6
    
l1:
    ka
    jump l1
    
    cia 0
    jump l5
    
l2:
    cal ends

l3:
    aiy 1

l4:
    ka
    jump l0
    
    jump l4
    
l5:
    cal errs
    jump l3
    
l6:
    ka
    jump l6
    
    cia 1
    jump l5
    
    jump l2
