; #################################################################################################
;
; TEAMMATE Science Fair Microcomputer Trainer Firmware
;
;   - Fix first step instruction?
;   - Optimisation
;
; #################################################################################################

    processor F8                    ; Set F8 processor



; #################################################################################################
;
; TEAMMATE Science Fair Microcomputer Trainer Firmware
;
; #################################################################################################



; #################################################################################################
;
; MK3870 "register" usage

SfmtPc          EQU     $00         ; SFMT PC
SfmtA           EQU     $01         ; SFMT A register
SfmtY           EQU     $02         ; SFMT Y register
SfmtS           EQU     $03         ; SFMT status register
OutHex          EQU     $04         ; Hex display value / display active
OutLed          EQU     $05         ; LED display value
InpKey          EQU     $06         ; MSN = previous last key value, LSN = last key value
Input           EQU     $07         ; Key input
Debounce        EQU     $08         ; Last input and debounce count
tmp0            EQU     $09         ; Working memory
tmp1            EQU     $0a         ; Working memory
tmp2            EQU     $0b         ; Working memory
tmp3            EQU     $0c         ; Working memory - slow
SfmtBZ          EQU     $0d         ; SFMT B and Z registers - slow
SfmtAYp         EQU     $0e         ; SFMT A' and B' registers - slow
SfmtBZp         EQU     $0f         ; SFMT Y' and Z' registers - slow


; #################################################################################################
;
; MK3870 memory usage

SfmtBase        EQU     $10         ; SFMT RAM base address in MK3870 memory map
; page0         EQU     $10         ; SFMT program memory
; page1         EQU     $18         ;
; page2         EQU     $20         ;
; page3         EQU     $28         ;
; page4         EQU     $30         ;
; page5         EQU     $38         ; SFMT data memory
; page6                             ; SFMT registers - not fully mapped into memory


; #################################################################################################
;
; Constants

KeyNone     EQU     $1f             ; No key input value
SfmtMemSize EQU     $70             ; No key input value
SfmtPcMask  EQU     $7f             ; No key input value


; #################################################################################################
;
; Macro includes

    include "generic3870.mac"
    include "sfmt.mac"
    

; #################################################################################################
;
; Main entry point of the program

    org 0

MainEntry

    DI                              ; We don't need your stinking interrupts (not enough memory) 
    STMI    SfmtPc, $0              ; Initialise SFMT PC
    STA     InpKey                  ; Initialise last and previous inputs
    
;    include "sfmt.prg"             ; Enable to bake program into RAM


; #################################################################################################
;
; Main loop of the SFMT virtual machine

MainLoop

    SUBROUTINE

    LDA     SfmtPc                  ; Load current PC
    STA     OutLed                  ; Display PC value on LEDs
    STA     tmp1                    ; Store as random seed
    PI      GetPcReg                ;
                                    ;
    STA     OutHex                  ; Display memory data as hex digit
                                    ;
KeyLoop1                            ; Wait for no input
                                    ;
    PI      Wait                    ; Execute periodic keyboard scan and update display
    DS      tmp1                    ; Update random number
    LDA     Input                   ; Load the key value
    CI      KeyNone                 ; 
    BNZ     KeyLoop1                ; If there is input, goto .loop1
                                    ;
KeyLoop2                            ; Wait for input
                                    ;
    PI      Wait                    ; Execute periodic keyboard scan and update display
    DS      tmp1                    ; Update random number
    LDA     Input                   ; Load the key value
    CI      KeyNone                 ; 
    BZ      KeyLoop2                ; If no input, goto KeyLoop2


; #################################################################################################
;
; Handle run key

    SUBROUTINE

    CI      $12                     ;
    BNZ     KeyIncrement            ; If Input != $12, goto KeyIncrement
                                    ;
    LDAI    $f                      ;
    NS      InpKey                  ; Mask out run mode
    STA     InpKey                  ;
    CI      $7                      ; If run mode > 7, goto LoadProgram
    BM      LoadProgram             ;
                                    ;
    JMP     RunProgram              ; Run the current program


; #################################################################################################
;
; Load a program from ROM to RAM based on the run mode

LoadProgram

    SUBROUTINE

    DCI     ProgramStart            ; Initialise DCI to point to the program start
    LDAI    $7                      ; Mask out high bit of run mode
    NS      InpKey                  ;
    BZ      .load                   ; If program number is zero load the current program
                                    ;
    STA     tmp0                    ; Store program number
    CI      $7                      ; Check for rat bashing
    BNZ     .loop1                  ; Not rat bashing, just load the game
                                    ;
    STMI    tmp2, $8                ; Randomise data in $50-$5f for rat bashing
    LISL    $0                      ; Initialise address
    LISU    $7                      ;
    LDA     tmp1                    ; Load random seed
                                    ;
.loop3                              ;
                                    ;
    AI      $59                     ; Increment random number
    NI      $77                     ; Mask out high values
    CI      $6f                     ; Check for overflow and if one occurs keep adding
    BM      .loop3                  ;
                                    ;
    STA     tmp1                    ; Store seed
    SL      4                       ; Shift left to check for overflow in low nibble
    CI      $6f                     ;
    LDA     tmp1                    ; If overflow increment again
    BM      .loop3                  ;
                                    ;
    LR      (IS)+, A                ; Store byte in RAM
    DS      tmp2                    ; Decrement counter
    BNZ     .loop3                  ;
                                    ;
.loop1                              ;
                                    ;
    LM                              ; Load current program length
    ADC                             ; Move pointer to next program
    DS      tmp0                    ;
    BNZ     .loop1                  ; If not the required program keep going
                                    ;
.load                               ;
                                    ;
    LM                              ; Load program length
    STA     tmp1                    ;    
    LDAI    $10                     ; Initialise RAM address
                                    ;
