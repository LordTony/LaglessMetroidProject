;Game engine bank.

;----------------------------------------[ Start of code ]------------------------------------------

;This routine generates pseudo random numbers and updates those numbers
;every frame. The random numbers are used for several purposes including
;password scrambling and determinig what items, if any, an enemy leaves
;behind after it is killed.

RandomNumbers:
    lda RandomNumber2
    clc
    adc #$5F 
    sta RandomNumber2

    lda RandomNumber1
    clc
    adc #$19
    sta RandomNumber1
    rts

;------------------------------------------[ Startup ]----------------------------------------------

Startup:
LC01A:  LDA #$00                ;
LC01C:  STA MMC1Reg1            ;Clear bit 0. MMC1 is serial controlled
LC01F:  STA MMC1Reg1            ;Clear bit 1
LC022:  STA MMC1Reg1            ;Clear bit 2
LC024:  STA MMC1Reg1            ;Clear bit 3
LC027:  STA MMC1Reg1            ;Clear bit 4 
LC02B:  STA MMC1Reg2            ;Clear bit 0
LC02E:  STA MMC1Reg2            ;Clear bit 1
LC031:  STA MMC1Reg2            ;Clear bit 2
LC034:  STA MMC1Reg2            ;Clear bit 3
LC037:  STA MMC1Reg2            ;Clear bit 4 
LC03A:  JSR MMCWriteReg3        ;($C4FA)Swap to PRG bank #0 at $8000
LC03D:  DEX                     ;X = $FF
LC03E:  TXS                     ;S points to end of stack page

;Clear RAM at $000-$7FF.
LC03F:  LDY #$07                ;High byte of start address.
LC041:  STY $01                 ;
LC043:  LDY #$00                ;Low byte of start address.
LC045:  STY $00                 ;$0000 = #$0700
LC047:  TYA                     ;A = 0
LC048:* STA ($00),y             ;clear address
LC04A:  INY                     ;
LC04B:  BNE -                   ;Repeat for entire page.
LC04D:  DEC $01                 ;Decrement high byte of address.
LC04F:  BMI +                   ;If $01 < 0, all pages are cleared.
LC051:  LDX $01                 ;
LC053:  CPX #$01                ;Keep looping until ram is cleared.
LC055:  BNE -                   ;

;Clear cartridge RAM at $6000-$7FFF.
LC057:* LDY #$7F                ;High byte of start address.
LC059:  STY $01                 ;
LC05B:  LDY #$00                ;Low byte of start address.
LC05D:  STY $00                 ;$0000 points to $7F00
LC05F:  TYA                     ;A = 0
LC060:* STA ($00),y             ;
LC062:  INY                     ;Clears 256 bytes of memory before decrementing to next
LC063:  BNE -                   ;256 bytes.
LC065:  DEC $01                 ;
LC067:  LDX $01                 ;Is address < $6000?
LC069:  CPX #$60                ;If not, do another page.
LC06B:  BCS -                   ; 

LC06D:  LDA #%00001110          ;Verticle mirroring.
                                ;H/V mirroring (As opposed to one-screen mirroring).
                                ;Switch low PRGROM area during a page switch.
                                ;16KB PRGROM switching enabled.
                                ;8KB CHRROM switching enabled.
LC06F:  STA MMCReg0Cntrl        ;

                                ; Y == 0 here
;LC071:  LDY #$00               ;Clear bits 3 and 4 of MMC1 register 3.
LC077:  STY ScrollX             ;ScrollX = 0
LC079:  STY ScrollY             ;ScrollY = 0
LC07B:  STY PPUScroll           ;Clear hardware scroll x
LC07E:  STY PPUScroll           ;Clear hardware scroll y


        INY                     ;
LC082:  STY GameMode            ;Title screen mode
LC084:  JSR ClearNameTables     ;($C158)
LC087:  JSR EraseAllSprites     ;($C1A3)

LC08A:  LDA #%10010000          ;NMI = enabled
                                ;Sprite size = 8x8
                                ;BG pattern table address = $1000
                                ;SPR pattern table address = $0000
                                ;PPU address increment = 1
                                ;Name table address = $2000
LC08C:  STA PPUControl0         ;
LC08F:  STA PPUCNT0ZP           ;

LC091:  LDA #%00000010          ;Sprites visible = no
                                ;Background visible = no
                                ;Sprite clipping = yes
                                ;Background clipping = no
                                ;Display type = color
LC093:  STA PPUCNT1ZP           ;

LC095:  LDA #$47                ;
LC097:  STA MirrorCntrl         ;Prepare to set PPU to vertical mirroring.
LC099:  JSR SetPPUMirror        ;($C4B2)

LC09C:  LDY #$00                ;
LC09E:  STY DMCCntrl1           ;PCM volume = 0 - disables DMC channel

LC0A1:  LDA #$0F                ;
LC0A3:  STA APUCommonCntrl0     ;Enable sound channel 0,1,2,3

        LDA #$B2                ; Setup Audio Entry point high byte
        STA SFXPtrE4UB          ;

;LC0A6:  LDY #$00                ;
LC0A8:  STY TitleRoutine        ;Set title routine and and main routine function
LC0AA:  STY MainRoutine         ;pointers equal to 0.
LC0AC:  LDA #$11                ;
LC0AE:  STA RandomNumber1       ;Initialize RandomNumber1 to #$11
LC0B0:  LDA #$FF                ;
LC0B2:  STA RandomNumber2       ;Initialize RandomNumber2 to #$FF

LC0B4:  INY                     ;Y = 1
LC0B5:  STY SwitchPending       ;Prepare to switch page 0 into lower PRGROM.
LC0B7:  JSR CheckSwitch         ;($C4DE)
LC0BA:  BNE WaitNMIEnd          ;Branch always

;-----------------------------------------[ Main loop ]----------------------------------------------

;The main loop runs all the routines that take place outside of the NMI.

MainLoop:
LC0BC:  JSR CheckSwitch         ;($C4DE)Check to see if memory page needs to be switched.

;-------------------------------------------[ Update timer ]---------------------------------------

;This routine is used for timing - or for waiting around, rather.
;Timer2Delay is decremented every frame. When it hits zero, $2A, and $2B are
;decremented if they aren't already zero. The program can then check
;these variables (it usually just checks $2B) to determine when it's time
;to "move on". This is used for the various sequences of the intro screen,
;when the game is started, when Samus takes a special item, and when GAME
;OVER is displayed, to mention a few examples.

.scope
    UpdateTimers:
    DoTimer1:
        lda Timer1 
        beq DoTimer2 
            dec Timer1 
    DoTimer2:
        dec Timer2Delay 
        bpl _Done 
            lda #$09
            sta Timer2Delay 

            lda Timer2 
            beq _Done 
                dec Timer2 
    _Done:
.scend
;--------------------------------------------------------------------------------------------------

LC0C2:  JSR GoMainRoutine       ;($C114)Go to main routine for updating game.
LC0C5:  INC FrameCount          ;Increment frame counter.
LC0C7:  LDA #$00                ;
LC0C9:  STA NMIStatus           ;Wait for next NMI to end.

WaitNMIEnd:
LC0CC:  LDA NMIStatus           ;
LC0CE:  BNE +                   ;If nonzero, NMI has ended. Else keep waiting.
LC0D0:  BEQ WaitNMIEnd          ;

LC0D3:* JSR RandomNumbers       ;($C000)Update pseudo random numbers.
ReturnToMainLoop:
LC0D6:  JMP MainLoop            ;($C0BC)Jump to top of subroutine.

;-------------------------------------[ Non-Maskable Interrupt ]-------------------------------------

;The NMI is called 60 times a second by the VBlank signal from the PPU. When the
;NMI routine is called, the game should already be waiting for it in the main 
;loop routine in the WaitNMIEnd loop.  It is possible that the main loop routine
;will not be waiting as it is bogged down with excess calculations. This causes
;the game to slow down.

GoSoundEngine_Trampoline:
    JMP GoSoundEngine

NMI:
LC0D9:  PHP                             ;Save processor status, A, X and Y on stack.
LC0DA:  PHA                             ;Save A.
LC0DB:  TXA                             ;
LC0DC:  PHA                             ;Save X.
LC0DD:  TYA                             ;
LC0DE:  PHA                             ;Save Y.
LC0DF:  LDA #$00                        ;
LC0E1:  STA SPRAddress                  ;Sprite RAM address = 0.
LC0E4:  LDA #$02                        ;
LC0E6:  STA SPRDMAReg                   ;Transfer page 2 ($200-$2FF) to Sprite RAM.
LC0E9:  LDA NMIStatus                   ;
LC0EB:  BNE GoSoundEngine_Trampoline    ;Skip if the frame couldn't finish in time.
LC0ED:  LDA GameMode                    ;
LC0EF:  BEQ DoGamePlayPalWrite          ;Branch if mode=Play.
LC0F1:  JSR NMIScreenWrite              ;($9A07)Write end message on screen(If appropriate).

;--------------------------------[ Check and prepare palette write ]---------------------------------

.scope

	CheckPalWrite:
		lda TitleRoutine 
		cmp #$1D                    ;Is Game at ending sequence? If not, branch
		bcs DoEndGamePalWrite 

	DoGamePlayPalWrite:
		ldy PalDataPending 
		beq LC1F1                   ;Is palette data pending? If not, branch.

	    SetupPalWrite:
	    	dey                     ;Palette # = PalDataPending - 1.
	    	ldx PalPntrTbl_Lo,y     ;X = low byte of PPU data pointer.
	    	stx $00
            
	    	lda PalPntrTbl_Hi,y 
	    	sta $01                 ;A = high byte of PPU data pointer.

	    	lda #$00                ;Clear A.
	    	sta PalDataPending      ;Reset palette data pending byte.

	    	jsr ProcessPPUStr       ;($C30C)Write data string to PPU.
            jmp CheckPPUWrite 
            ; safe

    DoEndGamePalWrite:
    	jsr EndGamePalWrite     ;($9F54)Write palette data for ending.
		jmp CheckPPUWrite 
		; safe

	LC1F1:  
        lda GameMode 
	    beq CheckPPUWrite      		;Is game being played? If so, branch to exit.
	        lda TitleRoutine 
	        cmp #$15                ;Is intro playing? If not, branch.
	        bcs CheckPPUWrite 
	            jsr StarPalSwitch   ;($8AC7)Cycles palettes for intro stars twinkle.

.scend

CheckPPUWrite:
LC2CA:  LDA PPUDataPending 
LC2CC:  BEQ WritePPUCtrl        ;If zero no PPU data to write, branch to exit.

 CustomProcessPPUStr:
.scope
    ldy #$00                    ; start at the beginning
    beq _processPPUStr          ; branch always

    _PPUWrite:
        sta PPUAddress          ;Set high PPU address.

        lda PPUDataString+1,y 
        sta PPUAddress          ;Set low PPU address.

        lax PPUDataString+2,y   ;Get data byte containing rep length & RLE status.
        asl                     ;Carry Flag = PPU address increment (0 = 1, 1 = 32).

    _SetPPUInc:
        lda PPUCNT0ZP 
        ora #$04 
        bcs +                   ;PPU increment = 32 only if Carry Flag set,
            and #$FB            ;else PPU increment = 1.
*       sta PPUControl0 
        sta PPUCNT0ZP 

        txa                     ;Get data byte again.
        and #$3F                ;Keep lower 6 bits as loop counter.

        cmp #$1E
        beq _fast4
        cmp #$20
        beq _fast4

        ; Generic fallback for all other lengths.
        tax
        iny
        iny

    _slowLoop:
        iny
        lda PPUDataString,y
        sta PPUIOReg
        dex
        bne _slowLoop
        beq _afterPPULoop       ; Always: X == 0

    _fast4:                     ; Fast path for lengths $1E and $20.
        ldx #$08                ; Eight iterations
        iny
        iny
        cmp #$1E
        beq _lastTwo            ; $1E: skip first two writes

    _loop4:
        iny
        lda PPUDataString,y
        sta PPUIOReg

        iny
        lda PPUDataString,y
        sta PPUIOReg

    _lastTwo:
        iny
        lda PPUDataString,y
        sta PPUIOReg

        iny
        lda PPUDataString,y
        sta PPUIOReg

        dex
        bne _loop4

    _afterPPULoop:
        iny

    _processPPUStr:
        ldx PPUStatus
        lda PPUDataString,y
        bne _PPUWrite

            sta PPUStrIndex
            sta PPUDataString
            sta PPUDataPending
.scend

WritePPUCtrl:
    lda PPUCNT0ZP    
    sta PPUControl0 

    lda PPUCNT1ZP    
    sta PPUControl1 
    ;lda MirrorCntrl 
    
;PrepPPUMirror:
    lda MirrorCntrl         ;Load MirrorCntrl into A.
    jsr SetPPUMirror        ;($C4B6)Set mirroring through MMC1 chip.

LC0FD:
    jsr WriteScroll         ;($C29A)Update h/v scroll reg.

;----------------------------------------[Read joy pad status ]--------------------------------------

;The following routine reads joypad 1 and then joypad 2 Up + A buttons only

ReadJoyPads:
    ldx Joy1Status      ; Save previous player 1 status.

ReadOnePad:
    ldy #$01            ;These lines strobe the        
    sty CPUJoyPad1      ;joystick to enable the
    dey                 ;program to read the 
    sty CPUJoyPad1      ;buttons pressed.

    ldy #$08            ;Read all eight player 1 buttons.
ReadPadBit:
    lda CPUJoyPad1
    and #$03
    cmp #$01
    rol Joy1Status

    dey
    bne ReadPadBit

AfterAllPadBitsRead:
    txa 
    eor Joy1Status
    beq +                       ;Branch if no buttons changed.
        txa           
        and #$BF                ;Remove the previous status of the B button.
        tax 
        eor Joy1Status 
*   and Joy1Status              ;Save any button changes from the current frame
    sta Joy1Change              ;and the last frame to the joy change addresses.
    sta Joy1Retrig              ;Store any changed buttons in JoyRetrig address.

    ldy #$20 
    cpx Joy1Status              ;Checks to see if same buttons are being pressed this frame as last frame.
    bne +                       ;If none, branch.
        dec RetrigDelay1        ;Decrement RetrigDelay if same buttons pressed.
        bne ReadJoypad2 
            lda Joy1Status    
            sta Joy1Retrig      ;Once RetrigDelay=#$00, store buttons to retrigger.
            ldy #$08            
*   sty RetrigDelay1            ;Reset retrigger delay to #$20(32 frames)

; Because the 2nd controller only cares about if A + Up are pressed
; We don't need to check all of the buttons

ReadJoypad2:
    lda CPUJoyPad2          ; Check A
    and #$03 
    beq _StoreP2            ; store 0 if A isn't pressed

        lda CPUJoyPad2      ; Skip B
        lda CPUJoyPad2      ; Skip Select
        lda CPUJoyPad2      ; Skip Start
        lda CPUJoyPad2      ; Check Up
        and #$03

_StoreP2:
    sta Joy2Status          ; If A and Up are pressed, this won't be set to zero. That is all we care about

GoSoundEngine:
    ; START HACK
    ; Since NMI calls this. In the rare case that the graphics bank (Bank06) is loaded 
    ; this will point garbage data so just don't call the sound engine for this frame if that happens.
    lda CurrentBank
    cmp #GFXBank
    beq UpdateAge
    ; END HACK
LC103: jsr SoundEngineEntryPoint      ;($B3B4)Update music and SFX.

;----------------------------------------[ Update age ]----------------------------------------------

; This is the routine which keeps track of Samus' age. 
; It is called in the NMI. 
; Basically, this routine just increments a 24-bit variable every 256th frame.
; (Except it's not really 24-bit, because the lowest age byte overflows at $D0.)

UpdateAge:
    ldy GameMode 
    bne NMIEnd_WithYSetTo1                      ;Exit if at title/password screen.
        lda MainRoutine 
        cmp #mrtn_GameEngine                    ;Is game engine running?    mrtn_GameEngine == $03
        bne NMIEnd                              ;If not, don't update age.
            ldx FrameCount                      ;Only update age when FrameCount is zero
            bne NMIEnd                          ;(which is approx. every 4.266666666667 seconds).
                lda #$CF
                sec                             ;Minor Age = Minor Age + 1.
                isb SamusAgeLo                  ;Has Minor Age reached $D0?
                bcs NMIEnd                      ;If not, we're done.
                    stx SamusAgeLo              ;Else reset minor age.  Y == 0 here
                    inc SamusAgeMid 
                    bne NMIEnd                  ;Loop to update middle age and possibly major age.
                        inc SamusAgeHi 

NMIEnd: 
LC109:  INY                     ; NMI = finished. Sets Y == #$01 here
NMIEnd_WithYSetTo1:
LC10B:  STY NMIStatus           ;
LC10D:  PLA                     ;Restore Y.
LC10E:  TAY                     ;
LC10F:  PLA                     ;Restore X.
LC110:  TAX                     ;
LC111:  PLA                     ;restore A.
LC112:  PLP                     ;Restore processor status flags.
LC113:  RTI                     ;Return from NMI.

;----------------------------------------[ GoMainRoutine ]-------------------------------------------

;This is where the real code of each frame is executed.
;MainRoutine or TitleRoutine (Depending on the value of GameMode)
;is used as an index into a code pointer table, and this routine
;is executed.

GoMainRoutine:
LC114:  LDA GameMode            ;0 if game is running, 1 if at intro screen.
LC116:  BEQ MainGameplayRoutine ;Branch if mode=Play.
LC118:  JMP MainTitleRoutine    ;Jump to $8000, where a routine similar to the one
                                ;below is executed, only using TitleRoutine instead
                                ;of MainRoutine as index into a jump table.

MainGameplayRoutine:
LC11B:* LDA Joy1Change          ;
LC11D:  AND #BTN_START          ;Has START been pressed? BTN_START == $10
LC11F:  BEQ AfterPauseToggle    ;if not, execute current routine as normal.

PauseButtonPressed:
LC121:  LDX MainRoutine 
LC123:  CPX #mrtn_GameEngine    ;Is game engine running?
LC125:  BEQ SetPauseState       ;If yes, check for routine #5 (pause game).
LC127:  CPX #mrtn_PauseMode     ;Is game paused?
LC129:  BNE AfterPauseToggle    ;If not routine #5 either, don't care about START being pressed.
LC12B:  LDX #mrtn_GameEngine    ;Otherwise, switch to routine #3 (game engine).
LC12D:  BNE TogglePauseState    ;Branch always.
        ; safe

SetPauseState:
LC12F:* LDX #mrtn_PauseMode     ;Switch to pause routine.

TogglePauseState:
LC131:* STX MainRoutine         ;(MainRoutine = 5 if game paused, 3 if game engine running).
LC133:  LDA GamePaused 
LC135:  EOR #$01                ;Toggle game paused.
LC137:  STA GamePaused 

    ;Set PauseMusic SFX flag
    lda #MUS_PAUSE              ; MUS_PAUSE == $02
    ora NoiseSFXFlag 
    sta NoiseSFXFlag 

AfterPauseToggle:
*   ldx MainRoutine 
    cpx mrtn_GameEngine
    bne +
        jmp GameEngine                  ; This path is the one taken in the laggy routes. So give it a quick path
*   lda MainRoutineTable_LoBytes, x
    sta CodePtr
    lda MainRoutineTable_HiBytes, x
    sta CodePtr + 1
    jmp (CodePtr)

MainRoutineTable_HiBytes:
    .byte >AreaInit, >MoreInit, >SamusInit, >GameEngine, >GameOver, >PauseMode, >GoPassword, >IncrementRoutine, >SamusIntro, >WaitTimer
MainRoutineTable_LoBytes:
    .byte <AreaInit, <MoreInit, <SamusInit, <GameEngine, <GameOver, <PauseMode, <GoPassword, <IncrementRoutine, <SamusIntro, <WaitTimer

IncrementRoutine:
LC155:  inc MainRoutine         ;Increment to next routine in above table.
LC157:  rts                     ;

;-------------------------------------[ Clear name tables ]------------------------------------------

; Not worth optimizing
ClearNameTables:
LC158:  JSR ClearNameTable0     ;($C16D)Always clear name table 0 first.
LC15B:  LDA GameMode            ;
LC15D:  BEQ +                   ;Branch if mode = Play.
LC15F:  LDA TitleRoutine        ;
LC161:  CMP #$1D                ;If running the end game routine, clear
LC163:  BEQ ++                  ;name table 2, else clear name table 1.
LC165:* LDA #$02                ;Name table to clear + 1 (name table 1).
LC167:  BNE +++                 ;Branch always.
LC169:* LDA #$03                ;Name table to clear + 1 (name table 2).
LC16B:  BNE ++                  ;Branch always.

ClearNameTable0:
LC16D:* LDA #$01                ;Name table to clear + 1 (name table 0).
LC16F:* STA $01                 ;Stores name table to clear.
LC171:  LDA #$FF                ;
LC173:  STA $00                 ;Value to fill with.

ClearNameTable:
LC175:  LDX PPUStatus           ;Reset PPU address latch.
LC178:  LDA PPUCNT0ZP           ;
LC17A:  AND #$FB                ;PPU increment = 1.
LC17C:  STA PPUCNT0ZP           ;
LC17E:  STA PPUControl0         ;Store control bits in PPU.
LC181:  LDX $01                 ;
LC183:  DEX                     ;Name table = X - 1.
LC184:  LDA HiPPUTable,x        ;get high PPU address.  pointer table at $C19F.
LC187:  STA PPUAddress          ;
LC18A:  LDY #$00                ;Set PPU start address (High byte first).
LC18C:  STY PPUAddress          ;
LC18F:  LDX #$04                ;Prepare to loop 4 times.
LC193:  LDA $00                 ;Fill-value.
LC195:* STA PPUIOReg            ;
LC198:  DEY                     ;
LC199:  BNE -                   ;Loops until the desired name table is cleared.
LC19B:  DEX                     ;It also clears the associated attribute table.
LC19C:  BNE -                   ;
LC19E:  RTS                     ;

;-------------------------------------[ Erase all sprites ]------------------------------------------

.scope
EraseAllSprites:
LC1A3:
    LDY #$00
    LDA #$F4
    _loop: 
        STA $0200,y         ;Stores #$F0 in memory addresses $0200 thru $02FF.
        INY                 ; 
        BNE _loop           ;Loop while more sprite RAM to clear.
    LDA GameMode            ;
    BEQ Exit101             ;Exit subroutine if GameMode=Play(#$00)
    JMP DecSpriteYCoord     ;($988A)Find proper y coord of sprites.

Exit101:
LC1BB:  RTS                 ;Return used by subroutines above and below.

.scend
;---------------------------------------[ Remove intro sprites ]-------------------------------------

;The following routine is used in the Intro to remove the sparkle sprites and the crosshairs
;sprites every frame.  It does this by loading the sprite values with #$F4 which moves the 
;sprite to the bottom right of the screen and uses a blank graphic for the sprite.

RemIntroSprts:
LC1C4:  LDY #$5F                ;Prepare to clear RAM $0200-$025F
LC1C6:  LDA #$F4                ;
LC1C8:* STA $0200,y             ;
LC1CA:  DEY                     ;Loop unitl $200 thru $25F is filled with #$F4.
LC1CB:  BPL -                   ;
LC1CD:  LDA GameMode            ;
LC1CF:  BEQ Exit101             ; branch if mode = Play.
LC1D1:  JMP DecSpriteYCoord     ;($988A)Find proper y coord of sprites.

;-------------------------------------[ PPU writing routines ]---------------------------------------

;Checks if any data is waiting to be written to the PPU.
;RLE data is one tile that repeats several times in a row.  RLE-Repeat Last Entry

PPUWrite:
LC2E4:  STA PPUAddress          ;Set high PPU address.
LC2E7:  INY 
LC2E8:  LDA ($00),y 
LC2EA:  STA PPUAddress          ;Set low PPU address.
LC2ED:  INY 
LC2EE:  LDA ($00),y             ;Get data byte containing rep length & RLE status.
LC2F0:  ASL                     ;Carry Flag = PPU address increment (0 = 1, 1 = 32).

;In: CF = desired PPU address increment (0 = 1, 1 = 32).
;Out: PPU control #0 ($2000) updated accordingly.

SetPPUInc:
    TAX                     ;Preserve A.
    LDA PPUCNT0ZP 
    ORA #$04 
    BCS +                   ;PPU increment = 32 only if Carry Flag set,
        AND #$FB                ;else PPU increment = 1.
*   STA PPUControl0         ;
    STA PPUCNT0ZP           ;
    TXA                     ;Restore A.
    ASL                     ;Carry Flag = bit 6 of byte at ($00),y (1 = RLE).
    LDA ($00),y             ;Get data byte again.
    AND #$3F                ;Keep lower 6 bits as loop counter.
    TAX                     ;

    BCC NonRLE_LoopInit        ;If Carry Flag not set, the data is not RLE.

RLE_LoopInit:
    INY                    ;Data is RLE, move to data byte.
    LDA ($00),y            ;Load RLE byte once
    
RLE_Loop:
    STA PPUIOReg            ; write the repeated value
    DEX
    BNE RLE_Loop
    BEQ After_PPU_Loop

NonRLE_LoopInit:
NonRLE_Loop:
    INY                     ; advance to next data byte each iteration
    LDA ($00),y             ; get next byte
    STA PPUIOReg            ; write it
    DEX
    BNE NonRLE_Loop

After_PPU_Loop:             ;
    INY
    ;Add Y to pointer at $0000. 
    TYA                     ;
    CLC                     ;Add value stored in Y to lower address
    ADC $00                 ;byte stored in $00.
    STA $00                 ;
    BCS Inc_01_and_branch_to_ProcessPPUStr 

;Write data string at ($00) to PPU.

ProcessPPUStr:
    LDX PPUStatus           ;Reset PPU address flip/flop.
    LDY #$00                ;
    LDA ($00),y             ;
    BNE PPUWrite            ;If A is non-zero, PPU data string follows,

WriteScroll:                ;  Write to scroll registers
    LDA PPUStatus           ; Reset scroll register flip/flop

    LDA ScrollX             ;
    STA PPUScroll           ;

    LDA ScrollY             ; X and Y scroll offsets are loaded serially.
    STA PPUScroll           ;

    RTS                     ;

PrepPPUProcess:
    STX $00                 ;Lower byte of pointer to PPU string.
    STY $01                 ;Upper byte of pointer to PPU string.
    BNE ProcessPPUStr       ;Branch always ($C30C)Write data string to PPU.
    ; Safe

Inc_01_and_branch_to_ProcessPPUStr:
    INC $01
    bne ProcessPPUStr       ; branch always
    ; Safe

;Erase blasted tile on nametable.  Each screen is 16 tiles across and 15 tiles down.
EraseTile:
LC328:  LDY #$01                ;
LC32A:  STY PPUDataPending      ;data pending = YES.
LC32C:  DEY                     ;
LC32D:  LAX ($02),y             ;
LC32F:  AND #$0F                ;
LC331:  STA $05                 ;# of tiles horizontally.
LC333:  lda Div16Table, x
LC338:  STA $04                 ;# of tiles vertically.
LC33A:  LDX PPUStrIndex         ;
LC33D:* LDA $01                 ;
LC33F:  JSR WritePPUByte        ;($C36B)write PPU high address to $07A1,PPUStrIndex.
LC342:  LDA $00                 ;
LC344:  JSR WritePPUByte        ;($C36B)write PPU low address to $07A1,PPUStrIndex.
LC347:  LDA $05                 ;data length.
LC349:  STA $06                 ;
LC34B:  JSR WritePPUByte        ;($C36B)write PPU string length to $07A1,PPUStrIndex.
LC34E:* INY                     ;
LC34F:  LDA ($02),y             ;Get new tile to replace old tile.
LC351:  JSR WritePPUByte        ;($C36B)Write it to $07A1,PPUStrIndex, inc x.
LC354:  DEC $06                 ;
LC356:  BNE -                   ;Branch if more horizontal tiles to replace.
LC358:  STX PPUStrIndex         ;
LC35B:  STY $06                 ;
LC35D:  lda #$20                    ;
        clc                         ;Add value stored in Y to lower address
        adc $00                     ;byte stored in $00.
        sta $00                     ;
        bcc LC364                   ;Increment $01(upper address byte) if carry
            INC $01
LC364:  DEC $04                 ;
LC366:  BNE --                  ;Branch if more lines need to be changed on name table.
        lda #$00           
        sta PPUDataString,x
        rts

WritePPUByte:
LC36B:  STA PPUDataString,x     ;Store data byte at end of PPUDataString.

NextPPUByte:
LC36E:  INX                     ;PPUDataString has increased in size by 1 byte.
LC36F:  CPX #PPUMaxSize         ;PPU byte writer can only write a maximum of #$4F bytes
LC371:  BCC +                   ;If PPU string not full, branch to get more data.
LC373:  LDX PPUStrIndex         ;

EndPPUString:
LC376:  LDA #$00                ;If PPU string is already full, or all PPU bytes loaded,
LC378:  STA PPUDataString,x     ;add #$00 as last byte to the PPU byte string.
LC37B:  PLA                     ;
LC37C:  PLA                     ;Remove last return address from stack and jump out of
LC37D:* RTS                     ;PPU writing routines.

SeparateControlBits:
LC3C6:  STA $04                 ;Store current byte
SeparateControlBitsWithoutStoring04:
LC3C8:  AND #$BF                ;
LC3CA:  STA PPUDataString,x     ;Remove RLE bit and save control bit in PPUDataString.
LC3CD:  AND #$3F                ;
LC3CF:  STA $05                 ;Extract counter bits and save them for use above.
LC3D1:  JMP NextPPUByte         ;($C36E)

EraseTile2x2Fast:
    ldy #$01
    sty PPUDataPending

    ldx PPUStrIndex

    ; First row
    lda $01
    sta PPUDataString,x

    lda $00
    sta PPUDataString+1,x

    lda #$02
    sta PPUDataString+2,x

    lda ($02),y             ; Y == #$01
    sta PPUDataString+3,x

    iny                     ; Y == #$02
    lda ($02),y
    sta PPUDataString+4,x

    ; X += 5
    txa
    sbx #$FB

    ; Advance PPU address one row
    lda $00
    clc
    adc #$20
    ;sta $00
    bcc +
        inc $01

    ; Second row
*   sta PPUDataString+1,x   ; A == $00 + #20 here

    lda $01
    sta PPUDataString,x

    lda #$02
    sta PPUDataString+2,x

    iny
    lda ($02),y
    sta PPUDataString+3,x

    iny
    lda ($02),y
    sta PPUDataString+4,x

    ; X += 5
    txa
    sbx #$FB

    stx PPUStrIndex

    anc #$00                ; lda #$00 + clc
    sta PPUDataString,x
    rts

;----------------------------------------[ Math routines ]-------------------------------------------

; Thanks Chat GPT
; 33 - 39 cycles down from the original metroid's 65 - 80 cycles
; Subtracts A from $03 and returns it in A.

; Clobbers Y 
; Does not clobber X
Base10Subtract:
    sta $01 

    lda $03                 
    sbc $01                 
    tay 

    eor $03
    eor $01
    and #$10
    beq Base10SubtractNoLowBorrow

    lda IdentityTable - $06, y   
    bcc Base10SubtractUnderflow
        rts

Base10SubtractNoLowBorrow:
    tya                         ; Raw result needs no low-digit correction
    bcs Base10SubtractExit

    Base10SubtractUnderflow:
        adc #$A0                ; C=0 here; correct whole-byte BCD underflow
        clc                     ; Return borrow to next BCD byte

Base10SubtractExit:
    rts

;---------------------------[ NMI and PPU control routines ]--------------------------------

ScreenOff:
LC439:  LDA PPUCNT1ZP           ;
LC43B:  AND #$E7                ; BG & SPR visibility = off

WriteAndWait:
LC43D: STA PPUCNT1ZP           ;Update value to be loaded into PPU control register.

; Wait for the NMI to end.

WaitNMIPass:
LC434:  LDA #$00                ;Clear NMI byte to indicate the game is
LC436:  STA NMIStatus           ;currently running NMI routines.

WaitNMIPassLoop:
LC442:  LDA NMIStatus            ;
LC444:  BEQ WaitNMIPassLoop     ; Wait for NMI to end before continuing.
LC446:  RTS                     ;

ScreenOn:
LC447:  LDA PPUCNT1ZP           ;
LC449:  ORA #$1E                ;BG & SPR visibility = on
LC44B:  BNE WriteAndWait         ;Branch always

;Turn off both screen and NMI.

ScreenNmiOff:
LC45D:  LDA PPUCNT1ZP           ;
LC45F:  AND #$E7                ;BG & SPR visibility = off
LC461:  JSR WriteAndWait        ;($C43D)Wait for end of NMI.
LC464:  LDA PPUCNT0ZP           ;Prepare to turn off NMI in PPU.
LC466:  AND #$7F                ;NMI = off
LC468:  STA PPUCNT0ZP           ;
LC46A:  STA PPUControl0         ;Actually load PPU register with NMI off value.
ExitSub:
LC46D:  RTS                     ;

VBOffAndHorzWr: 
LC47D:  LDA PPUCNT0ZP           ;
LC47F:  AND #$7B                ;Horizontal write, disable VBlank. 
LC481:* STA PPUControl0         ;Save new values in the PPU control register
LC484:  STA PPUCNT0ZP           ;and PPU status byte.
LC486:  RTS                     ;

NmiOn:
LC487:* LDA PPUStatus           ;
LC48A:  AND #$80                ;Wait for end of VBlank.
LC48C:  BNE -                   ;
LC48E:  LDA PPUCNT0ZP           ;
LC490:  ORA #$80                ;Enable VBlank interrupts.
LC492:  BNE --                  ;Branch always.
        ; Safe

;--------------------------------------[ Timer routines ]--------------------------------------------

;The following routines set the timer and decrement it. The timer is set after Samus dies and
;before the GAME OVER message is dispayed.  The timer is also set while the item pickup music
;is playing.

WaitTimer:
    lda Timer2                      ;Exit if timer hasn't hit zero yet
    bne ExitSub 
        lda NextRoutine             ;Set GameOver as next routine.
        cmp #mrtn_GameOver          ; mrtn_GameOver = $04
        beq SetMainRoutine          ;Set GoPassword as main routine.
            cmp #mrtn_GoPassword    ; mrtn_GoPassword = $06
            beq SetMainRoutine 
                jsr StartMusic      ;($D92C)Assume power up was picked up and GameEngine
                lda NextRoutine     ;is next routine. Start area music before exiting.

SetMainRoutine:
    sta MainRoutine         ;Set next routine to run.
*   rts 

;-----------------------------------[ PPU mirroring routines ]---------------------------------------

;PrepVertMirror:
;LC4B2:  NOP                     ;
;LC4B3:  NOP                     ;Prepare to set PPU for vertical mirroring (again).
;LC4B4:  LDA #$47                ;

SetPPUMirror:
LC4B6:  LSR                     ;
LC4B7:  LSR                     ;Move bit 3 to bit 0 position.
;LC4B8:  LSR                     ;
;LC4B9:  AND #$01                ;Remove all other bits.
LC4B9:  asr #$03
LC4BB:  STA $00                 ;Store at address $00.
LC4BD:  LDA MMCReg0Cntrl        ;
LC4BF:  AND #$FE                ;Load MMCReg0Cntrl and remove bit 0.
LC4C1:  ORA $00                 ;Replace bit 0 with stored bit at $00.
LC4C3:  STA MMCReg0Cntrl        ;
LC4C5:  STA MMC1Reg0            ;
LC4C8:  LSR                     ;
LC4C9:  STA MMC1Reg0            ;
LC4Cc:  LSR                     ;
LC4CD:  STA MMC1Reg0            ;
LC4D0:  LSR                     ;Load new configuration data serially
LC4D1:  STA MMC1Reg0            ;into MMC1Reg0.
LC4D4:  LSR                     ;
LC4D5:  STA MMC1Reg0            ;
Exit27:
LC4D8:  RTS                     ;

;-----------------------------[ Switch bank and init bank routines ]---------------------------------

;This is how the bank switching works... Every frame, the routine below
;is executed. First, it checks the value of SwitchPending. If it is zero,
;the routine will simply exit. If it is non-zero, it means that a bank
;switch has been issued, and must be performed. SwitchPending then contains
;the bank to switch to, plus one.

CheckSwitch:
LC4DE:  LDY SwitchPending       ;
LC4E0:  BEQ Exit27     ;Exit if zero(no bank switch issued). else Y contains bank#+1.

SwitchOK:
    LDA #$00                ;Reset(so that the bank switch won't be performed
    STA InTourianBank       ;Set this to zero by default, updates to one in the tourian init
    STA SwitchPending       ;every succeeding frame too).
    DEY                     ;Y now contains the bank to switch to.
    STY CurrentBank         ;

LC4E2:  
    JSR ROMSwitch            ;($C4E8)Perform bank switch.

;Calls the proper routine according to the bank number in A.
GoBankInit:
    LDA GoBankTable_LoBytes, y
    STA CodePtr
    LDA GoBankTable_HiBytes, y
    STA CodePtr + 1
    JMP (CodePtr)

GoBankTable_HiBytes:
    .byte >InitBank0, >InitBank1, >InitBank2, >Bank03_Init, >InitBank4, >Bank05_Init
GoBankTable_LoBytes:
    .byte <InitBank0, <InitBank1, <InitBank2, <Bank03_Init, <InitBank4, <Bank05_Init

;Title screen memory page.

InitBank0:
LC533:  STY GamePaused          ;Ensure game is not paused.
LC535:  INY                     ;Y=1.
LC536:  STY GameMode            ;Game is at title routines.
LC538:  JSR ScreenNmiOff        ;($C45D)Waits for NMI to end then turns it off.
LC53B:  JSR CopyMap             ;($A93E)Copy game map from ROM to cartridge RAM $7000-$73FF
LC53E:  JSR ClearNameTables     ;($C158)Erase name table data.

LC541:  LDY #$A0                ;
LC543:* LDA IntroStarsData-1, y             ;
LC546:  STA $6DFF,y             ;Loads sprite info for stars into RAM $6E00 thru 6E9F.
LC549:  DEY                     ;
LC54A:  BNE -                   ;

LC54C:  JSR InitTitleGFX        ;($C5D7)Load title GFX.
LC54F:  JMP NmiOn               ;($C487)Turn on VBlank interrupts.

;Brinstar memory page.

InitBank1:
    lda #$00                ; X == A == 0
    sta GameMode            ;GameMode = play.
    jsr ScreenNmiOff        ;($C45D)Disable screen and Vblank.

    lda MainRoutine         ;
    cmp #$03                ;Is game engine running? if so, branch.
    beq InitBank1_RomSwitch ;Else do some housekeeping first.
        lda #$00 
        sta MainRoutine         ;Run InitArea routine next.
        sta InArea              ;Start in Brinstar.
        sta GamePaused          ;Make sure game is not paused.

        sta MiniBossKillDly 
        sta PowerUpDelay 

        sta EndTimerLo 
        sta EndTimerHi 

        sta EscapeTimerNameTable 
        sta EscapeTimerVisible 

        ldx #$A1
        ClearRAM_33_DF:
        *   sta $32,x               ;Clear RAM addresses $33 through $DF.
            dex 
            bne -                   ;Loop until all desired addresses are cleared.

InitBank1_RomSwitch:
    lda #$01
    jsr MMCWriteReg3 

    ldy #[$03 * 7 + 6] 
    jsr LoadGFX

    ldy #[$04 * 7 + 6]
    jsr LoadGFX

    ldy #[$05 * 7 + 6]
    jsr LoadGFX
    
    ldy #[$06 * 7 + 6]
    jsr LoadGFX

    ldy #[$1D * 7 + 6]
    jsr LoadGFX

    ldy #[$1E * 7 + 6]
    jsr LoadGFX

    jsr LoadEntry_19_and_16_GFX
    jmp NmiOn                           ;($C487)Turn on VBlank interrupts.
    ; safe

; entry 19 and 16 are common in LoadSamusGFX
LoadEntry_19_and_16_GFX:
    LDY #[$19 * 7 + 6]
    JSR LoadGFX             ;($C7AB)Load pattern table GFX.
    JMP LoadSolidTileGFX
    ; safe

InitEndGFX:
LC5D0:  LDA #$01                ;
LC5D2:  STA GameMode            ;Game is at title/end game.

LC6C2:  LDY #[$01 * 7 + 6]      ;Y = 1 here. Entry 1 in GFXInfo table.
LC6C4:  JSR LoadGFX             ;($C7AB)Load pattern table GFX.
LC6C7:  LDY #[$02 * 7 + 6]      ;Entry 2 in GFXInfo table.
        JSR LoadGFX             ;($C7AB)Load pattern table GFX.
        JMP LoadEntry_19_and_16_GFX
        ; safe

InitTitleGFX:
LC5D7:  ldy #[$15 * 7 + 6]     ;Entry 21 in GFXInfo table.
LC5D9:  jsr LoadGFX            ;($C7AB)Load pattern table GFX.

LoadSamusGFX:
    ldy #[$00 * 7 + 6] 
    jsr LoadGFX        

    lda JustInBailey
    beq AfterLoadingJustinBaileyGraphics
        ldy #[$1B * 7 + 6] 
        jsr LoadGFX  

AfterLoadingJustinBaileyGraphics:
    ldy #[$14 * 7 + 6] 
    jsr LoadGFX  

    ldy #[$17 * 7 + 6] ;Entry 23 in GFXInfo table.
    jsr LoadGFX  

    ldy #[$18 * 7 + 6] 
    jsr LoadGFX  

    jmp LoadEntry_19_and_16_GFX
    ; safe

InitGFX7:
    ldy #[$17 * 7 + 6] ;Entry 23 in GFXInfo table.
    jsr LoadGFX  

LoadSolidTileGFX:
    ldy #[$16 * 7 + 6] ;Entry 22 in GFXInfo table.

;--------------------------------[ Pattern table loading routines ]---------------------------------

;Y contains the GFX header to fetch from the table above, GFXInfo.

LoadGFX:

; Deleting out all of this slow, deterministic complication, and just passing in the offset as Y
; All this code did was Y = Y * 7 + 6

;LC7AB:  lda #$FF                ;
;LC7AD:* clc                     ;Every time y decrements, the entry into the table
;LC7AE:  adc #$07                ;is increased by 7.  When y is less than 0, A points
;LC7B0:  dey                     ;to the last byte of the entry in the table.
;LC7B1:  bpl -                   ;
;
;LC7B3:  tay                     ;Transfer offset into table to Y.

LC7B4:  ldx #$06                ;
LC7B6:* lda GFXInfo,y           ;
LC7B9:  sta $00,x               ;Copy entries from GFXInfo to $00-$06.
LC7BB:  dey                     ;
LC7BC:  dex                     ;
LC7BD:  bpl -                   ;

;LC7BF:  lda $00                ;ROM bank containing the GFX data.
; A == Whatever was saved to memory address $00
LC7C1:  jsr MMCWriteReg3        ;($C4EF)Switch to that bank.
LC7C4:  lda PPUCNT0ZP           ;
LC7C6:  and #$FB                ;
LC7C8:  sta PPUCNT0ZP           ;Set the PPU to increment by 1.
LC7CA:  sta PPUControl0         ;

;Writes tile data from ROM to VRAM, according to the gfx header data
;contained in $00-$06.

ldy #$00                        ;Set offset for GFX data to 0.

CopyGFXBlock:
LC7D5:  ldx $05 
LC7D7:  bne GFXCopyLoop         ;If $05 is #$00, decrement $06 before beginning.
            dec $06 

GFXCopyLoop:
LC7DB:  lda $04 
LC7DD:  sta PPUAddress          ;Set PPU to proper address for GFX block write.
LC7E0:  lda $03 
LC7E2:  sta PPUAddress 

GFXCopyByte:
LC7E7:  lda ($01),y 
LC7E9:  sta PPUIOReg            ;Copy GFX data byte from ROM to Pattern table.
LC7EC:  dex                     ;Decrement low byte of data length.
LC7EE:  bne GFXCopyNext         ;Branch if high byte does not need decrementing.
            lda $06 
            beq GFXCopyLoopEnd  ;If copying complete, branch to exit.
                dec $06         ;Decrement when low byte has reached 0.

GFXCopyNext:
LC7F6:  iny                     ;Increment to next byte to copy.
LC7F7:  bne GFXCopyByte         
            inc $02             ;After 256 bytes loaded, increment upper bits of
            inc $04             ;Source and destination addresses.
            bne GFXCopyLoop     ;branch always
            ; safe

GFXCopyLoopEnd:
LC7D0:  ldy CurrentBank 

ROMSwitch:
    TYA  
MMCWriteReg3:
    STA MMC1Reg3            ;Write bit 0 of ROM bank #.
    LSR                     ;
    STA MMC1Reg3            ;Write bit 1 of ROM bank #.
    LSR                     ;
    STA MMC1Reg3            ;Write bit 2 of ROM bank #.
    LSR                     ;
    STA MMC1Reg3            ;Write bit 3 of ROM bank #.
    LSR                     ;
    STA MMC1Reg3            ;Write bit 4 of ROM bank #.
MMCWriteRegExit:
    RTS 

;-------------------------------------------[ AreaInit ]---------------------------------------------

AreaInit:
LC803:  stx ScrollX             ;Clear ScrollX. X == #$00 here
LC805:  stx ScrollY             ;Clear ScrollY.
LC807:  lda PPUCNT0ZP           ;   
LC809:  and #$FC                ;Sets nametable address = $2000.
LC80B:  sta PPUCNT0ZP           ;
LC80D:  inc MainRoutine         ;Increment MainRoutine to MoreInit. Set MainRoutine = $01
;LC80F:  lda Joy1Status          ;
;LC811:  and #$C0                ;Stores status of both the A and B buttons.
;LC813:  sta ABStatus            ;Appears to never be accessed.
LC815:  jsr EraseAllSprites     ;($C1A3)Clear all sprite info.
LC818:  lda #$10                ;Prepare to load Brinstar memory page.
LC81A:  jsr IsEngineRunning     ;($CA18)Check to see if ok to switch lower memory page.

;------------------------------------------[ MoreInit ]---------------------------------------------
MoreInit:
LC81D:  ldy #$01                ;
LC81F:  sty PalDataPending      ;Palette data pending = yes.
LC821:  lxa #$00                ; A and X = 0
LC829:  stx DoorStatus          ;Samus not in door.
LC82B:  stx SamusDoorData       ;Samus is not inside a door.
LC82D:  stx UpdtngPrjctl        ;No projectiles need to be updated.
        sta SamusObjAction
        sta MissileToggle

LC830:* cpx #$65                ;Check to see if more RAM to clear in $7A thru $DE.
LC832:  bcs +                   ;
LC834:  sta $7A,x               ;Clear RAM $7A thru $DE.
LC836:* cpx #$FF                ;Check to see if more RAM to clear in $300 thru $3FE.
LC838:  bcs +                   ;
LC83A:  sta ObjAction,x         ;Clear RAM $300 thru $3FE.
LC83D:* inx                     ;
LC83E:  bne ---                 ;Loop until all required RAM is cleared.

LC840:  jsr ScreenOff           ;($C439)Turn off Background and visibility.
LC843:  jsr ClearNameTables     ;($C158)Clear screen data.
LC846:  jsr EraseAllSprites     ;($C1A3)Erase all sprites from sprite RAM.
LC849:  jsr DestroyEnemies      ;($C8BB)

    jsr CacheMissileGraphics 

    stx DoorOnNameTable3        ;Clear data about doors on the name tables.
    stx DoorOnNameTable0 

    lda StartingMapX            ;Get Samus start x pos on map.
    sta MapPosX 

    lda StartingMapY            ;Get Samus start y pos on map.
    sta MapPosY 

    lda StartingPalette         ;Get ??? Something to do with palette switch
    sta PalToggle 

    jsr GetRoomNum          ;($E720)Put room number at current map pos in $5A.
*   jsr SetupRoom           ;($EA2B)
    ldy RoomNumber          ;load room number
    iny
    bne -

    lda PPUCNT0ZP
    and #$FB                ; PPU increment = 1
    sta PPUCNT0ZP
    sta PPUControl0

    ldy PPUStatus           ; reset PPU addr flip/flop

; Copy room RAM #0 ($6000) to PPU Name Table #0 ($2000)

    ldy #$20
    sty PPUAddress
    ldy #$00
    sty PPUAddress

    ldx #$04    ; prepare to write 4 pages
*   lda (CartRAMPtr),y
    sta PPUIOReg
    iny

    bne -
    inc CartRAMPtrUB
    dex
    bne -

    stx $91                 ; X == 0
    inx                     ; X == 1
    stx PalDataPending
    inx                     ; X == 2
    stx ScrollDir           ; Set initial scroll direction as left.
    stx MainRoutine         ; SamusInit is next routine to run.
    jmp ScreenOn
    ; safe

; DestroyEnemies
; ==============

DestroyEnemies:
LC8BB:  
    lda #$00

    ; x == $20 down to $1
    ; Spinner Variables == $0110 -> $012F
    ldx #$20
*   sta [$0110 - $01], x
    dex
    bne -

    ; x == $00 to $FF
    ; Standard Enemy Data == $6AF4 -> $6BF3
*   sta EnStatus + $00, x
    sta EnStatus + $40, x
    sta EnStatus + $80, x
    sta EnStatus + $C0, x
    inx
    cpx #$40
    bne -

    sta MetroidOnSamus      ;Samus had no Metroid stuck to her.
    lda InTourianBank
    beq Exit106
        ; Previously Bank03_LA315
        ldy #$05
	    lda #$00
	*   sta MetroidDataRam + $08,Y
        dey 
        bpl -
    
    Exit106:
        rts

; SamusInit
; =========
; Code that sets up Samus, when the game is first started.

SamusInit:
    lda #mrtn_SamusIntro    ; mrtn_SamusIntro == $08
    sta MainRoutine         ;SamusIntro will be executed next frame.

    lda #$2C                ;440 frames to fade in Samus(7.3 seconds).
    sta Timer2 

IntroMusic_Inline:
    lda #MUS_FADE_IN            ; #MUS_FADE_IN == #$80
    sta SamusObjectX            ;Samus' initial horizontal position == #$80

    ora MultiSFXFlag
    sta MultiSFXFlag

    ldy #sa_FadeIn0             ; #sa_FadeIn0 == #$20
    sty SamusObjAction          ;Set Samus status as fading onto screen.

    ldx #$00 
    stx HealthLo                ;Starting health is 30 (This is just the low bit)
    stx SamusBlinkFrames 
    stx SamusObjectHi           ;Everywhere the game can start will load Samus' nametable to 0

    dex                         ;X = $FF
    stx PipeEnemyStatus   
    stx PipeEnemyStatus_2 
    stx PipeEnemyStatus_3 
    stx PipeEnemyStatus_4 
    stx EndTimerLo              ;Set end timer bytes to #$FF as
    stx EndTimerHi              ;escape timer not currently active.
    stx RinkaSpawnerType 
    stx RinkaSpawnerType_2 

    lda #$B0                    ;Starting position is $B0 in Brinstar only.
    sta SamusObjectY

    ldy #$27

    lda InArea
    and #$0F
    beq +                       ;Branch if Samus starting in Brinstar.

        lda #$6E                ;If not in Brinstar the 
        sta SamusObjectY 

        lsr ScrollDir           ;If not in Brinstar, change scroll direction from left
        ldy #$2F                ;to down. and set PPU for horizontal mirroring.
*   sty MirrorCntrl 
    sty MaxMissilePickup
    sty MaxEnergyPickup

    lda #$03                    ;set to 30 units.
    sta HealthHi 
Exit25:
    rts 

;------------------------------------[ Main game engine ]--------------------------------------------

GameEngine:

.scope
    HandleDoorScrolls:

        ldx DoorStatus
        beq _skip
            jsr ScrollDoor
            ldx DoorStatus
            jsr ScrollDoor
        _skip:

.scend

; ===== HANDLE the debug NARPASSWORD =====

    HandleNarPassword:
        ldx NARPASSWORD 
        beq UpdateWorld 
            lda #$03                    ;The following code is only accessed if 
            sta HealthHi                ;NARPASSWORD has been entered at the 

            lda #$FF                    ;password screen. Gives you new health,
            sta SamusGear               ;missiles and every power-up every frame.

            lda #$05 
            jsr UpdateMissileCount 

; ===== THE REAL GUTS OF THE GAME ENGINE! =====

UpdateWorld:
        ldx #$00
UpdateWorldWithXSetToZero:
LCB2B:  stx SpritePagePos

.scope
    UpdateEnemies:
        ldy EnStatus + $50
        beq +
            ldx #$50
            jsr DoOneEnemy 

    *   ldy EnStatus + $40
        beq +
            ldx #$40
            jsr DoOneEnemy 

    *   ldy EnStatus + $30
        beq +
            ldx #$30
            jsr DoOneEnemy 

    *   ldy EnStatus + $20
        beq +
            ldx #$20
            jsr DoOneEnemy 

    *   ldy EnStatus + $10
        beq +
            ldx #$10
            jsr DoOneEnemy 

    *   ldy EnStatus + $00
        beq _end
            ldx #$00
            jsr DoOneEnemy 
    _end:

.scend 

UpdateProjectiles:

.scope
    ldy ObjAction + $D0
    beq _skip1
        ldx #$D0
        jsr DoOneProjectile
    _skip1:

    ldy ObjAction + $E0
    beq _skip2
        ldx #$E0
        jsr DoOneProjectile
    _skip2:

    ldy ObjAction + $F0
    beq _skip3
        ldx #$F0
        jsr DoOneProjectile
    _skip3:
.scend


;--------------------------------------[ Update Samus ]----------------------------------------------

    UpdateSamus:
        ldx #$00                ;Samus data is located at index #$00.
        stx PageIndex 
        inx                     ;x=1.
        stx IsSamus             ;Indicate Samus is the object being updated.
        jsr GoSamusHandler      ;($CC1A)Find proper Samus handler routine.
        dec IsSamus             ;Update of Samus complete.

;-------------------------------------- [ Area Routine ] ----------------------------------------------

.scope
    HandleAreaRoutine:
        lda InTourianBank
        beq _skip   
            jsr Bank03_Area_Routine 
    _skip:
.scend

.scope
    HandleUpdateElevatorRoutine:
        ldy ObjAction + $20
        beq _skip
            jsr UpdateElevator                  ;($D7B3)Display of elevators.
    _skip:
.scend

.scope
    HandleUpdateStatuesRoutine:
        ldy ObjAction + $60
        beq _skip                               ;Skip if no statue present
            jsr UpdateStatues                   ;($D9D4)Display of Ridley & Kraid statues.
    _skip:
.scend

.scope
    UpdateEnemyDestruction:

        lda EnStatus + $C0
        ora EnStatus + $C8
        ora EnStatus + $D0
        ora EnStatus + $D8
        beq _end                ; Check all the slots and bail out early if there are no enemies to destroy

        ldx #$C0
        _loop:
            lda EnStatus, x
            beq _next

            DoDestroyOneEnemy:
                stx PageIndex
                dec EnCounter,x
                bne ++
                    lda #$0C
                    sta EnCounter,x

                    dec $0407,x
                    bmi +
                        bne ++
            *   jsr KillObject          ;($FA18)Free enemy data slot.
            *   lda EnCounter,x
                cmp #$09
                bne +
                    lda $0407,x
                    asl
                    tay
                    lda Table16,y
                    sta $04

                    lda Table16+1,y
                    sta $05

                    jsr LFA41

            *   lda #$80
                sta ObjectCntrl

                lda #$03
                jsr LF97E

                ldx PageIndex
        _next:
            txa
            sbx #$F8
            cpx #$E0
            bne _loop
        _end:
.scend

.scope
    UpdateMellowMemu:
        lda $6BE4
        beq AfterUpdateMellowMemu

            lda $6BE9
            cmp MemuByte
            beq _DoMellowMemuUpdate
                lda #$00
                sta EnStatus + $F0
                beq AfterUpdateMellowMemu     ; branch always
                ; safe

        _DoMellowMemuUpdate:
            lda #$03
            ldx #$F0
            stx PageIndex
            jsr UpdateEnemyAnimWithPreloadedPageIndex

        lda RandomNumber1
        sta $8A                 ; Shared hover seed, consumed in descending slot order.
         
        ldx #$18
        _loop:
            lda MemuStatus, x
            beq _next
                stx $D7     ; Keep track of which memu with a scratch var
                jsr ChooseMemuRoutine
                ldx $D7
                lda MemuProp6, x
                and #$F8 
                sta MemuProp6, x
        _next:
            txa
            sbx #$08
            bpl _loop
    AfterUpdateMellowMemu:
.scend

.scope
    UpdateEnvironmentalEnemies:

    lda EnStatus + $B0
    ora EnStatus + $A0
    ora EnStatus + $90
    ora EnStatus + $80
    ora EnStatus + $70
    ora EnStatus + $60
    beq _end

    ldx #$B0

    ; goes through $B0, $A0, $90, $80, $70, $60
    _loop:
        stx PageIndex
        lda $0405,x
        and #$02
        bne _check_enemy_status 
            sta EnStatus,x
            beq _skip
    _check_enemy_status:
        ldy EnStatus,x
        beq _skip
            jsr DoOneEnvironmentalEnemyUpdate
    _skip:
        lax PageIndex
        sbx #$10
        cpx #$50
        bne _loop
    _end:

.scend

.scope

; destruction of green spinners
UpdateSpinnerDestruction:
    
    lda SpinnerStatus + $00
    ora SpinnerStatus + $08
    ora SpinnerStatus + $10
    ora SpinnerStatus + $18
    beq _end

    ldx #$18
    _loop:
        lda SpinnerStatus, x
        beq _next
            stx $D7

        DoOneSpinnerDestruction:
            dec SpinnerStatus,x
            txa
            lsr                     ; added another lsr here because I needed to make the offset 8
            lsr                     ; in order to get spinnerstatus into ZP $B4
            tay

        lda Table17+1,y
        sta $05

        lda SpinnerYPos,x
        sta $08

        lda SpinnerXPos,x
        sta $09

        lda SpinnerNameTbl,x
        sta $0B

        lda Table17,y
        jsr UpdateObjectLocationWithVerticalSpeedInA
        bcc +

            lda #$40
            sta PageIndex

            lda $08
            sta SpinnerYPos,x
            sta ObjectY + $40

            lda $09
            sta SpinnerXPos,x
            sta ObjectX + $40

            lda $0B
            and #$01
            sta SpinnerNameTbl,x
            sta ObjectHi + $40

            lda #$5A
            sta PowerUpAnimFrame        ;Save index to find object animation.

            jsr DrawFrame

            lda SamusBlinkFrames
            bne _loadLoopIndex
                ldx #$40
                jsr IsSamusTouchingObjectX      ;($DC7F)
                bcs _loadLoopIndex
                    jsr IsScrewAttackActive     ;($CD9C)Check if screw attack active.
                    bcc _loadLoopIndex
                        jsr LF311
                        jsr SubtractHealth      ;($CE92)
                        jmp _loadLoopIndex

    *   lda #$00
        sta SpinnerStatus,x
    
    _loadLoopIndex:
        ldx $D7
    _next:
        txa
        sbx #$08
        bpl _loop
    _end:
.scend

.scope
HandleSamusEnterDoor:
    lda DoorStatus              ;The code determines if Samus has entered a door if the-->
    bne _skip                   ;door status is 0, but door data information has been-->
    ldy SamusDoorData           ;written. If both conditions are met, Samus has just-->
    beq _skip                   ;entered a door.
        jsr SamusEnterDoor      ;($8B13)Check if Samus entered a door.
    _skip:
.scend

.scope
    lda ObjAction + $B0
    ora ObjAction + $A0
    ora ObjAction + $90
    ora ObjAction + $80
    beq _skip
        jsr DoorHandler         ; display of doors
    _skip:
.scend

.scope
; Loop runs for:
; #$C0, #$B0, #$A0, #$90, #$80, #$70, #$60, #$50, #$40, #$30, #$20, #$10, #$00

UpdateTiles:
    lda TileRoutine + $00
    ora TileRoutine + $10
    ora TileRoutine + $20
    ora TileRoutine + $30
    ora TileRoutine + $40
    ora TileRoutine + $50
    ora TileRoutine + $60
    ora TileRoutine + $70
    ora TileRoutine + $80
    ora TileRoutine + $90
    ora TileRoutine + $A0
    ora TileRoutine + $B0
    ora TileRoutine + $C0
    beq _skip

    ldx #$D0
    txa
_loop:
*   sbx #$10
    lda TileRoutine,x 
    beq +
        stx PageIndex
        jsr DoOneTile
        ldx PageIndex
*   txa
    bne _loop
    _skip: 
.scend

LCB54:  jsr CollisionDetection  ; Samus < enemies crash detection
LCB57:  jsr DisplayBar          ;($E0C1)Display of status bar.

.scope
UpdatePipeEnemies:
    ; if all pipe enemies have the #$FF status, we skip the loop
    lda PipeEnemyStatus + $00
    and PipeEnemyStatus + $08
    and PipeEnemyStatus + $10
    and PipeEnemyStatus + $18
    cmp #$FF
    bne _doLoop
    jmp _end

    _doLoop:
    ; $06, $08, and $0A will not change inside the loop, so we can run this outside
    jsr GetSamusCoordData_06_08_0A

    lda #$0C
    adc SamusObjRadY
    sta $04
    
    lda #$1C            ; Samus is always X radius 4
    sta $05

    ldy #$18
    _loop:
        ldx PipeEnemyStatus, y
        inx
        beq _next
            ; X is pipe enemy status
            ; Y is PageIndex    ($00, $08, $10, or $18)
            DoOnePipeEnemy:  
                ldx $0729,y
                lda EnStatus,x
                beq +
                    lda EnAttr_05,x
                    and #$02
                    bne _next

            *   sta EnHasBeenHit,x
                lda #$FF
                cmp EnDataIndex,x
                bne +
                    dec EnDelay,x
                    bne _next

                ; HCSS - don't do anything you don't need to do.
                ; Pipe enemies only need the two high bits of their type here.
                lda PipeEnemyStatus,y
                and #$C0                ; In practice, this will set EnSpecialAttribs, x to $80 or $00. Should just be zeb color.
                sta EnSpecialAttribs,x  ; I don't think zebs are actually powered up if they are special

                ;Enemy type is always going to be a zeb, aka #$07
                lda #$07
                sta EnDataIndex,x 

                lda PipeEnemyYPos,y
                sta EnYRoomPos,x
                sta $07

                lda PipeEnemyXPos,y
                sta EnXRoomPos,x
                sta $09

                lda PipeEnemyNameTbl,y
                sta EnNameTable,x
                eor PPUCNT0ZP
                anc #$01
                sta $0B
                
                jsr LF1FA
                bcc _next

                    lda #$18
                    sta EnRadX,x

                    lda #$0C
                    sta EnRadY,x

                    ; if there is a collision
                    lda #$01
                    sta EnDelay,x
                    sta EnStatus,x

                    and ScrollDir
                    sta $0405,x

                    sty $D7                     ; The following subroutine will clobber Y, so let's save it
                    jsr SetEnemyInitialHitpoints
                    ldy $D7
                    bpl _next                   ; Y will never be negative here, so this is an always
                    ; safe 

            *   sta EnDataIndex,x

                lda #$01
                sta EnDelay,x

                lda #$00 
                sta EnStatus,x

        _next:
            lda IdentityTable - $08, y
            tay
            bmi _end
            jmp _loop
    _end:
.scend

.scope
    ; CheckMissileToggle
    ; ==================
    ; Toggles between bullets/missiles (if Samus has any missiles).

    CheckMissileToggle:
        lda MissileCount
        beq _done       ; exit if Samus has no missiles
            lda Joy1Change
            ora Joy1Retrig
            and #$20    
            beq _done       ; exit if SELECT not pressed
                lda MissileToggle
                eor #$01                     ; 0 = fire bullets, 1 = fire missiles
                sta MissileToggle
                jsr SelectSamusPal

_done:

.scend

jsr UpdateItems             ;($DB37)Display of power-up items.

.scope
    UpdateZeebetite:

        lda InTourianBank
        beq _skip 

            lda EndTimerHi
            cmp #$99
            bne _loopPrep
                clc
                sbc EndTimerLo      ; A = zero if timer just started
                bne _loopPrep      ; branch if not
                    sta $06
                    lda #$38
                    sta $07
                    jsr AddItemToHistoryWithPreloadedItemID

            _loopPrep:
                ldx #$20
            _loop:
                lda $0758,x
                sec
                sbc #$02
                bne _loopNext
                    sta $06
                    inc $0758,x
                    txa
                    lsr
                    adc #$3C
                    sta $07
                    jsr AddItemToHistoryWithPreloadedItemID
            _loopNext:
                txa
                sbx #$08
                bpl _Loop
        _skip:
.scend

    ldx PreviousSpritePagePos
    lda SpritePagePos
    cmp #$28                    ; Assume there are at least 10 sprites
    bcs +                       ; If there are less, assume that means we overflowed
        lda #$00                ; OAM wrapped, treat as full
*   sta PreviousSpritePagePos
    bcc AfterClearSpriteRamLoop

        lda #$FF

    ClearSpriteRamLoop:             
        sbx #$04                    ; Previous sprite
        cpx SpritePagePos
        bcc AfterClearSpriteRamLoop
            sta SpriteRAM,x
        bne ClearSpriteRamLoop      ; STA preserves CPX flags

AfterClearSpriteRamLoop:

LC948:  lda MiniBossKillDly 
LC94B:  ora PowerUpDelay        ;Check if mini boss was just killed or powerup aquired.
LC94E:  beq StartDeathCheck     ;If not, branch.

LC950:      lda #$00 
LC952:      sta MiniBossKillDly     ;Reset delay indicators.
LC955:      sta PowerUpDelay 
LC958:      lda #$18                ;Set timer for 240 frames(4 seconds).
LC95A:      ldx #$03                ;GameEngine routine to run after delay expires
LC95C:      jsr SetTimer            ;($C4AA)Set delay timer and game engine routine.

StartDeathCheck:
LC95F:  lda SamusObjAction      ;Check is Samus is dead.
LC962:  cmp #sa_Dead2           ;Is Samus dead?
LC964:  bne GameEngineExit      ;exit if not.
LC966:  lda SamusAnimDelay      ;Is Samus still exploding?
LC969:  bne GameEngineExit      ;Exit if still exploding.

SilenceMusic_Inline:
        lda #MUS_NONE           ; MUS_NONE == $01
        ora NoiseSFXFlag
        sta NoiseSFXFlag

LC96E:  lda MthrBrainStatus 
LC970:  cmp #$0A                ;Is mother brain already dead? If so, branch.
LC972:  beq StartGameEgine 

            lda #$04            ;Set timer for 40 frames (.667 seconds).
            tax 
    SetTimer:
            sta Timer2          ;Set Timer2. Frames to wait is value stored in A*10.
            stx NextRoutine     ;Save routine to jump to after Timer2 expires.
            lda #$09            ;Next routine to run is WaitTimer.
            sta MainRoutine 
            rts            

StartGameEgine:
LC97B:  inc MainRoutine         ;Next routine to run is GameOver.
GameEngineExit:
LC97D:  rts 

;-------------------------------------------[ Game over ]--------------------------------------------

GameOver:
    lda #$1C                ;GameOver is the next routine to run.
    sta TitleRoutine 

    bne SetSwitchPendingAndScreenOff    ; branch always
    ; safe

;------------------------------------------[ Pause mode ]--------------------------------------------

PauseMode:
    lda Joy2Status          ;Load buttons currently being pressed on joypad 2.
    beq Exit14              ;Exit if not.
        ldy EndTimerHi 
        iny                 ;Is escape timer active?
        bne Exit14          ;Sorry, can't quit if this is during escape scence.
            sty GamePaused  ;Clear pause game indicator.
            inc MainRoutine ;Display password is the next routine to run.

Exit14:
    rts                     ;Exit for routines above and below.

;------------------------------------------[ GoPassword ]--------------------------------------------

GoPassword:
    lda #$19                ;DisplayPassword is next routine to run.
    sta TitleRoutine 

    lda NoiseSFXFlag        ;Silence music.
    ora #$01 
    sta NoiseSFXFlag 

SetSwitchPendingAndScreenOff:
    lda #$01 
    sta SwitchPending       ;Prepare to switch to intro memory page.  

    jmp ScreenOff           ;($C439)Turn off screen.
    ; safe

;-----------------------------------------[ Samus intro ]--------------------------------------------

SamusIntro:
    jsr EraseAllSprites             ;($C1A3)Clear all sprites off screen.
    ldy SamusObjAction              ;Load Samus' fade in status.

    lda Timer2 
    bne +                           ;Branch if Intro still playing.
    
        ;Fade in complete.
        sta ItemRmMusicSts          ;Make sure item room music is not playing.

        lda #sa_Begin               ;Samus facing forward and can't be hurt. ; sa_Begin == $FF
        sta SamusObjAction 

        jsr StartMusic              ;($D92C)Start main music.
        jsr SelectSamusPal          ;($CB73)Select proper Samus palette.

        lda #mrtn_GameEngine        ; mrtn_GameEngine == $03
        sta MainRoutine             ;Game engine will be called next frame.

;Still fading in.
*   cmp #$1F                        ;When 310 frames left of intro, display Samus.
    bcs Exit14                      ;Branch if not time to start drawing Samus.
        cmp SamusFadeTmTbl-20,y     ;sa_FadeIn0 is beginning of table.
        bne +                       ;Every time Timer2 equals one of the entries in the table
            inc SamusObjAction      ;below, change the palette used to color Samus.
            sty PalDataPending 
    *   lda FrameCount              ;Is game currently on an odd frame?
        lsr                         ;If not, branch to exit.
        bcc Exit14                  ;Only display Samus on odd frames [the blink effect].

            lda #an_SamusFront      ;Samus front animation is animation to display. ; an_SamusFront == $04
            jsr SetSamusAnim        ;($CF6B)while fading in. ; SetSamusAnim sets A = $00

            sta SpritePagePos       ;Samus sprites start at Sprite 0.
            sta PageIndex           ;Samus RAM is first set of RAM.
            jmp AnimDrawObject      ;($DE47)Draw Samus on screen.
            ; safe

;---------------------------------[ Check if game engine running ]-----------------------------------

IsEngineRunning:
    ldy MainRoutine                 ;If Samus is fading in or the wait timer is
    cpy #mrtn_IncrementRoutine      ;active, return from routine. mrtn_IncrementRoutine == $07
    beq Exit14 
        cpy #mrtn_GameEngine        ;Is game engine running? mrtn_GameEngine == $03
        bne Exit14                  ;If yes, continue to SwitchBank.

;-----------------------------------------[ Switch bank ]--------------------------------------------

;Switch to appropriate area bank

SwitchBank:
LCA23:* STA InArea              ;Save current area Samus is in.
LCA25:  AND #$0F                ;
LCA27:  TAY                     ;Use 4 LSB to load switch pending offset from BankTable table.
LCA28:  LDA BankTable,y         ;Base is $CA30.
LCA2B:  STA SwitchPending       ;Store switch data.
LCA2D:  JMP CheckSwitch         ;($C4DE)Switch lower 16KB to appropriate memory page.
        
;---------------------------------------[ Samus Handler ]-------------------------------------------
; HUGBEES #2 - 10% of averge frame time is spent here
GoSamusHandler:
    LDX SamusObjAction 
    BMI SamusStand  ;Branch if Samus is standing.
    BEQ SamusStand
    ; Adding the -1 because SamusStand is already taken care of. Doesn't need to be in the list
    LDA GoSamusHandlerTable_LoBytes - 1, x 
    STA CodePtr
    LDA GoSamusHandlerTable_HiBytes - 1, x
    STA CodePtr + 1
    JMP (CodePtr)

;Pointer table for Samus' action handlers.
GoSamusHandlerTable_HiBytes:
    .byte >SamusRun, >SamusJump, >SamusRoll, >SamusPntUp, >SamusDoor, >SamusJump, >SamusElevator, >SamusDead, >SamusDead2 

GoSamusHandlerTable_LoBytes:
    .byte <SamusRun, <SamusJump, <SamusRoll, <SamusPntUp, <SamusDoor, <SamusJump, <SamusElevator, <SamusDead, <SamusDead2 

;---------------------------------------[ Samus standing ]-------------------------------------------

SetSamusRoll_Trampoline:
    jmp SetSamusRoll

SetSamusPntUp_Trampoline:
    jmp SetSamusPntUp

; HCSS - best named trampoline
SetSamusJump_Trampoline:
    jmp SetSamusJump

SamusStand:
    lda Joy1Status                          ;Status of joypad 1.
    and #$CF                                ;Remove SELECT & START status bits.
    beq +                                   ;Branch if no buttons pressed.
        jsr ClearHrztAnimData               ;($CF5D)Set no horiontal movement and single frame animation.
        lda Joy1Status 
*   and #[BTN_DOWN | BTN_LEFT | BTN_RIGHT]  ;Keep status of DOWN/LEFT/RIGHT. BTN_DOWN == $04; BTN_LEFT == $02; BTN_RIGHT == $01
    bne +                                   ;Branch if any are pressed.
        lda Joy1Change 
        and #BTN_UP                         ;Check if UP was pressed last frame; BTN_UP == #$08
        beq AfterSamusStandSetAction        ;If not, branch.

*   tay                                     ;Y == A == lowest 3 bits of Joy1Status
    and #[BTN_LEFT | BTN_RIGHT]             ;Replaces BitScan; BTN_RIGHT == $01; BTN_LEFT == $02
    beq +                                   ;If so, branch.
        eor #$01 
        and #$01 
        sta SamusDir                        ;1=left, 0=right.
*   lda ActionByButtonMask-1,y              ;Load proper Samus status from table below.
    sta SamusObjAction                      ;Save Samus status.

AfterSamusStandSetAction:

    lda Joy1Change          ;
    ora Joy1Retrig          ;Check if fire was just pressed or needs to retrigger.
    asl                     ;
    bpl +                   ;Branch if FIRE not pressed.
        jsr FireWeapon      ;($D1EE)Shoot left/right.
*   bit Joy1Change          ;Check if jump was just pressed.
    bpl +                   ;Branch if JUMP not pressed.
        lda #sa_Jump        ;sa_Jump == $02
        sta SamusObjAction  ;Set Samus status as jumping.
*   lda #$04                ;Prepare to set animation delay to 4 frames.
    jsr SetSamusData        ;($CD6D)Set Samus control data and animation.

    ldx SamusObjAction 
    beq Exit9               
    ;Is Samus inside a door, dead or pointing up and jumping?
    cpx #sa_Door                    ; sa_Door == 5            
    bcs Exit9                       
    
        cpx #sa_Roll 
        beq SetSamusRoll_Trampoline     ; SamusObjAction == 3
        bcs SetSamusPntUp_Trampoline    ; SamusObjAction == 4

            cpx #sa_Jump 
            beq SetSamusJump_Trampoline     ; SamusObjAction == 2
            ; fall through to SetSamusRun   ; SamusObjAction == 1

;----------------------------------------------------------------------------------------------------

SetSamusRun:
    ; TODO: Maybe works with dex
    ldx #an_SamusRun    ; #an_SamusRun == #$00

    lda #$09
    sta WalkSoundDelay

    lda SamusAnimResetIndex
    cmp #an_SamusStand          ; #an_SamusStand == #$07
    beq SetSamusRunAnimationResetIndex
        ldx #an_SamusRunPntUp   ; #an_SamusRun == #$37

        cmp #an_SamusPntUp      ; #an_SamusPntUp == #$27
        beq SetSamusRunAnimationResetIndex
            lda #$04
            sta SamusAnimIndex

            lda #$00     
            sta SamusAnimDelay

SetSamusRunAnimationResetIndex:
    stx SamusAnimResetIndex

SetRunAccelerationToSamusDir:
    ldx SamusDir

SetRunAcceleration:  
    lda RunAccelerationTbl,x
    sta SamusHorzAccel
Exit9:
    rts

; SamusRun
; ========

SamusRun:
LCCC2:
    ldx SamusDir
    lda SamusGravity
    beq AfterHandleGravity

    ldy SamusJmpDsplcmnt
    bit SamusVertSpeed
    bmi +
        cpy #$18
        bcs ++++
            lda #an_SamusJump           ; an_SamusJump == $0C
            sta SamusAnimResetIndex
            bcc ++++      ; branch always
            ; safe 

*   cpy #$18
    bcc +++
        lda SamusAnimResetIndex
        cmp #an_SamusFireJump       ; an_SamusFireJump == $20
        beq +
            lda #an_SamusSalto
            sta SamusAnimResetIndex
    *   cpy #$20
        bcc ++
            lda Joy1Status
            and #BTN_UP                 ; BTN_UP == $08
            beq +
                lda #an_SamusJmpPntUp   ; an_SamusJmpPntUp = $35
                sta SamusAnimResetIndex
        *   bit Joy1Status
            bmi +
                jsr StopVertMovement        ;($D147)

    ; the following line was originally
    ; lda SamusAnimResetIndex
    ; cmp #an_SamusRun
    ; but #an_SamusRun == $00 so the cmp was pointless
*   lda SamusAnimResetIndex 
    bne +
        lda #an_SamusJump       ; an_SamusJump == $0C
        sta SamusAnimResetIndex
*   lda SamusInLava
    beq +
        lda Joy1Change
        bmi LCD40       ; branch if JUMP pressed
*   jsr ApplyLeftRightGravity
    jsr HandleAirborneFire
    jsr SetSamusHorzAccl
;SetSamusDataTo2:
    lda #$02
    bne SetSamusData       ; branch always

AfterHandleGravity:
*   lda SamusOnElevator
    bne +
        jsr SetRunAcceleration
    ;jsr LCDBF
*   lda Joy1Status
    and #BTN_UP                     ; Is the up button pressed on the controller; BTN_UP == $08
    beq +
        lda #an_SamusRunPntUp       ; an_SamusRunPntUp == $37
*   cmp SamusAnimResetIndex
    beq +
        jsr SetSamusAnim 
        beq SetSamusDataTo3     ; branch always
        ; safe

*   dec WalkSoundDelay  ; time to play walk sound?
    bne +               ; branch if not
        lda #$09
        sta WalkSoundDelay  ; # of frames till next walk sound trigger

    SFXSamusWalk_Inline1:
        lda #$08
        ora NoiseSFXFlag
        sta NoiseSFXFlag

*   jsr SetSamusHorzAccl
    lda Joy1Change
    bpl +      ; branch if JUMP not pressed
LCD40:  
    jsr SetSamusJump
    lda #$20
    sta SamusHorzSpdMax
    bne SetSamusDataTo3               ; branch always
    ; safe

*   ora Joy1Retrig
    asl
    bpl AfterShooting       ; branch if FIRE not pressed

    jsr FireWeapon          ;($D1EE)Shoot left/right.
    lda Joy1Status
    and #BTN_UP             ; #BTN_UP == #$08
    bne +
        lda #an_SamusFireRun
        sta SamusAnimIndex
        bne AfterShooting       ; always branch
        ; safe

*   lda SamusAnimIndex
    sec
    sbc SamusAnimResetIndex
    and #$03
    tax
    lda Table05,x
    sta SamusAnimIndex
    lda #$00     
    sta SamusAnimDelay

AfterShooting:
*   lda Joy1Status
    and #[BTN_LEFT | BTN_RIGHT]
    bne +
        jsr StopHorzMovement
        jmp SetSamusDataTo3
        ; safe

*   eor #$01                ; Replaces BitScan 
    and #$01
    cmp SamusDir
    beq SetSamusDataTo3
        sta SamusDir
        jsr SetSamusRun
SetSamusDataTo3:
    lda #$03

;---------------------------------------[ Set Samus data ]-------------------------------------------

;The following function sets various animation and control data bytes for Samus.

SetSamusData:
    jsr UpdateObjAnim                           ;($DC8F)Update animation if needed.
    jsr IsScrewAttackActive                     ;($CD9C)Check if screw attack active to change palette.
    bcs +                                       ;If screw attack not active, branch to skip palette change.
        lda FrameCount 
        asr #$07                            ;Every other frame, change Samus palette while screw
        ora #$A0                            ;Attack is active.
        sta ObjectCntrl 
*   jsr CheckHealthStatus                       ;($CDFA)Check if Samus hit, blinking or Health low.
    jsr LavaAndMoveCheck                        ;($E269)Check if Samus is in lava or moving.
    lda MetroidOnSamus                          ;Is a Metroid stuck to Samus?
    beq SetSamusMirrorCntrlBitAndThenDrawFrame  ;If not, branch.
        lda #$A1                                ;Metroid on Samus. Turn Samus blue.
        sta ObjectCntrl 

SetSamusMirrorCntrlBitAndThenDrawFrame:
    lda SamusDir                                ;Facing left=#$01, facing right=#$00.
    beq SetSamusDrawFrameCall
        lda #$10 
        ora ObjectCntrl 
        sta ObjectCntrl 
SetSamusDrawFrameCall:
    jmp DrawSamusFrame                          ;($DE4A)Display Samus.

;------------------------------[ Check if screw attack is active ]-----------------------------------

; Does not clobber X
IsScrewAttackActive:
    sec                             ;Assume screw attack is not active.
    ldy SamusObjAction 
    dey                             ;Is Samus running?
    bne ScrewAttackExit             ;If not, branch to exit. Screw attack is not active

    lda SamusGear 
    and #gr_SCREWATTACK             ;Does Samus have screw attack?
    beq ScrewAttackExit             ;If not, branch to exit. Screw attack is not active

        lda SamusAnimResetIndex     
        cmp #an_SamusSalto          ;Is Samus summersaulting?   an_SamusSalto == $0E
        beq +                       ;If so, branch to clear carry(screw attack active).
            cmp #an_SamusJump       ;
            sec                     ;Is Samus jumping?
            bne ScrewAttackExit     ;If not, branch to exit.

            bit SamusVertSpeed      ;If Samus is jumping and still moving upwards, screw 
            bpl ScrewAttackExit     ;attack is active.
    
*   cmp SamusAnimIndex              ;Screw attack will still be active if not spinning, but
ScrewAttackExit:
    rts                             ;jumping while running and still moving upwards.

;----------------------------------------------------------------------------------------------------

CheckHealthStatus:
    lda SamusHit 
    and #$20                ;Has Samus been hit?
    beq +++                 ;If not, branch to check if still blinking from recent hit.

    lda #$32 
    sta SamusBlinkFrames    ;Samus has been hit. Set blink for $32 (50) frames.

    lda #$FF
    sta DmgPushDir 

    lda SamusHitReaction 
    sta LatchedSamusHitReaction 

    beq ++
    bpl +

        SFX_SamusHit_Inline:
            lda #SFX_SMS_HIT    ; SFX_SMS_HIT == $04
            ora MultiSFXFlag
            sta MultiSFXFlag

*   lda SamusHit 
    asr #$08
    lsr
    lsr
    sta DmgPushDir 

*   lda #$FD
    sta SamusVertSpeed 

    lda #$38                ; Samus is hit. Store Samus hit gravity.
    sta SamusGravity 
    
    lda SamusObjAction 
    and #$08
    beq +
        bne CheckHealthBeep ; branch always
    ; safe

*   lda SamusBlinkFrames
    beq CheckHealthBeep

        dec SamusBlinkFrames
        ldx DmgPushDir
        inx
        beq +++
            lsr
            lsr
            lsr
            lsr
            cmp #$03
            bcs +
                ldy SamusHorzAccel
                bne +++
                    ; y == 0 here 
                    sty SamusHorzSpeed      ;Set Samus Horizontal speed and horizontal
                    sty HorzCntrLinear      ;linear counter to #$00.
        *   dex
            bne +
                eor #$FF
                clc
                adc #$01
        *   sta SamusHorzSpeed

    *   lda LatchedSamusHitReaction
        bpl CheckHealthBeep
            lda FrameCount
            and #$01
            bne CheckHealthBeep
                sta SamusAnimDelay
                ldy #$F7
                sty SamusAnimFrame

CheckHealthBeep:
    ldy HealthHi
    dey
    bmi +
    bne ++
    lda HealthLo
    cmp #$70
    bcs ++
; health < 17
*   lda FrameCount
    and #$0F
    bne +               ;Only beep every 16th frame.
SFXBeep_Inline:
    lda #SFX_BEEP
    ora TriangleSFXFlag
    sta TriangleSFXFlag
*   lda #$00
    sta SamusHit
Exit3:
LCE83:  rts

;----------------------------------------[ Subtract health ]-----------------------------------------

; HCSS - Removing useless guard checks 09/16/2026
; Previously checked if there was health to remove

SubtractHealth:
    lda SamusObjAction                  ;($CE84)Check if Samus is already dead.
    and #$08
    bne ClearPendingDamage              ;Samus is dead. Branch to clear damage values.

        ldy EndTimerHi                  ;If end escape timer is running, Samus cannot be hurt.
        iny 
        bne ClearPendingDamage          ;Branch if end escape timer not active.

            lda MthrBrainStatus         ;If mother brain is in the process of dying, receive
            cmp #$03                    ;no damage.
            bcs ClearPendingDamage 

                lda SamusGear 
                and #gr_VARIA               ;Check is Samus has Varia.
                beq DoHealthSubtration 

                    lsr HealthLoChange      ;If Samus has Varia, divide damage by 2.
                    lsr HealthHiChange 
                    bcc DoHealthSubtration  ;If HealthHi moved a bit into the carry flag while

                        lda #$4F            ;dividing, add #$4F to HealthLo for proper
                        adc HealthLoChange  ;division results.
                        sta HealthLoChange 

DoHealthSubtration:
    lda HealthLo            ;Prepare to subtract from HealthLo.
    sta $03 

    lda HealthLoChange      ;Amount to subtract from HealthLo.
    sec 
    jsr Base10Subtract      ;($C3FB)Perform base 10 subtraction.
    sta HealthLo            ;Save results.

    lda HealthHi            ;Prepare to subtract from HealthHi.
    sta $03 

    lda HealthHiChange      ;Amount to subtract from HealthHi.
    jsr Base10Subtract      ;($C3FB)Perform base 10 subtraction.
    sta HealthHi            ;Save Results.

    lda HealthLo 
    and #$F0                ;Is Samus health at 0?  If so, branch to
    ora HealthHi            ;begin death routine.
    beq SamusWasKilled 
    bcc SamusWasKilled 

    ClearPendingDamage:
        lda #$00
        sta HealthLoChange
        sta HealthHiChange
        rts

SamusWasKilled:
    lda #sa_Dead            ; #sa_Dead == 7 
    sta SamusObjAction      ;Death handler.

;SFX_SamusDie_Inline:
    lda #SFX_SMS_DIE        ; #SFX_SMS_DIE == #$80
    ora TriangleSFXFlag
    sta TriangleSFXFlag

;SetSamusExplode:
    lda #$50
    sta SamusJmpDsplcmnt 

    lda #an_Explode             ; #an_Explode == #$32
    jsr SetSamusAnim            

    sta ObjectCounter           ; A == 0 here
    sta HealthLo 
    sta HealthHi                ; Set health to #$00.
    rts

;----------------------------------------------------------------------------------------------------

SetSamusHorzAccl:  
    lda SamusHit
    asr #$05
    beq EXIT_46
        bcs +
            lda SamusHorzAccel
            bpl ++              ; branch always
            rts 
            ; safe

*   lda SamusHorzAccel
    bmi +
        bne EXIT_46

*   eor #$FF
    sec                     ; Looks like this is necessary
    adc #$00 
    sta SamusHorzAccel

ClearHorzMvmntData:
    ldy #$00 
    sty SamusHorzSpeed      ;Set Samus Horizontal speed and horizontal
    sty HorzCntrLinear      ;linear counter to #$00.
EXIT_46:
*   rts     

StopHorzMovement:
    lda SamusHorzAccel      ;Is Samus moving horizontally?
    bne ClearHrztAnimData   ;If so, branch to stop movement.

    SFXSamusWalk_Inline2:
        lda #SFX_SMS_WLK 
        ora NoiseSFXFlag 
        sta NoiseSFXFlag 

ClearHrztAnimData:
    jsr NoHorzMoveNoDelay   ;($CF81)Clear horizontal movement and animation delay data.
    sty SamusObjAction      ;Samus is standing.
    lda Joy1Status 
    and #BTN_UP             ;Is The up button being pressed?    ; BTN_UP == $08
    bne SetSamusPntUp       ;If so, branch.
        lda #an_SamusStand  ;Set Samus animation for standing.  ; an_SamusStand == $07

; Ends with A == 0 and zero flag set
SetSamusAnim:
    sta SamusAnimResetIndex ;Set new animation reset index.
    sta SamusAnimIndex      ;Set new animation data index.
    lda #$00 
    sta SamusAnimDelay      ;New animation to take effect immediately.
    rts 

SetSamusPntUp:
*   lda #sa_PntUp           ;an_SamusPntUp == $04
    sta SamusObjAction      ;Samus is pointing up.

    lda #an_SamusPntUp      ;an_SamusPntUp == $27
    jsr SetSamusAnim        ;($CF6B)Set new animation values.

NoHorzMoveNoDelay:
    jsr ClearHorzData       ;($CFB7)Clear all horizontal movement data.
    sty SamusAnimDelay      ;Clear animation delay data.
    rts 

ApplyLeftRightGravity:
    lda Joy1Status
    and #[BTN_LEFT | BTN_RIGHT]     ; BTN_LEFT == #$02 ; BTN_RIGHT == $01
    beq ApplyGravity
        eor #$01                    ; Replaces BitScan
        and #$01
        tax
        lda RunAccelerationTbl,x
        sta SamusHorzAccel

        lda SamusGravity
        bmi ClearHorzDataExit
            lda SamusAnimResetIndex
            cmp #an_SamusSalto          ; an_SamusSalto == $0E
            beq ClearHorzDataExit
                stx SamusDir            ; left == $01 and right == $00

                lda #$0C
                bne SetSamusAnim        ; branch always
                ; safe
ApplyGravity:
    lda SamusGravity
    bmi ClearHorzDataExit
    beq ClearHorzDataExit

        lda SamusAnimResetIndex
        cmp #an_SamusJump           ; an_SamusJump == $0C
        bne ClearHorzDataExit

        ClearHorzData:
            ldy #$00 
            sty SamusHorzSpeed      ;Set Samus Horizontal speed and horizontal
            sty HorzCntrLinear      ;linear counter to #$00.
            sty SamusHorzAccel      ;Clear horizontal acceleration data.
        ClearHorzDataExit:
            rts 

SetSamusJump:
LCFC3:  ldy #an_SamusJump           ; an_SamusJump == $0C

AfterSamusJumpSet:
*   sty SamusAnimResetIndex

    dey 
    sty SamusAnimIndex

    lda #$04
    sta SamusAnimDelay

    lda #$00
    sta SamusJmpDsplcmnt

    lda #$FC
    sta SamusVertSpeed

    ldx SamusObjAction
    dex 
    bne SFX_SamusJump_Inline2           ; branch if Samus is standing still
        lda SamusGear
        and #gr_SCREWATTACK             ; SFX_SCRW_ATK == $08
        beq SFX_SamusJump_Inline2       ; branch if Samus doesn't have Screw Attack

        ;stx $0686                      ; Never read anywhere, so I'm removing it

        SFX_ScrewAttack_Inline:
            lda #SFX_SCRW_ATK           ; SFX_SCRW_ATK == $40
            ora NoiseSFXFlag
            sta NoiseSFXFlag

SFX_SamusJump_Inline2:
      * lda #SFX_SMS_JMP            ; SFX_SMS_JMP == $02
        ora SQ1SFXFlag
        sta SQ1SFXFlag

        ldy #$18                    ; gravity (high value -> low jump)
        lda SamusGear
        and #gr_HIGHJUMP            ; SFX_SMS_JMP == $02
        beq StoreGravityAndReturn   ; branch if Samus doesn't have High Jump

; ==============================================================================
; ======= DANGER ZONE - DO NOT CHANGE WITHOUT UPDATING "build_debug.ps1" =======
; ==============================================================================

            ldy #$12                ; lower gravity value -> high jump!
    StoreGravityAndReturn:
    *       sty SamusGravity
    SamusJump_Exit:
        rts 

; ==============================================================================
; ============================== END DANGER ZONE ===============================
; ==============================================================================

SamusJump:
    ldy #$00
    LDA SamusJmpDsplcmnt
    BIT SamusVertSpeed
    BPL UpdateJumpHorizontalSpeed         ; branch if falling down
        CMP #$20
        BCC UpdateJumpHorizontalSpeed     ; branch if jumped less than 32 pixels upwards
            BIT Joy1Status
            BMI UpdateJumpHorizontalSpeed ; branch if JUMP button still pressed
                ;Stop Vertical Movement   ;($D147)Stop jump (start falling).
                sty SamusVertSpeed
                sty VertCntrLinear

UpdateJumpHorizontalSpeed: 
    ldx #$01                            ; Right speed = +1.
    lda Joy1Status                      ; Right wins if both are held.
    lsr
    bcs CheckJumpFacing                 ; branch if RIGHT pressed
        dex
        lsr
        bcc StoreJumpHorizontalSpeed
            dex                         ; Left speed = -1.
            iny                         ; Left facing = 1.

CheckJumpFacing:
    cpy SamusDir
    beq StoreJumpHorizontalSpeed

        ; Restart the current animation sequence when turning in midair.
        lda SamusAnimResetIndex
        sta SamusAnimIndex

        lda #$08
        sta SamusAnimDelay
        sty SamusDir

StoreJumpHorizontalSpeed:
    stx SamusHorzSpeed

    JSR SetSamusHorzAccl
    LDA Joy1Status
    AND #BTN_UP                     ; UP pressed?  ; BTN_UP == $08 
    BEQ +                           ; branch if not

        LDA #an_SamusJmpPntUp       ; sa_PntJump == $35
        STA SamusAnimResetIndex

        LDA #sa_PntJump             ; "jumping & pointing up" handler ; sa_PntJump == $06
        STA SamusObjAction

*   JSR HandleAirborneFire
    LDA SamusInLava
    BEQ +
        LDA Joy1Change
        BPL +      ; branch if JUMP not pressed
            JSR SetSamusJump
            JMP SetSamusDataTo3

*   LDA SamusGravity
    BNE ++
    LDA SamusObjAction
    CMP #sa_PntJump
    BNE +
    JSR SetSamusPntUp
    BNE ++
*   JSR StopHorzMovement
*   JMP SetSamusDataTo3        ;($CD6D)Set Samus control data and animation.
    ;safe

HandleAirborneFire:
    lda Joy1Change
    ora Joy1Retrig
    asl
    bpl SetSamusRollExit                ; exit if FIRE not pressed
        lda SamusAnimResetIndex
        cmp #an_SamusJmpPntUp           ; an_SamusJmpPntUp == $35
        bne +
            jmp SpawnBulletVertical
            ; safe

    *   jsr SpawnBulletHorizontal
        lda #an_SamusFireJump           ; an_SamusFireJump == $20
        jmp SetSamusAnim
        ; safe

SetSamusRoll:
LD0B5:
    lda SamusGear
    and #gr_MARUMARI
    beq ++                              ; branch if Samus doesn't have Maru Mari
        lda SamusGravity
        bne +

            lda #an_SamusRoll           ; #an_SamusRoll == #$16
            sta SamusAnimResetIndex

            lda #an_SamusRunJump        ; #an_SamusRunJump == #$13
            sta SamusAnimIndex

            ldx SamusDir
            lda RunAccelerationTbl,x
            sta SamusHorzAccel          ; Either #$30 or #$D0       ; 0011 0000 or 1101 0000

            ;lda #$01                   ; HCSS - don't really know
            ;sta $0686                  ; Never read anywhere so I'm removing it
        SFX_SamusBall:
            lda #SFX_SMS_BALL           ; #SFX_SMS_BALL == $02
            ora TriangleSFXFlag
            sta TriangleSFXFlag
            rts

*   lda #sa_Stand                       ; A == 0
*   sta SamusObjAction
SetSamusRollExit:
    rts

; SamusRoll
; =========

SamusRoll:
    lda Joy1Change
    and #BTN_UP              ; UP pressed?
    bne +                   ; branch if yes
        bit Joy1Change      ; JUMP pressed?
        bpl ++              ; branch if no
*   lda Joy1Status
    anc #BTN_DOWN           ; DOWN pressed?
    bne +                   ; branch if yes

        ;break out of "ball mode"
        lda #$10
        sta SamusObjRadY

        ;CheckMoveUp:
        adc #$08
        jsr CheckMoveUpDownSharedPart 
        bcc +     ; branch if not possible to stand up

            lda SamusObjectHi
            sta $0B

            lda SamusObjectY
            sta $08

            lda SamusObjectX
            sta $09

            ldx #$00
            stx $05

            lda #$F5
            jsr UpdateObjectLocationWithVerticalSpeedInA

            lda $08
            sta SamusObjectY

            lda $09
            sta SamusObjectX

            lda $0B
            and #$01
            sta SamusObjectHi

            jsr StopHorzMovement
            dec SamusAnimIndex
            jsr StopVertMovement        ;($D147)
        SetSamusDataTo4:
            lda #$04
            jmp SetSamusData

*   lda Joy1Change
    and #[BTN_LEFT | BTN_RIGHT]                    ; Replaces BitScan subroutine 
    beq +
        eor #$01
        and #$01
        sta SamusDir

        lda #an_SamusRoll               ; an_SamusRoll == #$16
        jsr SetSamusAnim
*   jsr SetRunAccelerationToSamusDir
    jsr SetSamusHorzAccl

; CheckBombLaunch
; ===============
; This routine is called only when Samus is rolled into a ball.
; It does the following:
; - Checks if Samus has bombs
; - If so, checks if the FIRE button has been pressed
; - If so, checks if there are any object "slots" available
;   (only 3 bullets/bombs can be active at the same time)
; - If so, a bomb is launched.

CheckBombLaunch:
    lda SamusGear
    lsr
    bcc BombExit            ; exit if Samus doesn't have Bombs

    lda Joy1Change
    ora Joy1Retrig
    asl                     ; bit 7 = status of FIRE button
    bpl BombExit            ; exit if FIRE not pressed

    lda SamusVertSpeed
    ora SamusOnElevator
    bne BombExit
    
        ldx #$D0                ; try object slot D
        lda ObjAction + $D0
        beq DoBombLaunch        ; launch bomb if slot available

        ldx #$E0                ; try object slot E
        lda ObjAction + $E0
        beq DoBombLaunch        ; launch bomb if slot available

        ldx #$F0                ; try object slot F
        lda ObjAction + $F0
        bne BombExit            ; no bomb slots available, exit

            ; launch bomb... give it same coords as Samus
            DoBombLaunch:
            *   lda SamusObjectHi
                sta ObjectHi,x

                lda SamusObjectX
                sta ObjectX,x
                
                lda SamusObjectY    ; Carry bit should be clear here
                clc
                adc #$04    ; 4 pixels further down than Samus' center
                sta ObjectY,x

                lda #wa_LayBomb     ; #$08 == wa_LayBomb
                sta ObjAction,x

            SFXBombLaunch:
                lda #SFX_BMB_SET        ; #$01 == SFX_BMB_SET
                ora TriangleSFXFlag
                sta TriangleSFXFlag

BombExit:
    lda Joy1Status
    and #[BTN_LEFT | BTN_RIGHT]
    bne SetSamusDataTo2     
        sta SamusHorzSpeed  
        sta HorzCntrLinear 
        sta SamusHorzAccel
SetSamusDataTo2:
    lda #$02
LD144:  
    jmp SetSamusData        ;($CD6D)Set Samus control data and animation.
    ; safe

StopVertMovement:
LD147:
    ldy #$00
    sty SamusVertSpeed
    sty VertCntrLinear
    rts

SamusPntUp:
    lda Joy1Status
    and #BTN_UP             ; UP still pressed?
    bne +                   ; branch if yes
        sta SamusObjAction  ; A == #$00 == #sa_Stand
*   lda Joy1Status
    and #[BTN_DOWN | BTN_LEFT | BTN_RIGHT]  ; DOWN, LEFT, RIGHT pressed?
    beq AfterSamusPntUpSetAction            ; branch if no

        tay
        and #[BTN_LEFT | BTN_RIGHT]
        beq +
            eor #$01
            and #$01
            sta SamusDir

*       lda ActionByButtonMask-1,y
        sta SamusObjAction

AfterSamusPntUpSetAction:
*   lda Joy1Change
    ora Joy1Retrig
    asl 
    bpl +                   ; branch if FIRE not pressed
        jsr FireWeapon      ; ($D1EE)Shoot up.
*   bit Joy1Change
    bpl +                   ; branch if JUMP not pressed
        lda #sa_PntJump     ; sa_PntJump == $06
        sta SamusObjAction
*   lda #$04
    jsr SetSamusData        ; ($CD6D)Set Samus control data and animation.

.scope

       ldx SamusObjAction

       cpx #$03
       beq SetSamusRoll_Trampoline_2       ; SamusObjAction == $03
       bcc CheckPntUpTableLower

           cpx #$06
           beq SetSamusJumpPntUp           ; SamusObjAction == $03
               rts                         ; SamusObjAction == $04 and $05 

       CheckPntUpTableLower:
           cpx #$01
           beq SetSamusRun_Trampoline      ; SamusObjAction == $01
           bcc StopHorzMovement_Trampoline ; SamusObjAction == $00
               rts                         ; SamusObjAction == $02

       StopHorzMovement_Trampoline:
           jmp StopHorzMovement 

       SetSamusJumpPntUp:
           ldy #an_SamusJmpPntUp           ; an_SamusJmpPntUp == $35
           jmp AfterSamusJumpSet 

       SetSamusRoll_Trampoline_2:
           jmp SetSamusRoll 

       SetSamusRun_Trampoline:
           jmp SetSamusRun 

.scend


; Zero flag set to 1 if a bullet can be fired
; set to 0 if not
; If the bullet may be fired, Y is also set

CheckIfBulletCanBeFired:
    ldy #$D0
    lda ObjAction + $D0
    beq FirstBulletCanBeFired

    lda ObjAction + $E0
    beq CheckOnMissleToggleForSecondBullet

    lda ObjAction + $F0
    bne CheckBulletExit

CheckOnMissleToggleForLastBullet:
    ldy #$F0
    sta $030A + $F0
    lda MissileToggle
CheckBulletExit:
    rts 

CheckOnMissleToggleForSecondBullet:
    ldy #$E0
    sta $030A + $E0
    lda MissileToggle
    rts 

FirstBulletCanBeFired:
    sta $030A + $D0
    rts 

FireWeapon:
    lda Joy1Status
    and #BTN_UP                 ; BTN_UP == $08
    bne SpawnBulletVertical

SpawnBulletHorizontal:
    lda MetroidOnSamus
    bne +
        jsr CheckIfBulletCanBeFired
        bne +
            jsr DoNormalBulletStuff     ; sets A to zero

            sta ObjVertSpeed,y

            ldx SamusDir 
            lda BulletSpeedTable,x      ; get bullet speed
            sta ObjHorzSpeed,y          ; -4 (#$FC) or 4 (#$04), depending on Samus' direction

            lda MissileToggle
            bne AfterHorizontalSpecialBeamChecks
                txa                     ; X is SamusDir here
                jsr DoWaveBeamAndIceBeamStuff
                jmp AfterHorizontalMissleLaunch 
                ; safe 

AfterHorizontalSpecialBeamChecks:
    lda MissileAnims,x          ; X is SamusDir here
    jsr GoSetMissileAnim 

AfterHorizontalMissleLaunch:
    lda ObjAction,y
    asl 
    ora SamusDir
    and #$03
    tax 
    lda Table08,x
    sta $05

    lda #$FA
    sta $04

    jsr LD306

    lda SamusGear
    and #gr_LONGBEAM    ; gr_LONGBEAM == $04
    beq SetBulletFireCheck_2
        lda #$80
        ora HasBeamSFX
        sta HasBeamSFX

SetBulletFireCheck_2:
    ldx ObjAction,y
    dex
    bne +

        lda #SFX_BLT_FIRE   ; SFX_BLT_FIRE == $10
        ora SQ1SFXFlag
        sta SQ1SFXFlag

*   ldy #an_SamusFireStand  ; an_SamusFireStand == $09

SetSamusFiringAnim:
    ; Y can be #$26, #$34, or #$09
    ; #$09 == firing horizontally
    ; #$26 == firing upward
    ; #$34 == firing upward while jumping
    sty SamusAnimIndex      ;Set new animation data index.
    lda #$00 
    sta SamusAnimDelay      ;New animation to take effect immediately.
    rts 
    
SpawnBulletVertical: 
    lda MetroidOnSamus
    bne +
        jsr CheckIfBulletCanBeFired
        bne +
            jsr DoNormalBulletStuff     ; sets A to 0
            sta ObjHorzSpeed,y

            lda #$FC
            sta ObjVertSpeed,y

            lda MissileToggle
            bne AfterVerticalSpecialBeamChecks
                lda #$02        ; Up Dir
                jsr DoWaveBeamAndIceBeamStuff
                jmp AfterVerticalMissleToggleCheck
                ;safe

        AfterVerticalSpecialBeamChecks:
            lda #$8F
            jsr GoSetMissileAnim

AfterVerticalMissleToggleCheck:

    ldx SamusDir
    lda Table09_A,x
    sta $05

    ; previously used a table
    ; .byte $EC, $F0
    lda ObjAction,y
    and #$01
    asl 
    asl 
    adc #$EC
    sta $04 

    jsr LD306

    lda SamusGear
    and #gr_LONGBEAM            ; gr_LONGBEAM == $04
    beq SetBulletFireCheck
        lda #$80
        ora HasBeamSFX
        sta HasBeamSFX

SetBulletFireCheck:
    ldx ObjAction,y
    dex 
    bne +
        lda #SFX_BLT_FIRE       ; SFX_BLT_FIRE == $10
        ora SQ1SFXFlag
        sta SQ1SFXFlag

*   ldy #an_SamusFireUp         ; an_SamusFireUp == $26
    lda SamusGravity
    beq +
        ldy #an_SamusFireJumpUp ; an_SamusFireJumpUp == $34

*   lda SamusObjAction
    cmp #$01
    bne SetSamusFiringAnim
Exit107:
    rts

DoNormalBulletStuff:
    tya 
    tax     ; Y == X == A

    inc ObjAction,x

    lda #$01
    sta ObjectOnScreen,y

    lda #$02
    sta ObjRadY,y
    sta ObjRadX,y

    lda #$0C
    sta $030F,y

    lda #an_Bullet      ; #an_Bullet == $1B

SetProjectileAnim:
    sta AnimResetIndex,x

SetProjectileAnimWithoutReset:  
    sta AnimIndex,x
    lda #$00
    sta AnimDelay,x
Exit4:
*   rts

LD306:
    lda SamusObjectHi
    sta $0B

    lda SamusObjectY
    sta $08

    lda SamusObjectX
    sta $09

    tya
    tax
    jsr UpdateObjectLocation
    txa
    tay
    jmp LD638
    ; safe

; The missile offset will always be $D0
GoSetMissileAnim:
*   sta AnimIndex + $D0
    sta AnimResetIndex + $D0
    lda #$00
    sta AnimDelay + $D0

SFXMissileLaunch_Inline:
    lda #SFX_MSL_LNCH       ; #SFX_MSL_LNCH == $#20 
    ora NoiseSFXFlag
    sta NoiseSFXFlag

    lda #wa_Missile         ; #wa_Missile == #$0B
    sta ObjAction + $D0

    lda #$FF
    sta $030F + $D0         ; # of frames projectile should last

    dec MissileCount
    jsr CacheMissileGraphics
    lda MissileCount
    bne Exit4               ; exit if not the last missile. Swap Palettes if it was.
        sta MissileToggle   ; put Samus in "regular fire" mode AKA MissileToggle == $00

;------------------------------------[ Select Samus palette ]----------------------------------------

; Select the proper palette for Samus based on:
; - Is Samus wearing Varia (protective suit)?
; - Is Samus firing missiles or regular bullets?
; - Is Samus with or without suit?

SelectSamusPal:
    lda SamusGear
    asl
    asl
    asl                         ;CF contains Varia status (1 = Samus has it)
    lda MissileToggle           ;A = 1 if Samus is firing missiles, else 0
    rol                         ;Bit 0 of A = 1 if Samus is wearing Varia
    adc #$02
    dec JustInBailey            ;In suit? Doing a dec inc
    bne SkipZeroSuit            ;If so, Branch.
        adc #$17                ;Add #$17 to the pal # to reach "no suit"-palettes.
SkipZeroSuit:
    inc JustInBailey           
    sta PalDataPending          ;Palette will be written next NMI.
SelectSamusPalExit:
    rts                         ;
    ; Safe

DoWaveBeamAndIceBeamStuff:
    sta $0502,y
    bit SamusGear
    bvc DoIceBeamStuff     ; branch if Samus doesn't have Wave Beam

    DoWaveBeamStuff:
        lda #$00
        sta AnimDelay,y

        ; $0502,Y is:
        ;   0 = horizontal right
        ;   1 = horizontal left
        ;   2 = vertical up

        lda Div16Table,y
        asl
        eor $0502,y
        anc #$02                ; replaces "and #$02; sec; sbc #$01" 
        sbc #$01                
        and #$06
        sta $0500,y

        lda #wa_WaveBeam        ; #wa_WaveBeam == #$02
        sta ObjAction,y

    Set_WaveFireAnim:
        lda #an_WaveBeam        ; #an_WaveBeam == #$7D
        sta AnimIndex,y
        sta AnimResetIndex,y
        ;lda #$00
        ;sta AnimDelay,y        ; moving this up

    SFX_WaveFire:
        lda #SFX_WV_FIRE        ; #SFX_WV_FIRE == #$01 
        ora SQ1SFXFlag
        sta SQ1SFXFlag

; NARPASS allows having the ice beam and wave beam at the same time
; but the ice beam overwrites the wave behavior
DoIceBeamStuff:
    lda SamusGear
    bpl IceBeamExit       ; branch if Samus doesn't have Ice Beam

        lda #wa_IceBeam       ; #wa_IceBeam == #$03 
        sta ObjAction,y

        lda HasBeamSFX
        ora #$01
        sta HasBeamSFX
    SFX_BulletFire:
        lda #SFX_BLT_FIRE       ; #SFX_BLT_FIRE == #$10 
        ora SQ1SFXFlag
        sta SQ1SFXFlag

IceBeamExit:
    rts 

; SamusDoor
; =========

MoveOutDoor_Trampoline:
    jmp MoveOutDoor

SamusDoor:
    lda DoorStatus
    cmp #$05
    bcs CheckDoorDelay
*       jmp CheckHealthStatusAndSetCntrlBit

CheckDoorDelay:
    ; move Samus out of door, how far depends on initial value of DoorDelay
    dec DoorDelay
    bne MoveOutDoor_Trampoline
    ; done moving

    asl
    bcc +
    lsr
    sta DoorStatus
    bne -
    .scope
        * ldx #$60      ; 60 40 20 00
        ;sec
        _loop1:
            lda $0405,x
            and #$02
            bne skip1
                sta EnStatus,x
            skip1: 
            txa
            sbx #$20
            bpl _loop1

        jsr GetNameTable
        
        ldx #$FF
        cmp PipeEnemyNameTbl + $00
        bne _i1
            stx PipeEnemyStatus + $00
        _i1: 
        cmp PipeEnemyNameTbl + $08
        bne _i2
            stx PipeEnemyStatus + $08
        _i2:
        cmp PipeEnemyNameTbl + $10
        bne _i3
            stx PipeEnemyStatus + $10
        _i3: 
        cmp PipeEnemyNameTbl + $18
        bne _done
            stx PipeEnemyStatus + $18
        _done:
    .scend

;ClearOffScreenDoors:  
    lda ObjectOnScreen + $B0
    bne +
        sta ObjAction + $B0     ; set to zero

*   lda ObjectOnScreen + $A0
    bne +
        sta ObjAction + $A0     ; set to zero

*   lda ObjectOnScreen + $90
    bne +
        sta ObjAction + $90     ; set to zero

*   lda ObjectOnScreen + $80
    bne ClearDoorTorianStuff
        sta ObjAction + $80     ; set to zero

ClearDoorTorianStuff:
    lda InTourianBank
    beq CheckDoorAfterTourian
        ; Previously Bank03_LA315
        ldy #$05
        lda #$00
	*   sta MetroidDataRam + $08,Y
        dey 
        bpl -
        sta MetroidOnSamus

CheckDoorAfterTourian:
    lda ItemRmMusicSts
    beq ++
        pha
        jsr StartMusic       ; start music
        pla
        bpl ++
            lda #$00
            sta ItemRmMusicSts
            beq ++  ; branch always
            *   lda #$80
                sta ItemRmMusicSts
*   lda KrdRdlyPresent
    beq +

    ;TourianMusic:
        lda #MUS_TOURIAN
        ora MusicInitFlag
        sta MusicInitFlag

        lda #$00
        sta KrdRdlyPresent
        beq --     ; branch always
        ; safe

*   lda SamusDoorData
    and #$0F
    sta SamusObjAction

    lda #$00
    sta SamusDoorData
    sta DoorStatus
    ; Stop Vertical Movement
    sta SamusVertSpeed
    sta VertCntrLinear

MoveOutDoor:
    lda SamusDoorDir
    beq ++    ; branch if door leads to the right
        ldy SamusObjectX
        bne +
            jsr ToggleSamusHi       ; toggle 9th bit of Samus' X coord
    *   dec SamusObjectX
        jmp CheckHealthStatusAndSetCntrlBit
        ; safe

*   inc SamusObjectX
    bne CheckHealthStatusAndSetCntrlBit
        jsr ToggleSamusHi       ; toggle 9th bit of Samus' X coord

CheckHealthStatusAndSetCntrlBit:
    jsr CheckHealthStatus       ;($CDFA)Check if Samus hit, blinking or Health low.
    jmp SetSamusMirrorCntrlBitAndThenDrawFrame
    ; safe

SamusDead:
D41A:
    lda #$01
    jmp SetSamusData        ;($CD6D)Set Samus control data and animation.

SamusDead2:
    dec SamusAnimDelay
EXIT_33:
    rts

; SamusElevator
; =============

SamusElevator:
    lda ElevatorStatus
    cmp #$03
    beq +
        cmp #$08
        bne SamusElevatorEnd

*   lda $032F
    bmi +++
        lda SamusObjectY
        sec
        sbc ScrollY             ; A = Samus' Y position on the visual screen
        cmp #$84
        bcc +                   ; if ScreenY < $84, don't scroll
            jsr ScrollDown      ; otherwise, attempt to scroll
    *   ldy SamusObjectY
        cpy #239              ; wrap-around required?
        bne +
            jsr ToggleSamusHi   ; toggle 9th bit of Samus' Y coord
            ldy #$FF            ; ObjectY will now be 0
    *   iny
        sty SamusObjectY
        jmp LD47E
        ; safe

*   lda SamusObjectY
    sec
    sbc ScrollY                 ; A = Samus' Y position on the visual screen
    cmp #$64
    bcs +                       ; if ScreenY >= $64, don't scroll
        jsr ScrollUp            ; otherwise, attempt to scroll
*   ldy SamusObjectY
    bne +                       ; wraparound required? (branch if not)
        jsr ToggleSamusHi       ; toggle 9th bit of Samus' Y coord
        ldy #240              ; ObjectY will now be 239
*   dey
    sty SamusObjectY
    jmp LD47E
    ; safe

SamusElevatorEnd:
*   ldy #$00
    sty SamusVertSpeed

    cmp #$05
    beq DrawSamusOnElevator
        cmp #$07
        beq DrawSamusOnElevator

LD47E:  
    lda FrameCount
    lsr
    bcc EXIT_33

    DrawSamusOnElevator:
        lda #$01
        jsr UpdateSamusObjAnim      ; A = $01 from the caller

        lda $032F
        cmp #$8F                    ; Elevator to the ending
        bne DrawElevatorRider
            lda ScrollDir
            and #$02
            bne DrawElevatorRider       ; During horizontal alignment, draw normally

                lda SamusObjectY
                sec
                sbc ScrollY
                sta $10                     ; Vertical visibility core expects Y delta here

                lda SamusObjectHi
                ldy #$04                    ; X radius from Samus's front-facing frame
                jsr IsObjectVisible_VertCore
                bne DrawElevatorRider

                    sta ObjectCntrl             ; A = $00 when invisible
                    rts

DrawElevatorRider:
    jmp DrawSamusFrame

DoOneProjectile:
    stx PageIndex
    lda DoOneProjectileTable_LoBytes - 1, y
    sta CodePtr
    lda DoOneProjectileTable_HiBytes - 1, y
    sta CodePtr + 1
    jmp (CodePtr)

    DoOneProjectileTable_HiBytes:
        .byte >UpdateBullet         ; regular beam
        .byte >UpdateWaveBullet     ; wave beam
        .byte >UpdateIceBullet      ; ice beam
        .byte >BulletExplode        ; bullet/missile explode
        .byte >LayBomb1and4         ; lay bomb 1
        .byte >LayBomb2and5         ; lay bomb 2
        .byte >LayBomb3and6         ; lay bomb 3
        .byte >LayBomb1and4         ; lay bomb 4
        .byte >LayBomb2and5         ; bomb countdown
        .byte >LayBomb3and6         ; bomb explode
        .byte >UpdateBullet         ; missile
    DoOneProjectileTable_LoBytes:
        .byte <UpdateBullet
        .byte <UpdateWaveBullet
        .byte <UpdateIceBullet
        .byte <BulletExplode
        .byte <LayBomb1and4 
        .byte <LayBomb2and5
        .byte <LayBomb3and6
        .byte <LayBomb1and4
        .byte <LayBomb2and5
        .byte <LayBomb3and6
        .byte <UpdateBullet

; BulletExplode
; =============
; bullet/missile explode

BulletExplode:
    lda AnimFrame,x
    eor #$F7
    bne +
        sta ObjAction,x     ; A = $00 only on the terminal frame
*   lda #$01
    jmp AnimDrawObject

; UpdateIceBullet
; ===============

UpdateIceBullet:
    lda #$81
    sta ObjectCntrl

UpdateBullet:
    lda #$01
    sta UpdtngPrjctl

    lda ObjectOnScreen, x
    bne + 
        sta ObjAction,x
*   jsr LD5DA
    jsr CheckBulletHitBackground
CheckBulletStat:
    dec UpdtngPrjctl
    ldx PageIndex
    bcc +
        lda SamusGear
        and #gr_LONGBEAM
        bne DrawBullet          ; branch if Samus has Long Beam
            dec $030F,x         ; decrement bullet timer
            bne DrawBullet
                ;lda #$00        
                sta ObjAction,x     ; timer hit 0, kill bullet; A == $00 here     
                jmp DrawBullet      ; branch always
                ;safe

*   lda ObjAction,x
    beq +
        jsr LD5E4

        DrawBullet:
            lda #$01
            jmp AnimDrawObject
*   rts

*   inc $0500,x
LD522:
    inc $0500,x
    lda #$00
    sta $0501,x
    beq +      ; branch always
    ;safe

UpdateWaveBullet:
    lda #$01
    sta UpdtngPrjctl
    lda ObjectOnScreen, x
    bne + 
        sta ObjAction,x
*   jsr LD5DA

    ldy $0500,x

    lda $0502,x     ; $0502,X: 0=right, 1=left, 2=up
    lsr
    bne VerticalWave

        ; Horizontal shot:
        ; X speed = +/- 3
        ; Y speed = waveform
        lda #$03
        bcc StoreHorizontalWaveSpeed
            lda #$FD

StoreHorizontalWaveSpeed:
    sta ObjHorzSpeed,x

    lda WaveSpeedTable,y
    sta ObjVertSpeed,x

    ; WaveSpeedTable never contains zero.
    bne AdvanceWave

VerticalWave:
    ; Vertical shot:
    ; Y speed = -3
    ; X speed = waveform
    lda #$FD
    sta ObjVertSpeed,x

    lda WaveSpeedTable,y
    sta ObjHorzSpeed,x

AdvanceWave:
    iny
    cpy #$0C
    bne StoreWavePhase
        ldy #$00

StoreWavePhase:
    tya
    sta $0500,x

    ; Original collision/movement code
    jsr CheckBulletHitBackground
    bcs +
        ldx PageIndex
        jsr MoveBulletX

*   jmp CheckBulletStat
    ; safe

LD5DA:
    lda $030A,x         ; Is bullet hit (not samus)
    beq Exit5
        lda #$00
        sta $030A,x
LD5E4:  
    ldy ObjAction,x
    cpy #wa_BulletExplode   ; wa_BulletExplode == $04
    beq Exit5
        lda #$1D
        cpy #wa_Missile     ; wa_Missile == $0B
        bne +
            lda #an_MissileExpld    ; an_MissileExpld == $91
    *   jsr SetProjectileAnim
        lda #wa_BulletExplode   ; wa_BulletExplode == $04
    *   sta ObjAction,x
Exit5:
    rts

.scope

; bullet < background crash detection
CheckBulletHitBackground:
    jsr GetObjCoords
    ldy #$00
    lda ($04),y     ; get tile # that bullet touches
    cmp #$A0
    bcs MoveBulletX
        ldy InTourianBank
        beq +
            jsr TourianBulletCheckSub   ; Tourian Only
    *   cmp #$4E
        beq HandleBulletCollisionWithDoor_Trampoline
    
            ldy InArea
            cpy #$10
            beq _compare_hex_80
            cmp #$70
            bcs _end
            _compare_hex_80:
                cmp #$80
                bcc Exit5
            _end:
    
            ;clc
            jmp IsBlastTile

HandleBulletCollisionWithDoor_Trampoline:
*   jmp HandleBulletCollisionWithDoor
    ; safe

.scend

MoveBulletX:
    ;ldx PageIndex

    lda ObjectHi,x
    sta $0B

    lda ObjectY,x
    sta $08

    lda ObjectX,x
    sta $09

    lda ObjHorzSpeed,x
    sta $05

    lda ObjVertSpeed,x
    jsr UpdateObjectLocationWithVerticalSpeedInA
    bcc SetObjectActionXToZero

    LD638:
        lda $08
        sta ObjectY,x

        lda $09
        sta ObjectX,x

        lda $0B
        and #$01
        sta ObjectHi,x
        rts

SetObjectActionXToZero:
*   lda #$00
    sta ObjAction,x
Exit12:
    rts

ToggleObjectHi:
    lda ObjectHi,x
    eor #$01
*   sta ObjectHi,x
*   rts

LayBomb1and4:
    lda #an_BombTick
    jsr SetProjectileAnim
    lda #$18    ; fuse length :-)
    sta $030F,x
    inc ObjAction,x       ; bomb update handler
DrawBomb:
    lda #$03
    jmp AnimDrawObject

LayBomb2and5:
    lda FrameCount
    lsr
    bcc DrawBomb    ; only update counter on odd frames
    dec $030F,x
    bne DrawBomb
    lda #$37
    ldy ObjAction,x
    cpy #$09
    bne +
        lda #an_BombExplode
*   jsr SetProjectileAnim
    inc ObjAction,x

SFXBombExplode_Inline:
    lda #SFX_BMB_XPLD
    ora NoiseSFXFlag
    sta NoiseSFXFlag

*   bne DrawBomb

LayBomb3and6:
    lda #$05
    sec
    isb $030F,x
    bcc AfterBombLogic
        jsr ComplexBombLayingLogic
AfterBombLogic:
    ldx PageIndex
    lda AnimFrame,x
    eor #$F7
    bne DrawBomb
        sta ObjAction,x     ; kill bomb
        beq DrawBomb
        ; safe

ComplexBombLayingLogic:
    ;GetObjCoords:

    ; X == PageIndex here
    lda ObjectHi,x 
    ora #$18 
    sta $05 

    lda ObjectY,x 
    and #$F8
    asl 
    rol $05 
    asl 
    rol $05 
    sta $04 

    lda $05
    sta $0B

    lda ObjectX,x
    lsr 
    lsr 
    lsr 
    ora $04
    sta $04 
    sta $0A

    ;ldx PageIndex  
    ldy $030F,x
    dey
    beq +
        dey
        bne ++
            lda #[$40 ^ $FF]
            jsr LD78B   ; Ends with $05 loaded into A
            and #$03
            cmp #$03
            bne +
                lda $04
                cmp #$C0
                bcc +
                    lda ScrollDir
                    and #$02
                    bne Exit6

                        lda #[$80 ^ $FF]    ; #$80 ^ #$FF == #$7F
                        jsr LD78B
*   jmp LD76A

Exit6:  rts

*   dey
    bne +
        lda #$40
        clc
        adc $0A
        sta $04

        lda $0B
        adc #$00
        and #$67
        sta $05
        and #$03
        cmp #$03
        bne LD76A
            lda $04
            cmp #$C0
            bcc LD76A
                lda ScrollDir
                anc #$02
                bne Exit6
                    lda #$80
                    adc $0A
                    sta $04

                    lda $0B
                    adc #$00
                    and #$67
                    sta $05
                    jmp LD76A
                    ; safe
*   dey
    bne +
        lda #[$02 ^ $FF] 
        jsr LD78B
        lda $04
        and #$1F
        cmp #$1E
        bcc LD76A
            lda ScrollDir
            anc #$02
            beq Exit7
                lda #$1E
                adc $0A
                sta $04

                lda $0B
                adc #$00
                and #$67
                eor #$04
                sta $05

                jmp LD76A
                ; safe

*   dey 
    bne Exit7
        lda #$02
        clc
        adc $0A
        sta $04

        lda $0B
        adc #$00
        and #$67
        sta $05

        lda $04
        and #$1F
        cmp #$02
        bcs LD76A
            lda ScrollDir
            and #$02
            beq Exit7
                lda #[$1E ^ $FF]    ; #$1E ^ #$FF == #$E1
                jsr LD78B           ; Ends with A == $05
                eor #$04
                sta $05

.scope
LD76A:
    ldy #$00
    lda ($04),y

    ldy InArea
    cpy #$10
    beq _compare_hex_80
    cmp #$70
    bcs _end
    
    _compare_hex_80:
        cmp #$80

    _end:
    bcc +
        cmp #$A0
        bcs +
            jsr LE9C2   ; clobbers X
*   ldx PageIndex
Exit7:
    rts

.scend

; called with A == #$40, #$80, #$02, and #$1E
;  but in order to remove a call to "eor #$FF"
;  the assembler does that operation ahead of time
; Ends with A == $05
LD78B:
    sec
    adc $0A
    sta $04

    lda $0B
    adc #$FF
    and #$07
    ora #$60
    sta $05
Exit99:
*   rts

;---------------------------------------------------------------------------------------------------

UpdateElevator:
    ldx #$20
    stx PageIndex

    LDA UpdateElevatorTable_LoByte - 1, y
    STA CodePtr
    LDA UpdateElevatorTable_HiByte - 1, y
    STA CodePtr + 1
    JMP (CodePtr)

UpdateElevatorTable_HiByte:
    .byte >ElevatorIdle, >LD80E, >ElevatorMove, >ElevatorScroll, >LD8A3, >LD8BF, >LD8A3, >ElevatorMove, >ElevatorStop
UpdateElevatorTable_LoByte:
    .byte <ElevatorIdle, <LD80E, <ElevatorMove, <ElevatorScroll, <LD8A3, <LD8BF, <LD8A3, <ElevatorMove, <ElevatorStop

ElevatorIdle:
    lda SamusOnElevator
    beq ShowElevator
        lda #$04
        bit $030F + $20       ; elevator direction in bit 7 (1 = up)
        bpl +
            asl     ; btn_UP
    *   and Joy1Status
        beq ShowElevator
            ; start elevator!
            jsr StopVertMovement    ; Sets Y == 0
            sty SamusAnimDelay
            sty SamusGravity
            ;tya
            sty ObjVertSpeed + $20

            inc ObjAction + $20     ; sets ObjAction + $20 to $02

            lda #sa_Elevator        ; sa_Elevator == $07
            sta SamusObjAction

            lda #an_SamusFront      ; an_SamusFront == $04
            jsr SetSamusAnim

            lda #128
            sta SamusObjectX        ; center

            lda #112
            sta SamusObjectY        ; center

ShowElevator:
    lda FrameCount
    lsr
    bcc Exit99              ; only display elevator at odd frames
        jmp DrawFrame       ; display elevator
    ; safe

LD80E:
    lda ScrollX
    bne +
        lda MirrorCntrl
        ora #$08
        sta MirrorCntrl

        lda ScrollDir
        and #$01
        sta ScrollDir

        inc ObjAction + $20
        bne ShowElevator       ; branch always
        ; safe

*   lda #$80
    sta SamusObjectX

    lda ObjectX + $20
    sec
    sbc ScrollX
    bmi +
        jsr ScrollLeft
        jmp ShowElevator

*   jsr ScrollRight
    jmp ShowElevator
    ;safe

ElevatorMove:
    lda $030F + $20
    bpl ++    ; branch if elevator going down

        ; move elevator up one pixel
        ldy ObjectY + $20
        bne +
            jsr ToggleObjectHi
            ldy #240
    *   dey
        tya
        sta ObjectY + $20
        jmp ++

    ; move elevator down one pixel
*   inc ObjectY + $20
    lda ObjectY + $20
    cmp #240
    bne +
        jsr ToggleObjectHi
        lda #$00
        sta ObjectY + $20

*   cmp #$83
    bne +      ; move until Y coord = $83
        inc ObjAction + $20
*   jmp ShowElevator

;Elevator Move
LD8A3:
    lda #$08                 ; ElevatorMove
    sec
    isb ObjAction + $20     ;inc ObjAction + $20; lda ObjAction + $20;
    bne +

        lda #$23
        sta AnimFrame + $20
        
        lda #an_SamusFront      ; an_SamusFront == $04
        jsr SetSamusAnim
        beq ShowElevator
        ; safe

*   lda #$01
    jmp AnimDrawObject
    ; safe

; Some kind of elevator logic 
LD8BF:
    ldy $030F + $20
    cpy #$8F    ; Leads-To-Ending elevator?
    bne +
        ; Samus made it! YAY!

        lda #mrtn_IncrementRoutine  ; mrtn_IncrementRoutine == $07
        sta MainRoutine

        ldy #$00
        sty $33

        iny                 ; y == 1
        sty SwitchPending   ; switch to bank 0

        lda #$1D    ; ending
        sta TitleRoutine
        rts

*   tya
    bpl ++
    ldy #$00
    cmp #$84
    bne +
        iny
*   tya
*   ora #$10
    jsr IsEngineRunning

    lda PalToggle
    eor #$07
    sta PalToggle

    ldy InArea
    cpy #$12
    bcc +
        lda #$01
*   sta PalDataPending
    jsr WaitNMIPass
    jsr SelectSamusPal
    jsr StartMusic          ;($LD92C)Start music.
    jsr ScreenOn
    jsr DestroyEnemies

    ;ldx #$20
    ;stx PageIndex

    lda #$6B
    sta SamusAnimResetIndex

    lda #$5F
    sta SamusAnimIndex

    lda #$7A
    sta AnimResetIndex + $20

    lda #$6E
    sta AnimIndex + $20

    inc ObjAction + $20

    lda #$40
    sta Timer1

    rts

StartMusic:
    lda ElevatorStatus
    cmp #$06
    bne +
        lda $032F
        bmi ++

*   lda AreaMusicFlag           ;Load proper bit flag for area music.
    ldy ItemRmMusicSts
    bmi ++
    beq ++

*       lda #$81
        sta ItemRmMusicSts
        lda #$20            ;Set flag to play item room music.

*   ora MusicInitFlag       ;
    sta MusicInitFlag       ;Store music flag info.
    rts 

ElevatorScroll:
    lda ScrollY
    bne ElevScrollRoom  ; scroll until ScrollY = 0

        inc ObjAction + $20     ; Set to #$05

        lda #$4E
        sta SamusAnimResetIndex

        ldy #$41
        sty SamusAnimIndex

        dey         ; Y = #$40
        sty Timer1

        lda #$5D
        sta AnimResetIndex + $20

        lda #$50
        sta AnimIndex + $20

        bne ShowElevator_Trampoline    ; branch always
        ; safe

ElevatorStop:
    lda ScrollY
    bne ElevScrollRoom    ; scroll until ScrollY = 0
        ;lda #sa_Stand          ; A == 0 == #sa_Stand here
        sta SamusObjAction
        jsr StopHorzMovement
        ;ldx PageIndex   ; #$20
        lda #$01    ; ElevatorIdle
        sta ObjAction + $20

        lda $030F + $20
        eor #$80    ; switch elevator direction
        sta $030F + $20
        
        bmi ShowElevator_Trampoline
            jsr ToggleScroll
            sta MirrorCntrl
ShowElevator_Trampoline:
    *   jmp ShowElevator

ElevScrollRoom:
    lda $030F + $20
    bpl +      ; branch if elevator going down
        jsr ScrollUp
        jmp ShowElevator

*   jsr ScrollDown
    jmp ShowElevator

SamusOnElevatorOrEnemy:
    ldy #$00                ;
    sty SamusOnElevator     ;Assume Samus is not on an elevator or on a frozen enemy.
    sty OnFrozenEnemy       ;

    lda SamusObjectY
    sta $06

    lda SamusObjectX
    sta $08

    lda SamusObjectHi
    eor PPUCNT0ZP
    and #$01
    sta $0A

StandingOnFrozenEnemyCheck:
    ldx #$50
StandingOnFrozenEnemyLoop:
*   lda EnStatus,x
    cmp #$04
    bne +
    
        ;GetXEnemyRoomPosition_07_09_0B:  
        lda EnYRoomPos,x
        sta $07  ; Y coord

        lda EnXRoomPos,x
        sta $09  ; X coord

        lda EnNameTable,x     ; hi coord
        eor PPUCNT0ZP
        anc #$01
        sta $0B

        lda EnRadY,x
        adc SamusObjRadY
        sta $04

        lda EnRadX,x
        adc #$04        ;SamusObjRadX always == 4
        sta $05

        jsr LF1FA
        bcs +
            jsr LD9BA
            bne +
                inc OnFrozenEnemy       ;Samus is standing on a frozen enemy.
                bne StandingOnElevator
*   txa
    sbx #$10
    bpl StandingOnFrozenEnemyLoop

StandingOnElevator:
*   lda ElevatorStatus
    beq +
        ;ldy #$00
        ldx #$20
        jsr GetObjectXCoordData
        bcs +
            jsr LD9BA
            bne +
                inc SamusOnElevator     ;Samus is standing on elevator.
*   rts

LD9BA:
    lda $10
    and #$02
    bne +
        ldy $11
        iny
        cpy $04
        beq Exit8

*   lda SamusHit
    and #$38
    ora $10
    ora #$40
    sta SamusHit
Exit8:
    rts

; UpdateStatues
; =============

UpdateStatues:
    ;lda #$60
    ;sta PageIndex

    dey
    bne +
        jsr LDAB0
        ldy #$01
        jsr LDAB0
        bcs +
            inc ObjAction + $60
*   ldy ObjAction + $60
    cpy #$02
    bne +++
        lda KraidStatueStat
        bpl +
            ldy #$02
            jsr LDAB0
    *   lda RidleyStatueStat
        bpl +
            ldy #$03
            jsr LDAB0
    *   bcs +
            inc ObjAction + $60

*   ldx #$60
    stx PageIndex
    jsr LDA1A

    ldx #$61
    jsr LDA1A

    lda $54
    bmi Exit0
        lda DoorStatus
        bne Exit0
            lda KraidStatueStat
            and RidleyStatueStat
            bpl Exit0

            MakeTheBridgeToTourianAppear:
            .scope
                sta $54
                ldx #$70
                ldy #$08
                _loop:

                    lda #$03
                    sta $0500,x

                    tya 
                    asl 
                    sta $0507,x

                    adc #$08
                    sta TileWRAMLo,x

                    lda #$04
                    sta TileType,x

                    lda #$66            ; Since the statue nametable is always #$01, this can be hard coded
                    sta TileWRAMHi,x

                    txa
                    sbx #$10
                    dey

                    bne _loop
            .scend
Exit0:
    rts


; X can be 60 or 61 here
; So these variables offset by X are probably wrong?
LDA1A:
    lda AnimDelay,x
    bmi LDA3D_END

        lda #$01
        sta AnimDelay,x
        lda $030F,x
        and #$0F
        beq LDA3D_END

            inc AnimDelay,x
            dec $030F,x
            lda $030F,x
            and #$0F
            bne LDA3D_END

                lda AnimDelay,x
                ora #$80
                sta AnimDelay,x
                sta $681B,x
                inc AnimDelay,x
                txa
                pha
                    and #$01
                    pha
                        tay
                        jsr LDAB0
                    pla
                    tay
                    iny
                    iny
                    jsr LDAB0
                pla
                tax
LDA3D_END:

    ; set the statue Y coord
    lda $030F,x
    sta ObjectY + $60

    ; set the statue X coord
    txa
    lsr 
    lda #$88
    bcc + 
        lda #$68  
*   sta ObjectX + $60 

    lda $681B,x
    beq ++
    bmi +
        lda AnimDelay,x
        cmp #$01
        bne +
            lda AnimIndex,x
            beq +++
                dec $030F,x
                lda TriangleSFXFlag
                ora #$10
                sta TriangleSFXFlag

*   lda #$00
*   sta AnimIndex,x

    ; HCSS - clever math and illegal op to replace a table lookup
*   txa
    anc #$01
    adc #$65
    sta AnimFrame + $60

    lda $681B,x
    beq +
    bmi +
        lda FrameCount
        lsr
        bcc Exit31    ; only display statue at odd frames

*   jmp DrawFrame       ; display statue
        ; safe

LDAB0:
    lda Table0E,y
    sta TileWRAMLo + $C0

    lda #$64
    cpy #$01
    bcs +
        lda #$65
    * sta TileWRAMHi + $C0 

    lda #$09
    sta TileAnimFrame + $C0

    ldx #$C0
    stx PageIndex

    jsr DrawTileBlast

    lda #$60
    sta PageIndex
Exit31:
    rts

;------------------------------------------[ Update items ]-----------------------------------------

UpdateItems:
LDB37:  LDA #$40            ;PowerUp RAM starts at $0340.
LDB39:  STA PageIndex           ;

LDB3B:  LDX #$00            ;Check first item slot.
LDB3D:  JSR CheckOneItem        ;($DB42)Check current item slot.
LDB40:  LDX #$08            ;Check second item slot.

CheckOneItem:
LDB42:  STX ItemIndex           ;First or second item slot index(#$00 or #$08).
LDB44:  LDY PowerUpType,x       ;
LDB47:  INY             ;Is no item present in item slot(#$FF)?
LDB48:  BEQ Exit31               ;If so, branch to exit.

LDB4A:  LDA PowerUpYCoord,x     ;
LDB4D:  STA PowerUpY            ;

LDB50:  LDA PowerUpXCoord,x     ;Store y, x and name table coordinates of power up item.
LDB53:  STA PowerUpX            ;

LDB56:  LDA PowerUpNameTable,x      ;
LDB59:  STA PowerUpHi           ;

LDB5C:  JSR GetObjCoords        ;($D79F)Find object position in room RAM.
;LDB5F:  LDX ItemIndex           ;Index to proper power up item.
LDB61:  LDY #$00            ;Reset index.
LDB63:  LDA ($04),y         ;Load pointer into room RAM.
LDB65:  CMP #$A0            ;Is object being placed on top of a solid tile?
LDB67:  BCC Exit31               ;If so, branch to exit.
LDB69:  LDA PowerUpType,x       ;
LDB6C:  AND #$0F            ;Load power up type byte and keep only bits 0 thru 3.
LDB6E:  ORA #$50            ;Set bits 4 and 6.
LDB70:  STA PowerUpAnimFrame        ;Save index to find object animation.

LDB73:  LDA FrameCount          ;
LDB76:  asr #$07            ;Color affected every other frame. ;the 2 LSBs of object control byte change palette of object.
LDB78:  ORA #$80            ;Indicate ObjectCntrl contains valid data by setting MSB.
LDB7A:  STA ObjectCntrl         ;Change color of item every other frame.

LDB7C:  LDA SpritePagePos       ;Load current index into sprite RAM.
LDB7E:  PHA             ;Temp save sprite RAM position.
LDB7F:  LDA PowerUpAnimIndex,x      ;Load entry into FramePtrTable for item animation.
LDB82:  JSR DrawFrame           ;($DE4A)Display special item.

LDB85:  PLA             ;Restore sprite page position byte.
LDB86:  CMP SpritePagePos       ;Was power up item successfully drawn?
LDB88:  BEQ Exit31           ;If not, branch to exit.
LDB8A:  TAX             ;Store sprite page position in x.
LDB8B:  LDY ItemIndex           ;Load index to proper power up data slot.
LDB8D:  LDA PowerUpType,y       ;Reload power up type data.
LDB90:  LDY #$01            ;Set power up color for ice beam orb.
LDB92:  CMP #$07            ;Is power up item the ice beam?
LDB94:  BEQ +               ;If so, branch.

LDB96:  DEY             ;Set power up color for long/wave beam orb.
LDB97:  CMP #$06            ;Is power up item the wave beam?
LDB99:  BEQ +               ;If so, branch.
LDB9B:  CMP #$02            ;Is power up item the long beam?
LDB9D:  BNE ++              ;If not, branch.
LDB9F:* TYA             ;Transfer color data to A.
LDBA0:  STA SpriteRAM+6,x     ;Store power up color for beam weapon.
LDBA3:  LDA #$FF            ;Indicate power up obtained is a beam weapon.

LDBA5:* TAY                 ;Temporarily store power up type.
;LDBA8:  LDY #$00            ;Index to object 0(Samus).
LDBA6:  LDX #$40            ;Index to object 1(power up).
LDBAA:  JSR IsSamusTouchingObjectX      ;($DC7F)Determine if Samus is touching power up.
;LDBAD:  TYA             ;Restore power up type byte.
LDBAE:  BCS Exit31           ;Carry clear=Samus touching power up. Carry set=not touching.

;LDBB0:  TAY             ;Store power-up type byte in Y.

;PowerUpMusic:
    LDA #MUS_PWR_UP
    ORA MultiSFXFlag
    STA MultiSFXFlag

LDBB4:  LDX ItemIndex           ;X=index to power up item slot.
LDBB6:  INY             ;Is item obtained a beam weapon?
LDBB7:  BEQ +               ;If so, branch.
LDBB9:  LDA PowerUpNameTable,x      ;
LDBBC:  STA $08             ;Temp storage of nametable and power-up type in $08
LDBBE:  LDA PowerUpType,x       ;and $09 respectively.
LDBC1:  STA $09             ;
LDBC3:  JSR GetItemXYPos        ;($DC1C)Get proper X and Y coords of item, save in history.
LDBC6:* LDA PowerUpType,x       ;Get power-up type byte again.
LDBC9:  TAY             ;
LDBCA:  CPY #$08            ;Is power-up item a missile or energy tank?
LDBCC:  BCS MissileEnergyPickup ;If so, branch.
LDBCE:  CPY #$06            ;Is item the wave beam or ice beam?
LDBD0:  BCC MakeBitMask         ;If not, branch.
LDBD2:  LDA SamusGear           ;Clear status of wave beam and ice beam power ups.
LDBD5:  AND #$3F            ;
LDBD7:  STA SamusGear           ;Remove beam weapon data from Samus gear byte.

; MakeBitMask
; ===========
;In: Y = bit index. Out: A = bit Y set, other 7 bits zero.

MakeBitMask:
LDB2F:  SEC
LDB30:  LDA #$00
MakeBitMaskLoop:
LDB32:  ROL
LDB33:  DEY
LDB34:  BPL MakeBitMaskLoop

LDBDD:  ORA SamusGear           ;
LDBE0:  STA SamusGear           ;Update Samus gear with new beam weapon.

LDBE3:* LDA #$FF 
LDBE5:  STA PowerUpDelay        ;Initiate delay while power up music plays.
LDBE8:  STA PowerUpType,x       ;Clear out item data from RAM.
LDBEB:  LDY ItemRmMusicSts      ;Is Samus not in an item room?
LDBED:  BEQ LDBF1               ;If not, branch.
            LDY #$01            ;Restart item room music after special item music is done.
LDBF1:* STY ItemRmMusicSts      ;
LDBF3:  JMP SelectSamusPal      ;($CB73)Set Samus new palette.

MissileEnergyPickup:
LDBF7:* BEQ EnergyTankPickup    ;Branch if item is an energy tank.
LDBF9:  
    ; carry always set here 
    lda #$04
    adc MissileCount
    sta MissileCount

    ; overflow should be impossible so carry is clear here
    lda #$05 
    adc MaxMissiles
    sta MaxMissiles

    jsr CacheMissileGraphics

LDBFE:  BNE LDBE3             ;Branch always.

; HCSS - There are more than 6 energy tanks in the game, but you can only hold 6
EnergyTankPickup:
LDC00:* LDA TankCount           ;
LDC03:  CMP #$06                ;Has Samus got 6 energy tanks?
LDC05:  BEQ LDC0A               ;If so, she can't have any more.
LDC07:  INC TankCount           ;Otherwise give her a new tank.
LDC0A:* LDA TankCount           ;
LDC0D:  asl
        asl
        asl
        asl                 ;Get tank count and shift into upper nibble.
LDC10:  ORA #$09            ;
LDC12:  STA HealthHi            ;Set new tank count. Upper health digit set to 9.
LDC15:  LDA #$99            ;Max out low health digit.
LDC17:  STA HealthLo            ;Health is now FULL!
LDC1A:  BNE LDBE3           ;Branch always.
        ; Safe

;It is possible for the current nametable in the PPU to not be the actual nametable the special item
;is on so this function checks for the proper location of the special item so the item ID can be
;properly calculated.

GetItemXYPos:
LDC1C:  LDA MapPosX         ;

Bank07_LDC1E:  
        STA $07             ;Temp storage of Samus map position x and y in $07
LDC20:  LDA MapPosY         ;and $06 respectively.
LDC22:  STA $06             ;
LDC24:  LDA ScrollDir           ;Load scroll direction and shift LSB into carry bit.
LDC26:  LSR             ;
LDC27:  PHP             ;Temp storage of processor status.
LDC28:  BEQ +               ;Branch if scrolling up/down.
LDC2A:  BCC ++              ;Branch if scrolling right.

;Scrolling left.
LDC2C:  LDA ScrollX         ;Unless the scroll x offset is 0, the actual room x pos
LDC2E:  BEQ ++              ;needs to be decremented in order to be correct.
LDC30:  DEC $07             ;
LDC32:  BCS ++              ;Branch always.

LDC34:* BCC +               ;Branch if scrolling up.

;Scrolling down.
LDC36:  LDA ScrollY         ;Unless the scroll y offset is 0, the actual room y pos
LDC38:  BEQ +               ;needs to be decremented in order to be correct.
LDC3A:  DEC $06             ;

LDC3C:* LDA PPUCNT0ZP           ;If item is on the same nametable as current nametable,
LDC3E:  EOR $08             ;then no further adjustment to item x and y position needed.
; HCSS - Pitfalls of ANC
LDC40:  AND #$01            ;
LDC42:  PLP             ;Restore the processor status and clear the carry bit.
LDC43:  CLC             ; This is a tricky CLC becase it's after the PLP
LDC44:  BEQ +               ;If Scrolling up/down, branch to adjust item y position.

LDC46:  ADC $07             ;Scrolling left/right. Make any necessary adjustments to
LDC48:  STA $07             ;item x position before writing to unique item history.

; TODO - might be able to assume something that can make this a branch instead of a JMP
LDC4A:  JMP AddItemToHistory        ;($DC51)Add unique item to unique item history.

LDC4D:* ADC $06             ;Scrolling up/down. Make any necessary adjustments to
LDC4F:  STA $06             ;item y position before writing to unique item history.

AddItemToHistory:
LDC51:  JSR CreateItemID        ;($DC67)Create an item ID to put into unique item history.
AddItemToHistoryWithPreloadedItemID:
LDC54:  LDY NumUniqueItems     ;Store number of uniqie items in Y.
LDC57:  LDA $06             ;
LDC59:  STA UnqItmHist,y     ;Store item ID in inuque item history.

LDC5C:  LDA $07             ;
LDC5E:  STA UnqItmHist+1,y   ;
LDC61:  INY             ;Add 2 to Y. 2 bytes ber unique item.
LDC62:  INY             ;
LDC63:  STY NumUniqueItems     ;Store new number of unique items.
LDC66:  RTS             ;

;-----------------------------------------------------------------------------------------------------

IsSamusTouchingObjectX:
    lda SamusObjectY
    sta $06
    
    lda SamusObjectX
    sta $08

    lda SamusObjectHi
    eor PPUCNT0ZP
    and #$01
    sta $0A

GetObjectXCoordData:
    lda ObjectY,x
    sta $07

    lda ObjectX,x
    sta $09
    
    lda ObjectHi,x
    eor PPUCNT0ZP
    anc #$01
    sta $0B

    lda ObjRadY,x
    adc SamusObjRadY 
    sta $04

    lda ObjRadX,x
    adc #$04        ; Samus is always X Radius 4 
    sta $05

.scope
; Does not clobber X or Y
; Carry bit is set if samus can fall. Carry bit is clear if samus is standing on something 
LF1FA:

    lda #$02
    sta $10
    and ScrollDir
    bne DC_Horizontal

DC_Vertical:
    lda $0B
    cmp $0A
    bne DC_VYCrossPage

    lda $07
    sbc $06

    bcs DC_VYSameAbsReady

    eor #$FF
    adc #$01
    inc $10

DC_VYSameAbsReady:
    sta $11
    cmp $04
    bcs DC_VerticalExit

    asl $10

DC_VerticalX:
    lda $09
    sec
    sbc $08

    bcs DC_VXAbsReady

    eor #$FF
    adc #$01
    inc $10

DC_VXAbsReady:
    sta $0F
    cmp $05

DC_VerticalExit:
    rts

DC_VYCrossPage:
    bcc DC_VYCrossNegative

    lda $07
    sbc $06

    bcs DC_VYBaseHigh1
    bcc DC_VYBaseHigh0        ; always taken here
    ; safe

DC_VYCrossNegative:

    inc $10

    lda $06
    sec
    sbc $07

    bcs DC_VYBaseHigh1

DC_VYBaseHigh0:

    cmp #$10
    bcc DC_VerticalHighFail

    sbc #$10
    bcs DC_VYCrossReady

DC_VYBaseHigh1:

    cmp #$10
    bcs DC_VExit

    adc #$F0

DC_VYCrossReady:
    sta $11
    cmp $04
    bcs DC_VerticalExit

    asl $10
    bne DC_VerticalX

DC_VerticalHighFail:
    sec
DC_VExit:
    rts

DC_Horizontal:
    lda $07
    sec
    sbc $06

    bcs DC_HYSameAbsReady

    eor #$FF
    adc #$01
    inc $10

DC_HYSameAbsReady:
    sta $11
    cmp $04
    bcs DC_HorizontalExit

    asl $10

    lda $0B
    cmp $0A
    bne DC_HXCrossPage

    lda $09
    sbc $08

    bcs DC_HXSameAbsReady

    eor #$FF
    adc #$01
    inc $10

DC_HXSameAbsReady:
    sta $0F
    cmp $05

DC_HorizontalExit:
    rts

DC_HXCrossPage:
    bcc DC_HXCrossNegative

    lda $09
    sbc $08

    bcs DC_HorizontalHighFail

DC_HXCrossReady:
    sta $0F
    cmp $05
    rts

DC_HXCrossNegative:
    inc $10

    lda $08
    sec
    sbc $09

    bcc DC_HXCrossReady

DC_HorizontalHighFail:
    rts

;Bank07_LE449:
;    lda #$00
;    sec
;    sbc $00
;    sta $00
;
;    lda #$00
;    sbc $01
;    sta $01
;    inc $10
;Exit17:
;    rts

.scend

; UpdateObjAnim
; =============
; Move to object's next frame of animation

; Clobbers Y
; Sets X to PageIndex
UpdateObjAnim:
;LDC8F:  
    ldx PageIndex
    beq UpdateSamusObjAnim

        LDY AnimDelay,x
        BEQ +                       ; is it time to move to the next anim frame?
            DEC AnimDelay,x         ; nope
            BNE UpdateObjAnimExit   ; exit if still not zero (don't update animation)
    *   STA AnimDelay,x             ; set initial anim countdown value
        LDY AnimIndex,x

    UpdateObjAnimLoop:
        LDA ObjectAnimIdxTbl,y      ;($8572)Load frame number.
        BEQ +                       ; has end of anim been reached?
            STA AnimFrame,x         ; store frame number
            INY                     ; inc anim index
            TYA
            STA AnimIndex,x         ; store anim index
        UpdateObjAnimExit:
            RTS

    *   LDY AnimResetIndex,x        ; reset anim frame index
        JMP UpdateObjAnimLoop       ; do first frame of animation

; Same as above, but runs quicker because of the Samus ZP
UpdateSamusObjAnim:
    ldy SamusAnimDelay 
    beq + 
        dec SamusAnimDelay 
        bne UpdateSamusObjAnimExit 

*   sta SamusAnimDelay 
    ldy SamusAnimIndex 

    UpdateSamusObjAnimLoop:
        lda ObjectAnimIdxTbl,y 
        beq +                       
            sta SamusAnimFrame           
            iny 
            sty SamusAnimIndex 
        UpdateSamusObjAnimExit:
            rts

*   ldy SamusAnimResetIndex 
    jmp UpdateSamusObjAnimLoop 

;-----------------------------------------------------------------------------------------------------

MoveEnemies_Continued:
    lda #$00
    sta ObjectCntrl         ;Clear object control byte.
    pla 
    pla 
    ;LDX PageIndex
LDCFC:  
    ldy EnDataIndex,x
    lda InArea 
    cmp #$13
    bne +
        cpy #$04
        beq KillObject2 
            cpy #$02
            beq KillObject2 

*   lda $040C,x
    asl 
    bmi OnBossKilled 

        lda $968B,y
        sta $00

        lda $977B,y
        asl              
        and #$20
        sta EnDataIndex,x

        lda #$05
        sta EnStatus,x

        lda #$60
        sta $040D,x

        lda RandomNumber1 
        cmp #$10
        bcc LDD5B 

            MoveEnemies_Continued_Loop:
            *   and #$07
                tay 
                lda ItemDropTbl,y
                sta EnAnimFrame,x
                cmp #$80
                bne TurnEnemyIntoItemDrop 

                TurnEnemyIntoMissleDrop:
                    ldy MaxMissilePickup 
                    cpy CrntMslePickups 
                    beq LDD5B 
                        lda MaxMissiles 
                        beq LDD5B 
                            inc CrntMslePickups 
EXIT_67:
*   rts 

TurnEnemyIntoItemDrop:
*   ldy MaxEnergyPickup 
    cpy CrntEnrgyPickups 
    beq LDD5B 
        inc CrntEnrgyPickups 
        cmp #$89
        bne EXIT_67 
            lsr $00
            bcs EXIT_67 

; When in tourian it looks like
; KeepTrackOfHowManyRoomPickupsHaveDropped goes into an infinite loop
; sometimes when a metroid is killed.
; Tested with NARPASSWORD.
LDD5B:
    ;ldx PageIndex
    lda InArea 
    cmp #$13
    beq KeepTrackOfHowManyRoomPickupsHaveDropped 

    KillObject2:
    *   lda #$00
        sta EnStatus,x
        rts

KeepTrackOfHowManyRoomPickupsHaveDropped:
*   lda RandomNumber1 

    ldy #$00
    sty CrntEnrgyPickups 
    sty CrntMslePickups 

    iny 
    sty MaxEnergyPickup 
    sty MaxMissilePickup 
    bne MoveEnemies_Continued_Loop  ; branch always
    ; safe

OnBossKilled:
;PowerUpMusic:
    LDA #MUS_PWR_UP         ; MUS_PWR_UP == $40
    ORA MultiSFXFlag 
    STA MultiSFXFlag 

    lda InArea
    and #$0F
    sta MiniBossKillDly
    lsr 
    tay 
    sta KraidStatueStat - 1, y 

    clc                 ; because of the lsr above, we need this
    lda #75
    adc MissileCount 
    sta MissileCount 

    lda #75
    adc MaxMissiles 
    sta MaxMissiles 

    jsr CacheMissileGraphics 
    bne LDD5B               ; Branch always
    ; safe
    
; TODO - This kicks off the fat slow
; HUGBEES #3  - %7 of average frame time is spent here

; Move this to the most common jmpSomethingAboutMovement line
; Called from Bank03 and Bank07
SomethingAboutMovement:
    ldx PageIndex          ; This is required (at least in bank 03)
    ldy EnAnimFrame,x
    cpy #$F7
    bne MoveEnemies
        jmp ClearObjectCntrl_2

MoveEnemies:

    lda EnemyFramePtrTbl_Lo,y       ; Y == EnAnimFrame,x (where X == PageIndex) here
    sta $00
    
    lda EnemyFramePtrTbl_Hi,y
    sta $01
    
    ldy #$00            
    sty $0F

    lax ($00),y         
    sta $04             

    and #$C0         
    ora #$20         
    ora Div16Table, x
    and #$E3         
    sta $05

    lda ObjectCntrl
    bpl +

        ; $04 still contains the original source byte.
        ; Combine source bits 6–7 with ObjectCntrl bits 0–5.
        eor $04
        and #$3F
        eor $04
        sta $05

*   and #$10
    asl 
    asl 
    eor $04
    sta $04

    txa             ;Discard upper nibble so only entry number into
    and #$0F        ;PlacePtrTbl remains.
    tax             ;Transfer to X to use as an index to find proper

    lda EnemyPlacePtrTbl_Lo,x
    sta $02
    
    lda EnemyPlacePtrTbl_Hi,x
    sta $03

    ;LDY #$00                   ; GetSpriteCntrlData sets Y to 0
    CPX #$01
    BNE +
        LDX PageIndex
        INC EnCounter,x
        LDA EnCounter,x
        PHA
            AND #$03
            TAY
            LDA $05
            AND #$3F
            ORA ExplodeRotationTbl,y
            STA $05
        PLA
        CMP #$19
        BNE ++
            JMP MoveEnemies_Continued

*   ldx PageIndex
*   ldy #$01
    lda ($00),y
    sta EnRadY,x

    iny 
    lda ($00),y
    sta EnRadX,x

    iny 
    sty $11

    tay             ; Y = horizontal radius, no need for the $09 scratch.

    lda ScrollDir
    and #$02
    bne _EnemyHorzVisibility

    _EnemyVertVisibility:
        lda EnYRoomPos,x
        sec
        sbc ScrollY
        sta $10

        lda EnNameTable,x
        jsr IsObjectVisible_VertCore
        beq _EnemyNotVisible

            lda EnXRoomPos,x
            sec
            sbc ScrollX
            sta $0E
            jmp _EnemyVisible
            ; safe
            
_EnemyHorzVisibility:
    lda EnXRoomPos,x
    sec
    sbc ScrollX
    sta $0E

    lda EnNameTable,x
    jsr IsObjectVisible_HorzCore
    beq _EnemyNotVisible

        lda EnYRoomPos,x
        sec
        sbc ScrollY
        sta $10

_EnemyVisible:
    lda EnAttr_05,x
    ora #$02
    sta EnAttr_05,x
    jmp DoDrawSpriteObject
    ; safe

_EnemyNotVisible:
    lda EnAttr_05,x
    and #$FD
    sta EnAttr_05,x
    jmp ClearObjectCntrl_2
    ; safe

DrawSamusFrame:
    ldy SamusAnimFrame
    cpy #$F7
    bne DrawFrameSharedPart

    ClearObjectCntrl_2:
        lda #$00              ; A == 0 here
        sta ObjectCntrl       ;Clear object control byte.
        rts                   ;

AnimDrawObject:
LDE47:  jsr UpdateObjAnim       ;($DC8F)Update animation if needed.

DrawFrame:
LDE4A:  ldx PageIndex           ;Get index to proper object to work with.
        beq DrawSamusFrame

LDE4C:  ldy AnimFrame,x         ;
LDE4F:  cpy #$F7                ;Is the frame valid?
LDE51:  beq ClearObjectCntrl_2  ;Branch if no.

; HCSS - just pulled random crap out that might be important

        ; We don't need to do this stuff for Samus' animations
        lda ObjectY,x 
        sta $0A         

        lda ObjectX,x       ;Copy object y and x room position and name table
        sta $0B             ;data into $0A, $0B and $06 respectively.           

        lda ObjectHi,x 
        sta $06        

DrawFrameSharedPart:
LDE74:  lda FramePtrTable_Lo,y     ;  y == AnimFrame,x here
LDE77:  sta $00             ;

LDE79:  lda FramePtrTable_Hi,y       ;Entry from FramePtrTable is stored in $0000.
LDE7C:  sta $01             ;

;GetSpriteCntrlData:
    ldy #$00            ;
    sty $0F             ;Clear index into placement data.   

    lax ($00),y         ;Load control byte from frame pointer data.
    sta $04             ;Store value in $04 for processing below. ;Keep a copy of the value in x as well.   

    and #$C0            ;keep bits 6-7 (pre-mirror flip bits)
    ora #$20            ;set bit 5 (draw behind background)
    ora Div16Table, x   ;OR in raw table byte (X still = control byte)
    and #$E3            ;strip table's stray bits 2-4, keep 7,6,5,1,0
    sta $05 

    lda ObjectCntrl
    bpl +

        ; $04 still contains the original source byte.
        ; Combine source bits 6–7 with ObjectCntrl bits 0–5.
        eor $04
        and #$3F
        eor $04
        sta $05
    
        lda ObjectCntrl

*   and #$10
    asl 
    asl 
    eor $04
    sta $04

    txa                       ;Discard upper nibble so only entry number into
    and #$0F                  ;PlacePtrTbl remains.
    tax                       ;Transfer to X to use as an index to find proper placement data segment.

    lda PlacePtrTable_Lo,x 
    sta $02                

    lda #$87
    ;lda PlacePtrTable_Hi,x       ;Store pointer from PlacePtrTbl in $0002.
    sta $03 

    ;Special case for Samus exploding.
    cpx #$07                        ;Is Samus exploding?
    bne DrawFramePPUPart            ;If not, branch to skip this section of code.       
        inc ObjectCounter           ;Incremented every frame during explode sequence.
        lda ObjectCounter           ;Bottom two bits used for index into ExplodeRotationTbl.
        and #$03                    ;Use 2 LSBs for index into ExplodeRotationTbl.
        tax                         ;

        lda $05                     ;Drop mirror control bits from sprite control byte.
        and #$3F                    ;
        ora ExplodeRotationTbl,x    ;Use mirror control bytes from table(Base is $DC8B).
        sta $05                     ;Save modified sprite control byte.

        lda ObjectCounter
        cmp #$19                    ;After 25 frames, Move on to second part of death 
        bne DrawFramePPUPart        ;handler, else branch to skip the rest of this code.   

            lda #sa_Dead2           ;
            sta SamusObjAction      ;Move to next part of the death handler.

            lda #$28                ;
            sta SamusAnimDelay      ;Set animation delay for 40 frames(.667 seconds).       
            pla                     ;Pull last return address off of the stack.
            pla                     ;

            sty ObjectCntrl         ;Y = 0 here; Clear object control byte.
            rts                     ;

DrawFramePPUPart:
    iny
    lda ($00),y
    ldx PageIndex       ;
    bne DrawEnemyFramePPUPart

    ; Handle PageIndex == 0 aka Samus Case
    DrawSamusFramePPUPart:
        ; Samus Radius Y is either #$08 if she's rolled up or #$0F if she's standing
        ; Samus Radius X is always #$04 no matter what so we don't need to set it 

        ; TODO: Move the SamusObjRadY to her getting in and out of "ball" form
        ; if we can do that, it doesn't need to be reset every frame and can save a bit of time
        sta SamusObjRadY 

        iny
        iny
        sty $11

        ; Pulling positional updates out of "IsObjectVisible" while just assuming Samus will always be visible
        ; Update X position
        lda SamusObjectX            
        sec                
        sbc ScrollX        
        sta $0E   

        ; update Y position
        lda SamusObjectY                          
        sec                ; Needed
        sbc ScrollY        
        sta $10 

        ; Since the Screen height is only 240 and not 255, when we are moving between
        ; name tables (screens) vertically, we need to adjust by subtracting 10 to handle that case
        lda SamusObjectHi
        eor PPUCNT0ZP
        and #$01  
        beq + 
        bcs + 

            lda $10
            sbc #$0F        ; Carry is clear: subtract $10
            sta $10

        ; We also jump to GetNextFrameByte because Y is already what it needs to be to kick off that chain.
    *   ldx SpritePagePos   
        jmp GetNextFrameByte        ; I don't think SpritePagePos can ever be zero for samus 
        ; safe

DrawEnemyFramePPUPart:
    sta ObjRadY,x

    iny
    lda ($00),y
    sta ObjRadX,x

    iny
    sty $11
    tay                         ; Y = horizontal radius.

    lda ScrollDir
    and #$02
    bne _ObjectHorzVisibility

    _ObjectVertVisibility:
        lda ObjectY,x
        sec
        sbc ScrollY
        sta $10

        lda ObjectHi,x
        jsr IsObjectVisible_VertCore
        beq _ObjectInvisible

            lda ObjectX,x
            sec
            sbc ScrollX
            sta $0E
            jmp _ObjectVisible
            ; safe

    _ObjectHorzVisibility:
        lda ObjectX,x
        sec
        sbc ScrollX
        sta $0E

        lda ObjectHi,x
        jsr IsObjectVisible_HorzCore
        beq _ObjectInvisible

            lda ObjectY,x
            sec
            sbc ScrollY
            sta $10

    _ObjectVisible:
        lda #$01
        sta ObjectOnScreen,x

    DoDrawSpriteObject:
        ldx SpritePagePos       ;Load index into next unused sprite RAM segment.
        jmp DrawSpriteObject        ;($DF19)Start drawing object.
        ; safe

    _ObjectInvisible:
        sta ObjectOnScreen,x
        sta ObjectCntrl         ;Clear object control byte.
        rts 

;----------------------------------[ Sprite placement routines ]-------------------------------------

;Special case for Samus exploding.
SamusExplodeDisplacement:
    adc ObjectCounter           ;Increments every frame Samus is exploding. Initial=#$01.
SamusExplodeDisplacement_2:
    tay 
    lda ExplodeIndexTbl+2,y     ;Get data from ExplodePlacementTbl.
    pha                         ;Save data on stack.
        lda $0F                 ;Load placement data index.
        clc 
        adc #$0C                ;Move index forward by 12 bytes. to find y
        tay                     ;placement data.
    pla                         ;Restore A with ExplodePlacementTbl data.
    clc 
    adc ($02),y                 ;Add table displacements with sprite placement data.
    bit $04 
    bmi NegativeDisplacementY   ;Branch if MSB in $04 is set(Flips object).
        clc
        bpl AfterYDisplacement  ;branch always
        ; safe

.scope
ExplodeXDisplace:
    ldy PageIndex           ;Load index to proper enemy slot.
    lda EnCounter,y         ;Load counter value.
    ldy IsSamus             ;Is Samus the one exploding?
    beq _Skip1              ;If not, branch.
        lda ObjectCounter   ;Load object counter if it is Samus who is exploding.
_Skip1:
    asl                     ;*2. Move sprite in x direction 2 pixels every frame.
    pha                     ;Store value on stack.
    ldy $0F 
    lda ($02),y             ;Load placement data byte.
    lsr 
    bcs _Skip2              ;Check if LSB is set. If not, the byte stored on stack
        pla                 ;Will be twos complimented and used to move sprite in
        eor #$FF            ;the negative x direction.
        adc #$01
        pha
_Skip2:
    lda IdentityTable + $0C, y
    ;tya                     ;Load placement data index.
    ;clc 
    ;adc #$0C                ;Move index forward by 12 bytes. to find x
    tay                     ;placement data.
    pla                     ;Restore A with x displacement data.
    clc 
    adc ($02),y             ;Add x displacement with sprite placement data.
    jmp XDisplacementBitCheck   ;Branch to add x placement values to sprite coords.
    ; safe
.scend

WriteSpriteRAM:
    sta SpriteRAM+1,x
    ldy $0F             ;Load index for placement data.

.scope
YDisplacement:
    lda ($02),y         ;Load placement data byte.
    tay 
    and #$F0            ;Check to see if this is placement data for the object
    cmp #$80            ;exploding.  If so, branch.
    beq ExplodeYDisplace 
        tya             ;Restore placement data byte to A.
        bit $04 
        bmi NegativeDisplacementY    ;Branch if MSB in $04 is set(Flips object).
        bpl _ClearAndExit
        ; safe

ExplodeYDisplace:
    tya             ;Transfer placement byte back into A.
    asr #$0E            ;Discard bits 7,6,5,4 and 0.
    tay 
    lda ExplodeIndexTbl,y       ;Index into ExplodePlacementTbl.
    ldy IsSamus 
    bne SamusExplodeDisplacement  ;Is Samus the object exploding? if so, branch.
        ldy PageIndex           ;Load index to proper enemy data.
        adc EnCounter,y         ;Increment every frame enemy is exploding. Initial=#$01.
        jmp SamusExplodeDisplacement_2 ;Jump to load explode placement data.
        ; safe

NegativeDisplacementY:
    eor #$FF 
    sec                 ;NOTE:Setting carry makes solution 1 higher than expected.
    adc #$F8            ;If flip bit is set in $04, this function flips the
_ClearAndExit:
    sec
.scend

AfterYDisplacement:
LDEEB:  adc $10                 ;Add initial Y position.
        sec 
        sbc #$02 
LDEED:  sta SpriteRAM,x         ;Store sprite Y coord.
LDEF3:  inc $0F                 ;Increment index to next byte of placement data.

LDEFC:  lda ObjectCntrl 
LDEFE:  asl                     ;Move horizontal mirror control byte to bit 6 and
LDEFF:  asl                     ;discard all other bits.
LDF00:  and #$40 
LDF02:  eor $05                 ;Use it to override sprite horz mirror bit.
LDF04:  sta SpriteRAM+2,x       ;Store sprite control byte in sprite RAM.

LDF07:  inc MacroTileIndex      ;Increment to next byte of frame data.
LDF09:  ldy $0F                 ;Load index for placement data.

.scope
XDisplacement:
    lda ($02),y         ;Load placement data byte.
    tay 
    and #$F0            ;Check to see if this is placement data for the object
    cmp #$80            ;exploding.  If so, branch.
    beq ExplodeXDisplace 
    tya             ;Restore placement data byte to A.

XDisplacementBitCheck:
    bit $04 
    bvc _ClearAndExit    ;Branch if bit 6 cleared, else data is negative displacement.

    NegativeDisplacementX:
        eor #$FF 
        sec                 ;NOTE:Setting carry makes solution 1 higher than expected.
        adc #$F8            ;If flip bit is set in $04, this function flips the

_ClearAndExit:
    clc                 ;object by using two compliment minus 8(Each sprite is ;8x8 pixels).

.scend

;AfterXDisplacement:

LDF0E:  adc $0E             ;Add initial X pos
LDF10:  sta SpriteRAM+3,x   ;Store sprite X coord
LDF13:  inc $0F             ;Increment to next placement data byte.
        txa
        sbx #$FC            ; Add 4 to X

DrawSpriteObject:
LDF19:  ldy $11                     ;Get index into frame data.

GetNextFrameByte:
LDF1B:  lda ($00),y                 ;Get next frame data byte.
LDF1D:  cmp #$FC                    ;If byte < #$FC, byte is tile data.
LDF1F:  bcc WriteSpriteRAM          ;if < #$FC, byte is frame data control info. Branch to draw sprite.
LDF21:  beq OffsetObjectPosition    ;if == $FC changes object's x and y position.
        cmp #$FE
        bcc GetNewControlByte       ;if == $FD - sets new control byte information for the next sprites.
        beq SkipPlacementData       ;if == $FE - skips next sprite placement x and y bytes.
                                    ;if == $FF - fall through
LDF2B:  stx SpritePagePos           ;Keep track of current position in sprite RAM.

;ClearObjectCntrl:
LDF2D:  lda #$00 
LDF2F:  sta ObjectCntrl             ;Clear object control byte.
LDF31:  rts 

SkipPlacementData:
    lda $0F                         ;Skip next y and x placement data bytes.
    adc #$01                        ;Carry == 1 here so this is actually A + 2
    sta $0F
    iny 
    sty $11                         ;Increment to next data item in frame data.
    bne GetNextFrameByte            ;Branch Always - ($DF19)Draw next sprite.
    ; safe

.scope

GetNewControlByte:
    LDF3B:  iny                     ;Increment index to next byte of frame data.
    LDF3C:  asl ObjectCntrl         ;If MSB of ObjectCntrl is not set, no overriding of
            lda ($00),y             ;Reload frame data control byte into A.
            iny 
            sty $11                 ;Save index of frame data.
    LDF3E:  bcs _flip               ;flip bits needs to be performed.
    
    _noFlip:
        sta $05                     ;Save new sprite control byte.
        lsr ObjectCntrl             ;Restore MSB.
        jmp GetNextFrameByte        ;($DF1B)Load next frame data byte.

    _flip:
    ;SpriteFlipBitsOverride
        ; TODO - Search the other SpriteFlipBitsOverride and try to do the same trick
        lsr ObjectCntrl             ;Restore MSB.
        ;lda ($00),y
        and #$C0                    ;Extract the two sprite flip bytes from theoriginal
        ora ObjectCntrl             ;control byte and set any additional bits from ObjectCntrl.
        sta $05                     ;Store modified byte to load in sprite control byte later.
        lda ObjectCntrl 
        ora #$80 
        sta ObjectCntrl             ;Ensure MSB of object control byte remains set.
        bne GetNextFrameByte        ;Branch Always - ($DF1B)Load next frame data byte.
        ;safe
.scend

OffsetObjectPosition:
    iny                         ;Increment index to next byte of frame data.
    lda ($00),y                 ;This data byte is used to offset the object from its current y position
    clc 
    adc ScreenYPos 
    sta ScreenYPos              ;Add offset amount to object y screen position.
    
    iny 
    lda ($00),y                 ;Load x offset data byte.
    adc ScreenXPos              ;Add offset amount to object x screen position.
    sta ScreenXPos 

    iny 
    sty $11 

    bne GetNextFrameByte        ;Always branch. Draw next sprite.
    ; safe

;---------------------------------[ Check if object is on screen ]----------------------------------

;The following set of functions determine if an object is visible on the screen.  If the object
;is visible, X-1 when the function returns, X=0 if the object is not within the boundaries of the
;current screen.  The function needs to know what nametable is currently in the PPU, what nametable
;the object is on and what the scroll offsets are. 


; Visibility core contract:
; A = object's nametable bit, Y = horizontal radius, X preserved.
; $10 already holds Y-scroll delta for vertical callers.
; $0E already holds X-scroll delta for horizontal callers.
; Carry on entry is from that coordinate subtraction.
; Clobbers Y
; Does not clobber X

 .scope
IsObjectVisible_VertCore:
    eor PPUCNT0ZP
    and #$01
    beq _VisVertSame
    bcs _VisInvisible

    lda $10
    sbc #$0F                  ; C=0 here: subtract $10.
    sta $10
    tya
    clc
    adc $10
    cmp #$F0
    bcs _VisInvisible
_VisVisible:
    lda #$01
    rts

_VisVertSame:
    bcc _VisInvisible
        tya
        cmp $10
        bcs _VisInvisible
        bcc _VisVisible

IsObjectVisible_HorzCore:
    eor PPUCNT0ZP
    and #$01
    beq _VisHorzSame
    bcs _VisInvisible

        tya
        adc $0E                   ; C=0 from position subtraction.
        bcc _VisVisible
        bcs _VisInvisible
        ; safe

_VisHorzSame:
    bcc _VisInvisible
        tya
        cmp $0E
        bcc _VisVisible

_VisInvisible:
    lda #$00
    rts

.scend

;--------------------------------------[ Update enemy animation ]-----------------------------------

;move to next frame of enemy's animation. Basically the same as UpdateObjAnim, only for enemies.

.scope
    UpdateEnemyAnim:
        LE094: ldx PageIndex                    ;Load index to desired enemy.
    UpdateEnemyAnimWithPreloadedPageIndex:
        LE096: ldy EnStatus,x                   ;
        LE099: cpy #$05                         ;Is enemy in the process of dying?
        LE09B: beq UpdateEnemyAnimExit          ;If so, branch to exit.
        LE09D: ldy EnAnimDelay,x                ;
        LE0A0: beq _saveAnimDelay               ;Check if current anumation frame is ready to be updated.
        LE0A2: dec EnAnimDelay,x                ;Not ready to update. decrement delay timer and
        LE0A5: bne UpdateEnemyAnimExit          ;branch to exit.

    _saveAnimDelay:
        LE0A7: sta EnAnimDelay,x           ;Save new animation delay value.
        LE0AA: ldy EnAnimIndex,x           ;Load enemy animation index.

    _getNextAnimData:
        LE0AD: lda EnemyAnimIndexTbl,y     ;Get animation data.
        LE0AF: cmp #$FF                    ;End of animation?
        LE0B1: beq _resetAnimation         ;If so, branch to reset animation.
        LE0B3: sta EnAnimFrame,x           ;Store current animation frame data.
        LE0B6: iny                         ;Increment to next animation data index.
        LE0B7: tya                         ;
        LE0B8: sta EnAnimIndex,x           ;Save new animation index.

    UpdateEnemyAnimExit:
        LE0BB: rts                          ;

    _resetAnimation:
        LE0BC: ldy EnResetAnimIndex,x       ;reset animation index.
        LE0BF: bcs _getNextAnimData         ;Branch always.
.scend
;---------------------------------------[ Display status bar ]---------------------------------------

;Displays Samus' status bar components.

;Sprite data for Samus' data display

;Original_Data_Table:
;    .byte $28,$00,$3A,$21       ; 0 = ..
;    .byte $20,$01,$7F,$21       ; 1 = N
;    .byte $18,$01,$76,$21       ; 2 = E
;    .byte $20,$00,$5F,$2B       ; 3 = Right half of missile.
;    .byte $18,$00,$5E,$2B       ; 4 = Left half of missile.
;    .byte $38,$01,$FF,$2B       ; 5 = Lower missile digit.
;    .byte $30,$01,$FF,$2B       ; 6 = Middle missile digit.
;    .byte $28,$01,$FF,$2B       ; 7 = Upper missile digit.
;    .byte $38,$01,$A0,$21       ; 8 = Lower health digit.
;    .byte $30,$01,$A0,$21       ; 9 = Upper health digit.


Hud_Sprite_X_Tbl:
    .byte $28, $20, $18, $20, $18, $38, $30, $28, $38, $30

Hud_Sprite_Pal_Tbl:
    .byte $00, $01, $01, $00, $00, $01, $01, $01, $01, $01

; Changed the logic for the missile drawing
; now we just draw a blank tile and then draw a missile
; if we have any to draw
Hud_Sprite_Index_Tbl:
    .byte $3A, $7F, $76, $FF, $FF, $FF, $FF, $FF, $A0, $A0

Hud_Sprite_Y_Tbl:
    .byte $21, $21, $21, $2B, $2B, $2B, $2B, $2B, $21, $21

DisplayBar:
LE0C3:  
    lax SpritePagePos               ; Load current sprite index.
    pha                             ; Store the starting SpritePagePos

    ;cmp HudCacheIndex               ; Adding a cache to skip writing hud sprites
    ;stx HudCacheIndex               ; As long as they are all in the same place
    ;bne DoHudSpriteWrite
    ;    sbx #$D8                    ; Add #$28 or #40 using one of the best illegal opcodes
    ;    bne AfterDisplayBarLoop     ; Branch always

; HCSS - crash bug fix
DoHudSpriteWrite:

    ; The expected behavior is to overflow X here.
    ; Because of that we can't do more than sprite at a time
    ; Otherwise we risk writing to bad memory or overwriting
    ; a sprite we don't want to overwrite.

    ldy #$0A
    DisplayBarLoop:

        lda Hud_Sprite_Y_Tbl-1, y
        sta SpriteRAM,x

        lda Hud_Sprite_Index_Tbl-1, y
        sta SpriteRAM+1,x

        lda Hud_Sprite_Pal_Tbl-1, y
        sta SpriteRAM+2,x

        lda Hud_Sprite_X_Tbl-1, y
        sta SpriteRAM+3,x

        txa
        sbx #$FC                ; Add 4 to X register

        dey

    bne DisplayBarLoop          ;load next byte from table.

AfterDisplayBarLoop:

;Display 2-digit health count.
LE0D3:  stx SpritePagePos       ;Save new location in sprite RAM.
        pla                     ;Load the starting SpritePagePos
        tax
PrintHealthTensDigit:
LE0D7:  lda HealthHi            ;
LE0DA:  and #$0F                ;Extract upper health digit.
        ora #$A0
        sta SpriteRAM+1,x

        txa
        sbx #$FC

PrintHealthOnesDigit:
LE0DF:  ldy HealthLo 
LE0E2:  lda Div16Table, y
        ora #$A0                
        sta SpriteRAM+1,x

LE0E8:  ldy EndTimerHi                      ;
LE0EB:  iny                                 ;Is Samus in escape sequence?
LE0EC:  bne DisplayEscapeSequenceTimer      ;If so, branch.
LE0EE:  ldy MaxMissiles                     ;
LE0F1:  beq MissileAndTimerDisplayEnd       ;Don't show missile count if Samus has no missile containers.

; TODO: There still might be some sprite problems
; If the SpritePagePos > 228 (or around there somewhere)
; Then these writes will cause issues
.scope
    DisplayNumberOfMissiles:

        ; These missile graphics cache ZP vars
        ; already point to the proper graphic
        txa
        sbx #$FC

        lda MissileCountHundreds
        sta SpriteRAM + 1,x

        txa
        sbx #$FC

        lda MissileCountTens
        sta SpriteRAM + 1,x

        txa
        sbx #$FC

        lda MissileCountOnes
        sta SpriteRAM + 1,x

        txa
        sbx #$FC

        lda #$5E
        sta SpriteRAM + 1,x

        txa
        sbx #$FC

        lda #$5F
        sta SpriteRAM + 1,x

        bne MissileAndTimerDisplayEnd   ;Branch always.
        ; safe
        
.scend

; Note: When the escape timer is on there should be no way to have too many sprites on the screen
; I believe we are safe here
DisplayEscapeSequenceTimer:
    txa
    sbx #$FC                ; Health ones -> timer hundreds
    dey                     ; Undo the INY that tested EndTimerHi
    lda Div16Table,y
    ora #$A0
    sta SpriteRAM+1,x

    txa
    sbx #$FC                ; Timer tens
    tya                     ; Y still holds EndTimerHi
    and #$0F
    ora #$A0
    sta SpriteRAM+1,x

    txa
    sbx #$FC                ; Timer ones
    ldy EndTimerLo
    lda Div16Table,y
    ora #$A0
    sta SpriteRAM+1,x

    txa
    sbx #$FC                ; Left half of missile icon -> TI
    lda #$58
    sta SpriteRAM+1,x
    inc SpriteRAM+2,x       ; HUD template wrote palette 0, use palette 1

    txa
    sbx #$FC                ; Right half of missile icon -> ME
    lda #$59
    sta SpriteRAM+1,x
    inc SpriteRAM+2,x       ; Palette 0 -> 1

MissileAndTimerDisplayEnd:
    *   lda TankCount 
LE14F:  beq AddTankExit         ;Branch to exit if Samus has no energy tanks.

;----------------------------------[ Add energy tanks to display ]------------------------------------

AddTanks:
LE157:  lda #$6F                    ;"Full energy tank" tile.
        sta $00
LE159:  ldy HealthHi 
LE15C:  lda Div16Table, y
LE15F:  sta $01                     ;Storage of full tanks.
LE161:  bne AfterAddTankSetup       ;Branch if at least 1 tank is full.
LE163:  dec $00                     ;Else switch to "empty energy tank" tile.

AfterAddTankSetup:
    ldy #$00
    ldx SpritePagePos               ;Restore initial sprite page pos.

AddOneTank:
    lda #$17                ;Y coord-1.
    sta SpriteRAM, x 

    lda $00                 ;Tile value.
    sta SpriteRAM+1, x 

    lda #$01                ;Palette #.
    sta SpriteRAM+2, x 

    iny
    lda TankXTable-1, y     ;X coord.
    sta SpriteRAM+3, x 
    txa
    sbx #$FC                ;add 4 to x
    dec $01                 ;Any more full energy tanks left?
    bne +                   ;If so, then branch.
        dec $00             ;Otherwise, switch to "empty energy tank" tile.
*   cpy TankCount           ;done all tanks?
    bne AddOneTank          ;if not, loop to do another.

    stx SpritePagePos       ;Store new sprite page position.
AddTankExit:
*   rts 

TankXTable:
    .byte $40, $36, $2C, $22, $18, $0E

;------------------------------------------[ Scroll door ]-------------------------------------------

;Scrolls the screen if Samus is inside a door.

ScrollDoor:
;LE1F1:  ldx DoorStatus          ;
;LE1F3:  beq BitscanExit         ;Exit if Samus isn't in a door.
LE1F5:  dex             ;
LE1F6:  bne +               ;Not in right door. branch to check left door.
LE1F8:  jsr ScrollRight         ;($E6D2)DoorStatus=1, scroll 1 pixel right.
LE1FB:  jmp ++              ;Jump to check if door scroll is finished.

LE1FE:* dex             ;Check if in left door.
LE1FF:  bne ++              ;
LE201:  jsr ScrollLeft          ;($E6A7)DoorStatus=2, scroll 1 pixel left.
LE204:* ldx ScrollX         ;Has x scroll offset reached 0?
LE206:  bne Exit15          ;If not, branch to exit.

;Scrolled one full screen, time to exit door.
LE208:  ldx #$05            ;Samus is exiting the door.
LE20A:  bne DoOneDoorScroll     ;Branch always.
        ;safe

LE20C:* dex             ;
LE20D:  bne +               ;Check if need to scroll down to center door.
LE20F:  jsr ScrollDown          ;($E519)DoorStatus=3, scroll 1 pixel down.
LE212:  jmp ++              ;Jump to check y scrolling value.
LE215:* dex             ;
LE216:  bne Exit15          ;Check if need to scroll up to center door.
LE218:  jsr ScrollUp            ;($E4F1)DoorStatus=4, scroll 1 pixel up.

VertRoomCentered:
LE21B:* ldx ScrollY         ;Has room been centered on screen?
LE21D:  bne Exit15          ;If not, branch to exit.
LE21F:  stx DoorOnNameTable3        ;
LE221:  stx DoorOnNameTable0        ;Erase door nametable data.
LE223:  inx             ;X=1.
LE224:  lda SamusObjectX         ;Did Samus enter in the right hand door?
LE227:  bmi ++              ;If so, branch.
LE229:  inx             ;X=2. Samus is in left door.
LE22A:  bne ++              ;Branch always.

;This function is called once after door scrolling is complete.

DoOneDoorScroll:
LE22C:  lda #$20            ;Set DoorDelay to 32 frames(comming out of door).
LE22E:  sta DoorDelay           ;

LE230:  lda SamusDoorData       ;Check if scrolling should be toggled.
        and #$20                ;($C2C6)*8. Is door not to toggle scrolling(item room,
LE235:  bne +                   ;bridge room, etc.)? If so, branch to NOT toggle scrolling.
LE237:  ldy DoorScrollStatus    ;If comming from vertical shaft, skip ToggleScroll because
LE239:  cpy #$03                ;the scroll was already toggled after room was centered
LE23B:  bcc ++                  ;by the routine just above.
LE23D:* lda #$47                ;Set mirroring for vertical mirroring(horz scrolling).
LE23F:  bne ++                  ;Branch always.

LE241:* jsr ToggleScroll        ;($E252)Toggle scrolling and mirroring.
LE244:* sta MirrorCntrl         ;Store new mirror control data.
LE246:  stx DoorStatus          ;DoorStatus=5. Done with door scrolling.

Exit15:
LE248:  rts             ;Exit for several routines above.

;------------------------------------[ Toggle Samus nametable ]--------------------------------------

ToggleSamusHi:
LE249:  lda SamusObjectHi 
LE24C:  eor #$01            ;Change Samus' current nametable from one to the other.
LE24E:  sta SamusObjectHi 
LE251:  rts 

;-------------------------------------------[ Toggle scroll ]----------------------------------------

;Toggles both mirroring and scroll direction when Samus has moved from
;a horizontal shaft to a vertical shaft or vice versa.

ToggleScroll:
LE252:  lda ScrollDir 
LE254:  eor #$03                ;Toggle scroll direction.
LE256:  sta ScrollDir 
LE258:  lda MirrorCntrl         ;Toggle mirroring.
LE25A:  eor #$08 
ToggleScrollExit:
LE25C: rts 

;----------------------------------[ Check lava and movement routines ]------------------------------

; HUGBEES #5 - %4.5 of frame time is spent here (???)
LavaAndMoveCheck:
LE25D:  
    lda SamusObjAction 
    cmp #sa_Elevator            ;Is Samus on elevator?
    beq +                       ;If so, branch.
        cmp #sa_Dead            ;Is Samus Dead
        bcs ToggleScrollExit    ;If so, branch to exit.

;The following function checks to see if Samus is in lava.  If she is, the carry bit is cleared,
;if she is not, the carry bit is set. Samus can only be in lava if in a horizontally scrolling
;room. If Samus is 24 pixels or less away from the bottom of the screen, she is considered to be
;in lava whether its actually there or not.

IsSamusInLava:
*   lda #$01 
    cmp ScrollDir               ;Set carry bit(and exit) if scrolling up or down.
    bcs + 
        lda #$D8                ;If Samus is Scrolling left or right and within 24 pixels
        cmp SamusObjectY        ;of the bottom of the screen, she is in lava. Clear carry bit.
    
*   ldy #$FF                    ;Assume Samus not in lava.
    bcs UpdateLavaStatus        ;Samus not in lava so branch.
    ;Samus is in lava.          
        sty DmgPushDir          ;Don't push Samus from lava damage.
        iny                     ; y = 0 here
        sty HealthLoChange
        sty HealthHiChange

        lda #$32 
        sta SamusBlinkFrames 

        lda FrameCount 
        and #$03                ;Start the jump SFX every 4th frame while in lava.
        bne + 

        SFX_SamusJump_Inline1:
            lda #SFX_SMS_JMP    ; SFX_SMS_JMP == $02
            ora SQ1SFXFlag
            sta SQ1SFXFlag

    *   lda FrameCount 
        asr #$07                ;This portion of the code causes Samus to be damaged by ;lava twice every 8 frames if she does not have the varia
        bne ++                  ;but only once every 8 frames if she does.
            lda SamusGear  
            and #gr_VARIA       ;Does Samus have the Varia?
            beq +               ;If not, branch.
                bcc ++          ;Samus has varia. Carry set every other frame. Half damage.

        *   lda #$07 
            sta HealthLoChange  ;Samus takes lava damage.
            jsr SubtractHealth  ;($CE92)
    *   ldy #$00                ;Prepare to indicate Samus is in lava.

UpdateLavaStatus:
    iny                         ;Set Samus lava status.
    sty SamusInLava 

SamusMoveVertically:
LE2A9:  jsr VertAccelerate      ;($E37A)Calculate vertical acceleration.
LE2AC:  lda SamusObjectY         ;
LE2AF:  sec             ;
LE2B0:  sbc ScrollY         ;Calculate Samus' screen y position.
LE2B2:  sta SamusScrY           ;
LE2B4:  lda $00             ;Load temp copy of vertical speed.
LE2B6:  bpl ++++            ;If Samus is moving downwards, branch.

        EOR #$FF
        CLC                 ;TODO: Stick a breakpoint here and see what the carry bit is
        ADC #$01

LE2BB:  ldy SamusInLava         ;Is Samus in lava?
LE2BD:  beq +               ;If not, branch,
LE2BF:  lsr             ;else cut vertical speed in half.
LE2C0:  beq SamusMoveHorizontally   ;($E31A)Branch if no vertical mvmnt to Check left/right mvmnt.

;Samus is moving upwards.
LE2C2:* sta ObjectCounter       ;Store number of pixels to move Samus this frame.
LE2C4:* jsr MoveSamusUp         ;($E457)Attempt to move Samus up 1 pixel.
LE2C7:  bcs +               ;Branch if Samus successfully moved up 1 pixel.

LE2C9:  sec             ;Samus blocked upwards. Divide her speed by 2 and set the
LE2CA:  ror SamusVertSpeed        ;MSB to reverse her direction of travel.
LE2CD:  ror VertCntrLinear      ;
LE2D0:  jmp SamusMoveHorizontally   ;($E31A)Attempt to move Samus left/right.

LE2D3:* dec ObjectCounter       ;1 pixel movement is complete.
LE2D5:  bne --              ;Branch if Samus needs to be moved another pixel.

;Samus is moving downwards.
LE2D7:* beq SamusMoveHorizontally   ;($E31A)Branch if no vertical mvmnt to Check left/right mvmnt.
LE2D9:  ldy SamusInLava         ;Is Samus in lava?
LE2DB:  beq +               ;If not, branch,
LE2DD:  lsr             ;Else reduce Samus speed by 75%(divide by 4).
LE2DE:  lsr             ;
LE2DF:  beq SamusMoveHorizontally   ;($E31A)Attempt to move Samus left/right.

LE2E1:* sta ObjectCounter       ;Store number of pixels to move Samus this frame.

LE2E3:* jsr MoveSamusDown       ;($E4A3)Attempt to move Samus 1 pixel down.
LE2E6:  bcs +++             ;Branch if Samus successfully moved down 1 pixel.

;Samus bounce after hitting the ground in ball form.
LE2E8:  lda SamusObjAction           ;
LE2EB:  cmp #sa_Roll            ;Is Samus rolled into a ball?
LE2ED:  bne +               ;If not, branch.
LE2EF:  lsr SamusVertSpeed        ;Divide verticle speed by 2.
LE2F2:  beq ++              ;Speed not fast enough to bounce. branch to skip.
LE2F4:  ror VertCntrLinear      ;Move carry bit into MSB to reverse Linear counter.

LE2F7:  lda #$00            ;
LE2F9:  sec             ;
LE2FA:  sbc VertCntrLinear      ;Subtract linear counter from 0 and save the results.
LE2FD:  sta VertCntrLinear      ;Carry will be cleared.

LE300:  lda #$00            ;
LE302:  sbc SamusVertSpeed        ;Subtract vertical speed from 0. this will reverse the
LE305:  sta SamusVertSpeed        ;vertical direction of travel(bounce up).
LE308:  jmp SamusMoveHorizontally   ;($E31A)Attempt to move Samus left/right.
        ; safe

;Samus has hit the ground after moving downwards. 
LE30B: 
SFXSamusWalk_Inline3:
*       lda #$08
        ora NoiseSFXFlag
        sta NoiseSFXFlag

LE30E:* jsr StopVertMovement        ;($D147)Clear vertical movement data.
LE311:  sty SamusGravity        ;Clear Samus gravity value.
LE314:  beq SamusMoveHorizontally   ;($E31A)Attempt to move Samus left/right.

LE316:* dec ObjectCounter       ;1 pixel movement is complete.
LE318:  bne LE2E3               ;Branch if Samus needs to be moved another pixel.

SamusMoveHorizontally:

.scope

    HorzAccelerate:
        lda HorzCntrLinear
        clc
        adc SamusHorzAccel
        sta HorzCntrLinear
        tax

        lda #$00
        bit SamusHorzAccel
        bpl +
            lda #$FF
    *   adc SamusHorzSpeed
        sta SamusHorzSpeed

        bpl _moving_right

        _moving_left: 
            lda #$00
            sec
            sbc SamusHorzSpdMax
            tax

            lda #$FE
            tay

            cpx HorzCntrLinear
            sbc SamusHorzSpeed

            bcc _done
                stx HorzCntrLinear
                sty SamusHorzSpeed
                jmp _done

    _moving_right:
        cpx SamusHorzSpdMax
        sbc #$01                ; A is still ObjHorzSpeed from the adc above
        bcc _done
            lda SamusHorzSpdMax
            sta HorzCntrLinear
            
            lda #$01
            sta SamusHorzSpeed

    _done:
        lda HorzCntrNonLinr
        clc
        adc HorzCntrLinear
        sta HorzCntrNonLinr

        lda #$00
        adc SamusHorzSpeed
        sta $00

.scend

LE31D:  lda SamusObjectX         ;
LE320:  sec             ;Calculate Samus' x position on screen.
LE321:  sbc ScrollX         ;
LE323:  sta SamusScrX           ;Save Samus' x position.
LE325:  lda $00             ;Load Samus' current horizontal speed.
LE327:  bpl LE347             ;Branch if moving right.

;Samus is moving left.
        eor #$FF
        clc
        adc #$01                ; Carry always set ehre
LE32C:  ldy SamusInLava         ;Is Samus in lava?
LE32E:  beq LE333               ;If not, branch,
LE330:  lsr             ;else cut horizontal speed in half.
LE331:  beq Exit10          ;Branch to exit if Samus not going to move this frame.

LE333:* sta ObjectCounter       ;Store number of pixels to move Samus this frame.
LE335:* jsr MoveSamusLeft       ;($E626)Attempt to move Samus 1 pixel to the left.
LE338:  jsr CheckStopHorzMvmt       ;($E365)Check if horizontal movement needs to be stopped.
LE33B:  dec ObjectCounter       ;1 pixel movement is complete.
LE33D:  bne LE335               ;Branch if Samus needs to be moved another pixel.

LE33F:  lda SamusDoorData       ;Has Samus entered a door?
LE341:  beq Exit10          ;If not, branch to exit.
LE343:  lda #$01            ;Door leads to the left.
LE345:  bne LE362            ;Branch always.

;Samus is moving right.
LE347:* beq Exit10          ;Branch to exit if Samus not moving horizontally.
LE349:  ldy SamusInLava         ;Is Samus in lava?
LE34B:  beq LE350               ;If not, branch,
LE34D:  lsr             ;else cut horizontal speed in half.
LE34E:  beq Exit10          ;Branch to exit if Samus not going to move this frame.

LE350:* sta ObjectCounter       ;Store number of pixels to move Samus this frame.

.scope
MoveSamusRight:
    lda SamusObjectX
    clc
    adc #$04       ; Samus is always X radius 4
    anc #$07
    bne +          ; only call crash detection every 8th pixel
;CheckMoveRight:
        sbc #$03    ; Samus is always X radius 4
        jsr CheckMoveRightLeftSharedPart
        bcc ResetDoorData       ; branch if yes! (CF = 0)

*   jsr SamusOnElevatorOrEnemy
    lda SamusHit
    and #$41
    cmp #$40
    clc
    beq ResetDoorData

    lda SamusScrX
    cmp #$8F    ; reached right scroll limit?
    bcc +      ; branch if not
    jsr ScrollRight
    bcc ++
*   inc SamusScrX
*   inc SamusObjectX      ; go right, Samus!
    bne +
    lda ScrollDir
    and #$02
    beq +
    jsr ToggleSamusHi       ; toggle 9th bit of Samus' X coord
*   sec
.scend

LE355:  jsr CheckStopHorzMvmt       ;($E365)Check if horizontal movement needs to be stopped.
LE358:  dec ObjectCounter       ;1 pixel movement is complete.
LE35A:  bne MoveSamusRight      ;Branch if Samus needs to be moved another pixel.

LE35C:  lda SamusDoorData       ;Has Samus entered a door?
LE35E:  beq Exit10          ;If not, branch to exit.
LE360:  lda #$00            ;
LE362:* sta SamusDoorDir        ;Door leads to the right.

Exit10:
LE364:  rts             ;Exit for routines above and below.

ResetDoorData:
    lda #$00
    sta SamusDoorData
    bne LE355       ; branch always

CheckStopHorzMvmt:
LE365:  bcs Exit10          ;Samus moved successfully. Branch to exit.
LE367:  lda #$01            ;Load counter with #$01 so this function will not be
LE369:  sta ObjectCounter       ;called again.
LE36C:  lda SamusGravity        ;Is Samus on the ground?
LE36E:  bne Exit10          ;If not, branch to exit.
LE370:  lda SamusObjAction           ;
LE373:  cmp #sa_Roll            ;Is Samus rolled into a ball?
LE375:  beq Exit10          ;If so, branch to exit.
LE377:  jmp StopHorzMovement        ;($CF55)Stop horizontal movement or play walk SFX if stopped.

;-------------------------------------[ Samus vertical acceleration ]--------------------------------

;The following code accelerates/decelerates Samus vertically.  There are 4 possible values for
;gravity used in the acceleration calculation. The higher the number, the more intense the gravity.
;The possible values for gravity are as follows:
;#$38-When Samus has been hit by an enemy.
;#$1A-When Samus is falling.
;#$18-Jump without high jump boots.
;#$12-Jump with high jump boots.

VertAccelerate:
LE37A:  lda SamusGravity        ;Is Samus rising or falling?
LE37D:  bne ++              ;Branch if yes.
LE37F:  lda #$80           ;
LE381:  sta SamusHorzSpdMax       ;Set Samus maximum running speed.
LE384:  lda SamusObjectY         ;
LE387:  clc             ;
LE388:  adc SamusObjRadY         ;Check is Samus is obstructed downwards on y room
LE38B:  and #$07            ;positions divisible by 8(every 8th pixel).
LE38D:  bne +               ;
LE38F:  jsr CheckMoveDown       ;($E7AD)Is Samus obstructed downwards?
LE392:  bcc ++              ;Branch if yes.
LE394:* jsr SamusOnElevatorOrEnemy  ;($D976)Calculate if Samus standing on elevator or enemy.
LE397:  lda SamusOnElevator     ;Is Samus on an elevator?
LE39A:  bne +               ;Branch if yes.
LE39C:  lda OnFrozenEnemy       ;Is Samus standing on a frozen enemy?
LE39E:  bne +               ;Branch if yes.
LE3A0:  lda #$1A            ;Samus is falling. Store falling gravity value.
LE3A2:  sta SamusGravity        ;

LE3A5:* ldx #$05            ;Load X with maximum downward speed.
LE3A7:  lda VertCntrLinear      ;
LE3AA:  clc             ;The higher the gravity, the faster this addition overflows
LE3AB:  adc SamusGravity        ;and the faster ObjVertSpeed is incremented.
LE3AE:  sta VertCntrLinear      ;
LE3B1:  lda SamusVertSpeed        ;Every time above addition sets carry bit, ObjVertSpeed is
LE3B4:  adc #$00            ;incremented. This has the effect of speeding up a fall
LE3B6:  sta SamusVertSpeed        ;and slowing down a jump.
LE3B9:  bpl +               ;Branch if Samus is moving downwards.

;Check if maximum upward speed has been exceeded. If so, prepare to set maximum speed.
LE3BB:  lda #$00            ;
LE3BD:  cmp VertCntrLinear  ;Sets carry bit.
LE3C0:  sbc SamusVertSpeed  ;Subtract ObjVertSpeed to see if maximum speed has
LE3C3:  cmp #$06            ;been exceeded.
LE3C5:  ldx #$FA            ;Load X with maximum upward speed.
LE3C7:  bne ++              ;Branch always.

;Check if maximum downward speed has been reached. If so, prepare to set maximum speed.
LE3C9:* cmp #$05            ;Has maximum downward speed been reached?
LE3CB:* bcc +               ;If not, branch.

;Max verticle speed reached or exceeded. Adjust Samus verticle speed to max.
LE3CD:  jsr StopVertMovement      ;($D147)Clear verticle movement data.
LE3D0:  stx SamusVertSpeed        ;Set Samus vertical speed to max.

;This portion of the function creates an exponential increase/decrease in verticle speed. This is the
;part of the function that does all the work to make Samus' jump seem natural.
LE3D3:* lda VertCntrNonLinr       ;
LE3D6:  clc             ;This function adds itself plus the linear verticle counter
LE3D7:  adc VertCntrLinear      ;onto itself every frame.  This causes the non-linear
LE3DA:  sta VertCntrNonLinr       ;counter to increase exponentially.  This function will
LE3DD:  lda #$00            ;cause Samus to reach maximum speed first in most
LE3DF:  adc SamusVertSpeed  ;situations before the linear counter.
LE3E2:  sta $00             ;$00 stores temp copy of current verticle speed.
LE3E4:  rts             ;

;----------------------------------------------------------------------------------------------------

;Attempt to move Samus one pixel up.

MoveSamusUp:
LE457:
    lda SamusObjectY         ;Get Samus' y position in room.
    sec             ;
    sbc SamusObjRadY         ;Subtract Samus' vertical radius.
LE45E:  anc #$07            ;Check if result is a multiple of 8. If so, branch to
LE460:  bne +               ;Only call crash detection every 8th pixel.
LE462:
;CheckMoveUp:
    lda SamusObjRadY
    adc #$08
    jsr CheckMoveUpDownSharedPart

    bcc MoveSamusUpExit     ;If so, branch to exit(can't move any further).
*   lda SamusObjAction           ;
    cmp #sa_Elevator        ;Is Samus riding elevator?
    beq +               ;If so, branch.
        jsr SamusOnElevatorOrEnemy  ;($D976)Calculate if Samus standing on elevator or enemy.
        lda SamusHit
        and #$42
        cmp #$42
        clc
        beq MoveSamusUpExit

*   lda SamusScrY
    cmp #$66    ; reached up scroll limit?
    bcs +      ; branch if not
        jsr ScrollUp
    bcc ++
*   dec SamusScrY
*   lda SamusObjectY
    bne ++
    lda ScrollDir
    and #$02
    bne +
    jsr ToggleSamusHi       ; toggle 9th bit of Samus' Y coord
*   lda #240
    sta SamusObjectY
*   dec SamusObjectY
    inc SamusJmpDsplcmnt
    sec
MoveSamusUpExit:
*   rts

; attempt to move Samus one pixel down

MoveSamusDown:
    lda SamusObjectY
    clc
    adc SamusObjRadY
    and #$07
    bne +                   ; only call crash detection every 8th pixel
        jsr CheckMoveDown   ; check if Samus obstructed DOWNWARDS
        bcc Exit104         ; exit if yes

*   lda SamusObjAction
    cmp #sa_Elevator        ; is Samus in elevator?
    beq +
        jsr SamusOnElevatorOrEnemy
        lda SamusOnElevator
        clc
        bne Exit104
            lda OnFrozenEnemy
            bne Exit104

*   lda SamusScrY
    cmp #$84                ; reached down scroll limit?
    bcc +                   ; branch if not
        jsr ScrollDown
        bcc ++

*   inc SamusScrY
*   lda SamusObjectY
    cmp #239
    bne ++
        lda ScrollDir
        and #$02
        bne +
            jsr ToggleSamusHi       ; toggle 9th bit of Samus' Y coord
    *   lda #$FF
        sta SamusObjectY

*   inc SamusObjectY
    dec SamusJmpDsplcmnt
    sec
Exit104:
*   rts

; Attempt to scroll UP

ScrollUp:
    lda ScrollDir
    beq +
        cmp #$01
        bne ++++
            dec ScrollDir
            lda ScrollY
            beq +
                dec MapPosY
*   ldx ScrollY
    bne +
        dec MapPosY                             ; decrement MapY
        lda #$00
        sta Quarter
        jsr GetRoomNum                          ; put room # at current map pos in $5A
        bcs ++                                  ; if function returns CF = 1, moving up is not possible
            jsr SwitchToOppositeNameTable
            ldx #240                          ; new Y coord
*   dex
    cpx #MidScreenVertical + 4                  ; Load just a bit before you reach the half way point vertically
    bne LE53F
        lda Quarter
        cmp #$02
        bne LE53F
            jsr GetRoomNum
            jmp LE53F
    ; safe

*   inc MapPosY
*   sec
    rts

; Attempt to scroll DOWN

ScrollDown:
    ldx ScrollDir
    dex
    beq +
    bpl +++++
        inc ScrollDir
        lda ScrollY
        beq +
            inc MapPosY
*   lda ScrollY
    bne +
    inc MapPosY             ; increment MapY
    ;lda #$00               ; A == 0 here
    sta Quarter
    jsr GetRoomNum          ; put room # at current map pos in $5A
    bcs +++                 ; if function returns CF = 1, moving down is not possible
*   ldx ScrollY
    cpx #MidScreenVertical - 1
    bne SkipScrollDownMidwayMap
        lda Quarter
        cmp #$02
        bne SkipScrollDownMidwayMap
            jsr GetRoomNum
    SkipScrollDownMidwayMap:
    cpx #239
    bne +
        jsr SwitchToOppositeNameTable
        ldx #$FF
*   inx
LE53F:
    stx ScrollY
    jsr CheckForRoomUpdate       ; check if it's time to update Name Table
    clc
    rts

*   dec MapPosY
*   sec
Exit_35:
*   rts

;----------------------------------------------------------------------------------------------------

; Entry point for roomload / loadroom / load room / room loading?
CheckForRoomUpdate:
    jsr SetupRoom
    ldx RoomNumber
    inx
    bne Exit_35
        lax ScrollDir
        tay 
        and #$02
        beq CheckRoomUpdate_VerticalScroll

; Check if it's time to update nametable (when scrolling is HORIZONTAL)
CheckRoomUpdate_HorizontalScroll:
    lda ScrollX
    and #$07                ; keep lower 3 bits
    cmp TileBlastAnim-1,y   ; compare value = 0 if ScrollDir = right, else 7
                            ; Using TileBlastAnim because it has [$07, $00] in there
                            ; It's a bit a hack.
    bne Exit_35             ; exit if not equal (no nametable update)

LE70C:
    cpy TempScrollDir
    bne Exit_35

        lda ScrollX
        lsr         ; keep upper five bits
        lsr 
        lsr         ; / 8 (make 'em lower five)
        sta $00

        lda #$00
        beq LE590   ; branch always
    ; safe

; check if it's time to update nametable (when scrolling is VERTICAL)

CheckRoomUpdate_VerticalScroll:
    lda ScrollY
    and #$07                ; compare value = 0 if ScrollDir = down, else 7
    cmp TileBlastAnim+1,y   ; This is a hack because all we need is [$07, $00] 
                            ; and that just happens to exist in the TileBlastAnim table
    bne Exit_35             ; exit if not equal (no nametable update)

LE57C:
    cpy TempScrollDir       ;Still scrolling same direction when room was loaded?
    bne Exit_35              ;If not, branch to exit.

        lda ScrollY
        and #$F8                ; keep upper 5 bits
        sta $00

        lda #$00
        asl $00
        rol
        asl $00
        rol

LE590:
    sta $01                 ; $0001 = (ScrollY & $F8) << 2 = row offset

.scope

    tya             ; Y = scroll direction
    eor PPUCNT0ZP
    lsr
    bcc _loadNameAddrs0

    _loadNameAddrs3:
        lda #$2C            ;High byte of nametable #3(PPU)
        ldx #$64            ;High byte of RoomRAMB(cart RAM)
        bne _afterLoad      ;
    _loadNameAddrs0:
        lda #$20            ;High byte of nametable #0(PPU).
        ldx #$60            ;High byte of RoomRAMA(cart RAM)
    _afterLoad:

    sta PPUDataPending      ; data pending = YES Anything non-zero works here.

    ora $01
    sta $03
    
    txa
    ora $01
    sta $01

    ldx PPUStrIndex
    lda $03
    sta PPUDataString, x

    lda $00
    sta PPUDataString + 1, x

    txa 
    sbx #$FD    ; Add 3 to X

    ; Y == scrollDir
    lda PPUWriteDirectionTable,y    ; A = 0 if vertical scrolling, 1 if horizontal
    sta PPUDataString - 1,x
            
    bmi _hoizontal_ppu_loop_setup

_vertical_ppu_loop_setup:
    ldy #$00

_vertical_ppu_loop:

    .macro VerticalCopyByte
        lda ($00),y
        sta PPUDataString+_1,x
        iny
    .macend

    `VerticalCopyByte 0
    `VerticalCopyByte 1
    `VerticalCopyByte 2
    `VerticalCopyByte 3
    `VerticalCopyByte 4
    `VerticalCopyByte 5
    `VerticalCopyByte 6
    `VerticalCopyByte 7

    txa
    sbx #$F8        ; Add 8 to x

    cpy #$20
    bne _vertical_ppu_loop
    beq _loop_end      ;always branch

_hoizontal_ppu_loop_setup:
    lda #$04
    sta $05

_hoizontal_ppu_loop:

    .macro HorizontalCopyByte
        ldy #_1
        lda ($00),y
        sta PPUDataString+_2,x
    .macend

    `HorizontalCopyByte $00, 0
    `HorizontalCopyByte $20, 1
    `HorizontalCopyByte $40, 2
    `HorizontalCopyByte $60, 3
    `HorizontalCopyByte $80, 4
    `HorizontalCopyByte $A0, 5

    txa
    sbx #$F8        ; add 8 to X

    dec $05
    beq _loop_end_horz

    ldy #$C0
    lda ($00),y
    sta PPUDataString-2, x

    ldy #$E0
    lda ($00),y
    sta PPUDataString-1, x

    inc $01
    bne _hoizontal_ppu_loop     ; branch always

_loop_end_horz:
    dex
    dex

_loop_end:
    stx PPUStrIndex
    lda #$00           
    sta PPUDataString,x
    rts

.scend
;----------------------------------------------------------------------------------------------------

; attempt to move Samus one pixel left

MoveSamusLeft:
.scope
LE626:
    lda SamusObjectX
    sec
    sbc #$04    ; Samus is always SamusObjRadX == 4
    anc #$07
    bne +          ; only call crash detection every 8th pixel

;CheckMoveLeft:
    ;ldx #$00
    ;lda SamusObjRadX
    ;clc
    lda #$0C        ; Samus is always SamusObjRadX == 4
    jsr CheckMoveRightLeftSharedPart
    bcc ResetDoorDataCopy    ; branch if yes! (CF = 0)

*   jsr SamusOnElevatorOrEnemy
    lda SamusHit
    and #$41
    cmp #$41
    clc
    beq ResetDoorDataCopy
    lda SamusScrX
    cmp #$71    ; reached left scroll limit?
    bcs +      ; branch if not
    jsr ScrollLeft
    bcc ++
*   dec SamusScrX
*   lda SamusObjectX
    bne +
    lda ScrollDir
    and #$02
    beq +
    jsr ToggleSamusHi       ; toggle 9th bit of Samus' X coord
*   dec SamusObjectX
    sec
    rts

ResetDoorDataCopy:
    lda #$00
    sta SamusDoorData
    rts
.scend

; crash with object on the left

; Attempt to scroll LEFT

ScrollLeft:
    lda ScrollDir
    cmp #$02
    beq +
    cmp #$03
    bne ++++
    dec ScrollDir
    lda ScrollX
    beq +
    dec MapPosX
*   lda ScrollX
    bne +
    dec MapPosX     ; decrement MapX
    lda #$00
    sta Quarter
    jsr GetRoomNum  ; put room # at current map pos in $5A
    bcs ++  ; if function returns CF=1, scrolling left is not possible
    jsr SwitchToOppositeNameTable
*   dec ScrollX
    cmp #MidScreenHorizontal - 1
    bne SkipScrollLeftMidwayMap
        lda #$02
        sta Quarter
        jsr GetRoomNum
    SkipScrollLeftMidwayMap:
    jsr CheckForRoomUpdate       ; check if it's time to update Name Table
    clc
    rts

*   inc MapPosX
*   sec
    rts

; Attempt to scroll RIGHT

ScrollRight:
    lda ScrollDir
    cmp #$03
    beq +
    cmp #$02
    bne +++++
    
    inc ScrollDir
    lda ScrollX
    beq +
    inc MapPosX
*   lda ScrollX
    bne +
    inc MapPosX
    ;lda #$00   ; A == 0 here
    sta Quarter
    jsr GetRoomNum  ; put room # at current map pos in $5A
    bcs +++   ; if function returns CF=1, scrolling right is not possible
*   cmp #MidScreenHorizontal - 1
    bne SkipScrollRightMidwayMap
        lda #$02
        sta Quarter
        jsr GetRoomNum
SkipScrollRightMidwayMap:
    inc ScrollX
    bne +
        jsr SwitchToOppositeNameTable
*   jsr CheckForRoomUpdate      ; check if it's time to update Name Table
    clc
    rts

*   dec MapPosX
*   sec
ScrollRightExit:
*   rts

;---------------------------------------[ Get room number ]-------------------------------------------

;Gets room number at current map position. Sets carry flag if room # at map position is FF.
;If valid room number, the room number is stored in $5A.

GetRoomNum:
        lda Quarter
        bne CalculateRoomNumber

LE720:  lda ScrollDir 
LE722:  lsr                                     ;Branch if scrolling vertical.
LE723:  beq CalculateRoomNumber 

LE725:  rol             ;Restore value of a
LE726:  adc #$FF            ;A=#$01 if scrolling left, A=#$02 if scrolling right.
LE728:  pha             ;Save A.
OnNameTable0:
LEC93:  lda PPUCNT0ZP       ;
        eor #$01            ;If currently on name table 0,
        and #$01            ;return #$01. Else return #$00.
        tay                 ;
LE72C:  pla                 ;Restore A.
LE72D:  and $6C,y           ;   $6C or $6D
LE730:  sec                 ;

LE731:  bne GetRoomNumExit  ;Can't load room, a door is in the way. This has the
                            ;effect of stopping the scrolling until Samus walks
                            ;through the door(horizontal scrolling only).

CalculateRoomNumber:

    lda MapPosY
    tay                 ; Preserve original Y coordinate.

    asl                 ;6543210_   C = original 7
    asl                 ;543210__   C = original 6
    asl                 ;43210___   C = original 5
    asl                 ;3210____   C = original 4
    asl                 ;210_____   C = original 3
    ora MapPosX
    sta $00

    lda Div16Table,y
    rol                 ; rol the original MapPosY bit 3 into A. A = MapPosY >> 3.
    ora #$70
    sta $01             ;$0000 = (MapY*32)+MapX+#$7000.

    ldy #$00
    lda ($00),y

    cmp #$FF                ;Is it unused? Stops the screen from scrolling into #$FF rooms
    beq GetRoomNumExit      ;The higher room number won't have the highest bit set so this is fine

        sta RoomNumber          ;Store room number.

        ; HCSS - This is a minor hack to skip over the set item music loop in the one SUPERLAG set of rooms
        ; Bank_01 Rooms 24, 25, 26 are all at MapPosY == 3 and nothing on that MapPosY will ever need to set special item room music
        ldy MapPosY
        cpy #$03              
        beq AfterItemRoomLoop

            ldy #$07
            ItemRoomLoop:
                cmp MusicTriggerRoomTbl - $01, y        ;Is it a music trigger room?
                beq StartItemRoomMusic                  ;If so, branch to set flag to play item room music.
                    dey 
                    bne ItemRoomLoop                    ;Loop until all music trigger rooms numbers are checked. 

        AfterItemRoomLoop:    
            lda ItemRmMusicSts     ;Load item room music status.
            beq ClearCarryAndExit  ;Branch if not in special room.
                lda #$80               ;Stop playing item room music after next music start.
                bne +                  ;Branch always.
                ; safe

        StartItemRoomMusic:  
              lda #$01               ;Start item room music on next music start.
            * sta ItemRmMusicSts
        ClearCarryAndExit: 
            clc                      ;Clear carry flag. was able to get room number.
        GetRoomNumExit:
            rts 

;-----------------------------------------------------------------------------------------------------

; Clobbers X and Y
GrowRadiusY:
    ;ldx PageIndex
    lda EnRadY,x
    clc 
    adc #$08
    jmp GrowShrinkRadiusCommonPart

; Cobbers X and Y
ShrinkRadiusY:
    ;ldx PageIndex
    lda #$00
    sec
    sbc EnRadY,x

GrowShrinkRadiusCommonPart:
LE783:
    sta $02

    lda #$08
    sta $04

    jsr GetXEnemyRoomPosition_09_08_0B
    lda EnRadX,x
    bne +

    SEC_RTS:
        sec
        rts

    ; safe
    
GetXEnemyRoomPosition_09_08_0B:
    lda EnXRoomPos,x
    sta $09     ; X coord

    lda EnYRoomPos,x
    sta $08     ; Y coord
    
    lda EnNameTable,x
    sta $0B     ; hi coord
    rts

CheckMoveDown:
    ;lda #$00   ; A == 0 here
    sec
    sbc SamusObjRadY

CheckMoveUpDownSharedPart:
    sta $02
    
    lda SamusObjectHi
    sta $0B

    lda SamusObjectY
    sta $08

    lda SamusObjectX
    sta $09

    ;lda SamusObjRadX
    lda #$04    ; Samus as always SamusObjRadX == 4

*   sta $03
    tay
    ldx #$00

    lda $09
    sec
    sbc $03
    anc #$07
    beq +
        inx
*   jsr LE8CE

    ldx #$00
    ldy #$08
    lda $00

LE7DE:  
    bne SEC_RTS

    stx $06
    sty $07
    ldx $04

; object<background crash detection
ObjectBackgrounCollisionCheck:
;    jsr MakeCartRAMPtr      ;($E96A)Find object position in room RAM.
    lda $0B   
    and #$01                 ; This one can't be removed
    ora #$18  
    sta $05

    lda $02   
    and #$F8
    asl 
    rol $05   
    asl 
    rol $05   
    sta $04
    
    ; TODO: I think this can be reduced. It was done on the 9/14/2026 (or maybe 13) in another spot.
    ; will need to hunt it down
    lda $03   
    lsr 
    lsr 
    lsr 
    ora $04
    sta $04   

.scope
    ldy #$00
    lda ($04),y     ; get tile value
    cmp #$4E
    beq HandleBulletCollisionWithDoor
        ldy InTourianBank
        beq _afterTourianBankCheck
            jsr TourianBulletCheckSub 

    _afterTourianBankCheck:
        ldy InArea
        cpy #$10
        beq +
            cmp #$70
            bcs _end
            *   cmp #$80
        _end:

.scend

    bcc Exit16      ; CF = 0 if tile # < $80 (solid tile)... CRASH!!!
    cmp #$A0    ; is tile >= A0h? (walkable tile)
    bcs IsWalkableTile
        jmp IsBlastTile  ; tile is $80-$9F (blastable tiles)
        ; safe

IsWalkableTile:
    ldy IsSamus
    beq ++
        ; special case for Samus
        dey      ; = 0
        sty SamusDoorData    ; y == 0
        cmp #$A0    ; crash with tile #$A0? (scroll toggling door)
        beq +
        cmp #$A1    ; crash with tile #$A1? (horizontal scrolling door)
        bne ++
        inc SamusDoorData
*       inc SamusDoorData
*   dex
    beq SetCarryAndExit3

;LE98E:
    lda $02
    clc
    adc $06
    sta $02
    cmp #$F0
    bcc +
        adc #$0F
        sta $02
        lda ScrollDir
        anc #$02
        bne +
            inc $0B
*   lda $03
    ;clc
    adc $07
    sta $03
    bcc +
        lda ScrollDir
        and #$02
        beq +
            inc $0B
*   jmp ObjectBackgrounCollisionCheck
    ; safe

SetCarryAndExit3:
*   sec      ; no crash
Exit16:
    rts

HandleBulletCollisionWithDoor:
    ldx UpdtngPrjctl
    beq ClcExit

    ldx #$06
    ; $06, $04, $02, $00
LE81E_Loop:
*   lda $05
    eor $5D,x
    and #$04
    bne LE81E_Next
        lda $04
        eor $5C,x
        and #$1F
        bne LE81E_Next
            txa
            asl
            asl
            asl
            ora #$80
            tay
            lda ObjAction,y
            beq LE81E_Next

                lda $0307,y
                lsr
                bcs ++

                    ; TODO JUMANJI ERROR BUG
                    ; Need to check and make sure PageIndex is never 0 here.
                    ldx PageIndex
                    lda ObjAction,x
                    eor #$0B
                    beq +

                        lda ObjAction,x
                        eor #$04
                        bne SFXMetal
                            lda AnimResetIndex,x
                            eor #$91
                            bne SFXMetal

                *   lda TriangleSFXFlag
                    ora #$02
                    sta TriangleSFXFlag

            *   lda #$04
                sta $030A,y
                bne ClcExit

LE81E_Next:
*   dex
    dex
    bpl LE81E_Loop

    lda $04
    lsr
    lsr
    asr #$03
    tax
    inc $0366,x

ClcExit:
    clc
    rts

SFXMetal:
    lda #SFX_METAL
    ora SQ1SFXFlag
    sta SQ1SFXFlag
    rts

CheckMoveRightLeftSharedPart:
    sta $03

    lda SamusObjectHi
    sta $0B

    lda SamusObjectY
    sta $08

    lda SamusObjectX
    sta $09

    ldy SamusObjRadY

Bank07_LE89B:  
    bne +
        sec
        rts

*   sty $02

    ldx #$00
    lda $08
    sec
    sbc $02
    anc #$07
    beq +
        inx
*   jsr LE8CE

    ldx #$08
    ldy #$00
    lda $01
    jmp LE7DE
    ; safe

LE8CE:
    eor #$FF
    ;clc
    adc #$01
    and #$07
    sta $04

    tya
    asl
    sec
    sbc $04

    bcs +
        adc #$08
*   tay
    lsr
    lsr
    lsr
    sta $04

    tya
    anc #$07
    beq +
        inx
*   txa
    ; HCSS show how ANC works
    ;clc
    adc $04
    sta $04

LE90F:

    lda $02
    bpl ++

;LE95F
    lda $08
    sec
    sbc $02
    tax
    and #$07
    sta $00

    bcs +
        cpx #$F0
        bcc +++

*   txa 
    adc #$0F
    jmp LE934

; HCSS - compare this to old code. Strange double work
; jsr LE95F
*   lda $08
    sec
    sbc $02
    tax
    and #$07
    sta $00

    bcs +
        txa
        sbc #$0F    ; Carry is clear here

LE934:
    tax
    lda ScrollDir
    and #$02
    bne +
        inc $0B
*   stx $02
    ldx #$00
    lda $03
    bmi +
        dex
*   lda $09
    sec
    sbc $03
    sta $03
    and #$07
    sta $01
    txa
    adc #$00
    beq +
        lda ScrollDir
        and #$02
        beq +
            inc $0B
*   rts

;-------------------------------------[ Get object coordinates ]------------------------------------

; ends with $04 loaded into A

GetObjCoords:
LD79F:  ldy PageIndex           ;Load index into object RAM to find proper object.
;LD7A1:  lda ObjectY,y           ;
;LD7A4:  sta $02             ;Load and save temp copy of object y coord.
;LD7A6:  lda ObjectX,y           ;
;LD7A9:  sta $03             ;Load and save temp copy of object x coord.
;LD7AB:  lda ObjectHi,y          ;
;LD7AE:  sta $0B             ;Load and save temp copy of object nametable.

; HCSS
;MakeCartRAMPtr:
    lda ObjectHi,y  ; ObjectHi
    ;and #$01       ; Removing this line because ObjectHi should always be 0 or 1 here
    ora #$18        ; fold in the base constant (no overlap w/ bit 0)
    sta $05         ; preset hi-byte accumulator = $18 | H

    lda ObjectY,y   ; Y
    and #$F8
    asl 
    rol $05         ; Y7 and H both migrate into place here
    asl 
    rol $05         ; ...and here — $05 is now the FINAL hi byte
    sta $04         ; stash Y-derived low-byte bits

    lda ObjectX,y   ; X
    lsr 
    lsr 
    lsr 
    ora $04
    sta $04         ; $04 = final lo byte

    rts

SwitchToOppositeNameTable: 
    lda PPUCNT0ZP
    eor #$03
    sta PPUCNT0ZP
    rts

IsBlastTile:
    ldy UpdtngPrjctl
    beq Exit18
LE9C2:
    tay
    lda InTourianBank
    beq LE9C2_Skip
        jsr Bank03_LA0C6       ; Tourian Only
    LE9C2_Skip:
    cpy #$98
    bcs +++++
; attempt to find a vacant tile slot
    ldx #$C0

    .scope
    _loop:   
    *   lda TileRoutine,x
        beq +      ; 0 = free slot
            txa
            sbx #$10
            bne _loop
    .scend

    lda TileRoutine,x
    bne ++++     ; no more slots, can't blast tile

*   inc TileRoutine,x

    lda $04
    and #$DE
    sta TileWRAMLo,x

    lda $05
    sta TileWRAMHi,x

    lda InArea
    cmp #$11
    bne +
    cpy #$76
    bne +
    lda #$04
    bne ++
*   tya
    clc
    adc #$10
    asr #$3C
*   lsr
    sta TileType,x
*   clc
Exit18: rts

;---------------------------------[ Write PPU attribute table data ]----------------------------------

; 510 Cycles
; 5 Scanlines
PPUAttrLowByte:
    .byte $E0, $C0          ;Low byte of first and second rows of attribute table.

.scope

WritePPUAttribTbl:
    anc #$01
    tax
    ldy PPUAttrLowByte,x    ; x == 0 or 1 here
    sty PPUDataPending      ;Data pending = YES. Anything other than zero is good here

    ; Check that all 35 bytes will fit:
    ; 3-byte header + 32 attribute bytes.

    ldx PPUStrIndex
    cpx #[PPUMaxSize - $23]     ; make sure all 35 bytes will fit
    bcs _isFull

    ; Select nametable.
    lda PPUCNT0ZP
    eor ScrollDir
    lsr                         ; Carry = nametable selector
    php                         ; Save selector

    lda #$23
    bcc _headerReady
        lda #$2F

_headerReady:
    sta PPUDataString,x         ; PPU address high byte

    tya
    sta PPUDataString+1,x       ; $C0 or $E0

    lda #$20
    sta PPUDataString+2,x       ; 32 bytes

    txa
    sbx #$FD                    ; X += 3

    plp                         ; Restore nametable selector
    bcs _copy6700

;------------------------------------
; Nametable 0: source $63C0/$63E0
;------------------------------------

_copy6300:
    lda $6300,y
    sta PPUDataString,x

    lda $6301,y
    sta PPUDataString+1,x

    lda $6302,y
    sta PPUDataString+2,x

    lda $6303,y
    sta PPUDataString+3,x

    txa
    sbx #$FC                    ; X += 4

    tya
    adc #$04                    ; Y += 4, carry already clear
    tay
    and #$1F                    ; Done after 32 bytes?
    bne _copy6300
    beq _complete               ; Always

;------------------------------------
; Nametable 3: source $67C0/$67E0
;------------------------------------

_copy6700:
    lda $6700,y
    sta PPUDataString,x

    lda $6701,y
    sta PPUDataString+1,x

    lda $6702,y
    sta PPUDataString+2,x

    lda $6703,y
    sta PPUDataString+3,x

    txa
    sbx #$FC                    ; X += 4

    tya
    adc #$04                    ; Y += 4, carry already clear
    tay
    and #$1F                    ; Done after 32 bytes?
    bne _copy6700

_complete:
    stx PPUStrIndex

_isFull:
    lda #$00
    sta PPUDataString,x
Exit_68:
    rts

.scend

;------------------------------------[ write attribute table data ]----------------------------------

AttribTableWrite:
    cmp #$F4
    beq RoomFinished
        inc RoomNumber          ;to load from RoomRAM into PPU.
        lsr 
        bcc Exit_68
            jmp WritePPUAttribTbl

; Replaced this jump table
; 
; LEA1c:  .word ExitSub               ;($C45C)Rts.
; LEA1E:  .word WritePPUAttribTbl     ;($E5E2)Write first row of PPU attrib data.
; LEA20:  .word ExitSub               ;($C45C)Rts.
; LEA22:  .word WritePPUAttribTbl     ;($E5E2)Write second row of PPU attrib data.
; LEA24:  .word RoomFinished          ;($EA26)Finished writing attribute table data.

;-----------------------------------[ Finished writing room data ]-----------------------------------

RoomFinished:
LEA26:  lda #$FF            ;No more tasks to perform on current room.
LEA28:  sta RoomNumber      ;Set RoomNumber to #$FF.
RoomFinishedExit:
LEA2A:  rts                 ;

;------------------------------------------[ Setup room ]--------------------------------------------
;
; Scroll Dirs: 00=Up, 01=Down, 10=Left, 11=Right.
;
;              First Half | Second Half       
;      =================================
;          up    [2, 3]   |   [0, 1]
;        down    [0, 1]   |   [2, 3]
;        left    [1, 3]   |   [0, 2]
;       right    [0, 2]   |   [1, 3]       
;
;                   down         
;                  +--+--+       
;                  |1 |3 |       
;           right  +--+--+  left 
;                  |5 |7 |       
;                  +--+--+
;                    up
;
; TODO: 
; - (HUGE) make all rooms use the quad structure
;   - (Bank 01, 02, and most of 03 are done)

; These tables are all quarter*2 so I don't need to ASL when using the values
ScrollDir_Quarter_Tbls:
ScrollDir_To_1st_Quarter_Tbl:
    .byte $05, $01, $03, $01
ScrollDir_To_2nd_Quarter_Tbl:
    .byte $07, $03, $07, $05
ScrollDir_To_3rd_Quarter_Tbl:
    .byte $01, $05, $01, $03
ScrollDir_To_4th_Quarter_Tbl:
    .byte $03, $07, $05, $07

.scope

.alias _originalRoomPtr         $DA
.alias _originalRoomPtr_Lo      $DA
.alias _originalRoomPtr_Hi      $DB

SetupRoom:
LEA2B:  lda RoomNumber              ;Room number.
LEA2D:  cmp #$FF
        beq RoomFinishedExit

LEA35:  cmp #$F0                    
LEA37:  bcs AttribTableWrite        ;Branch if time to write PPU attribute table data.

; Only do this stuff if we are drawing the first quarter
lda Quarter
bne SetupFromRoomStart
    jsr UpdateRoomSpriteInfo
    jsr ScanForItems 

SetupFromRoomStart:

LEA3F:  ldy RoomNumber              ;Room number to load.
        sty StableRoomNumber

LEA43:  lda RoomPointerTable_Lo,y 
LEA45:  sta _originalRoomPtr_Lo

LEA48:  lda RoomPointerTable_Hi,y 
LEA4A:  sta _originalRoomPtr_Hi   

SetRoomPalNibbles:
LEA4C:  ldy #$00                    ;
LEA4E:  lax (_originalRoomPtr),y    ; First byte of room data.

        lda Div16Table, x
        sta RoomPal_Hi_Nib

        lda #$0F
        sax RoomPal_Lo_Nib          ; Store initial palette # to fill attrib table with.

        ; the SAX op above is a replacement for this
        ;txa 
        ;and #$0F
        ;sta RoomPal_Lo_Nib 

DrawHalfOrFullRoom:
    jsr DrawSingleRoomQuarter 
    lda MainRoutine                 ; Only draw all 4 quarters if we are loading into the room and not moving into it
    lsr                             ; MainRoutine == 1 is loading into a room, all movement based loads will be 3 here
    bne DrawSingleRoomQuarter 
        jsr DrawSingleRoomQuarter 
        jsr DrawSingleRoomQuarter 

DrawSingleRoomQuarter:
    ; Can use (_quarter << + ScrollDir) to treat ScrollDir_Quarter_Tbls as a double array
    lda Quarter 
    asl
    rol     ; this will set the carry bit to 0
    ;clc
    adc ScrollDir
    tax

    ldy ScrollDir_Quarter_Tbls, x
    cpy #$07
    bne +
        lda _originalRoomPtr_Lo
        adc #$06
        sta RoomPtrLB
        lda _originalRoomPtr_Hi
        adc #$00 
        bne ++                      ; always branch 
    * lda (_originalRoomPtr),y
    sta RoomPtrLB
    iny 
    lda (_originalRoomPtr),y
    * sta RoomPtrUB
    
.scend

;------------------------------------------[ Select room RAM ]---------------------------------------

SelectRoomRAM:
    lda PPUCNT0ZP       ;
    eor ScrollDir       ;Store #$01 if object should be loaded onto name table 3,
    and #$01            ;store #$00 if it should be loaded onto name table 0.
    asl                 ;
    asl                 ;
    ora #$60            ;A=#$64 for name table 3, A=#$60 for name table 0.
    sta CartRAMPtrUB    ;
;------------------------[ Initialize room RAM and associated attribute table ]-----------------------

lda Quarter
and #$01
bne End_Attr_Loop

InitTables:
    lda CurrentBank
    pha
        lda #GFXBank                ; Switch to Bank06
        sta CurrentBank
        jsr MMCWriteReg3 
        jsr DoRoomRamClear          ; Call this routine which exists only in Bank06
    pla
    sta CurrentBank           
    jsr MMCWriteReg3            ; Switch back to whatever bank we were on

.scope

.alias _AttrRepeatVal       $D4
.alias _AttrRepeatCount     $D5

WriteRoomSpecificAttrPaletteData:
    ldx StableRoomNumber
    lda RoomAttrTbl_Lo,x
    sta CodePtr 

    lda RoomAttrTbl_Hi,x
    sta CodePtr + 1

    ldy #$00
    lda #$60
    cmp CartRAMPtrUB
    bne _attr_6700_loop

    _attr_6300_loop:
        lax (CodePtr),y        ; A=X=control byte
        beq End_Attr_Loop
        bmi _attr_6300_single  ; $C0-$FF -> old single-write mode

            ; --- repeat mode: control byte ($01-$7F) is a count ---
            sta _AttrRepeatCount
            iny
            lda (CodePtr),y        ; fill value
            sta _AttrRepeatVal
            iny

            _attr_6300_repeat:
                lax (CodePtr),y     ; next dest offset
                lda _AttrRepeatVal
                sta $6300,x
                iny
                dec _AttrRepeatCount
                bne _attr_6300_repeat
                beq _attr_6300_loop ; branch always
                ; safe

            _attr_6300_single:
                iny
                lda (CodePtr),y
                sta $6300,x
                iny
                bne _attr_6300_loop     ; branch always
                ; safe 

    _attr_6700_loop:
        lax (CodePtr),y
        beq End_Attr_Loop
        bmi _attr_6700_single

            sta _AttrRepeatCount
            iny
            lda (CodePtr),y
            sta _AttrRepeatVal
            iny
            _attr_6700_repeat:
                lax (CodePtr),y
                lda _AttrRepeatVal
                sta $6700,x
                iny
                dec _AttrRepeatCount
                bne _attr_6700_repeat
                beq _attr_6700_loop

            _attr_6700_single:
                iny
                lda (CodePtr),y
                sta $6700,x
                iny
                bne _attr_6700_loop

    End_Attr_Loop:
        ldy #$00
        beq DrawRoom            ; Always branch
        ; safe
.scend

;---------------------------------------[ Draw room object ]-----------------------------------------

DrawObject:
    lda Div16Table,x                    ;($C2BF)/16. Lower nibble contains object y position.
    tax
    lsr
    lsr
    ora CartRAMPtrUB
    sta CartRAMWorkPtrUB

    lda (RoomPtr),y 
    eor CartRamMulOffsetLoTable,x
    asl
    sta CartRAMWorkPtrLB

SetupStructPtr:
LEA8D:  iny                             ; Move to the next byte of room data which is
LEA8E:  lax (RoomPtr),y                 ; the index into the structure pointer table.
LEA99:  lda StructPointerTable_Lo ,x    ; Low byte of 16-bit structure ptr.
LEA9B:  sta StructPtrLB 

LEA9E:  lda StructPointerTable_Hi, x    ; High byte of 16-bit structure ptr.

LEAA0:  sta StructPtrUB 
        dey                             ;Y = 0 at this point
        jmp DrawStruct                  ;($EF8C)Draw one structure.     ; count_struct_addr in BuildRoomAnalyzer.lua
        ; safe

;-------------------------------------------[ Draw room ]--------------------------------------------

IncRoomPtrHiByte:
    inc RoomPtr + 1
    bne DrawRoom    ; branch always
    ; safe

CheckForNextStruct:
    lda #$02                ;Move to next set of structure data.
    adc RoomPtr 
    sta RoomPtr 
    bcs IncRoomPtrHiByte    ;Did carry occur? If not branch to exit.

;The following function draws a room in the room RAM which is eventually loaded into a name table.

; Start if the draw room
DrawRoom:
                            ;Zero index. Y = 0 here
LEAAC:  lax (RoomPtr),y     ;Load byte of room data. 
LEAAE:  cmp #$FD            ;#$FF EndOfRoom - #$FD LoadRoomFeatures - Anything else DrawObject
LEAB0:  bcc DrawObject      ;If so, branch to exit.
LEAB6:  bne EndOfRoomLoad   ;is A=#$FD(end-of-objects)?

LoadRoomFeatures:
    lda RoomPtr+1 
    sta $01 

    ldx RoomPtr 
    inx 
    stx $00             ;Store room pointer in $0000.

    bne LoadRoomFeatureRoutine
        inc $01
        bne LoadRoomFeatureRoutine   ; branch always
        ; safe
;----------------------------------------------------------------------------------------------------

EndOfRoomLoad:
    inc Quarter
    lda Quarter
    lsr
    bcc Quarter2And4RoomEnd     ; branch if Quarter == 2 or 4
        rts

Quarter2And4RoomEnd:
    ldx #$F0                ;Prepare for PPU attribute table write.
    stx RoomNumber

    lax ScrollDir 
    tay
    sta TempScrollDir       ;Make temp copy of ScrollDir.
    and #$02                ;Check if scrolling left or right.
    bne + 
        jmp LE57C
*   jmp LE70C
    ; safe

LoadDoor_Trampoline:
    jmp LoadDoor

LoadZebHole_Trampoline:
    jmp LoadZebHole

; HCSS - Being stupid to save 1 cycle
SetupNextRoomFeature_Hi_Byte_Inc:
    inc $01
    bne AfterSetupNextRoomFeature_Hi_Byte_Inc   ; branch always
    ; safe

LoadEnemy:
    jsr GetEnemyDataFromHeader      ; X already holds the room feature byte.
    ; fall through

SetupNextRoomFeature:
    clc 
    adc $00
    sta $00
    bcs SetupNextRoomFeature_Hi_Byte_Inc
AfterSetupNextRoomFeature_Hi_Byte_Inc:
    ldy #$00

LoadRoomFeatureRoutine:
    lax ($00),y                     ; Y == 0 here

    cmp #$FF
    beq EndOfRoomLoad               ; A == 255

        and #$0F

        cmp #$02
        bcc LoadEnemy               ; A <= 1 (0 should be impossible, but will likely cause a nasty bug if it happens.)
        beq LoadDoor_Trampoline     ; A == 2

        lsr
        bcs LoadZebHole_Trampoline  ; A >= 7
        cmp #$02                    ; Room feature $04 after LSR
        bne LoadStatues             ; Room feature $06
        ; LoadZebetite              ; A == 4

; Tourian Only
LoadZebetite:
    jsr Bank03_ZeebititeHandler     ; X = $00, $08, $10, $18, or $20
    sta $06

    txa
    lsr                             ; Slot offsets are even, so C = 0
    adc #$3C                        ; Existing Zebetite history ID
    sta $07

    jsr CheckForItem
    bcc AdvanceOneByteRoomFeature   ; Intact. Structure $13 drew the barrier.

        lda #$00
        sta $0758,x                 ; Destroyed. Disable its collision slot.

        lda $0759,x                 ; Barrier address in this room's nametable RAM
        sta $02

        lda $075A,x
        sta $03

        ldy #$61                    ; Bottom-right tile of the 2-by-4 barrier
    RoomZebetiteClearRow:

        lda #$FF
        sta ($02),y
        dey 
        sta ($02),y

        tya 
        sec 
        sbc #$1F                     ; Right tile of the preceding row
        tay 

        bcs RoomZebetiteClearRow

AdvanceOneByteRoomFeature:
    lda #$01                        ; This room feature consumed one byte
    jmp SetupNextRoomFeature

LoadStatues:
    ldx Quarter                    ; The two targets occupy opposite halves.
    cpx #$03                       ; Initialize after the final quad is drawn.
    bne AdvanceOneByteRoomFeature

        lda #$40
        ldx RidleyStatueStat
        bpl +      ; branch if Ridley statue not hit
            lda #$30
    *   sta $0370           ; set to #$40 or #$30

        lda #$60
        ldx KraidStatueStat
        bpl +      ; branch if Kraid statue not hit
            lda #$50
    *   sta $036F           ; set to #$60 or #$50

        ; TODO: What numbers are being saved here?
        ;       When is Y being set?
        ; Looking back at original metroid, it looks like it should just be set to 0
        ; Will need to step through it to be sure.
        sty $54 

        lda #$01
        sta $0300 + $60
        sta $030C + $60
    *   bne SetupNextRoomFeature   ; branch always
        ; safe 

;---------------------------------------------------------------------------------------------------

CheckRoomBoss:
    lda InArea
    asr #$06
    tay
    lda KraidStatueStat-1,y
    bne EnemyRecordDone     ; Defeated. Leave status, index and position alone.
        ldy #$01
        sty KrdRdlyPresent
        bne SpawnRoomEnemy      ; branch always. Y is back at the type byte.
        ; safe

GetEnemyData:
    lax ($00),y             ; Squeept entry. Y == 0, ($00) points to the record.
GetEnemyDataFromHeader:
    lda #$F0
    sbx #$00                ; X = feature byte & $F0 (enemy slot).

    lda EnStatus,x
    beq EnemySlotAvailable
        lda EnAttr_05,x
        and #$02
        bne EnemyRecordDone

EnemySlotAvailable:
    sta EnHasBeenHit,x      ; Both paths arrive with A = 0.
    iny
    lda ($00),y
    and #$C0
    sta EnSpecialAttribs,x  ; A defeated boss still receives both writes above.
    asl
    bmi CheckRoomBoss       ; Original bit 6 marks Kraid or Ridley.

SpawnRoomEnemy:
    lda ($00),y             ; Y = 1 on both the ordinary and live-boss paths.
    and #$3F
    sta EnDataIndex,x
    tya
    sta EnStatus,x

    iny
    lda ($00),y             ; Packed position %yyyyxxxx.
    tay
    and #$F0
    ora #$08
    sta EnYRoomPos,x

    tya
    asl
    asl
    asl
    asl
    ora #$0C
    sta EnXRoomPos,x

    lda PPUCNT0ZP
    eor ScrollDir
    and #$01
    sta EnNameTable,x

    ; Room enemies fall through. The pipe caller ignores the returned A = 3.

SetEnemyInitialHitpoints:

    ldy EnDataIndex,x
    lda $977B,y

    eor EnAttr_05,x
    bpl EnemyAttributeReady     ; Already has the table's bit 7.

        lda #$80
        eor EnAttr_05,x
        sta EnAttr_05,x

EnemyAttributeReady:
    lda EnemyInitDelayTbl,y
    sta EnDelay,x

    lda $969B,y
    sta EnAttr_0D,x

    lda EnemyHitPointTbl,y
    ldy EnSpecialAttribs,x
    bpl +
        asl                     ; Tough enemy gets double HP
*   sta EnHitPoints,x

EnemyRecordDone:
    lda #$03                ; Both entry points set A to 3
    rts

;------------------------------------------[ Get name table ]----------------------------------------

;The following routine is small but is called by several other routines so it is important and
;requires some explaining to understand its function.  First of all, as Samus moves from one room
;to the next, she is also moving from one name table to the next.  Samus does not move from one
;name table to the next as one might think. Samus moves diagonally through the name tables. To
;understand this concept, one must first know how the name tables are arranged.  They are arranged
;like so:
;
; +-----+-----+                                               +-----+-----+
; |     |     | The following is an incorrect example of how  |     |     |
; |  2  |  3  | Samus goes from one name table to the next--> |  2  |  3  |
; |     |     |                                               |     |     |
; +-----+-----+                                               +-----+-----+
; |     |     |                                               |     |     |
; |  0  |  1  |                               INCORRECT!----> |  0<-|->1  |
; |     |     |                                               |     |     |
; +-----+-----+                                               +-----+-----+
;
;The following are examples of how the name tables are properly traversed while walking through rooms:
;
; +-----+-----+                                               +-----+-----+
; |     |     |                                               |     |     |
; |  2  | ->3 |                                               |  2  |  3<-|-+
; |     |/    |                                               |     |     | |
; +-----+-----+ <------------------CORRECT!-----------------> +-----+-----+ |
; |    /|     |                                               |     |     | |
; | 0<- |  1  |                                             +-|->0  |  1  | |
; |     |     |                                             | |     |     | |
; +-----+-----+                                             | +-----+-----+ |
;                                                           +---------------+
;
;The same diagonal traversal of the name tables illustrated above applies to vetricle traversal as
;well. Since Samus can only travel between 2 name tables and not 4, the name table placement for
;objects is simplified.  The following code determines which name table to use next:

; Find a way to cache the name table
GetNameTable:
LEB85:  LDA PPUCNT0ZP           ;
LEB87:  EOR ScrollDir           ;Store #$01 if object should be loaded onto name table 3,
LEB89:  AND #$01                ;store #$00 if it should be loaded onto name table 0.
LEB8B:  RTS                     ;

;----------------------------------------------------------------------------------------------------

; LoadDoor
; ========

LoadDoor:
    iny
    lda ($00),y     ; door info byte
    pha

    ; Data can only be $A0, $A1, $A2, $A3, $B0, $B1, $B2, $B3
    cmp #$B0

    ; Only the parity of MapPosX + MapPosY matters.
    lda MapPosX
    eor MapPosY
    rol
    and #$03
    tay
    ldx LoadDoorTable_2,y       ; $80, $B0, $A0, $90

    pla             ; retrieve door info
    and #$03
    sta $0307,x     ; door palette

    and #$01            
    bne DoorSetAction               ; branch is palette is 1 or 3

        ; Types 0 and 2 need to check the missile-door history.
        lda #$0A
        sta $09

        ldy MapPosX
        txa 
        and #$10                ; Bit 4 identifies left doors
        beq DoorHistoryXReady
            dey                 ; Use adjacent map X for left doors

    DoorHistoryXReady:
        tya 
        jsr PrepareDoorId
        jsr CheckForItem
        bcs DoorSetCoordinates      ; Branch if a missile door has already been opened
            lda #$01

    DoorSetAction:
        sta ObjAction,x

    DoorSetCoordinates:
        ; X = $80/$A0: right door -> ObjectX = $F0
        ; X = $B0/$90: left door  -> ObjectX = $10
        txa 
        and #$10
        asl                     ; Carry is now definitely clear
        adc #$F0
        sta ObjectX,x

        ldy #$02                ; if Right Door Y == $02
        bcc DoorMaskReady
            dey                 ; if Left Door Y == $01

    DoorMaskReady:

        lda #$68                ; door Y coord is always #$68
        sta ObjectY,x

        lda PPUCNT0ZP 
        eor ScrollDir           ;Store #$01 if object should be loaded onto name table 3,
        and #$01                ;store #$00 if it should be loaded onto name table 0.
        sta ObjectHi,x

        eor #$01
        tax                         ; X == DoorOnNameTable index
        tya                         ; A == $02 (right) or $01 (left)
        ora DoorOnNameTable3,x
        sta DoorOnNameTable3,x

        lda #$02
        jmp SetupNextRoomFeature 

LoadZebHole:
; loop over (#$18, #$10, #$08, #$00)
LEC57:
    ldx #$20
ZebHoleLoop:
*   txa
    sbx #$08
    bmi +
        ldy PipeEnemyStatus,x
        iny
        bne ZebHoleLoop

            lda ($00),y     ; y == 0 here
            and #$F0
            sta $0729,x

            iny             ; y == 1 here
            lda ($00),y
            sta PipeEnemyStatus,x

            iny             ; y == 2 here
            lda ($00),y
            tay
            and #$F0
            ora #$08
            sta PipeEnemyYPos,x

            ;lda Mul16Table, y  Mul16
            tya
            asl
            asl
            asl
            asl
            sta PipeEnemyXPos,x

            jsr GetNameTable 
            sta PipeEnemyNameTbl,x
*   lda #$03
    jmp SetupNextRoomFeature  
    ; safe

UpdateRoomSpriteInfo:
LEC9B:  
    ldx ScrollDir
    dex
UpdateDoorData:
    txa
    eor #$03
    tax

    lda DoorOnNameTable3        ;Moves door info from one name table to the next
    sax DoorOnNameTable3        ;when the room is transferred across name tables.

    lda DoorOnNameTable0        ;Moves door info from one name table to the next
    sax DoorOnNameTable0        ;when the room is transferred across name tables.

SetupUpdateDoorDataLoop:

.scope

    lda PPUCNT0ZP
    eor ScrollDir
    and #$01
    tay         ; Cache target nametable in Y

    ; Enemy slots: $50, $40, $30, $20, $10, $00.
    ; This loop is pair unrolled for just a bit of speed
    ldx #$60  
    _ClearEnemyPairLoop:
    _ClearFirstEnemy:
        ; $50, $30, $10
        tya
        eor EnNameTable-$10,x
        bne _ClearSecondEnemy
            lda EnAttr_05-$10,x
            and #$02
            bne _ClearSecondEnemy
                sta EnStatus-$10,x

    _ClearSecondEnemy:
        ; $40, $20, $00
        tya
        eor EnNameTable-$20,x
        bne _NextEnemyPair
            lda EnAttr_05-$20,x
            and #$02
            bne _NextEnemyPair
                sta EnStatus-$20,x

    _NextEnemyPair:
        txa
        sbx #$20
        bne _ClearEnemyPairLoop

    ; X == $00
    ; X == 0 here
    ; Memu slots: $18, $10, $08, $00.
    ; Clear when nametable matches.

    _Memu18:
        cpy MemuNameTbl + $18
        bne _Memu10
            stx MemuStatus + $18

    _Memu10:
        cpy MemuNameTbl + $10
        bne _Memu08
            stx MemuStatus + $10

    _Memu08:
        cpy MemuNameTbl + $08
        bne _Memu00
            stx MemuStatus + $08

    _Memu00:
        cpy MemuNameTbl
        bne _done
            stx MemuStatus
    _done:

.scend

ClearDoors:
    ClearDoorB0:
        lda ObjectOnScreen + $B0
        bne ClearDoorA0
            sta ObjAction + $B0     ; set to zero

    ClearDoorA0:
        lda ObjectOnScreen + $A0
        bne ClearDoor90
            sta ObjAction + $A0     ; set to zero

    ClearDoor90:
        lda ObjectOnScreen + $90
        bne ClearDoor80
            sta ObjAction + $90     ; set to zero

    ClearDoor80:
        lda ObjectOnScreen + $80
        bne ClearTiles
            sta ObjAction + $80     ; set to zero

ClearTiles:
    ; Goes from #$C0, #$B0, #$A0, #$90, #$80, #$70, #$60, #$50, #$40, #$30, #$20, #$10, #$00
    ldx #$D0
    tya
    beq _ClearTilesOnNameTable0
        lda #$00                        ; Y == 1 here
        sta DoorOnNameTable3

    _ClearTilesOnNameTable3Loop:
        lda TileWRAMHi - $10,x
        and #$04
        beq _NextNameTable3Tile         ; Skip entries whose bit 2 is clear.
            lda #$00
            sta TileRoutine - $10,x

    _NextNameTable3Tile:
        txa
        sbx #$10
        bne _ClearTilesOnNameTable3Loop
        beq _TilesDone
        ; safe

_ClearTilesOnNameTable0:
    sta DoorOnNameTable0             ; Y = A = 0.

    _ClearTilesOnNameTable0Loop:
        lda TileWRAMHi - $10,x
        and #$04
        bne _NextNameTable0Tile      ; Skip entries whose bit 2 is set.
            sta TileRoutine - $10,x  ; A is already zero.

    _NextNameTable0Tile:
        txa
        sbx #$10
        bne _ClearTilesOnNameTable0Loop

_TilesDone:

.scope

    ClearProjectiles:
        ClearBullet_D0:
            lda ObjAction + $D0
            cmp #$05
            bcc ClearBullet_E0
                tya
                eor ObjectHi + $D0
                bne ClearBullet_E0
                    sta ObjAction + $D0

        ClearBullet_E0:   
            lda ObjAction + $E0
            cmp #$05
            bcc ClearBullet_F0
                tya
                eor ObjectHi + $E0
                bne ClearBullet_F0
                    sta ObjAction + $E0

        ClearBullet_F0:
            lda ObjAction + $F0
            cmp #$05
            bcc _end
                tya
                eor ObjectHi + $F0
                bne _end
                    sta ObjAction + $F0
    _end:
.scend

.scope
    ClearElevators:
        cpy ObjectHi + $20
        bne +
            stx ElevatorStatus      ; Set ElevatorStatus == 0

    *   lda #$FF        ; This stays the A value for a while

.scend

.scope

    ClearStatues:
        cpy #$01                     ; The statue nametable is always 1
        bne _done
            stx ObjAction + $60   ; X == 0 here
        _done:

.scend 

.scope
ClearPipeEnemies:
    cpy PipeEnemyNameTbl + $18
    bne +
        sta PipeEnemyStatus + $18

*   cpy PipeEnemyNameTbl + $10
    bne +
        sta PipeEnemyStatus + $10

*   cpy PipeEnemyNameTbl + $08
    bne +
        sta PipeEnemyStatus + $08

*   cpy PipeEnemyNameTbl + $00
    bne ClearPowerUps
        sta PipeEnemyStatus + $00

ClearPowerUps:
*   cpy PowerUpNameTable + $00
    bne +
        sta PowerUpType + $00

*   cpy PowerUpNameTable + $08
    bne ClearTourianStuff
        sta PowerUpType + $08

ClearTourianStuff:
*   lda InTourianBank
    beq Exit11
        jmp TourianRoomCleanup    ; Tourian Only

Exit11: 
    rts

.scend

;---------------------------------------[ Setup special items ]--------------------------------------

;The following routines look for special items on the game map and jump to
;the appropriate routine to handle those items.

ScanForItems:
LED98:  lda SpecItmsTblPtr       ;Low byte of ptr to 1st item data.
LED9B:  sta $00 
LED9D:  lda SpecItmsTblPtr+1     ;High byte of ptr to 1st item data.

ScanOneItem:
    sta $01 
    ldy #$00                    ;Index starts at #$00.
    lda ($00),y                 ;Load map Ypos of item.
    cmp MapPosY                 ;Does it equal Samus' Ypos on map?
    beq ScanItemYPositionMatch  ;If yes, check Xpos too.
    bcs Exit11                  ;Exit if item Y pos >  Samus Y Pos.

        iny     
        lax ($00),y             ;Low byte of ptr to next item data. 

        iny                     ; HACK:
        eor ($00),y             ; instead of checking for FFFF I am now
                                ; checking if the high and low bit are the same 
                                ; In practice this should be the same result.

        beq Exit11              ;(item ptr = FFFF). Branch to exit.

            lda ($00),y         ;High byte of ptr to next item data.
            stx $00             ;Write low byte for next item.
            bne ScanOneItem     ;Process next item. ; Branch Always
            ; safe 

ScanItemYPositionMatch:
*   lda #$02                ;Get ready to look at byte containing X pos.

IncPointerAndScanItemX:         
    adc $00                                ;Carry bit will always be set here
    sta $00                                ;A is added to the 16 bit address stored in $0000.
    bcc ScanItemX 
        inc $01 
ScanItemX:
    lda ($00),y                            ;Load map Xpos of object. ; Y == 0
    cmp MapPosX                            ;Does it equal Samus' Xpos on map?
    beq SetATo2AndChooseHandlerRoutine     ;If so, then load object.
    bcs Exit11                             ;Exit if item pos X > Samus Pos X.

        iny 
        lda ($00),y 
        dey 
        cmp #$FF   
        bne IncPointerAndScanItemX
            rts 

; LoadElevator / ElevatorHandler
; ============

LoadElevator:
ElevatorHandler:
    lda ElevatorStatus
    bne ElevatorHandlerExit      ; exit if elevator already present
        iny                     ; Set Y == 1
        lda ($00),y
        sta $030F + $20

        sty ElevatorStatus      ; Y == 1 here

        ldy #$83
        sty $030D + $20         ; elevator Y coord

        lda #$80
        sta $030E + $20         ; elevator X coord

        ; TODO:
        ; Only the exit elevator has this being nametable 1
        ; so close to being able to hard code this to 0
        jsr GetNameTable        ;($EB85)
        sta $030C + $20         ; high Y coord

        lda #$23
        sta $0303 + $20         ; elevator frame

    ElevatorHandlerExit:
        rts

SetATo2AndChooseHandlerRoutine:
LEDD4:* lda #$02                            ;Move ahead two bytes to find item data.

ChooseHandlerRoutine:
    clc                
    adc $00            
    sta $00            
    bcc +
        inc $01                    
*   ldy #$00 
    lda ($00),y                                 ; Object type
    beq PaletteHandlerExit                      ; A == 0 

        and #$0F                                ; Object handling routine index stored in 4 LSBs.

        cmp #05                                 ; A == 5
        beq CannonHandler 
        bcs ChooseHandlerRoutine_GT5

            cmp #02
            beq PowerUpHandler                  ; A == 2
            bcc SqueeptHandler                  ; A == 1
            lsr 
            bcc ElevatorHandler                 ; A == 4
                jmp SpecEnemyHandler            ; A == 3

            ChooseHandlerRoutine_GT5:

                cmp #07
                beq PaletteHandler              ; A == 7
                bcs RinkaHandler                ; A == 8
                jmp MotherBrainHandler          ; A == 6

;---------------------------------------[ Rinka Handler ]------------------------------------------
RinkaHandler:
    jsr Bank03_Rinka_Handler 
    jmp SetATo1AndJumpToHandlerRoutine

;---------------------------------------[ Palette Handler ]------------------------------------------

PaletteHandler:
    lda ScrollDir
    sta $91
PaletteHandlerExit:
    rts             ; In practice, the palette handler is always the last one.

;---------------------------------------[ Cannon handler ]------------------------------------------
CannonHandler:
LEEA6:
    ; The only time we will ever even get here is in bank 3 so no need to guard here
    jsr Bank03_Cannon_Handler 
    lda #$02
    bne ChooseHandlerRoutine          ;Branch always.
    ;safe 

;---------------------------------------[ Squeept handler ]------------------------------------------

SqueeptHandler:
LEDF8:  jsr GetEnemyData        ;($EB0C)Load Squeept data.
GoChooseHandlerRoutine:
LEDFB:* jmp ChooseHandlerRoutine    ;($EDD6)Exit handler routines.

;--------------------------------------[ Power-up Handler ]------------------------------------------

PowerUpHandler:
LEDFE:  iny             ;Prepare to store item type.
LEDFF:  ldx #$00            ;
LEE01:  lda #$FF            ;
LEE03:  cmp PowerUpType         ;Is first power-up item slot available?
LEE06:  beq LEE0F               ;if yes, branch to load item.

LEE08:  ldx #$08                ;Prepare to check second power-up item slot.
LEE0A:  cmp PowerUpBType        ;Is second power-up item slot available?         
LEE0D:  bne PowerUpHandlerEnd   ;If not, branch to exit.

LEE0F:  lda ($00),y             ;Power-up item type.
LEE11:  jsr PrepareItemID       ;($EE3D)Get unique item ID.
LEE14:  jsr CheckForItem        ;($EE4A)Check if Samus already has item.
LEE17:  bcs PowerUpHandlerEnd   ;Samus already has item. do not load it.

LEE19:  ldy #$02            ;Prepare to load item coordinates.
LEE1B:  lda $09             ;
LEE1D:  sta PowerUpType,x       ;Store power-up type in available item slot.

LEE20:  lda ($00),y         ;Load x and y screen positions of item.
LEE22:  tay             ;Save position data for later processing.
LEE23:  and #$F0            ;Extract Y coordinate.
LEE25:  ora #$08            ;+ 8 to find  Y coordinate center.
LEE27:  sta PowerUpYCoord,x     ;Store center Y coord

LEE2A:  tya             ;Reload position data.
LEE2B:  asl
        asl
        asl
        asl                 ;($C2C5)*16. Move lower 4 bits to upper 4 bits.
LEE2E:  ora #$08            ;+ 8 to find X coordinate center.
LEE30:  sta PowerUpXCoord,x     ;Store center X coord

LEE33:  jsr GetNameTable        ;($EB85)Get name table to place item on.
LEE36:  sta PowerUpNameTable,x      ;Store name table Item is located on.

PowerUpHandlerEnd:
LEE39:  lda #$03                    ;Get next data byte(Always #$00).
LEE3B:  jmp ChooseHandlerRoutine 
        ; safe
.scope
    CheckForItem:
        ldy NumUniqueItems 
        beq CheckForItemClcAndExit      ;Samus has no unique items. Load item and exit.
        _loop:
            lda $07 
            cmp NumUniqueItems,y        ;Look for lower byte of unique item.
            bne _next 
                lda $06                 ;Look for upper byte of unique item.
                cmp DataSlot,y 
                beq CheckForItemExit    ;Samus already has item. Branch to exit.
        _next:
            dey 
            dey 
            bne _loop                   ;Loop until all Samus' unique items are checked.

    CheckForItemClcAndExit:
        clc                         ;Samus does not have the item. It will be placed on screen.
    CheckForItemExit:
        rts 

.scend

;------------------------------------------[ Create item ID ]-----------------------------------------

;The following routine creates a unique two byte item ID number for that item.  The description
;of the format of the item ID number is as follows:
;
;IIIIIIXX XXXYYYYY. I = item type, X = X coordinate on world map, Y = Y coordinate
;on world map.  The items have the following values of IIIIII:
;High jump     = 000001
;Long beam     = 000010 (Not considered a unique item).
;Screw attack  = 000011
;Maru Mari     = 000100
;Varia suit    = 000101
;Wave beam     = 000110 (Not considered a unique item).
;Ice beam      = 000111 (Not considered a unique item).
;Energy tank   = 001000
;Missiles      = 001001
;Missile door  = 001010
;Bombs         = 001100
;Mother brain  = 001110
;1st Zeebetite = 001111
;2nd Zeebetite = 010000
;3rd Zeebetite = 010001
;4th Zeebetite = 010010
;5th Zeebetite = 010011
;
;The results are stored in $06(upper byte) and $07(lower byte).

PrepareItemID:
    sta $09                 ;Store item type.
    lda MapPosX 

PrepareDoorId:  
    sta $07                 ;Store item X coordinate.
    lda MapPosY 
    sta $06                 ;item y position before writing to unique item history.

; Can take a few shortcuts here because we know the Item Number, X Coord, and Y Coord
; are all less than #$20 so the highest 3 bits in each spot are guaranteed to be 0.
; This allows us to make a few clever optimizations here and there. 

CreateItemID:
    lda $07                 ;Load MapPosX position of item.

    ldy $09                 ;Load item type bits.
    sty $07                 ;Initialize upper byte with item type

    asl 
    asl 
    asl 
    asl                     ;Carry = original X bit 4
    rol $07                 ;Type << 1, insert X bit 4

    asl                     ;Carry = original X bit 3
    rol $07                 ;Type << 2, insert X bit 3

    ora $06                 ;Combine remaining X bits with Y
    sta $06                 ;Lower byte complete
    rts

;-----------------------------------------------------------------------------------------------------

.scope
SpecEnemyHandler:
LEE63:
    ; Cache the GetNameTable call in y
    lda PPUCNT0ZP 
    eor ScrollDir 
    anc #$01 
    tay

    lda RandomNumber1
    adc FrameCount
    sta $8A

    ldx #$18

_loop:
    lda MemuStatus,x
    bne _next
        txa
        adc $8A
        and #$7F
        sta MemuProp1,x

        adc RandomNumber2
        sta MemuProp2,x

        tya
        sta MemuNameTbl,x

        lda #$01
        sta MemuStatus,x

        rol $8A

    _next:
        txa
        sbx #$08
        bpl _loop

    lda MemuByte
    sta $6BE9
    sta $6BEA

    lda #$01
    sta $6BE4
ChooseHandlerRoutine_Trampoline:
    jmp ChooseHandlerRoutine    ;($EDD6)Exit handler routines.

.scend

; Tourian Only
MotherBrainHandler:
LEEAE: 
	lda #$01 
	sta MthrBrainStatus
	ora DoorOnNameTable0
	sta DoorOnNameTable0

	lda #$20
	sta $9A
	sta $9B

	lda #$00
	sta $9D
    sta $06

    lda #$38
    sta $07

    jsr CheckForItem
    bcc SetATo1AndJumpToHandlerRoutine

        lda #$08
        sta MthrBrainStatus

        lda #$00
        sta MotherBrainHits

SetATo1AndJumpToHandlerRoutine:  
    lda #$01
    bne ChooseHandlerRoutine_Trampoline

;----------------------------------[ Draw structure routines ]----------------------------------------
.scope

.alias _PositionInStruct            $10
.alias _RoomDataWritePtr_Hi         CartRAMWorkPtrUB
.alias _RoomDataWritePtr_Lo         CartRAMWorkPtrLB
.alias _RoomDataWritePtr            CartRAMWorkPtr
.alias _RoomDataWritePtr_Plus20_Hi  $01
.alias _RoomDataWritePtr_Plus20_Lo  $00
.alias _RoomDataWritePtr_Plus20     $00

DrawMacroEntryHi:
    .byte >DrawMacro1, >DrawMacro2, >DrawMacro3, >DrawMacro4, >DrawMacro5, >DrawMacro6, >DrawMacro7, >DrawMacro8 

DrawMacroEntryLo:
    .byte <DrawMacro1, <DrawMacro2, <DrawMacro3, <DrawMacro4, <DrawMacro5, <DrawMacro6, <DrawMacro7, <DrawMacro8 

DrawMacro8:
    ldy #$08
    lax (StructPtr),y

    ldy #$0F
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

DrawMacro7:
    ldy #$07
    lax (StructPtr),y

    ldy #$0D
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

DrawMacro6:
    ldy #$06
    lax (StructPtr),y

    ldy #$0B
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

DrawMacro5:
    ldy #$05
    lax (StructPtr),y

    ldy #$09
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

DrawMacro4:
    ldy #$04
    lax (StructPtr),y

    ldy #$07
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

; This one was moved around a bit to save 1 byte
DrawMacro3:
    ldy #$03
    lax (StructPtr),y

    iny 
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

    iny 
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

; This one was moved around a bit to avoid
; ldy #$03 followed by a dey 
DrawMacro2:
    ldy #$02
    lax (StructPtr),y

    ; Y == 2 here
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

    iny ; Y == 3 here
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

; Y is already 1: source index equals destination offset.
DrawMacro1:
    ldy #$01
    lax (StructPtr),y

    ; Y == 1 here
    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    dey ; Y == 0 here
    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y
    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

; Y == 0; fall through into row advancement.
DoNextMacro:
    lda _PositionInStruct

AdvanceRow:
    sec
    adc StructPtrLB
    sta StructPtrLB
    bcs IncStructPtrUB

UpdateCartRamPtr:
    lda CartRAMWorkPtrLB
    adc #$40
    sta CartRAMWorkPtrLB
    bcc DrawStruct           ; Carry set falls into the handler below.

IncCartRAMWorkPtrUB:
    inc CartRAMWorkPtrUB
    clc
    ; Carry is clear and Y is zero; fall through into DrawStruct.

; Entry Point
DrawStruct:
DrawStructRow:
    lax (StructPtr),y
    bmi DrawStructExit

        stx _PositionInStruct

        lda _RoomDataWritePtr_Lo
        adc #$20                  ; C is clear on entry, not from an ASL.
        sta _RoomDataWritePtr_Plus20_Lo

        lda _RoomDataWritePtr_Hi
        sta _RoomDataWritePtr_Plus20_Hi

        bit _PositionInStruct
        bvs DrawRepeatingMacro

    DrawMacro:
        ; X still contains the normal row width (1..8).

        lda DrawMacroEntryLo-1,x
        sta CodePtrLB

        lda DrawMacroEntryHi-1,x
        sta CodePtrUB

        jmp (CodePtr)

DrawStructExit:
    jmp CheckForNextStruct

DrawRepeatingMacro:
    iny
    lax (StructPtr),y

    lda _PositionInStruct
    and #$0F
    asl
    sty _PositionInStruct

    tay
    dey

DrawRepeatingMacroLoop:
    lda MacroUpperLeft,x
    sta (_RoomDataWritePtr),y

    lda MacroLowerLeft,x
    sta (_RoomDataWritePtr_Plus20),y

    dey

    lda MacroUpperRight,x
    sta (_RoomDataWritePtr),y

    lda MacroLowerRight,x
    sta (_RoomDataWritePtr_Plus20),y

    dey
    bpl DrawRepeatingMacroLoop

DrawRepeatingMacroLoopEnd:
    iny
    beq DoNextMacro     ; branch always
    ; safe

IncStructPtrUB:
    inc StructPtrUB
    clc
    bcc UpdateCartRamPtr    ; branch always
    ; safe 

.scend

; Collision detection
; ===============

DoorCollision_Trampoline:
    jmp DoorCollision

AfterMemuCollisionCheck_Trampoline:
    jmp AfterMemuCollisionCheck

CollisionDetection:

    ; Setup bulletStateCacheZP
    ldx ObjAction + $D0
    lda BulletActionCacheTable, x
    sta BulletSlotCache + $D0

    lda ObjectHi + $D0
    eor PPUCNT0ZP
    and #$01
    sta BulletNTCache + $D0

    ldx ObjAction + $E0
    lda BulletActionCacheTable, x
    sta BulletSlotCache + $E0

    lda ObjectHi + $E0
    eor PPUCNT0ZP
    and #$01
    sta BulletNTCache + $E0

    ldx ObjAction + $F0
    lda BulletActionCacheTable, x
    sta BulletSlotCache + $F0

    lda ObjectHi + $F0
    eor PPUCNT0ZP
    and #$01
    sta BulletNTCache + $F0

    lda #$FF
    sta SamusHitReaction

    lda MemuStatus + $18
    ora MemuStatus + $10
    ora MemuStatus + $08
    ora MemuStatus + $00
    beq DoorCollision_Trampoline

DoMemuCollisions:

; check for crash with Memus
    ldx #$18
MemuCollisionLoop:
*   lda MemuStatus,x
    beq AfterMemuCollisionCheck_Trampoline             ; branch if no Memu in slot
    cmp #$03
    beq AfterMemuCollisionCheck_Trampoline

        lda MemuProp1,x
        sta $07

        lda MemuProp2,x
        sta $09

        lda MemuNameTbl,x
        eor PPUCNT0ZP
        and #$01
        sta $0B

        ; jsr IsSamusDead
        lda SamusObjAction
        and #$08
        bne +
            lda SamusBlinkFrames
            bne +
                lda SamusObjectY
                sta $06

                lda SamusObjectX
                sta $08

                lda SamusObjectHi
                eor PPUCNT0ZP
                anc #$01
                sta $0A
    
                lda #$04
                adc SamusObjRadY
                sta $04
    
                lda #$0C            ; Always Samus X Radius == 4
                ;adc SamusObjRadX
                sta $05
        
                jsr LF1FA
                bcs +
                    jsr LF2B6

    ; check for memu crash with bullets

    .scope

*   ldy #$D0

MemuToBulletCollisionLoop:
; loop
*   lda BulletSlotCache, y  
    beq _next                   ; branch if not

    *   lda ObjectY,y
        sta $06

        lda ObjectX,y
        sta $08

        lda BulletNTCache, y  
        sta $0A

        lda #$04
        clc                    ; This one is necessary
        adc ObjRadY,y
        sta $04

        lda #$08
        adc ObjRadX,y
        sta $05

        jsr LF1FA

        bcs _next
            lda $10
            ora $030A,y     ; which bullet is hit
            sta $030A,y
            jsr LF2BF

    _next:   
        lda IdentityTable + $10, y
        tay
        bne MemuToBulletCollisionLoop
.scend

AfterMemuCollisionCheck:
*   txa
    sbx #$08
    bmi DoorCollision
        jmp MemuCollisionLoop

DoorCollision:
    lda SamusObjAction
    and #$08
    bne DoBulletEnemyCollisions

    DoDoorCollisions:
        ldx #$B0

        ; Loops over #$B0, #$A0, #$90, #$80
        DoorCollisionLoop:
        *   lda ObjAction,x
            cmp #$02
            bne +
                jsr IsSamusTouchingObjectX      ;($DC7F)
                bcs +
                    lda $10
                    ora SamusHit   ;not ora $030A,y because y is always zero here
                    sta SamusHit   ;not sta $030A,y because y is always zero here
        *   txa
            sbx #$10
            bmi DoorCollisionLoop

DoBulletEnemyCollisions:
; enemy < bullet/missile/bomb detection
*   ldx #$50        ; start with enemy slot #5

EnemyCollisionLoop:
    lda EnStatus,x       ; slot active?
    beq NextEnemy        ; branch if not
        cmp #$03
*       beq NextEnemy    ; next slot
    
;GetXEnemyRoomPosition_07_09_0B:  
    lda EnYRoomPos,x
    sta $07  ; Y coord

    lda EnXRoomPos,x
    sta $09  ; X coord

    lda EnNameTable,x     ; hi coord
    eor PPUCNT0ZP
    anc #$01
    sta $0B

    lda EnStatus,x
    cmp #$05
    beq CheckEnemyCollisionWithSamus

.scope

    ldy #$D0        ; first projectile slot

    _loop:
        lda BulletSlotCache,y 
        beq _next             ; branch if not

        ; check if enemy is actually hit
        _doStuff:
            ; enemy vs projectile
            lda ObjectY,y
            sta $06

            lda ObjectX,y
            sta $08

            lda BulletNTCache, y 
            sta $0A

            lda EnRadY,x
            clc 
            adc ObjRadY,y
            sta $04
        
            lda EnRadX,x
            adc ObjRadX,y
            sta $05

            jsr LF1FA
            bcs _next
                jsr LF2CA

    _next:
        lda IdentityTable + $10, y
        tay      ; next projectile slot
    bne _loop
.scend

CheckEnemyCollisionWithSamus:
*   ;ldy #$00
    lda SamusObjAction
    anc #$08
    ora SamusBlinkFrames
    bne NextEnemy

        lda EnRadY,x
        adc SamusObjRadY
        sta $04

        lda EnRadX,x
        adc #$04        ;SamusObjRadX always == 4
        sta $05
        jsr GetSamusCoordData_06_08_0A
        jsr LF1FA
        bcs NextEnemy
            jsr LF282

NextEnemy:
    txa 
    sbx #$10
    bpl EnemyCollisionLoop

BulletEnemyCollisionEnd:

*   lda SamusObjAction
    and #$08
    ora SamusBlinkFrames
    bne AfterEnemyLoop

;GetSamusCoordData_07_09_0B:
    lda SamusObjectY
    sta $07

    lda SamusObjectX
    sta $09

    lda SamusObjectHi
    eor PPUCNT0ZP
    anc #$01
    sta $0B

    ldy #$60    ; Loop runs 60, 70, 80, 90, A0, B0
NextEnemyLoop:
    *   lda EnStatus,y
        beq NextEnemyLoopContinue

            cmp #$05
            beq NextEnemyLoopContinue

                ;DistFromObj0ToEn1: 
                lda EnNameTable,y     ; hi coord
                eor PPUCNT0ZP
                anc #$01
                sta $0A

                ; anc above clears the carry
                lda SamusObjRadY
                adc EnRadY,y
                sta $04

                ; carry will still be cleared because EnRadY + SamusObjRadY will never overflow
                ;lda SamusObjRadX
                lda #$04            ; Samus X radius is always 4
                adc EnRadX,y
                sta $05

                lda EnYRoomPos,y     ; Y coord
                sta $06

                lda EnXRoomPos,y     ; X coord
                sta $08

                jsr LF1FA
                bcs NextEnemyLoopContinue
                    ldx #$00    ; LF2ED needs this to be 0
                    jsr LF2ED

        NextEnemyLoopContinue:
        *   lda IdentityTable + $10, y
            tay
            cmp #$C0
            bne NextEnemyLoop

AfterEnemyLoop:
    ;ldy #$00        ; This is required or the bomb doesn't offset samus
        
    ;jsr IsSamusDead
    lda SamusObjAction
    and #$08
    bne SubtractHealth_Trampoline

        ; Samus is not dead
        jsr GetSamusCoordData_06_08_0A

HandleBombKnockback:
    ldx #$F0

BombKnockbackLoop:
*   lda ObjAction,x
    cmp #$07
    beq +
        cmp #$0A
        bne ++

        *   jsr GetObjectXCoordData
            bcs +
                ; skip JSR is carry is set
                jsr LF311           ; Has a side effect of setting A to zero
                sta HealthLoChange
*   txa
    sbx #$10
    cpx #$C0
    bne BombKnockbackLoop

SubtractHealth_Trampoline:
    lda HealthLoChange
    ora HealthHiChange
    beq Exit21         
    *   jmp SubtractHealth      ;($CE92)
    ; safe

GetSamusCoordData_06_08_0A:
    lda SamusObjectY
    sta $06

    lda SamusObjectX
    sta $08

    lda SamusObjectHi
    eor PPUCNT0ZP
    anc #$01
    sta $0A
Exit21:
    rts

LF282:
    jsr LF2E8 
    jsr IsScrewAttackActive     ;($CD9C)Check if screw attack active.
    ;ldy #$00
    bcc +++
        lda EnStatus,x
        cmp #$04
        bcs Exit21
            lda EnDataIndex,x

    *   tay
        bmi +
            lda $968B,y
            and #$10
            bne Exit21

    *   lda $10
        jmp ApplyAreaDamage
        ; safe

*   lda #$81
    sta $040E,x
    bne ++
LF2B4:
    bcs +
LF2B6:
    jsr IsScrewAttackActive     ;($CD9C)Check if screw attack active.
    ldy #$00
    lda #$C0
    bcs ---
LF2BF:  
    lda MemuProp6,x
    and #$F8
    ora $10
    eor #$03
    sta MemuProp6,x
*   rts

LF2CA:
; At this point, the bullet has made contact with the enemy
    lda ObjAction,y
    sta $040E,x

    lda $10
    ora $030A,y     ; ; which bullet is hit
    sta $030A,y

*   lda $10
    eor #$03
    asl
    asl
    asl
*   ora EnHasBeenHit,x
    sta EnHasBeenHit,x
*   rts

; TODO: Analyze and inline
; If that bne -- is one of those tricky "always" jump
; calls, then we can inline it easily.  I doubt it is though
LF2E8:
    lda $10
    eor #$03
    bne --
    bcs +
LF2ED:  
    lda $10
    ora EnHasBeenHit,y
    sta EnHasBeenHit,y
    tya
    pha
    jsr IsScrewAttackActive     ;($CD9C)Check if screw attack active.
    pla
    tay
    bcc +

        lda $10
        eor #$03

        ; WARNING TODO BUG
        ; I think replacing these with SamusHit is fine
        ; but I seriously can't make this part of the code trigger at all
        ;ora $030A,x
        ;sta $030A,x
    ApplyAreaDamage:
        asl
        asl
        asl
        ora SamusHit
        sta SamusHit

        lda AreaEnemyDmg_LowByte
        sta HealthLoChange

        lda AreaEnemyDmg_HiByte
        sta HealthHiChange
*   rts

; Conventient side effect of setting A to 0
LF311:  
    lda $10
    asl
    asl
    asl
    ora SamusHit
    sta SamusHit

    lda $0F
    beq +
        lda #$01
*   sta SamusHitReaction

; ClearHealthChange:
    ; This code is fired when:
    ; - samus gets stuck in a tile
    ; - bombs herself
    ; - gets hit with a spinner explosion
    ; Only the bomb doesn't do #$50 low health damage
    ; So to save bytes we will have that be the default
    lda #$50
    sta HealthLoChange

    lda #$00
    sta HealthHiChange

EXIT22: 
LF329: 
    rts             ;Return for routine above and below.

; HUGBEES #1 - %11 of average frame time is spent here
DoOneEnemy:

    stx PageIndex

    cpy #$03
    bcs ChooseEnemySubroutine

    lda EnAttr_05,x
    and #$02
    bne ChooseEnemySubroutine

.scope
_IsObjectVisible:
    lda ScrollDir
    and #$02
    bne _HorzScrollCheck

_VertScrollCheck:
    lda EnNameTable,x
    eor PPUCNT0ZP
    lsr
    bcs _VertCrossNameTable

        lda EnYRoomPos,x
        sec
        sbc ScrollY
        bcc _VertSameRts
    
        cmp EnRadX,x
        beq _VertSameRts
        bcs ChooseEnemySubroutine
    
    _VertSameRts:
        rts

_VertCrossNameTable:

    lda EnYRoomPos,x
    sbc ScrollY
    bcs _VertCrossRts

        adc EnRadX,x
        cmp #$10
        bcs ChooseEnemySubroutine
        
_VertCrossRts:
    rts

_HorzCrossNameTable:

    lda EnXRoomPos,x
    sbc ScrollX
    bcs EXIT22

        adc EnRadX,x
        bcc ChooseEnemySubroutine
            rts

_HorzScrollCheck:
    lda EnNameTable,x
    eor PPUCNT0ZP
    lsr
    bcs _HorzCrossNameTable

        lda ScrollX
        adc EnRadX,x
        bcs EXIT22 

            cmp EnXRoomPos,x
            bcs EXIT22 

    ; fall through
ChooseEnemySubroutine:

    lda Div16Table,x
    eor FrameCount
    lsr

    lda EnAttr_05,x
    and #$BF
    bcc _after_setting_bit_6
        ora #$40
    _after_setting_bit_6:
    sta EnAttr_05,x

    ldy EnStatus,x
    sty $81

DoEnemySubroutine:
    cpy #$04
    bcc _Status1To3

_Status4To6:
    cpy #$05
    bcc EnemyRoutine_4_Trampoline           ; Y == 4
    beq HandleEnemyPickupState_Trampoline   ; Y == 5
    jmp EnemyRoutine_6                      ; Y == 6

EnemyRoutine_4_Trampoline:
    jmp EnemyRoutine_4

HandleEnemyPickupState_Trampoline:
    jmp HandleEnemyPickupState

_Status1To3:
    cpy #$02
    beq EnemyRoutine_2                      ; Y == 2
    bcs HandleBankEnemies_Trampoline        ; Y == 3
    ; fall through to EnemyRoutine_1        ; Y == 1

.scend

EnemyRoutine_1:
LF3BE:
    lda EnAttr_05,x
    asl
    bmi CheckIfEnemyHasBeenHit 

    lda #$00
    sta $6B01,x
    sta EnCounter,x
    sta $040A,x

    jsr UpdateEnemyDirectionTowardSamus 
    jsr UpdateEnemyProximityFlags 
    jsr GetEnemyDirectionalAnimIndex 
    lda $963B,y
    cmp EnResetAnimIndex,x
    beq +
        jsr SetAnimationIndex

;inlined $80B0
*   LDY EnDataIndex,X
    LDA $977B,Y
    asl              
    asl 
    asl 
    asl 
    and #$C0
    sta $6B03,x

    lda EnDelay,x
    beq +
        jsr LF7BA
*   jmp CheckIfEnemyHasBeenHit
    ; safe

EnemyRoutine_2:
LF3E6:
    lda $0405,x
    asl
    bmi CheckIfEnemyHasBeenHit
    lda $0405,x
    and #$20
    beq +
        ldy EnDataIndex,x
        lda EnemyInitDelayTbl,y     ;($96BB)
        sta EnDelay,x
        dec EnStatus,x
        bne CheckIfEnemyHasBeenHit

*   jsr UpdateEnemyDirectionTowardSamus
    jsr UpdateEnemyProximityFlags   ; Doesn't clobber X

LF51E:
    lda ScrollDir
    lsr 
    beq CheckIfEnemyHasBeenHit  ; branch is ScrollDir == 0 or 1 (Up or Down) 
        lda EnYRoomPos,x        ; Y coord
        cmp #$EC
        bcc CheckIfEnemyHasBeenHit
            ; Kill
            lda #$00      
            sta EnStatus,x

CheckIfEnemyHasBeenHit:
    lda EnHasBeenHit,x
    and #$20
    beq HandleBankEnemies_Trampoline
    *   jsr EnemyReactToBeingHit

HandleBankEnemies_Trampoline:
LF40D:
    jmp HandleBankEnemies
    ; safe

StartUpdateEnemyAnimation:
    jsr UpdateEnemyAnim
    lda $0405,X
    asl
    bmi Start_Special_Attrs
        lda EnStatus,X
        cmp #$02
        bne Start_Special_Attrs
            jsr HandleCommonBankEnemyUpdate

Start_Special_Attrs:
    ldx PageIndex
    lda EnSpecialAttribs,x
    bpl +
    lda ObjectCntrl
    bmi +
    lda #$A3
LF423:
    sta ObjectCntrl
*   lda EnStatus,x
    beq LF42F
    ldy EnAnimFrame,x
    cpy #$F7
    beq LF42B
        jsr MoveEnemies
LF42B:
    sta ObjectCntrl
LF42D:
    ldx PageIndex
    ;lda #$00
LF42F:
    sta EnHasBeenHit,x
    sta $040E,x
Exit105:
    rts

; This one is called from Bank01 - Bank05
StartUpdateEnemyAnimation_2:  
    jsr UpdateEnemyAnim
LF43B:
    jmp Start_Special_Attrs

EnemyRoutine_4:
LF43E:
    lda EnHasBeenHit,x
    and #$20
    beq EnemyRoutine_4_After_Hit_Check
        jsr EnemyReactToBeingHit
EnemyRoutine_4_After_Hit_Check:
    lda EnStatus,x
    cmp #$03
    beq StartUpdateEnemyAnimation
    bit ObjectCntrl
    bmi +
        lda #$A1
        sta ObjectCntrl
*   lda FrameCount
    and #$07
    bne +
        dec $040D,x
        bne +
            lda EnStatus,x
            cmp #$03
            beq +
                lda $040C,x
                sta EnStatus,x

                ldy EnDataIndex,x
                lda $969B,y
                sta $040D,x
*   lda $040D,x
    cmp #$0B
    bcs +
        lda FrameCount
        and #$02
        beq +
            asl ObjectCntrl
*   jmp Start_Special_Attrs

HandleEnemyPickupState:
LF483:
    lda EnHasBeenHit,x
    and #$24
    beq DecrementEnemyPickupTimer

CollectEnemyPickup:
    jsr KillObject
    ldy EnAnimFrame,x
    cpy #$80
    beq PickupMissile

    ; TODO: This seems like it saves #$30 or #$20 or #$00 all to $00
    ; Might be able to factor some of that out
    PickupHealth:
        lda #$03
        sta $00                ;Add 30 Health

        lda EnDataIndex,x
        clc 
        bne AddToHealthHi

            dec $00                ;Add 20 Health
            cpy #$81
                clc 
                bne AddToHealthHi

.scope

    Add5Health:
        lda #$00
        sta $00

        lda HealthLo
        adc #$50
        cmp #$A0
        bcc _storeLo
            adc #$5F
    _storeLo:
        sta HealthLo

AddToHealthHi:
    lda HealthHi
    and #$F0
    sta $01

    lda HealthHi 
    and #$0F
    adc $00

    cmp #$0A
    bcc _addAndStoreHi
        adc #$05

_addAndStoreHi:
    adc $01
    sta HealthHi            ;Save results.

; Cap the max life based
    lda TankCount           ;
    asl
    asl
    asl
    asl
    ora #$0F                ;Set lower 4 bits.
    cmp HealthHi            ;
    bcs SFX_EnergyPickup    ;Is life less than max? if so, branch.
        and #$F9                ;Life is more than max amount. 
        sta HealthHi            ;
        lda #$99                ;Set life to max amount.
        sta HealthLo            ;

.scend

;($CEF9)Add health to Samus.
SFX_EnergyPickup:
    lda #SFX_ENGY_PKUP      ; SFX_ENGY_PKUP == $40
    ora SQ1SFXFlag
    sta SQ1SFXFlag
    rts             

DecrementEnemyPickupTimer:
*   lda FrameCount
    and #$03
    bne +
        dec $040D,x
        bne +
            jsr KillObject          ;($FA18)Free enemy data slot.

*   lda FrameCount
    asr #$02
    ora #$A0
    sta ObjectCntrl
    jmp Start_Special_Attrs
    ; safe

.scope
PickupMissile:

    SFX_MissilePickup:
        ;lda #SFX_MSL_PKUP      ; SFX_MSL_PKUP == $80
        tya                     ; Happy Coincidence: Y == $80 here
        ora SQ1SFXFlag
        sta SQ1SFXFlag

    lda #$01                    ; Carry flag is set here so this is actually adding #$02 (2 missiles)
    ldy EnDataIndex,x
    beq _skip30MissileAdd
        lda #$1D                ; Carry flag is set here so this is actually adding #$1E (30 missiles)

    _skip30MissileAdd:
        adc MissileCount
        bcs _capMissiles 
            cmp MaxMissiles             ; can Samus hold this many missiles?
            bcc _skipCappingMissles     ; branch if yes

            _capMissiles:
                lda MaxMissiles         ; set to max. # of missiles allowed

    UpdateMissileCount:
    _skipCappingMissles:
        sta MissileCount

    CacheMissileGraphics:
        ; Will end with either $A0, $A1, or $A2
        lda #$A0
        sta MissileCountHundreds

        lda #$0A
        sta MissileCountTens

        lda MissileCount
    
    _hundredsLoop:
        cmp #100
        bcc _Tens
            sbc #100
            inc MissileCountHundreds   
            bne _hundredsLoop

    _Tens:     
        cmp #80
        bcc _Tens1
            sbc #80

    _Tens1:     
        rol MissileCountTens
        cmp #40
        bcc _Tens2
            sbc #40

    _Tens2:     
        rol MissileCountTens
        cmp #20
        bcc _Tens3
            sbc #20

    _Tens3:     
        rol MissileCountTens
        cmp #10
        bcc _Tens4
            sbc #10

    _Tens4:    
        rol MissileCountTens

        ; What is left in A is the 1's place
        ora #$A0
        sta MissileCountOnes
        rts
.scend

EnemyRoutine_6:
LF4EE:
    dec EnSpecialAttribs,x
    bne ++
    lda $040C,x
    tay
    and #$C0
    sta EnSpecialAttribs,x
    tya
    and #$3F
    sta EnStatus,x
    pha

;inlined $80B0
    LDY EnDataIndex,X
    LDA $977B,Y
    ; asl20
    ;ASL              
    and #$10
    beq +
    pla
    sta $040C,x
    lda #$04
    sta EnStatus,x
    pha
*   pla
*   lda #$A0
    jmp LF423
    ; safe

EnemyReactToBeingHit:
    lda EnSpecialAttribs,x
    sta $0A

    lda $040E,x
    cmp #$03
    bne EnemyPlayGetHitSound
    bit $0A
    bvs EnemyPlayGetHitSound
    lda EnStatus,x
    cmp #$04
    beq EnemyPlayGetHitSound
    
    sta $040C,x

    lda #$04
    sta EnStatus,x

    lda #$40
    sta $040D,x

;inlined $80B0
    ldy EnDataIndex,X
    lda $977B,Y
    ; asl20          
    and #$10
    beq Exit30

        lda #$05
        sta EnHitPoints,x

        lda InTourianBank
        beq Exit30
        ; Previously Bank03_LA320
            lda Div16Table, X
            tay 
	        lda #$00
	        sta MetroidDataRam + $08,Y
            sta MetroidOnSamus 
Exit30:
*   rts

;inlined $80B0
HitMetroidOrMetal:
*   ldy EnDataIndex,X
    lda $977B,Y
    ; asl20
    and #$10
    beq HitMetalObject
        ;lda #SFX_MTRD_HIT      ; #SFX_MTRD_HIT == #$20 and A == #$10 here
        asl                     ; So we can just use asl to set A to #$20
        ora TriangleSFXFlag
        sta TriangleSFXFlag
        ldx PageIndex
        rts

HitMetalObject:
    sta EnHasBeenHit,x
    sta $040E,x

    jmp SFXMetal
    ; safe

EnemyPlayGetHitSound:
*   lda EnHitPoints,x
    cmp #$FF
    beq HitMetroidOrMetal
    bit $0A
    bvc +
SFX_BossHit_Inline:
    lda #SFX_BOSS_HIT
    ora MultiSFXFlag
    sta MultiSFXFlag
    bne ++

*   ldy EnDataIndex,x
    lda $968B,y

    and #$0C
    beq PlaySnd1
    cmp #$04
    beq PlaySnd1
    cmp #$08
    beq PlaySnd3
; SFX_MetroidHit:          
    lda #SFX_MTRD_HIT
    ora TriangleSFXFlag
    sta TriangleSFXFlag
    bne +       ; branch always
PlaySnd1:
    jsr SFX_EnemyHit
    bne +       ; branch always
PlaySnd3:
SFX_BigEnemyHit_Inline:
    lda #SFX_BIG_EN_HIT
    ora TriangleSFXFlag
    sta TriangleSFXFlag

*   ldx PageIndex

;inlined $80B0
    LDY EnDataIndex,X
    LDA $977B,Y
    ; asl20            
    and #$10
    beq +
        lda $040E,x
        cmp #$0B
        bne ----
*   lda EnStatus,x
    cmp #$04
    bne +
        lda $040C,x
*   ora $0A
    sta $040C,x
    asl
    bmi +
        ;inlined $80B0
        LDY EnDataIndex,X
        LDA $977B,Y
        ; asl20            
        and #$10
        bne +
            ldy $040E,x
            cpy #$0B
            beq +++++
                cpy #$81
                beq +++++

*   lda #$06
    sta EnStatus,x
    lda #$0A
    bit $0A
    bvc +
        lda #$03
*   sta EnSpecialAttribs,x
    cpy #$02
    beq +
        bit $0A
        bvc ++
            ldy $040E,x
            cpy #$0B
            bne ++
                dec EnHitPoints,x
                beq +++
                    dec EnHitPoints,x
                    beq +++

*   dec EnHitPoints,x
    beq ++

    *   dec EnHitPoints,x
        bne GetPageIndex

*   lda #$03
    sta EnStatus,x
    bit $0A
    bvs +
        lda $040E,x
        cmp #$02
        bcs +
            ;lda #$00
            jsr LDCFC
            ;ldx PageIndex
*   jsr GetEnemyDirectionalAnimIndex
    lda $960B,y
    jsr SetAnimationIndex
    sta EnCounter,x

    ; This fires when an enemy dies from bullet or missile
    ; #$C0, #$C8, #$D0, #$D8
    ldx #$C0
*   lda EnStatus,x
    beq +
        txa
        sbx #$F8        ; Add 8 to X
        cpx #$E0
    bne -
    beq GetPageIndex    ; branch always
    ; safe

*   lda $95DD
    jsr SetAnimationIndex 

    lda #$0A
    sta EnCounter,x

    inc EnStatus,x

    lda #$00
    bit $0A
    bvc +
        lda #$03
*   sta $0407,x

    ldy PageIndex
    lda EnYRoomPos,y
    sta EnYRoomPos,x

    lda EnXRoomPos,y
    sta EnXRoomPos,x

    lda EnNameTable,y
    sta EnNameTable,x

GetPageIndex:
    ldx PageIndex
Exit48:
    rts

UpdateEnemyDirectionTowardSamus:
    lda #$00
    sta $82

    ldy EnDataIndex,x
    lda $968B,y
    tay

    lda EnStatus,x
    cmp #$02
    bne +
        tya
        and #$02
        beq Exit48
*   tya
    dec $040D,x
    bne Exit48

    ; HCSS - Styling for visibility
    ldy EnDataIndex,x
    pha
        lda $969B,y
        sta $040D,x
    pla

    bpl ++++

        lda #$FE
        and $0405,x
        sta $0405,x

        lda ScrollDir
        cmp #$02
        bcc +

            lda EnNameTable,x
            tay
            eor SamusObjectHi
            lsr
            bcc +
                tya
                eor PPUCNT0ZP
                bcs +++

    *   lda EnXRoomPos,x
        cmp SamusObjectX
        bne +
            inc $82
    *   rol
    *   and #$01
        ora EnAttr_05,x
        sta EnAttr_05,x
        lsr
        ror
        eor $0403,x
        bpl +
            jsr ComeBackAndNameThisLater_7

*   lda #$FB

    and $0405,x
    sta $0405,x

    lda ScrollDir
    cmp #$02
    bcs +

        lda EnNameTable,x
        tay
        eor SamusObjectHi
        lsr

        bcc +
            tya
            eor PPUCNT0ZP
            bcs +++

*   lda EnYRoomPos,x
    cmp SamusObjectY
    bne +
        inc $82
        inc $82
*   rol
*   and #$01
    asl
    asl
    ora EnAttr_05,x
    sta EnAttr_05,x
    lsr
    lsr
    lsr
    ror
    eor $0402,x
    bpl Exit_47
        jmp ComeBackAndNameThisLater
    ; safe

UpdateEnemyProximityFlags:
    lda #$E7
    sta $06

    lda #$18
    ora $0405,x
    sta $0405,x

    ldy EnDataIndex,x
    lda $96AB,y
    beq Exit_47

        tay
        lda $0405,x
        and #$02
        beq ++++

            tya
            ldy #$F7
            asl
            bcs +
                ldy #$EF
        *   lsr
            sta $02
            sty $06
            lda SamusObjectY
            sta $00
            ldy EnYRoomPos,x
            lda $0405,x
            bmi +
                ldy SamusObjectX
                sty $00
                ldy EnXRoomPos,x
        *   lda SamusObjectHi
            lsr
            ror $00
            lda EnNameTable,x
            lsr
            tya
            ror
            sec
            sbc $00
            bpl +
                eor #$FF
                adc #$00    ;Carry always set here

        *   lsr
            lsr
            lsr
            cmp $02
            bcc Exit_47
            
    *   lda $06
    LF7B3:
        and $0405,x
        sta $0405,x
Exit_47:
*   rts

LF7BA:
    dec EnDelay,x
    bne +
        lda $0405,x
        and #$08
        bne ++
            inc EnDelay,x
*           rts

*   lda EnDataIndex,x
    cmp #$07
    bne +

    ;SFXEnemyRegen:
        lda #SFX_EN_REGEN 
        ora SQ1SFXFlag
        sta SQ1SFXFlag

        ; ldx PageIndex

*   inc EnStatus,x

.scope
LF699:
    jsr GetEnemyDirectionalAnimIndex 
    lda $965B,y                 ; some kind of bank table
    cmp EnResetAnimIndex,x
    beq _done
        jsr SetAnimationIndex
        ldy EnDataIndex,x
        lda $967B,y
        and #$7F
        beq _done
            tay
        *   dec EnAnimIndex,x
            dey
            bne -
    _done:
.scend
    ldy EnDataIndex,x
    lda $96CB,y
    clc
    adc #$D1
    sta $00

    lda #$00
    adc #$97
    sta $01

    lda FrameCount
    eor RandomNumber1
    ldy #$00
    and ($00),y
    tay
    iny
    lda ($00),y
    sta $0408,x

;inlined $80B0
*   LDY EnDataIndex,X
    LDA $977B,Y
    ASL              

    bpl ++

        lda #$00
        sta EnCounter,x
        sta $0407,x

        ldy $0408,x
        lda $972B,y
        sta $6AFE,x

        lda $973F,y
        sta $6AFF,x

        lda $9753,y
        sta $0402,x

        lda $9767,y
        sta $0403,x

        lda $0405,x
        bmi +
            lsr
            bcc ++
            jsr ComeBackAndNameThisLater_6    ; Something in common
            jmp ++

    *   and #$04
        beq +
            jsr NegateEnemyYAcceleration       ; Something in common

*   lda #$DF
    and $0405,x
    sta $0405,x
    rts

GetEnemyDirectionalAnimIndex:
    lda $0405,x
    bpl +
        lsr
        lsr
*   lsr
    lda EnDataIndex,x
    rol
    tay
Exit33:
    rts

; Used only in Other Banks (Bank02 and Bank05)
; TODO: Move to Game_Start_Common.asm or inline it?
Bank07_LF870:  
    lda EnAttr_05,x
    and #$10
    beq Exit33

        lda $87
        and EnStatus,x
        beq Exit33

; Monsters That spit lava
LF8E8:                  ; inlined
    ldy #$60
    clc
LavaJumpLoop:
    lda EnStatus,y
    beq AfterLavaJumpLoop
        tya
        adc #$10
        tay
        cmp #$C0
        bne LavaJumpLoop
AfterLavaJumpLoop:

    bcs Exit33
    sta EnHasBeenHit,y
    
    lda #$02
    sta EnRadY,y
    sta EnRadX,y
    ora $0405,y
    sta $0405,y

    lda EnAttr_05,x
    lsr
    lda $85
    pha
    rol
    tax
    lda $978B,x

    ; HCSS - Using the identity table to do a tyx or txy in 4(ish) cycles
    ldx IdentityTable, y;
    ;pha
    ;tya
    ;tax
    ;pla

    jsr SetAnimationIndex   ; Sets A == $00
    sta $0402,y

    ldx PageIndex

    lda #$01
    sta EnStatus,y

    and EnAttr_05,x
    asl
    asl
    eor #$FF
    adc #$03
    sta $0403,y         ; Writes $02 or $FE. Replaces a table

    lda $85
    cmp #$02
    bcc +
        lda $0405,x
        lsr
        lda $88
        rol
        ;and #$07       ; $88 can only be set to 1 2
        sta $040A,y

        lda #$02
        sta EnStatus,y

        lda #$00
        sta EnDelay,y
        sta EnAnimDelay,y
        sta $0408,y

*   lda $0405,x
    lsr
    pla
    tax

    lda $97A3,x
    sta $04

    txa
    rol
    tax

    lda $979B,x
    sta $05

;LF91D:
    ldx PageIndex
    jsr GetXEnemyRoomPosition_09_08_0B
    tya
    tax
    jsr UpdateObjectLocation
    jsr StoreUpdatedObjectLocation

    ldx PageIndex
    rts 

EnvEnemyUpdateRoutine_4:
    lda EnAnimFrame,x
    cmp #$F7
    beq +
        dec EnDelay,x
        bne LF97C
*   jsr KillObject          ;($FA18)Free enemy data slot.
    beq LF97C               ; branch always
    ; safe

EnvEnemyUpdateRoutine_5:
    jsr KillObject          ;($FA18)Free enemy data slot.
    lda #$03                
    jsr SetAnimationIndex
    beq LF97C               ; branch always
    ; safe

; X is always the enemy index here
DoOneEnvironmentalEnemyUpdate:
    cpy #$02
    beq EnvEnemyUpdateRoutine_2             ; y == 2    ; spit dragon's fireball
    bcc EnvEnemyUpdateRoutine_1             ; y == 1

    cpy #$04
    beq EnvEnemyUpdateRoutine_4             ; y == 4
    bcs EnvEnemyUpdateRoutine_5             ; y == 5
Exit19:
    rts                                     ; y == 3 or anything else, really

EnvEnemyUpdateRoutine_1:
LF96A:
    lda EnHasBeenHit,x
    beq +
        jsr LFA60
*   jsr Bank07_LFA1E

    ldx PageIndex
    bcs LF97C
        lda EnStatus,x
        beq Exit19
            jsr LFA60       ; Maybe inline?

LF97C:
    lda #$01
LF97E:
    jsr UpdateEnemyAnim
    jmp SomethingAboutMovement
    ; safe

EnvEnemyUpdateRoutine_2_IncTwiceLoop:
*   inc $0408,x
EnvEnemyUpdateRoutine_2_IncOnceLoop:
LF987:
    inc $0408,x
    lda #$00
    sta EnDelay,x
    beq ++           ; branch always
    ; safe

EnvEnemyUpdateRoutine_2:
    lda EnHasBeenHit,x
    beq +
        jsr LFA60
*   LDA $040A,x
    AND #$FE
    TAY
    LDA $97A7,y
    STA $0A

    LDA $97A8,y
    STA $0B

*   LDY $0408,x
    LDA ($0A),y
    CMP #$FF
    BNE +
        STA $0408,x
        JMP EnvEnemyUpdateRoutine_2_IncOnceLoop
        ; safe 
    
*   CMP EnDelay,x
    BEQ EnvEnemyUpdateRoutine_2_IncTwiceLoop

    INC EnDelay,x
    INY

    lda ($0A),y
    pha 
        asl 
        php 
            lsr 
            lsr 
            lsr 
            lsr 
            lsr 
        plp 
        bcc +
            eor #$FF
            adc #$00
    *   sta $00

        sta $0402,x 
    pla
    jsr ComeBackAndNameThisLater_4          ; Doesn't clobber X

    STA $0403,x
    TAY
    
    LDA $040A,x
    LSR
    PHP
    BCC +
        TYA

        EOR #$FF
        ADC #$00    ;Carry always set here

    STA $0403,x
*   PLP
    BNE +
    LDA $0402,x
    BEQ +
    BMI +
    LDY $040A,x
    LDA $95E0,y              ; T == 0, 1, 2, or 3 here
    STA EnResetAnimIndex,x
*   JSR Bank07_LFA1E
    LDX PageIndex
    BCS ++
    LDA EnStatus,x
    BEQ KillObjectExit
    LDY #$00
    LDA $040A,x
    LSR
    BEQ +
        INY
*   LDA [$95E0 + $02],y     ; Y == 0 or 1 here
    JSR SetAnimationIndex
    lda #$04
    sta EnStatus,x
    LDA #$0A
    STA EnDelay,x
*   JMP LF97C

; Ends with A == 0 and Zero flag set
KillObject:
LFA18:  LDA #$00            ;
LFA1A:  STA EnStatus,x          ;Store #$00 as enemy status(enemy slot is open).
KillObjectExit:
LFA1D:  RTS             ;

; enemy<background crash detection

Bank07_LFA1E:
    lda InArea
    cmp #$11
    bne +
        lda EnStatus,x
        lsr
        bcc ++
;LFA7D:
*   ldx PageIndex

    lda EnNameTable,x 
    ;and #$01               ; EnNameTable,x will always be 0 or 1 so this line can be removed
    ora #$18 
    sta $05 

    lda EnYRoomPos,x 
    and #$F8 
    asl 
    rol $05 
    asl 
    rol $05 
    sta $04 

    ; optimized out by Chat GPT. Thanks AI
    ;lda EnXRoomPos,x
    ;lsr 
    ;lsr 
    ;lsr 
    ;ora $04
    ;sta $04 
;
    ;ldy #$00
    ;lda ($04),y

    lda EnXRoomPos,x
    lsr
    lsr
    lsr
    tay

    lda ($04),y

    cmp #$A0
    bcc StoreUpdatedObjectLocationExit
    
        ; X == PageIndex here
    *   lda $0403,x
        sta $05

        lda $0402,x
        sta $04
    LFA41:
        jsr GetXEnemyRoomPosition_09_08_0B
        jsr UpdateObjectLocation
        bcc KillObject
              ;($FA18)Free enemy data slot.
StoreUpdatedObjectLocation:
    lda $08
    sta EnYRoomPos,x

    lda $09
    sta EnXRoomPos,x

    lda $0B
    and #$01
    sta EnNameTable,x
StoreUpdatedObjectLocationExit:
*   rts

LFA60:  
    lda #$00
    sta EnHasBeenHit,x

    lda #$05
    sta EnStatus,x   
Exit20: 
    rts

; Only called in bank 01, 02, 04, 05. Not called in 07 or 03
Bank07_LFB88:
    ldx PageIndex 
    jsr GetEnemyDirectionalAnimIndex 
    lda $6B01,x
    inc $6B03,x
    dec $6B03,x
    bne +
        pha
        pla
*   bpl +
        eor #$FF
        clc 
        adc #$01
*   cmp #$08
    bcc +
        cmp #$10
        bcs Exit20
            tya 
            and #$01
            tay 
            lda $85,y
            cmp EnResetAnimIndex,x
            beq Exit20
                sta EnAnimIndex,x
                dec EnAnimIndex,x
                sta EnResetAnimIndex,x
                lda #$00
                sta EnAnimDelay,x
                rts

*   lda $963B,y
    cmp EnResetAnimIndex,x
    beq Exit20

; Ends with A == 0 and zero flag set
SetAnimationIndex:
    sta EnAnimIndex,x
    sta EnResetAnimIndex,x
    lda #$00
    sta EnAnimDelay,x
    rts

MemuRoutine2:  
    ;LFD84:
    lda MemuProp6,x
    and #$04
    beq +
        lda #$03
        sta MemuStatus,x
;LFCC1:
*   jsr LFD5F
    lda MemuProp4,x
    cmp #$02
    bcs +
        ldy $08
        cpy SamusObjectY
        bcc +
            ora #$02
            sta MemuProp4,x

*   ldy #$01
    lda MemuProp4,x
    lsr
    bcc +
        ldy #$FF
*   sty $05

    ldy #$04
    lsr
    lda MemuProp5,x
    bcc +
        ldy #$FD
*   sty $04

    inc MemuProp5,x
    jsr UpdateObjectLocation
    bcs +
        lda MemuProp4,x
        ora #$02
        sta MemuProp4,x
*   bcc +
        jsr LFD6C
*   lda MemuProp5,x
    cmp #$50
    bcc AfterLFCC1
        lda #$01
        sta MemuStatus,x
AfterLFCC1:
    jmp SomethingAboutMovement

ChooseMemuRoutine:
    cmp #$02
    beq MemuRoutine2    ; if = 2
    bcs MemuRoutine3    ; if > 2     (in practice this is == 3)
    ; Fall through to MemuRoutine1

MemuRoutine1:
;LFD84:
    lda MemuProp6,x
    and #$04
    beq +
        lda #$03
        sta MemuStatus,x

; LFD08:
*   lda #$00
    sta MemuProp5,x
    tay                     ; y == 0
    lda SamusObjectX
    sec
    sbc MemuProp2,x
    bpl +
        iny                 ; y == 1

        eor #$FF
        clc 
        adc #$01

*   cmp #$10
    bcs AfterLFD08
        tya
        sta MemuProp4,x

        lda #$02
        sta MemuStatus,x
AfterLFD08:

    jsr PlaceMellowMemuRandomly
    jmp SomethingAboutMovement
    ; safe

MemuRoutine3:
    lda #$00
    sta MemuStatus,x
SFX_EnemyHit:
    lda #SFX_EN_HIT     ; SFX_EN_HIT == $04
    ora SQ1SFXFlag 
    sta SQ1SFXFlag 
    rts

PlaceMellowMemuRandomly:
    txa         ; X == Memu Offset here $00, $08, $10, or $18
    lsr
    lsr
    lsr
    adc $8A
    sta $8A
    lsr $8A
    and #$03
    tay 

    lda Table18,y
    sta $04

    lda Table18+1,y
    sta $05

    jsr LFD5F
    ; lda $08   ; LFD5F already has the proper value of A here
    sec 
    sbc ScrollY
    tay 
    lda #$02
    cpy #$20
    bcc +
        eor #$FF
        adc #$00    ; Carry always set here
        cpy #$80
        bcc ++
*   sta $04
*   jsr UpdateObjectLocation
    ; fall through

LFD6C:
    lda $08
    sta MemuProp1,x
    sta $04F0

    lda $09
    sta MemuProp2,x
    sta $04F1

    lda $0B
    and #$01
    sta MemuNameTbl,x
    sta $6BEB

    rts

LFD5F:
    lda MemuNameTbl,x
    sta $0B
    lda MemuProp2,x
    sta $09
    lda MemuProp1,x
    sta $08
    rts

.scope
; Does not Clobber X
; Clobbers Y and A

; Inputs:           
;   Vertical Speed      $04
;   Horizontal Speed    $05
;   Object Y            $08
;   Object X            $09
;   Object Hi           $0B

; Changes:              $08, $09, $0B

UpdateObjectLocation:
    lda $04
UpdateObjectLocationWithVerticalSpeedInA:
    clc
    bmi _YNegative
    beq _MoveX
    adc $08
    bcs _YPositiveWrap
    cmp #$F0
    bcc _StoreY
_YPositiveWrap:
    adc #$0F                 ; C=1: add $10, modulo 256
_CheckYWrap:
    ldy ScrollDir
    cpy #$02
    bcs _Reject
        inc $0B

_ClearCarryStoreY:
    clc
_StoreY:
    sta $08
_MoveX:
    lda $05
    bmi _XNegative
    beq _Success
        adc $09
        bcs _CheckXWrap

        _StoreXSuccess:
            sta $09
        _Success:
            sec
            rts

    _XNegative:
        adc $09
        bcc _CheckXWrap
            sta $09                 ; no wrap; ADC already left C=1
            rts

_CheckXWrap:
    ldy ScrollDir
    cpy #$02
    bcc _Return             ; rejected, with C already clear
        inc $0B             ; accepted, with C already set
        sta $09
    _Return:
        rts

_YNegative:
    adc $08
    bcs _ClearCarryStoreY 
        sbc #$0F                ; C=0: subtract $10, modulo 256
        bcs _CheckYWrap          ; always: unwrapped sum >= $80, minus $10 sets C
        ; safe 
_Reject:
    clc 
    rts 

.scend
; Tile degenerate/regenerate

DoOneTile:
    ; 1 (001)               = LFE3D TileSubroutine1
    ; 2 and 4 (010 and 100) = LFE54 SetupTileAnimationAndDelay
    ; 3 (011)               = LFE59 TileSubroutine3
    ; 5 (101)               = LFE83 TileSubroutine5

    bit Div16Table+16 ; works like "Bit #$01" would work
    beq SetupTileAnimationAndDelay
    cmp #$03
    beq TileSubroutine3
    bcs TileSubroutine5
    ; fall through to TileSubroutine1 (LFE3D)

TileSubroutine1:
    inc TileRoutine,x

    lda #$00
    sta TileAnimIndex,x
    sta $0505,x
    sta TileAnimDelay,x

    lda #$50
    sta TileDelay,x

SetupTileAnimationAndDelay:
    lda #$02
    ;LDX PageIndex
    ldy TileAnimDelay,x
    beq +
        dec TileAnimDelay,x
        bne ++
    * sta TileAnimDelay,x

    ldy TileAnimIndex,x
    lda TileBlastAnim,y
    cmp #$FE
    beq ++
    sta TileAnimFrame,x
    iny
    tya
    sta TileAnimIndex,x
    jsr DrawTileBlast
    bcc +
        ;ldx PageIndex
        dec TileAnimIndex,x
    * rts

    * inc TileRoutine,x
    pla 
    pla 
    rts 

TileSubroutine3:
    ; A == 3 here
    and FrameCount 
    bne +       ; only update tile timer every 4th frame
        dec TileDelay,x
        bne +       ; exit if timer not reached zero
            inc TileRoutine,x
            ldy TileType,x
            lda Table19,y
        SetTileAnim:
            sta TileAnimIndex,x
            sta $0505,x
            lda #$00
            sta TileAnimDelay,x
Exit28:
*   rts

TileSubroutine5:

    lda #$00
    sta TileRoutine,x       ; tile = respawned

    lda TileWRAMLo,x
    adc #$20                ; Carry is always set here so add #$20 instead of #$21 
    sta $00

    and #$E0
    sta $02

    lda TileWRAMHi,x
    lsr
    ror $02
    lsr
    ror $02

    lda $00
    asl
    asl
    asl 
    sta $09

    lda $02
    sta $07

    lda TileWRAMHi,x
    lsr
    asr #$03
    sta $0B

    jsr GetSamusCoordData_06_08_0A  ; <== sets the carry bit to zero

    lda #$04
    adc SamusObjRadY
    sta $04

    lda #$08        ; Samus is always X radius 4;
    sta $05

    jsr LF1FA
    bcs Exit28
        jsr LF311
        jmp SubtractHealth      ;($CE92)
        ; safe

.scope 
DrawTileBlast:
    lda PPUStrIndex
    cmp #$1F
    bcs Exit28

        ; Setup and save $00 ptr on the stack
        ldx PageIndex
        lda TileWRAMHi,x
        sta $01
        pha

        lda TileWRAMLo,x
        sta $00
        pha

        ldy TileAnimFrame,x
        lda TileFramePtrTbl_Lo,y
        sta $02

        lda TileFramePtrTbl_Hi,y
        sta $03

        ldy #$00
        lax ($02),y
        lda Div16Table,x
        sta $04

        txa
        and #$0F
        sta $05

        ; $10 = source index after 8 rows
        asl
        asl
        asl
        ora #$01
        sta $10

        ; $11 = 32 - width
        lda #$20
        sec
        sbc $05
        sta $11

        lda $00
        ; Bias destination by -1 so source Y can start at 1
        bne _BiasDone
            dec $01
    
    _BiasDone:
        dec $00
        iny                 ; Y == 1
        bne _CopyRow        ; branch always
        ; safe

        _RowLoop:
            lda $00
            clc
            adc $11
            sta $00
            bcc _NoCarry
                inc $01

    	    _NoCarry:
    		    ; Original 8-bit destination offset wraps after 8 rows
    		    cpy $10
    		    bne _CopyRow
    		        dec $01

    _CopyRow:
	    ldx $05

    _CopyByteLoop:
	    lda ($02),y
	    sta ($00),y
	    iny
	    dex
	    bne _CopyByteLoop
	
	        dec $04
	        bne _RowLoop

        ; restore previous $00 ptr
        pla
        sta $00
        pla
        sta $01

        and #$04
        asl
        ora $01
        and #$2F
        sta $01

        ldy #$00
        lda ($02),y
        cmp #$22
        bne DoGenericErase
            jmp EraseTile2x2Fast

    DoGenericErase:
        jsr EraseTile
        clc
    Exit23:
        rts
.scend

;-----------------------------------------[ Choose routine ]-----------------------------------------

;This is an indirect jump routine. A is used as an index into a code
;pointer table, and the routine at that position is executed. The programmers
;always put the pointer table itself directly after the JSR to _ChooseRoutine,
;meaning that its address can be popped from the stack.

ChooseRoutine:
    ASL
    TAY
    INY
    PLA
    STA TempPtr
    PLA
    STA TempPtr+1
    LDA (TempPtr),Y
    STA CodePtr
    INY
    LDA (TempPtr),Y
    STA CodePtr+1
    JMP (CodePtr)


; ---------------------------------------[ Draw Cannon Custom Routine ] -----------------------------------------
; The general renderer handles the asymmetric radius test at the scroll seam.
TourianDrawCannonInterior:
    sta ScreenXPos

    lda #$07
    sta EnRadY + $E0
    sta EnRadX + $E0

    lda EnAttr_05 + $E0
    ora #$02
    sta EnAttr_05 + $E0

    ldx SpritePagePos
    lda EnYRoomPos + $E0
    sec
    sbc ScrollY
    sta ScreenYPos

    clc
    adc TourianCannonOffsetY - $06,y
    sta SpriteRAM,x

    lda TourianCannonTile - $06,y
    sta SpriteRAM + 1,x

    lda TourianCannonAttribute - $06,y
    sta SpriteRAM + 2,x

    lda ScreenXPos
    clc
    adc TourianCannonOffsetX - $06,y
    sta SpriteRAM + 3,x

    txa
    sbx #$FC
    stx SpritePagePos

    lda #$00
    rts

;-----------------------------------------------[ TABLES ]--------------------------------------------

RidleyGFXTable:
    .byte [$13 * 7 + 6] 
    .byte [$12 * 7 + 6] 
    .byte [$0A * 7 + 6]
    .byte [$05 * 7 + 6]
    .byte [$04 * 7 + 6]
    .byte [$1D * 7 + 6]
    .byte [$1E * 7 + 6]

;The table below contains info for each tile data block in the ROM.
;Each entry is 7 bytes long. The format is as follows:
;byte 0: ROM bank where GFX data is located.
;byte 1-2: 16-bit ROM start address (src).
;byte 3-4: 16-bit PPU start address (dest).
;byte 5-6: data length (16-bit).

GFXInfo:
;[SPR]Samus, items. Entry $00.
LC6E0:  .byte $06
LC6E1:  .word GFXSuitedSamus, $0000, $09A0

;[SPR]Samus in ending. Entry $01.
LC6E7:  .byte $04
LC6E8:  .word GFXEndingSamus, $0000, $0520

;[BGR]Partial font, "The End". Entry $02.
LC6EE:  .byte $01
LC6EF:  .word GFXTheEndFont, $1000, $0400

;[BGR]Brinstar rooms. Entry $03.
LC6F5:  .byte $06
LC6F6:  .word GFXBrinstar1, $1000, $0150

;[BGR]Misc. objects. Entry $04.
LC6FC:  .byte $05
LC6FD:  .word GFXMiscObjects1, $1200, $0450

;[BGR]More Brinstar rooms. Entry $05.
LC703:  .byte $06
LC704:  .word GFXBrinstar2, $1800, $0280    ; originaly $0800, but those sprites might not be used

;[SPR]Brinstar enemies. Entry $06.
LC70A:  .byte $00
LC70B:  .word GFXBrinstarEnemies, $0C00, $0400

;[BGR]Norfair rooms. Entry $07.
LC711:  .byte $06
LC712:  .word GFXNorfair1, $1000, $0260

;[BGR]More Norfair rooms. Entry $08.
LC718:  .byte $06
LC719:  .word GFXNorfair2, $1700, $0070

;[SPR]Norfair enemies. Entry $09.
LC71F:  .byte $02
LC720:  .word GFXNorfairEnemies, $0C00, $0400

;[BGR]Tourian rooms. Entry $0A.
LC726:  .byte $06
LC727:  .word GFXTourian1, $1000, $02E0

LC72D:  .byte $06           ;[BGR]More Tourian rooms. Entry $0B.
LC72E:  .word GFXTourian2, $1200, $0600

LC734:  .byte $06           ;[BGR]Mother Brain room. Entry $0C.
LC735:  .word GFXMthrBrnRoom, $1900, $0090

; This is now unused
LC73B:  .byte $05           ;[BGR]Misc. object. Entry $0D.
LC73C:  .word GFXGameOverJapaneseFont, $1D00, $0300

LC742:  .byte $02           ;[SPR]Tourian enemies. Entry $0E.
LC743:  .word GFXTourianEnemies, $0C00, $0400

LC749:  .byte $00           ;[BGR]More Tourian rooms. Entry $0F.
LC74A:  .word GFXTourian3, $1700, $00C0

LC750:  .byte $04           ;[BGR]Misc. object and fonts. Entry $10.
LC751:  .word GFXMiscTiles, $1E00, $0200

LC757:  .byte $03               ;[SPR]Miniboss I enemies. Entry $11.
LC758:  .word GFXKraidEnemies, $0C00, $0400

LC75E:  .byte $00               ;[BGR]More Tourian Rooms. Entry $12.
LC75F:  .word GFXTourian4, $1700, $00C0

LC765:  .byte $03           ;[SPR]Miniboss II enemies. Entry $13.
LC766:  .word GFXRidleyEnemies, $0C00, $0400

LC76C:  .byte $01           ;[SPR]Inrto/End sprites. Entry $14.
LC76D:  .word GFXIntroEnd, $0C00, $0100

LC773:  .byte $06           ;[BGR]Title. Entry $15.
LC774:  .word GFXMetroidTitle, $1400, $0500

LC77A:  .byte $06           ;[BGR]Solid tiles.      Entry $16.
LC77B:  .word GFXBlankTiles, $1FC0, $0040

LC781:  .byte $06           ;[BGR]Complete font.        Entry $17.
LC782:  .word GFXFont, $1000, $0400

LC788:  .byte $06           ;[BGR]Complete font.        Entry $18.
LC789:  .word GFXFont, $0A00, $00A0

LC78F:  .byte $06           ;[BGR]Solid tiles.      Entry $19.
LC790:  .word GFXBlankTiles, $0FC0, $0040

LC796:  .byte $06           ;[BGR]Complete font.        Entry $1A.
LC797:  .word GFXFont, $1D00, $02A0

;[SPR]Suitless Samus.           Entry $1B.
LC79D:  .byte $06
LC79E:  .word GFXSuitlesSamus, $0000, $07B0

;[BGR]Exclaimation point.       Entry $1C.
LC7A4:  .byte $06
LC7A5:  .word GFXExPoint, $1F40, $0010

;Broken up brinstar graphics data  Entry $1D.
    .byte $06 
    .word GFXBrinstar3, $1B00, $0280    ; originaly $0800, but those sprites might not be used

;Broken up brinstar graphics data         Entry $1E.
    .byte $06
    .word GFXBrinstar4, $1E00, $0120

;The following table marks the time remaining in Timer2 when a palette change should occur during
;the Samus fade-in sequence. This creates the fade-in effect.

SamusFadeTmTbl:
    .byte $1E, $14, $0B, $04;, $FF
FFLabel:        ; Interleaved with SamusFadeTmTbl
    .byte $FF

;Table used by above subroutine.
;Each value is the area bank number plus one.

BankTable:
    .byte $02               ;Brinstar.
    .byte $03               ;Norfair.
    .byte $05               ;Kraid hideout.
    .byte $04               ;Tourian.
    .byte $06               ;Ridley hideout.

; Which buttons are pressed gives which action
; sa_Run    == $01
; sa_Roll   == $03
; sa_PntUp  == $04
ActionByButtonMask:
    .byte sa_Run, sa_Run, sa_Run, sa_Roll, sa_Run, sa_Run, sa_Run, sa_PntUp 

RunAccelerationTbl:
    .byte $30           ;Accelerate right.      %00110000
    .byte $D0           ;Accelerate left.       %11010000

CartRamMulOffsetLoTable:
    .byte $00, $30, $60, $50
    .byte $40, $70, $20, $10
    .byte $80, $B0, $E0, $D0
    .byte $C0, $F0, $A0, $90

; The following table is used for finding the high byte of the proper name table to clear.
HiPPUTable:
    .byte $20               ;Name table 0.
    .byte $24               ;Name table 1.
    .byte $28               ;Name table 2.
    .byte $2C               ;Name table 3.

; Used in Samus weapon fire routine
Table05:
    .byte $3F
    .byte $3B
    .byte $3D
    .byte $3F

Table08:
    .byte $0C
    .byte $F4
    .byte $08
    .byte $F8

BulletSpeedTable:
    .byte $04
    .byte $FC

MissileAnims:
    .byte an_MissileRight
    .byte an_MissileLeft

WaveSpeedTable:
    .byte $F9, $FB, $FF, $01, $05, $07
    ;.byte $07, $05, $01, $FF, $FB, $F9     Table Weaving WaveSpeedTable and Table09_A
    .byte $07, $05
Table09_A: .byte $01, $FF
    .byte $FB, $F9

Table0E:
    .byte $30
    .byte $AC
    .byte $F0
    .byte $6C

; Table16 - Uninvestigated
Table16:
    .byte $00
    .byte $00
    .byte $0C
    .byte $1C
    .byte $10
    .byte $F0
    .byte $F0
    .byte $08

; Table17 - Uninvestigated
Table17:
    .byte $00
    .byte $FB
    .byte $FB
    .byte $FE
    .byte $FB
    .byte $02
    .byte $00
    .byte $05

; Table18 - Uninvestigated
Table18:
    .byte $02
    .byte $FE
    .byte $01
    .byte $FF
    .byte $02

; Table used for indexing the animations in TileBlastAnim
Table19:
    .byte $18, $1C, $20, $00, $04, $08, $0C, $10, $24, $14

ExplodeRotationTbl:
    .byte $00           ;No sprite flipping.
    .byte $80           ;Flip sprite vertically.
    .byte $C0           ;Flip sprite vertically and horizontally.
    .byte $40           ;Flip sprite horizontally.

;----------------------------------------[ Item drop table ]-----------------------------------------

;The following table determines what, if any, items an enemy will drop when it is killed.
ItemDropTbl:
    .byte $80           ;Missile.
    .byte $81           ;Energy.
    .byte $89           ;No item.
    .byte $80           ;Missile.
    .byte $81           ;Energy.
    .byte $89           ;No item.
    .byte $81           ;Energy.
    .byte $89           ;No item.

;--------------------------------[ Explosion placement data ]---------------------------------------

;The following table has the index values into the table after it for finding the placement data
;for an exploding object.

ExplodeIndexTbl:
    .byte $00, $18, $30

;The following table is used to produce the arcing motion of exploding objects.  It is displacement
;data for the y directions only.  The x displacement is constant.

ExplodePlacementTbl:
;Bottom sprites.
    .byte $FC, $F8, $F4, $F0, $EE, $EC, $EA, $E8, $E7, $E6, $E6, $E5, $E5, $E4, $E4, $E3
    .byte $E5, $E7, $E9, $EB, $EF, $F3, $F7, $FB

;Middle sprites.
    .byte $FE, $FC, $FA, $F8, $F6, $F4, $F2, $F0, $EE, $ED, $EB, $EA, $E9, $E8, $E7, $E6
    .byte $E6, $E6, $E6, $E6, $E8, $EA, $EC, $EE

;Top sprites.
    .byte $FE, $FC, $FA, $F8, $F7, $F6, $F5, $F4, $F3, $F2, $F1, $F1, $F0, $F0, $EF, $EF
    .byte $EF, $EF, $EF, $EF, $F0, $F0, $F1, $F2

;-------------------------------------[ Status bar sprite data ]-------------------------------------

PPUWriteDirectionTable:
    .byte $20           ;Horizontal write. PPU inc = 1, length = 32 tiles.
    .byte $20           ;Horizontal write. PPU inc = 1, length = 32 tiles.
    .byte $9E           ;Vertical write... PPU inc = 32, length = 30 tiles.
    .byte $9E           ;Vertical write... PPU inc = 32, length = 30 tiles.
    
LoadDoorTable:
    .byte $02
    .byte $01

LoadDoorTable_2:  
    .byte $80
    .byte $B0
    .byte $A0
    .byte $90

; Frame data for tile blasts
TileBlastAnim:
    .byte $06, $07, $00, $FE
    .byte $07, $06, $01, $FE
    .byte $07, $06, $02, $FE 
    .byte $07, $06, $03, $FE
    .byte $07, $06, $04, $FE
    .byte $07, $06, $05, $FE
    .byte $07, $06, $09, $FE
    .byte $07, $06, $0A, $FE
    .byte $07, $06, $0B, $FE
    .byte $07, $06, $08, $FE
    ;.byte $00, $00  ; Interwoven into the Div16Table. Original TileBlastAnim Table has 2 $00s

Div16Table:
    .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    .byte $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
    .byte $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02, $02
    .byte $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03
    .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
    .byte $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05
    .byte $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06, $06
    .byte $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07
    .byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08
    .byte $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09, $09
    .byte $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A
    .byte $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B
    .byte $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C
    .byte $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D
    .byte $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E
    .byte $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F

; This table is used in the bullet collision loops with the 3 bullet object actions
;   ObjAction + $D0
;   ObjAction + $E0
;   ObjAction + $F0
;   It replaces 10 lines of "should I branch" logic on a hot path
;   If zero, skip checking for bullet collisions
;   For all of the bullet ObjActions that matter, it returns that action in case I can find some other place to use it
BulletActionCacheTable:
    .byte $00, $01, $02, $03, $00, $00, $00, $07, $00, $00, $0A, $0B

; Assumes not zero so should be used with a -1 like "lda HighestSetBitTable - $01, X"
; This should make binary searches easier in the sound engine
HighestSetBitTable:
    .byte      $00, $01, $01, $02, $02, $02, $02, $03, $03, $03, $03, $03, $03, $03, $03
    .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
    .byte $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05
    .byte $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05

;-----------------------------------------------[ RESET ]--------------------------------------------

RESET_Bank07:
LFFB0:  SEI                     ;Disables interrupt
LFFB1:  CLD                     ;Sets processor to binary mode
LFFB2:  LDX #$00                ;
LFFB4:  STX PPUControl0         ;Clear PPU control registers
LFFB7:  STX PPUControl1         ;
LFFBA:* LDA PPUStatus           ;
LFFBD:  BPL -                   ;Wait for VBlank
LFFBF:* LDA PPUStatus           ;
LFFC2:  BPL -                   ;
LFFC4:  ORA #$FF                ;
LFFC6:  STA MMC1Reg0            ;Reset MMC1 chip
LFFC9:  STA MMC1Reg1            ;(MSB is set)
LFFCC:  STA MMC1Reg2            ;
LFFCF:  STA MMC1Reg3            ;
LFFD2:  JMP Startup             ;($C01A)Do preliminary housekeeping.

; ^^^^^ Everything has been labled out and we can now 
.advance $FFFA

;-----------------------------------------[ Interrupt vectors ]--------------------------------------

; find the end 

.word NMI               ;($C0D9)NMI vector.
.word RESET_Bank07      ;($FFB0)Reset vector.
.word RESET_Bank07      ;($FFB0)IRQ vector.