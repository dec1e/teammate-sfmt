; Science Fair Microcomputer Trainer Manual
; Program   49
; Page      92
; Use of CIA


    tiy 0
    ma
    aia 6
    jump l1

    tiy 1
    ma
    cia b
    jump l1

    tiy 2
    ma
    aia 6
    jump l1
    
    tiy 3
    ma
    cia e
    jump l1
    
    tiy 2
    ma
    tiy 0
    m-
    jump l1
    
    tiy 4
    am
    ao

l0:
    jump l0
    
l1:
    tiy 0

l2:
    tia e
    ao
    tia 0
    cal timr
 
    cal rsto

    aiy 1
    ciy 5
    jump l4

l3: 
    jump l3
    
l4:
    cal timr
    jump l2