.loop2                              ;
                                    ;
    STA     tmp0                    ; Store RAM address in tmp0
    LR      IS, A                   ; Store RAM address in IS
    LM                              ; Load byte from ROM
    LR      (IS), A                 ; Store byte in RAM
    DS      tmp1                    ; Decrement byte count
    BZ      MainEntry               ; If done, goto MainEntry which resets PC and InpKey
                                    ;
    LDA     tmp0                    ; Load and increment RAM address
    INC                             ;
    BR      .loop2                  ; Keep going
    

; #################################################################################################
;
; Handle increment key
; Store the current value to memory[PC], then increment the PC

KeyIncrement

    SUBROUTINE

    CI      $11                     ;
    BNZ     KeyAddressSet           ; If Input != $11, goto KeyAddressSet
                                    ;
    MOV     tmp1, OutHex            ; Store the current data value in memory
    PI      PutPcReg                ;
                                    ;
    LDA     SfmtPc                  ; Load and increment PC
    INC                             ;
    BR      KeyCheckPc              ; Check and store updated PC


; #################################################################################################
;
; Handle address set key
; Transfers current and last hex key values into the PC

KeyAddressSet

    CI      $10                     ;
    BNZ     KeyHex                  ; If Input != $10, goto KeyHex
                                    ;
    LDA     InpKey                  ; Load previous and last keystrokes
                                    ;
KeyCheckPc                          ;
                                    ;
    NI      SfmtPcMask              ; Mask out values that are out of range
    CI      SfmtMemSize - 1         ; Check for overflow
    BP      KeyStorePc              ; If PC < $60, goto KeyStorePc
                                    ;
    AI      $90                     ; Subtract 112 from the PC and check again
                                    ;
KeyStorePc                          ;
                                    ;
    STA     SfmtPc                  ; Store updated PC
    JMP     MainLoop                ; Return to MainLoop


; #################################################################################################
;
; Handle hex key

KeyHex    
    
    LDA     InpKey                  ; Load previous and last keystrokes
    SL      4                       ; Shift last keystroke into previous
    STA     InpKey                  ;
    LDAI    $f                      ; Isolate hex value
    NS      Input                   ; Load input
    STA     OutHex                  ;
    XS      InpKey                  ; Add in previous keystroke
    STA     InpKey                  ;
    JMP     KeyLoop1                ; Return to KeyLoop1


; #################################################################################################
;
; RunProgram - Main execution loop

RunProgram

    SUBROUTINE

    STMI    OutHex, $10             ; Clear hex display
                                    ;
InstrDisp                           ; Execute an instruction
                                    ;
    STMI    SfmtS, $1               ; Set status
                                    ;
InstrDispNoStatus                   ;
                                    ;
    LDA     InpKey                  ; Check run mode
    CI      $4                      ; If run mode < 5, goto ExecInstr
    BP      ExecInstr               ;
                                    ;
    CI      $5                      ; If run mode == 5, don't display address, goto loop2
    BZ      .loop2                  ;
                                    ;
    MOV     OutLed, SfmtPc          ; Display the current address on the LEDs
                                    ;
.loop1                              ;
                                    ;
    PI      Wait                    ; Scan keyboard and update display
                                    ;
    LDA     Input                   ; Load input
    CI      KeyNone                 ; If input found, goto loop1
    BNZ     .loop1                  ;
                                    ;
.loop2                              ;
                                    ;
    PI      Wait                    ; Scan keyboard and update display
                                    ;
    LDA     Input                   ; Load input
    CI      $11                     ; If input != INC key, goto loop2
    BNZ     .loop2                  ;
                                    ;
ExecInstr                           ; Execute a single instruction
                                    ;
    PI      Wait                    ; Scan keyboard scan and update display
                                    ;
    PI      GetIncPc                ; Get opcode
                                    ;
    SL      4                       ;
    BM      Decode1xxx              ;
                                    ;
    SL      1                       ;
    BM      Decode01xx              ;
                                    ;
    SL      1                       ;
    BM      Decode001x              ;
                                    ;
    SL      1                       ;
    BM      Decode0001              ;
                                    ;
Decode0000                          ;
                                    ;
    JMP     InstrKa                 ; Implement KA instruction
                                    ;
Decode0001                          ;
                                    ;
    JMP     InstrAo                 ; Implement AO instruction
                                    ;
Decode001x                          ;
                                    ;
    SL      1                       ;
    BM      Decode0011              ;
                                    ;
Decode0010                          ;
                                    ;
    JMP     InstrCh                 ; Implement CH instruction
                                    ;
Decode0011                          ;
                                    ;
    JMP     InstrCy                 ; Implement CY instruction
                                    ;
Decode01xx                          ;
                                    ;
    SL      1                       ;
    BM      Decode011x              ;
                                    ;
    SL      1                       ;
    BM      Decode0101              ;
                                    ;
Decode0100                          ;
                                    ;
    JMP     InstrAm                 ; Implement AM instruction
                                    ;
Decode0101                          ;
                                    ;
    JMP     InstrMa                 ; Implement MA instruction
                                    ;
Decode011x                          ;
                                    ;
    SL      1                       ;
    BM      Decode0111              ;
                                    ;
Decode0110                          ;
                                    ;
    JMP     InstrMp                 ; Implement M+ instruction
                                    ;
Decode0111                          ;
                                    ;
    JMP     InstrMm                 ; Implement M- instruction
                                    ;
Decode1xxx                          ;
                                    ;
    SL      1                       ;
    BM      Decode11xx              ;
                                    ;
    SL      1                       ;
    BM      Decode101x              ;
                                    ;
    SL      1                       ;
    BM      Decode1001              ;
                                    ;
Decode1000                          ;
                                    ;
    JMP     InstrTia                ; Implement TIA instruction
                                    ;
Decode1001                          ;
                                    ;
    JMP     InstrAia                ; Implement AIA instruction
                                    ;
Decode101x                          ;
                                    ;
    SL      1                       ;
    BM      Decode1011              ;
                                    ;
Decode1010                          ;
                                    ;
    JMP     InstrTiy                ; Implement TIY instruction
                                    ;
Decode1011                          ;
                                    ;
    JMP     InstrAiy                ; Implement AIY instruction
                                    ;
