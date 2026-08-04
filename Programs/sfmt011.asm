; Science Fair Microcomputer Trainer Manual
; Program   11
; Page      41
; Use of AIA to add numbers together


    tia 2

l0:
    ao
    aia 7

l1:
    jump l1
    jump l0
