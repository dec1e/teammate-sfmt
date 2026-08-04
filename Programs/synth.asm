; ##############################################################################
;
; decle's Science Fair Microcomputer Trainer synth / sequencer
;


    tiy f                       ; Clear all RAM
    tia 0                       ;
                                ;
clear:                          ;
    am                          ;
    aiy f                       ;
    jump clear                  ;
                                ;
    tiy 0                       ; Start storing notes at $50
                                ;
noKey:                          ; Wait for input
    ka                          ;
    jump noKey                  ;
                                ;
    am                          ; Store the note
    ao                          ; Display the note
    cia f                       ; Check for $f / end
    jump record                 ; If not $f, keep going
                                ;    
    jump playback               ; If $f, go to playback mode
                                ;
record:                         ;
    cal sund                    ; Play the sound
    aiy 1                       ; Increment data pointer
                                ;
key:                            ; Wait for key to be released
    ka                          ;
    jump noKey                  ; Key released, wait for next key to be pressed
                                ;
    jump key                    ; Key still held, goto key
                                ;
playback:                       ; Playback mode
    tiy 0                       ; Reset the data pointer
                                ;
nextNote:                       ;
    ma                          ; Load note
    ao                          ; Display note
    cia f                       ; Check for $f / end
    jump playNote               ; If not $f, goto playNote
                                ;
    jump playback               ; If $f, restart playback
                                ;
playNote:                       ;
    cal sund                    ; Play the note
    aiy 1                       ; Increment data pointer
    ao                          ; Display note again (harmlessly ensure jump is taken)
    jump nextNote               ; Keep going