Decode11xx                          ;
                                    ;
    SL      1                       ;
    BM      Decode111x              ;
                                    ;
    SL      1                       ;
    BM      InstrCiy                ; Implement CIY instruction
                                    ;
Decode1100                          ;
                                    ;
    BR      InstrCia                ; Implement CIA instruction
                                    ;
Decode111x                          ;
                                    ;
    SL      1                       ;
    BM      InstrJmp                ; Branch to JMP implementation
                                    ;
Decode1110                          ;
                                    ;
    JMP     InstrExt                ;


; #################################################################################################
;
; InstrCia - CIA instruction implementation - regA != [PC+1] 

InstrCia

    SUBROUTINE
    
    PI      GetIncPc                ; Get operand
                                    ;
    XS      SfmtA                   ; Load A
                                    ;
InstrCia1                           ;
                                    ;
    STA     SfmtS                   ; Set status
    JMP     InstrDispNoStatus       ; Goto next instruction


; #################################################################################################
;
; InstrCiy - CIY instruction implementation - regY != [PC+1] 

InstrCiy

    SUBROUTINE
    
    PI      GetIncPc                ; Get operand
                                    ;
    XS      SfmtY                   ; Load Y
    BR      InstrCia1               ; Hand off to CIA implementation


; #################################################################################################
;
; InstrJmp - JMP instruction implementation - [PC+1][PC+2] -> SfmtPc

InstrJmp

    SUBROUTINE

    PI      GetIncPc                ; Get address MSN
                                    ;
    SL      4                       ; Shift to MSN and store
    STA     tmp2                    ; 
    PI      GetIncPc                ; Get address LSN
                                    ;
    XS      tmp2                    ; Merge in MSN
    STA     tmp2                    ;
    LDA     SfmtS                   ; Check status
    TST                             ;
    BZ      .done                   ; If status == 0, jump not taken goto InstrDisp
                                    ;
    MOV     SfmtPc, tmp2            ; Store in PC
                                    ;
.done                               ;
                                    ;
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrMm - M- instruction implementation - [regY] - regA -> regA 

InstrMm

    SUBROUTINE
    
    LDA     SfmtA                   ; A = -A
    COM                             ; 
    INC                             ;
    STA     SfmtA                   ; Fallthrough


; #################################################################################################
;
; InstrMp - M+ instruction implementation - regA + [regY] -> regA 

InstrMp

    SUBROUTINE
    
    PI      GetAtY                  ; Get operand
                                    ;
    BR      InstrAia1               ;
    

; #################################################################################################
;
; InstrAia - AIA instruction implementation - regA + [PC+1] -> regA 

InstrAia

    SUBROUTINE
    
    PI      GetIncPc                ; Get operand
                                    ;
InstrAia1                           ;
                                    ;
    AS      SfmtA                   ; A + operand
    STA     SfmtA                   ; Store temporary result
    SR      4                       ; Check for overflow
    STA     SfmtS                   ;
    LDAI    $f                      ; Isolate LSN
    NS      SfmtA                   ; 
    STA     SfmtA                   ; Store result
    JMP     InstrDispNoStatus       ; Goto next instruction


; #################################################################################################
;
; InstrAiy - AIY instruction implementation - regY + [PC+1] -> regY 

InstrAiy

    SUBROUTINE
    
    PI      GetIncPc                ; Get operand
                                    ;
    AS      SfmtY                   ; Y + operand
    STA     SfmtY                   ;
    SR      4                       ; Check for overflow
    STA     SfmtS                   ; Set status
    LDAI    $f                      ; Isolate LSN
    NS      SfmtY                   ;    
    STA     SfmtY                   ; Store value
    JMP     InstrDispNoStatus       ; Goto next instruction


; #################################################################################################
;
; InstrAo - AO instruction implementation - regA -> Hex display 

InstrAo

    SUBROUTINE

    MOV     OutHex, SfmtA           ; Load A register
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrAm - AM instruction implementation - regA -> [regY] 

InstrAm

    SUBROUTINE

    MOV     tmp1, SfmtA             ; Load A
    PI      PutAtY                  ; Store value in memory
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrCh - CH instruction implementation - regA <-> regB, regY <-> regZ

InstrCh

    SUBROUTINE

    LDA     SfmtA                   ; Load A
    SL      4                       ;
    STA     tmp0                    ; tmp0 = A
    LDA     SfmtY                   ;
    XS      tmp0                    ;
    STA     tmp0                    ; tmp0 = A / Y
    LDA     SfmtBZ                  ; Load B / Z
    SR      4                       ;
    STA     SfmtA                   ; A = B
    LDAI    $f                      ; Load B / Z
    NI      SfmtBZ                  ;
    STA     SfmtY                   ; Y = Z
    MOV     SfmtBZ, tmp0            ; B / Z = A / Y
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrChng - CHNG instruction implementation - regA' <-> regA, etc

InstrChng

    SUBROUTINE

    LDA     SfmtA                   ; Load A
    SL      4                       ;
    STA     tmp0                    ; tmp0 = A
    LDA     SfmtY                   ;
    XS      tmp0                    ;
    STA     tmp0                    ; tmp0 = A / Y
    LDAI    $f                      ; Load A' / Y'
    NS      SfmtAYp                 ; Isolate Y'
    STA     SfmtY                   ; Store Y
    LDA     SfmtAYp                 ; Load A' / Y'
    SR      4                       ; Isolate A'
    STA     SfmtA                   ; Store A
    MOV     SfmtAYp, tmp0           ; A' / Y' = tmp0
    MOV     tmp0, SfmtBZ            ; tmp0 = SfmtBZ
    MOV     SfmtBZ, SfmtBZp         ; SfmtBZ = SfmtBZp
    MOV     SfmtBZp, tmp0           ; SfmtBZp = tmp0
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrCmpl - CMPL instruction implementation - ~regA -> regA 

InstrCmpl

    SUBROUTINE

    LDA     SfmtA                   ; Load A
    COM                             ; Complement
    LSN                             ; Isolate LSN
    STA     SfmtA                   ; Store A'
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrCy - CY instruction implementation - regA <-> regY 

