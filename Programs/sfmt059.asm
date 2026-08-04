; Science Fair Microcomputer Trainer Manual
; Program   59
; Page      105
; Transfer contents of addresses 50-57 to 58-5f


    tiy 0

l0:
    ma
    aiy 8
    am
    aiy 9
    ciy 8
    jump l0

l1:    
    jump l1
