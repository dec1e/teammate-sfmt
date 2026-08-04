; Science Fair Microcomputer Trainer Manual
; Program   19
; Page      51
; Display Hex Numbers in descending order, once only


    tia f

l0:
    ao
    ch
    
l1:
    ka
    jump l1
    
    ch
    aia f

    jump l3

l2:
    jump l2    
    
l3:
    ch

l4:    
    ka
    jump l5
    jump l4

l5:
    ch
    jump l0