InstrCy

    SUBROUTINE

    MOV     SfmtS, SfmtA            ; S = A
    MOV     SfmtA, SfmtY            ; A = Y
    MOV     SfmtY, SfmtS            ; Y = S
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrDemm - DEM- instruction implementation - [regY] = [regY] - regA, regY -= 1 

InstrDemm

    SUBROUTINE
    
    MOV     SfmtS, SfmtY            ; Store the original value of Y
    LDA     SfmtA                   ; A = -A
    COM                             ;
    INC                             ;
    STA     SfmtA                   ;
    PI      GetAtY                  ; Load [regY]
                                    ;
    AS      SfmtA                   ; A = M - A
    BP      .done                   ;
                                    ;
.borrow                             ;
                                    ;
    AI      $a                      ; Correct for borrow
    STA     tmp1                    ;
    PI      PutAtY                  ; [regY] = decimal result
                                    ;
    DS      SfmtY                   ; Decrement Y
    PI      GetAtY                  ; Load [regY]
                                    ;
    AI      $ff                     ; Decrement for borrow
    BP      .done                   ;
                                    ;
    AI      $a                      ; Correct for borrow
    BP      .done                   ;


; #################################################################################################
;
; InstrDemp - DEM+ instruction implementation - [regY] = [regY] + regA, regY -= 1 

InstrDemp

    MOV     SfmtS, SfmtY            ; Store the original value of Y
    PI      GetAtY                  ; Load [regY]
                                    ; 
    AS      SfmtA                   ; A + [regY]
    CI      $9                      ; If result <= 9, no overflow, goto noOverflow
    BP      .done                   ;
                                    ;
.carry                              ;
                                    ;
    AI      $f6                     ; Subtract 10 from the result
                                    ;
    STA     tmp1                    ; tmp1 = decimal result
    PI      PutAtY                  ; [regY] = decimal result
                                    ;
    DS      SfmtY                   ; Decrement Y
    PI      GetAtY                  ; Load [regY]
                                    ;
    INC                             ; Increment for carry
    CI      $9                      ; If full result <= 9, no overflow on carry, goto noOverflow
    BM      .carry                  ;
                                    ;
.done                               ;
                                    ;
    STA     tmp1                    ; tmp1 = decimal result
    PI      PutAtY                  ; [regY] = decimal result
                                    ;
    DS      SfmtS                   ; Decrement original value of Y
    MOV     SfmtY, SfmtS            ;
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrDspr - DSPR instruction implementation - Display LEDs

InstrDspr

    SUBROUTINE
    
    LDAI    $3f                     ; Set address pointer to $3f (SFMT $5e and $5f)
    LDA@                            ; A = $5e and $5f
    STA     tmp0                    ;
    SR      4                       ;
    STA     tmp1                    ;
    LDA     tmp0                    ;
    SL      4                       ;
    SL      1                       ; Clear top bit
    SR      1                       ;
    XS      tmp1                    ;
    STA     OutLed                  ; Store on LEDs
                                    ;
InstrDspr1                          ;
                                    ;
    JMP     InstrDisp               ; Goto next instruction
    

; #################################################################################################
;
; InstrErrs - ERRS instruction implementation

InstrEnds

    SUBROUTINE
    
    STMI    tmp2, $24               ;
    STMI    tmp3, $1                ;
    BR      .start                  ;

InstrErrs

    STMI    tmp2, $8                ;
    STMI    tmp3, $6                ;
                                    ;
.start                              ;
                                    ;
    DCI     .noteTable              ; Initialise base of note table
                                    ;
.playNote                           ;
                                    ;
    LM                              ; Load and store pitch
    STA     tmp0                    ;
    COM                             ; Test for silence
    BZ      .done                   ; If silence, goto playSilence
                                    ;
    MOV     tmp1, tmp2              ;
    XDC                             ;
                                    ;
.loop1                              ;
                                    ;
    SOUNDHI                         ; Toggle sound pin high
                                    ;
    PI      DisplayHex              ; Display hex digit
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    SOUNDLO                         ; Toggle sound pin low
                                    ;
    PI      DisplayLed              ; Display LEDs
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    DS      tmp1                    ; Decrement duration
    BNZ     .loop1                  ; If not done, goto loop1
                                    ;
    XDC                             ;
                                    ;
    BR      .playNote               ;    
                                    ;
.done                               ;
                                    ;
    DS      tmp3                    ;
    BNZ     .start                  ;
                                    ;
    JMP     InstrDisp               ; Goto next instruction
                                    ;
.noteTable                          ;
                                    ;
    BYTE    $a5                     ; 269Hz - a 264Hz - t 262Hz
    BYTE    $af                     ; 289Hz - a 292Hz - t 294Hz
    BYTE    $b8                     ; 315Hz - a 330Hz - t 330Hz
    BYTE    $bc                     ; 356Hz - a 349Hz - t 349Hz
    BYTE    $c4                     ; 380Hz - a 393Hz - t 392Hz
    BYTE    $cb                     ; 434Hz - a 437Hz - t 440Hz
    BYTE    $ff                     ; Silence
    

; #################################################################################################
;
; InstrExt - EXT instruction implementation

InstrExt

    PI      GetIncPc                ; Get opcode
                                    ;
    STA     tmp0                    ;
    LDA     SfmtS                   ; Check status
    TST                             ; If status == 0, call not taken, goto InstrDspr1
    BZ      InstrDspr1              ;
                                    ;
    LDA     tmp0                    ;
    SL      4                       ;
    BM      DecodeE1xxx             ;
                                    ;
    SL      1                       ;
    BM      DecodeE01xx             ;
                                    ;
    SL      1                       ;
    BM      DecodeE001x             ;
                                    ;
    SL      1                       ;
    BM      DecodeE0001             ;
                                    ;
DecodeE0000                         ;
                                    ;
    JMP     InstrRsto               ; Implement RSTO instruction
                                    ;
DecodeE0001                         ;
                                    ;
    JMP     InstrSetr               ; Implement SETR instruction
                                    ;
