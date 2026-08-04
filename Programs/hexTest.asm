; ##############################################################################
;
; John Blankenbaker's binary to hex test.  Implemented with a self-modifying
; check, nice!  Courtesy of Jason Jacques.
;
; Object code:
; 8 c a 0 4 a 7 4
; 8 f a 2 4 a 5 4
; 8 4 a 3 4 8 8 a
; 4 4 8 2 a 6 4 a
; e 5 9 9 4 0 f 2
; 1 6 4 0 0 f 3 a
; f 2 c 0 0 0 0 0
; 0 0 e 9 a e 5 9
; 9 4 a 1 4 f 4 a
; e 8 e d 0 f 4 c

    tia c                       ; Bootstrap self-modifying code into RAM  
    tiy 0                       ; $50 = c   - CIA
    am                          ;   $51 will be overwritten, don't initialise
    tiy 7                       ; $57 = c   - l1 lsn
    am                          ;   out of order, saves TIA instruction
    tia f                       ; $52 = f   - JUMP   
    tiy 2                       ; 
    am                          ;
    tiy 5                       ; $55 = f   - JUMP 
    am                          ;   out of order, saves TIA instruction
    tia 4                       ; $53 = 4   - l3 address msn
    tiy 3                       ;
    am                          ;
    tia 8                       ; $54 = 8   - l3 address lsn
    tiy 4                       ;
    am                          ;
    tia 2                       ; $56 = 2   - l1 address msn        
    tiy 6                       ;
    am                          ;
    tiy e                       ; Point to CAL DSPR LED source
                                ;
l0:                             ;
    ma                          ; Generate a random number
    aia 9                       ;
    am                          ;
    ka                          ; Wait for input
    jump l0                     ; If no input, keep waiting
                                ;
    m+                          ; Add key value into seed
    am                          ; 
    ka                          ; Extra KA forces l1 to $2c, saves TIA in setup
                                ;
l1:                             ; Wait for key release
    ka                          ;
    jump l2                     ; If key released, goto l2
                                ;
    jump l1                     ; Key not released, goto l1
                                ;
    ka                          ; Padding
    ka                          ;
    ka                          ;
    ka                          ;
    ka                          ;
    ka                          ;
    ka                          ;
                                ;
l2:                             ;
    cal shts                    ; Address $3a - signal the start of the turn
    tiy e                       ;
    ma                          ; Load value
    aia 9                       ; Increment value by 9
    am                          ; Store new value for the next iteration
    tiy 1                       ; Point to CIA argument to be modified
    am                          ; Modify value to check against
    jump l4                     ; Goto LED display, l4
                                ;
l3:                             ;
    cal errs                    ; Doh, you got it wrong
                                ;
l4:                             ;
    cal dspr                    ; Display the binary value on the LEDs
                                ;
l5:                             ; Wait for key press
    ka                          ;
    jump l5                     ; No key press, goto l6

;   The following code is inserted in RAM by the bootstrap code at the beginning
;   of the program
;
;   cia c                       ; Check input (argument will be overwritten)
;   jump l3                     ; Incorrect answer given, goto l3
;                               ;
;   jump l1                     ; Correct answer given, goto l1 
                      
