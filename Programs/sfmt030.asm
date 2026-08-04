; Science Fair Microcomputer Trainer Manual
; Program   30
; Page      65
; Decimal Counting in Ascending Order


    tia 3
    ch
    tia 1

l0:
    ao
    ch
    cal timr
    ch
    aia 7
    jump l0
    aia a
    jump l0