DecodeE001x                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE0011             ;
                                    ;
DecodeE0010                         ;
                                    ;
    JMP     InstrRstr               ; Implement RSTR instruction
                                    ;
DecodeE0011                         ;
                                    ;
    JMP     InstrDisp               ; Implement NOP instruction
                                    ;
DecodeE01xx                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE011x             ;
                                    ;
    SL      1                       ;
    BM      DecodeE0101             ;
                                    ;
DecodeE0100                         ;
                                    ;
    JMP     InstrCmpl               ; Implement CMPL instruction
                                    ;
DecodeE0101                         ;
                                    ;
    JMP     InstrChng               ; Implement CHNG instruction
                                    ;
DecodeE011x                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE0111             ;
                                    ;
DecodeE0110                         ;
                                    ;
    JMP     InstrSift               ; Implement SIFT instruction
                                    ;
DecodeE0111                         ;
                                    ;
    JMP     InstrEnds               ; Implement ENDS instruction
                                    ;
DecodeE1xxx                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE11xx             ;
                                    ;
    SL      1                       ;
    BM      DecodeE101x             ;
                                    ;
    SL      1                       ;
    BM      DecodeE1001             ;
                                    ;
DecodeE1000                         ;
                                    ;
    JMP     InstrErrs               ; Implement ERRS instruction
                                    ;
DecodeE1001                         ;
                                    ;
    JMP     InstrShts               ; Implement SHTS instruction
                                    ;
DecodeE101x                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE1011             ;
                                    ;
DecodeE1010                         ;
                                    ;
    JMP     InstrLons               ; Implement LONS instruction
                                    ;
DecodeE1011                         ;
                                    ;
    JMP     InstrSund               ; Implement SUND instruction
                                    ;
DecodeE11xx                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE111x             ;
                                    ;
    SL      1                       ;
    BM      DecodeE1101             ;
                                    ;
DecodeE1100                         ;
                                    ;
    JMP     InstrTimr               ; Implement TIMR instruction
                                    ;
DecodeE1101                         ;
                                    ;
    JMP     InstrDspr               ; Implement DSPR instruction
                                    ;
DecodeE111x                         ;
                                    ;
    SL      1                       ;
    BM      DecodeE1111             ;
                                    ;
DecodeE1110                         ;
                                    ;
    JMP     InstrDemm               ; Implement DEMM instruction
                                    ;
DecodeE1111                         ;
                                    ;
    JMP     InstrDemp               ; Implement DEMP instruction


; #################################################################################################
;
; InstrKa - KA instruction implementation - Input -> regA 

InstrKa

    SUBROUTINE

    LDAI    $10                     ; If input & $10, not a hex key, goto InstrMa1
    NS      Input                   ; 
    BNZ     InstrMa1                ;
                                    ;
    MOV     SfmtA, Input            ; A = input
    CLR                             ;
    STA     SfmtS                   ;
    JMP     InstrDispNoStatus       ; Goto next instruction                                     


; #################################################################################################
;
; InstrMa - MA instruction implementation - [regY] -> regA 

InstrMa

    SUBROUTINE

    PI      GetAtY                  ; Get [regY]
                                    ;
    STA     SfmtA                   ; Move value into A
                                    ;
InstrMa1                            ;
                                    ;
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrRsto - RSTO instruction implementation - Clear the hex display

InstrRsto

    SUBROUTINE

    STMI    OutHex, $10             ; Store OutHex
    JMP     InstrDisp               ; Goto next instruction
    

; #################################################################################################
;
; InstrRstr - RSTR instruction implementation - Set the LED specified by Y

InstrRstr

    SUBROUTINE

    PI      LedMask                 ; Generate LED mask based on the value in Y
    STA     OutLed                  ;
    JMP     InstrDisp               ; Goto next instruction
    

; #################################################################################################
;
; InstrSetr - SETR instruction implementation - Set the LED specified by Y

InstrSetr

    SUBROUTINE

    PI      LedMask                 ; Generate LED mask based on the value in Y
    XS      SfmtS                   ; 
    STA     OutLed                  ;
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrSift - SIFT instruction implementation - regA >> 1 

InstrSift

    SUBROUTINE
    
    LDAI    $1                      ; Evaluate status based on bit 0
    NS      SfmtA                   ; Test bit 0
    STA     SfmtS                   ; Store result and decrement to invert sense
    DS      SfmtS                   ;
    LDA     SfmtA                   ; Load A
    SR      1                       ; Shift
    STA     SfmtA                   ; store A
    JMP     InstrDispNoStatus       ; Goto next instruction


; #################################################################################################
;
; InstrTia - TIA instruction implementation - [PC+1] -> regA 

InstrTia

    SUBROUTINE

    PI      GetIncPc                ; Get operand
                                    ;
    STA     SfmtA                   ; Store A
    JMP     InstrDisp               ; Goto next instruction


; #################################################################################################
;
; InstrTiy - TIY instruction implementation - [PC+1] -> regY

InstrTiy

    SUBROUTINE

    PI      GetIncPc                ; Get operand
                                    ;
    STA     SfmtY                   ; Store Y
    JMP     InstrDisp               ; Goto next instruction
    

; #################################################################################################
;
; InstrTimr - TIMR instruction implementation - Pause for (regA + 1) * 0.1 secs

InstrTimr

    SUBROUTINE

    LDA     SfmtA                   ; Load and increment A
    INC                             ; 
    SL      4                       ; x16 for delay
    STA     SfmtS                   ; Store timer
                                    ;
.loop                               ;
                                    ;
    PI      Wait                    ; Scan keyboard and refresh display 
                                    ;
    DS      SfmtS                   ; Decrement timer
    BNZ     .loop                   ; If not done, goto loop
                                    ;
    JMP     InstrDisp               ; Goto next instruction
    

; #################################################################################################
;
; InstrLons - LONS instruction implementation - 437Hz tone for 320ms, then 120ms silence

InstrLons

    SUBROUTINE

    STMI    tmp1, $8c               ; Length tone = 320ms
    BR      .init                   ;
    

