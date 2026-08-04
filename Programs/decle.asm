; ##############################################################################
;
; decle's Science Fair Microcomputer Trainer Demo
;


    tia 1                       ; Initialise tone frequency
    ch                          ;
                                ;
l0:                             ;
    tia 0                       ;
    tiy 0                       ;
                                ;
l1:                             ; Cylon to the left
    cal setr                    ;
    cal timr                    ;
    cal rstr                    ;
    aiy 1                       ;
    ciy 7                       ;
    jump l1                     ;
                                ;
    ch                          ; Play a note and increment pitch
    cal sund                    ;
    aia 1                       ;
    ch                          ;
                                ;
l2:                             ; Cylon to the right
    cal setr                    ;
    cal timr                    ;
    cal rstr                    ;
    aiy f                       ;
    jump l2                     ;
                                ;
    tiy 2                       ; Write out decle
    tia d                       ;
    ao                          ;
    cy                          ;
    cal timr                    ;
    cy                          ;
    tia e                       ;
    ao                          ;
    cy                          ;
    cal timr                    ;
    cy                          ;
    tia c                       ;
    ao                          ;
    cy                          ;
    cal timr                    ;
    cy                          ;
    tia 1                       ;
    ao cy                       ;
    cal timr                    ;
    cy                          ;
    tia e                       ;
    ao                          ;
    cy                          ;
    cal timr                    ;
    cy                          ;
    cal rsto                    ; Blank the hex display
    jump l0                     ; Back to the start
