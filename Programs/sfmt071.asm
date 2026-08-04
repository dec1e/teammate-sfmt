; Science Fair Microcomputer Trainer Manual
; Program   71
; Page      122
; Use of CAL DEM+ and CAL ENDS


    tiy 1

l0:
    ma
    aiy 5
    am
    aiy a
    ciy f
    jump l0
    
    tia 0
    tiy 4
    am
    tiy 3

l1:
    ma
    aiy 3
    ch
    ch
    cal dem+
    aiy d
    ciy 1
    jump l1
    
    cal ends
    tiy 4
    ma
    tiy f
    am
    tiy 5
    ma
    tiy e
    am
    tiy 6
    ma
    ao
    cal dspr
    
l2:
    jump l2