; #################################################################################################
;
; InstrShts - SHTS instruction implementation - 437Hz tone for 180ms, then 120ms silence

InstrShts

    STMI    tmp1, $50               ; Length of tone = 180ms
                                    ;
.init                               ;
                                    ;
    STMI    tmp0, $cb               ; Frequency of note = 437Hz
    STMI    tmp2, $1c               ; Silence = 120ms
    BR      .loop1                  ;
    

; #################################################################################################
;
; InstrSund - SUND instruction implementation - 437Hz tone for 280ms, then 10ms silence

InstrSund

    LDA     SfmtA                   ; Load note based on value in A
    SL      1                       ; Double value to handle two inputs
    DCI     .noteTable              ; Initialise base of note table
    ADC                             ; Add on offset
    LM                              ; Load and store duration
    STA     tmp1                    ;
    LM                              ; Load and store pitch
    STA     tmp0                    ;
    COM                             ; Test for silence
    BZ      .playSilence            ; If silence, goto playSilence
                                    ;
.playNote                           ;
                                    ;
    STMI    tmp2, 1                 ; Minimise silence at the end of the note
                                    ;
.loop1                              ;
                                    ;
    SOUNDHI                         ; Toggle sound pin high
                                    ;
    PI      DisplayHex              ; Display hex digit
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    SOUNDLO                         ; Toggle sound pin low
                                    ;
    PI      DisplayLed              ; Display LEDs
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    DS      tmp1                    ; Decrement duration
    BNZ     .loop1                  ; If not done, goto loop1
                                    ;
    MOV     tmp1, tmp2              ; Initialise end of note silence
                                    ;
.playSilence                        ;
                                    ;
    STMI    tmp0, $a0               ; Initialise pitch of silence
                                    ;
.loop2                              ;
                                    ;
    PI      DisplayHex              ; Display hex digit
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    PI      DisplayLed              ; Displey LEDs
                                    ;
    PI      Pause2                  ; Pause for a while
                                    ;
    DS      tmp1                    ; Decrement duration
    BNZ     .loop2                  ; If not done, goto loop2
                                    ;
    JMP     InstrDisp               ; Goto next instruction
                                    ;
.noteTable                          ;
                                    ;
    BYTE    $45, $ff                ; Silence
    BYTE    $22, $39                ; 118Hz - a 122Hz - t 123Hz
    BYTE    $24, $44                ; 135Hz - a 134Hz - t 131Hz
    BYTE    $29, $59                ; 144Hz - a 147Hz - t 147Hz
    BYTE    $2e, $6c                ; 160Hz - a 164Hz - t 165Hz
    BYTE    $30, $74                ; 181Hz - a 177Hz - t 175Hz
    BYTE    $36, $83                ; 195Hz - a 197Hz - t 196Hz
    BYTE    $3d, $91                ; 220Hz - a 220Hz - t 220Hz
    BYTE    $46, $9f                ; 242Hz - a 247Hz - t 247Hz
    BYTE    $4a, $a5                ; 269Hz - a 264Hz - t 262Hz
    BYTE    $54, $af                ; 289Hz - a 292Hz - t 294Hz
    BYTE    $5e, $b8                ; 315Hz - a 330Hz - t 330Hz
    BYTE    $64, $bc                ; 356Hz - a 349Hz - t 349Hz
    BYTE    $71, $c4                ; 380Hz - a 393Hz - t 392Hz
    BYTE    $80, $cb                ; 434Hz - a 437Hz - t 440Hz
    BYTE    $45, $ff                ; Silence
    

; #################################################################################################
;
; Pause for double the period in tmp0

Pause2

    SUBROUTINE

    LDA     tmp0                    ; Pause
                                    ;
.pause2                             ;
                                    ;
    INC                             ;
    BNZ     .pause2                 ;
                                    ;
Pause1                              ; Pause
                                    ;
    LDA     tmp0                    ;
                                    ;
.pause1                             ;
                                    ;
    INC                             ;
    BNZ     .pause1                 ;
                                    ;
    POP                             ;


; #################################################################################################
;
; Display the LED

DisplayLed

    SUBROUTINE

    LDA     OutLed                  ; Load value to write from the hex register
    COM                             ; Invert to get positive value
    OUTS    $1                      ; Write out value
    LDAI    $2                      ; Enable right LEDs
    OUTS    $0                      ; Light appropriate digit
    POP                             ;
    

; #################################################################################################
;
; Display the hex character

DisplayHex

    SUBROUTINE

    LDA     OutHex                  ; Load value to write from the LED register
    NI      $1f                     ; Mask out high bits of hex value
    DCI     HexAlphabet             ; Load alphabet table start address
    ADC                             ; Add on value
    LM                              ; Convert hex value to LED pattern
    OUTS    $1                      ; Write out value
    LDAI    $40                     ; Enable right hex digit
    OUTS    $0                      ; Light appropriate digit
    POP                             ;
    
    
; #################################################################################################
;
; Retrieve the value at the SFMT address in tmp0.  tmp1 is trashed, tmp2 stores Y address

GetAtY

    SUBROUTINE

    LDA     SfmtY                   ; Load Y
    AI      $50                     ; Set data baseline
    STA     tmp0                    ; Store address in tmp0
    BR      GetSfmt                 ; Retrieve the data


; #################################################################################################
;
; Retrieve the value at the address in the current SFMT PC, handling memory mapped registers

GetPcReg

    SUBROUTINE

    MOV     tmp0, SfmtPc            ; Get SfmtPc and store in tmp0
    CI      $5f                     ;
    BP      GetSfmt                 ; If regular address, goto GetSfmt
                                    ;
    AI      $91                     ; 
    BNZ     .notA                   ; If not regA address, goto notA
                                    ;
    LDA     SfmtA                   ; Load regA
    POP                             ;
                                    ;
.notA                               ;
                                    ;
    INC                             ; If not regY address, goto notY
    BNZ     .notY                   ;
                                    ;
    LDA     SfmtY                   ; Load regY
    POP                             ;
                                    ;
.notY                               ;
                                    ;
    INC                             ; If not regB address, goto notB
    INC                             ;
    BNZ     .notB                   ;
                                    ;
    LDA     SfmtBZ                  ; Load regB
    SR      4                       ;
    POP                             ;
                                    ;
.notB                               ;
                                    ;
    INC                             ; If not regZ address, goto notZ
    BNZ     .notZ                   ;
                                    ;
    LDA     SfmtBZ                  ; Load regZ
    LSN                             ;
    POP                             ;
                                    ;
.notZ                               ;
                                    ;
    INC                             ; If not regA' address, goto notAp
    INC                             ;
    BNZ     .notAp                  ;
                                    ;
    LDA     SfmtAYp                 ; Load regA'
    SR      4                       ;
    POP                             ;
                                    ;
.notAp                              ;
                                    ;
    INC                             ; If not regY' address, goto notYp
    BNZ     .notYp                  ;
                                    ;
    LDA      SfmtAYp                ; Load regY'
    LSN                             ;
    POP                             ;
                                    ;
.notYp                              ;
                                    ;
    INC                             ; If not regB' address, goto notBp
    BNZ     .notBp                  ;
                                    ;
    LDA     SfmtBZp                 ; Load regB'
    SR      4                       ;
    POP                             ;
                                    ;
.notBp                              ;
                                    ;
    INC                             ; If not regZ' address, goto notZp
    BNZ     .notZp                  ;
                                    ;
    LDA     SfmtBZp                 ; Load regZ'
    LSN                             ; Isolate LSN
    POP                             ;
                                    ;
.notZp                              ;
                                    ;
    CLR                             ; Not a mapped address, return 0
    POP                             ;
                                        

; #################################################################################################
;
; Retrieve the value at the address in the current SFMT PC.  tmp1 is trashed

GetIncPc

    SUBROUTINE

    MOV     tmp0, SfmtPc            ; Get SfmtPc and store in tmp0
    INC                             ; Increment and store updated PC
    STA     SfmtPc                  ; Deliberate fall through
    
    
; #################################################################################################
;
; Retrieve the value at the SFMT address in tmp0.  tmp1 is trashed

GetSfmt

    SUBROUTINE
    
    LDA     tmp0                    ; Retrieve address
    SR      1                       ; Shift right to align with 3870 addresses
    AI      SfmtBase                ; Add SFMT base address
    LDA@                            ; Load two nibble result
    STA     tmp1                    ; Store two nibble result
    LDAI    $1                      ; Test bit 0
    NS      tmp0                    ; 
    LDA     tmp1                    ; Restore two nibble result
    BZ      .even                   ; If addr[0] = 0, goto even
                                    ;
    SL      4                       ; Isolate MSN
                                    ;
.even                               ;
                                    ;
    SR      4                       ; Shift MSN into LSN
    POP                             ; Done    
    

; #################################################################################################
;
; LedMask - Generate the value of a mask based on the value in Y

LedMask

    SUBROUTINE

    MOV     SfmtS, SfmtY            ; S = Y
    LDAI    1                       ; Initalise mask
                                    ;
.loop                               ;
                                    ;
    SL      1                       ; Shift mask left
    DS      SfmtS                   ; Decrement LED count
    BP      .loop                   ; if count >= 0, goto loop
                                    ;    
    SR      1                       ; Shift mask right to correct for one additional left shift
    STA     SfmtS                   ; Store mask
    COM                             ; Invert mask and store
    NS      OutLed                  ;
    POP                             ; Done


; #################################################################################################
;
; Store the value in tmp1 to the SFMT address in stored in Y.  tmp0, tmp1, tmp2 are trashed

PutAtY

    SUBROUTINE
    
    LDA     SfmtY                   ; Load Y
    AI      $50                     ; Set data baseline
    STA     tmp0                    ; Store address in tmp0
    BR      PutSfmt                 ;
    

; #################################################################################################
;
; Store the value in tmp1 to the address in the SFMT PC, handling memory mapped registers.  
; tmp0, tmp1, tmp2 are trashed

PutPcReg

    SUBROUTINE
    
    MOV     tmp0, SfmtPc            ; Get SfmtPc and store in tmp0
                                    ;
.impl                               ;
                                    ;
    CI      $5f                     ;
    BP      PutSfmt                 ; If regular address, goto PutSfmt
                                    ;
    AI      $91                     ;
    BNZ     .notA                   ; If not regA address, goto notA
                                    ;
    MOV     SfmtA, tmp1             ; Store regA
    POP                             ;
                                    ;
.notA                               ;
                                    ;
    INC                             ;
    BNZ     .notY                   ; If not regY address, goto notY
                                    ;
    MOV     SfmtY, tmp1             ; Store regY
    POP                             ;
                                    ;
.notY                               ;
                                    ;
    INC                             ;
    INC                             ;
    BNZ     .notB                   ; If not regB address, goto notB
                                    ;
    LDA     tmp1                    ; Store regB
    SL      4                       ;
    STA     tmp1                    ;
    LDA     SfmtBZ                  ;
    LSN                             ;
    BR      .storeBZ                ;
                                    ;
.notB                               ;
                                    ;
    INC                             ;
    BNZ     .notZ                   ; If not regZ address, goto notZ
                                    ;
    LDA     SfmtBZ                  ; Store regZ
    MSN                             ;
                                    ;
.storeBZ                            ;
                                    ;
    XS      tmp1                    ;
    STA     SfmtBZ                  ;
    POP                             ;
                                    ;
.notZ                               ;
                                    ;
    INC                             ;
    INC                             ;
    BNZ     .notAp                  ; If not regA' address, goto notAp
                                    ;
    LDA     tmp1                    ; Store regA'
    SL      4                       ;
    STA     tmp1                    ;
    LDA     SfmtAYp                 ;
    LSN                             ;
    BR      .storeAYp               ;
                                    ;
.notAp                              ;
                                    ;
    INC                             ;
    BNZ     .notYp                  ; If not regY' address, goto notYp
                                    ;
    LDA     SfmtAYp                 ; Store regY'
    MSN                             ;
                                    ;
.storeAYp                           ;
                                    ;
    XS      tmp1                    ;
    STA     SfmtAYp                 ;
    POP                             ;
                                    ;
.notYp                              ;
                                    ;
    INC                             ;
    BNZ     .notBp                  ; If not regB' address, goto notBp
                                    ;
    LDA     tmp1                    ; Store regB'
    SL      4                       ;
    STA     tmp1                    ;
    LDA     SfmtBZp                 ;
    LSN                             ;
    BR      .storeBZp               ;
                                    ;
.notBp                              ;
                                    ;
    INC                             ;
    BNZ     .notZp                  ; If not regZ' address, goto notZp
                                    ;
    LDA     SfmtBZp                 ; Store regZ'
    MSN                             ;
                                    ;
.storeBZp                           ;
                                    ;
    XS      tmp1                    ;
    STA     SfmtBZp                 ;
                                    ;
.notZp                              ;
                                    ;
    POP                             ;
    

; #################################################################################################
;
; Store the value in tmp1 to the SFMT address in tmp0.  tmp0, tmp1, tmp2 are trashed

PutSfmt

    SUBROUTINE
    
    LDA     tmp1                    ; Mask out high bits of data
    SL      4                       ; Mask out LSN
    STA     tmp1                    ;
    LDA     tmp0                    ; Retrieve address
    SR      1                       ; Shift right to align with 3870 addresses
    AI      SfmtBase                ; Add SFMT base address
    LDA@                            ; Load two nibble result
    STA     tmp2                    ; Store two nibble result
    LDAI    $1                      ; Test bit 0
    NS      tmp0                    ; 
    LDA     tmp2                    ; Restore two nibble result
    BZ      .even                   ; If addr[0] = 0, goto even
                                    ;
    MSN                             ; Isolate MSN
    STA     tmp2                    ;
    LDA     tmp1                    ;
    SR      4                       ; Isolate LSN
    XS      tmp2                    ; Merge in MSN
    LR      (IS), A                 ;
    POP                             ; Done    
                                    ;
.even                               ;
                                    ;
    LSN                             ; Isolate LSN
    XS      tmp1                    ; Merge in MSN
    LR      (IS), A                 ;
    POP                             ; Done    


; #################################################################################################
;
; VBLANK - Scan the keypad and update the displays

Wait

    SUBROUTINE
    
    STMI    Input, KeyNone          ; Assume no input
    SCANROW $4, KeypadTable1        ;
    SCANROW $8, KeypadTable2        ;
    SCANROW $20, KeypadTable3       ;
    BR      .scanDone               ;
                                    ;
ScanFound                           ;
                                    ;
    LDA     tmp0                    ; Add on bit number
    ADC                             ;
    LM                              ; Convert to key number
    STA     tmp0                    ; Store new value
    LDA     Debounce                ;
    NI      $1f                     ;
    XS      tmp0                    ;
    BZ      .sameInput              ;
                                    ;
    LDA     tmp0                    ; New input, set last input and reset debounce to 3
    AI      $60                     ;
    STA     Debounce                ;
    BR      .scanDone               ;
                                    ;
.sameInput                          ;
                                    ;
    LDA     Debounce                ; Load and isolate debounce count
    NI      $e0                     ;
    BZ      .debounced              ; If debounce count is zero input is valid
                                    ;
    AI      $e0                     ; Count down debounce
    XS      tmp0                    ; Merge in key value
    STA     Debounce                ; Store updated last value
    BR      .scanDone               ;    
                                    ;
.debounced                          ;
                                    ;
    MOV     Input, tmp0             ; Store result in input
                                    ;
.scanDone                           ;
                                    ;
    LDA     OutHex                  ; Load value to write from the LED register
    NI      $1f                     ; Mask out high bits of hex value
    DCI     HexAlphabet             ; Load alphabet table start address
    ADC                             ; Add on value
    LM                              ; Convert hex value to LED pattern
    OUTS    $1                      ; Write out value
    LDAI    $40                     ; Enable right hex digit
    OUTS    $0                      ; Light appropriate digit
    CLR                             ; Pause for persistence of vision
                                    ;
.pause1                             ;
                                    ;
    INC                             ;
    BNZ     .pause1                 ;
                                    ;
    LDA     OutLed                  ; Load value to write from the hex register
    COM                             ; Invert to get positive value
    OUTS    $1                      ; Write out value
    LDAI    $2                      ; Enable right LEDs
    OUTS    $0                      ; Light appropriate digit
    CLR                             ; Pause for persistence of vision
                                    ;
.pause2                             ;
                                    ;
    INC                             ;
    BNZ     .pause2                 ;
                                    ;
    POP                             ; Done
    

; #################################################################################################
;
; Hex display alphabet table

HexAlphabet

    BYTE    %00000011, %10011111, %00100101, %00001101
    BYTE    %10011001, %01001001, %01000001, %00011111
    BYTE    %00000001, %00001001, %00010001, %11000001          ; GMC-4 style 9
;    BYTE    %00000001, %00011001, %00010001, %11000001         ; SFMT / R-165 style 9
    BYTE    %01100011, %10000101, %01100001, %01110001
    BYTE    %11111111               ; Turn the hex display off


; #################################################################################################
;
; Keypad key code table

KeypadTable1

    BYTE    $0d, $08, $05, $02
    BYTE    $01, $04, $07, $00

KeypadTable2

    BYTE    $0f, $0c, $0b, $0a

KeypadTable3

    BYTE    $03, $06, $09, $0e
    BYTE    $10, $12, $11, $ff


; #################################################################################################
;
; SFMT programs

ProgramStart
    include "prgLarson.asm"
    include "prgDecle.asm"
    include "prgSynth.asm"
    include "prgHexTest.asm"
    include "prgCountdown.asm"      ; needs 50-52 initialised
    include "prgReflex.asm"
    include "prgSimon.asm"
    include "prgRatBashing.asm"
