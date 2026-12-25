;Brinstar bank.

.include "Game_Start_Common.asm"

;------------------------------------------[ Graphics data ]-----------------------------------------

;Partial font, "THE END".
GFXTheEndFont:
Bank01_L8D60:  .byte $00, $00, $00, $00, $00, $18, $18, $08, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8D70:  .byte $18, $38, $18, $18, $18, $18, $7E, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8D80:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $78, $70, $F0, $F0, $78, $79, $1F, $00
Bank01_L8D90:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $03, $87, $46, $4E, $4C, $8C, $08, $00
Bank01_L8DA0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $39, $99, $3B, $33, $73, $79, $30, $00
Bank01_L8DB0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FC, $DC, $98, $B8, $B8, $FD, $66, $00
Bank01_L8DC0:  .byte $3C, $60, $C0, $FC, $C6, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8DD0:  .byte $00, $00, $00, $00, $00, $18, $18, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8DE0:  .byte $7C, $C6, $C6, $7C, $C6, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8DF0:  .byte $7C, $C6, $C6, $7E, $06, $0C, $78, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E00:  .byte $38, $6C, $C6, $C6, $FE, $C6, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E10:  .byte $FC, $C6, $C6, $FC, $C6, $C6, $FC, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E20:  .byte $3C, $66, $C0, $C0, $C0, $66, $3C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E30:  .byte $F8, $CC, $C6, $C6, $C6, $CC, $F8, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E40:  .byte $FE, $C0, $C0, $FC, $C0, $C0, $FE, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E50:  .byte $FE, $C0, $C0, $FC, $C0, $C0, $C0, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E60:  .byte $3E, $60, $C0, $CE, $C6, $66, $3E, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E70:  .byte $C6, $C6, $C6, $FE, $C6, $C6, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E80:  .byte $7E, $18, $18, $18, $18, $18, $7E, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8E90:  .byte $1E, $06, $06, $06, $C6, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8EA0:  .byte $C6, $CC, $D8, $F0, $F8, $DC, $CE, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8EB0:  .byte $60, $60, $60, $60, $60, $60, $7E, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8EC0:  .byte $C6, $EE, $FE, $FE, $D6, $C6, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8ED0:  .byte $C6, $E6, $F6, $FE, $DE, $CE, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8EE0:  .byte $7C, $C6, $C6, $C6, $C6, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8EF0:  .byte $FC, $C6, $C6, $C6, $FC, $C0, $C0, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F00:  .byte $7C, $C6, $C6, $C6, $DE, $CC, $7A, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F10:  .byte $FC, $C6, $C6, $CE, $F8, $DC, $CE, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F20:  .byte $78, $CC, $C0, $7C, $06, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F30:  .byte $7E, $18, $18, $18, $18, $18, $18, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F40:  .byte $C6, $C6, $C6, $C6, $C6, $C6, $7C, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F50:  .byte $C6, $C6, $C6, $EE, $7C, $38, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F60:  .byte $C6, $C6, $D6, $FE, $FE, $EE, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F70:  .byte $C6, $EE, $7C, $38, $7C, $EE, $C6, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F80:  .byte $66, $66, $66, $3C, $18, $18, $18, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8F90:  .byte $FE, $0E, $1C, $38, $70, $E0, $FE, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L8FA0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $01, $07, $0F, $0C, $08, $08, $04, $03
Bank01_L8FB0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $C1, $FF, $FF, $3E, $00, $08, $88, $19
Bank01_L8FC0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $20, $60, $60, $E0, $C0, $C8
Bank01_L8FD0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $38
Bank01_L8FE0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $30, $48, $40, $61, $3F, $3F, $1F, $00
Bank01_L8FF0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $11, $33, $73, $E7, $E6, $C6, $04, $00
Bank01_L9000:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $9C, $CC, $1C, $19, $3A, $3C, $18, $00
Bank01_L9010:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $7C, $74, $E4, $F8, $E0, $72, $3C, $00
Bank01_L9020:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $03, $06, $0C, $0C, $06, $02, $1E, $3C
Bank01_L9030:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $40, $20, $20, $40, $03, $01, $03
Bank01_L9040:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $80, $90
Bank01_L9050:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $03, $03, $07, $06, $EE
Bank01_L9060:  .byte $32, $FF, $F7, $FF, $7F, $FF, $DB, $FF, $73, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank01_L9070:  .byte $B4, $FF, $FF, $FF, $FE, $7B, $FF, $FD, $B6, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank01_L9080:  .byte $B5, $FF, $7F, $9D, $F6, $7F, $DD, $77, $FF, $FF, $FF, $FF, $EF, $FF, $BB, $FE
Bank01_L9090:  .byte $D7, $FF, $79, $DE, $F5, $3F, $ED, $BF, $FF, $FF, $FF, $FF, $BF, $FF, $FB, $FF
Bank01_L90A0:  .byte $89, $F7, $5F, $F3, $E7, $FD, $70, $CF, $FF, $BF, $EC, $FF, $9F, $FE, $AF, $F9
Bank01_L90B0:  .byte $9F, $F9, $3D, $F7, $3F, $99, $FD, $CF, $F6, $7F, $FF, $FD, $CF, $FF, $FF, $FB
Bank01_L90C0:  .byte $B9, $59, $CC, $7F, $DF, $9F, $BF, $1E, $7F, $FF, $B7, $F3, $FD, $6F, $FF, $E7
Bank01_L90D0:  .byte $7F, $F9, $F3, $FF, $FF, $FF, $FF, $BB, $9F, $FF, $CF, $9F, $FD, $FF, $27, $DF
Bank01_L90E0:  .byte $63, $EF, $EE, $1F, $B9, $1C, $F7, $FF, $9D, $38, $FF, $FF, $C7, $E3, $FF, $BF
Bank01_L90F0:  .byte $FF, $9D, $7E, $FF, $B3, $C7, $FF, $A1, $3C, $7E, $FF, $E7, $CF, $FF, $FB, $7F
Bank01_L9100:  .byte $C8, $ED, $BE, $DC, $9E, $F8, $36, $CC, $3F, $1E, $7F, $FF, $EF, $07, $CF, $FF
Bank01_L9110:  .byte $C7, $BF, $3A, $7F, $BD, $A3, $7F, $FC, $3C, $7C, $FD, $E7, $CF, $FE, $8C, $0F
Bank01_L9120:  .byte $00, $00, $18, $18, $3C, $7E, $5E, $FF, $10, $10, $18, $38, $7C, $7E, $FE, $FF
Bank01_L9130:  .byte $00, $10, $10, $10, $10, $30, $30, $10, $10, $10, $10, $10, $30, $30, $30, $30
Bank01_L9140:  .byte $20, $30, $30, $20, $60, $30, $70, $F8, $20, $30, $30, $60, $60, $70, $F0, $F8
Bank01_L9150:  .byte $10, $10, $10, $10, $10, $10, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00

.scope

;---------------------------------------[ Structure definitions ]------------------------------------

;The first byte of the structure definition states how many macros are in the first row of the
;structure. The the number of bytes after the macro number byte is equal to the value of the macro
;number byte and those bytes define what each macro in the row are. For example, if the macro number
;byte is #$08, the next 8 bytes represent 8 macros. The macro description bytes are the macro numbers
;and are multiplied by 4 to find the index to the desired macro in MacroDefs.  Any further bytes in
;the structure definition represent the next rows.  #$FF marks the end of the structure definition.

;Structure #$00
; Moved to "Common_Struct_00" in bank 07

;Structure #$01
Bank01_LAC97:
    .byte $48, $02
    .byte $01, $28
    .byte $01, $28
    .byte $01, $28
    .byte $48, $02
    .byte $FF

;Structure #$02
Bank01_LACB0:
    .byte $02, $04, $05
Bank01_Struct_41:
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $02, $04, $05
    .byte $FF

;Structure #$03
Bank01_LACC9:
    .byte $01, $06
    .byte $01, $06
    .byte $01, $06
    .byte $FF

;Structure #$04
Bank01_LACD0:  
    .byte $01, $07 
    .byte $01, $07
    .byte $01, $07 
    .byte $FF

;Structure #$06
Bank01_LACDB:
    .byte $01, $08
    .byte $01, $33
    .byte $01, $33
    .byte $01, $33
Bank01_Struct_34:
    .byte $01, $33
    .byte $FF

;Structure #$07
Bank01_LACE6:
    .byte $01, $28
    .byte $01, $08
    .byte $01, $1F
    .byte $01, $17
    .byte $01, $17
    .byte $01, $1F
    .byte $FF

;Structure #$08
Bank01_LACF3: 
    .byte $02, $0E, $11
    .byte $03, $0F, $12, $22
    .byte $03, $10, $13, $14
    .byte $FF

;Structure #$09
Bank01_LACFF:
    .byte $04, $08, $35, $35, $08
    .byte $FF

;Structure #$0A
Bank01_LAD05:
    .byte $03, $08, $35, $08
    .byte $FF

;Structure #$0B
Bank01_LAD0A:
    .byte $42, $36
    .byte $02, $1C, $08
    .byte $02, $08, $34
Bank01_Struct_54:
    .byte $42, $34
    .byte $42, $08
    .byte $FF

;Structure #$0C
Bank01_LAD1A:
    .byte $42, $20
    .byte $FF

;Structure #$0D
Bank01_LAD1E:
    .byte $08, $08, $1C, $08, $35, $08, $35, $1C, $08
    .byte $FF

; $5F, room $25 right wall and floor. Falls through to $0E.
Bank01_Room25RightFloor:
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $48, $2B

;Structure #$0E
Bank01_LAD28:
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
    .byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E
    .byte $08, $1E, $1E, $1E, $1C, $1E, $1C, $1C, $1E
    .byte $FF

;Structure #$05
Bank01_LACD7:
    .byte $02, $31, $32
    .byte $FF

;Structure #$0F
Bank01_LAD4D:
    .byte $48, $2E
    .byte $FF

;Structure #$10
Bank01_LAD57:
    .byte $08, $08, $0B, $0B, $0B, $0B, $08, $0B, $0B
    .byte $08, $08, $08, $1C, $1C, $08, $08, $1C, $08
    .byte $FF

;Structure #$11
Bank01_LAD6A:
    .byte $08, $1C, $08, $08, $08, $08, $0A, $08, $1C
    .byte $08, $08, $0A, $09, $0A, $28, $28, $08, $08
    .byte $01, $08, $FF

;Structure #$12
Bank01_LAD7F:
    .byte $06, $2C, $2C, $2C, $2C, $15, $2C
    .byte $06, $2D, $2D, $2D, $2D, $16, $2D
    .byte $FF

;Structure #$13
Bank01_LAD8E:
    .byte $48, $2B
    .byte $FF

;Structure #$14
Bank01_LAD98:
    .byte $48, $1A
    .byte $FF

;Structure #$15
Bank01_LADA2:
    .byte $01, $20
    .byte $01, $20
    .byte $01, $17
    .byte $01, $17
    .byte $01, $20
    .byte $FF

;Structure #$16
Bank01_LADAD:
    .byte $47, $20
    .byte $07, $20, $1A, $20, $1F, $20, $1A, $20
    .byte $FF

;Structure #$17
Bank01_LADBE:
	.byte $48, $0D
	.byte $48, $0D
	.byte $48, $0D
;Structure #$1C
Bank01_LAE09:
	.byte $48, $0D
	.byte $FF

;Structure #$18
Bank01_LADE3:
    .byte $01, $0D
    .byte $FF

;Structure #$19
Bank01_LADE6:
    .byte $44, $0D
    .byte $FF

;Structure #$1A
Bank01_Struct_42:
    .byte $42, $0D
    .byte $42, $0D
    .byte $42, $0D
Bank01_LADEC:
    .byte $42, $0D
    .byte $42, $0D
Bank01_Struct_43:
    .byte $42, $0D
Bank01_Struct_44:
    .byte $42, $0D
    .byte $FF

;Structure #$1B
Bank01_LADF9:
    .byte $48, $0D
    .byte $05, $27, $30, $0D, $0D, $30
    .byte $FF

;Structure #$1C
; Moved UP above

;Structure #$1D
Bank01_LAE13:
    .byte $01, $0C
    .byte $01, $1F
    .byte $FF

;Structure #$1E
Bank01_LAE18:
    .byte $04, $08, $35, $08, $08
    .byte $04, $08, $1C, $08, $34
    .byte $04, $34, $08, $08, $08
    .byte $04, $08, $08, $1C, $08
    .byte $FF

;Structure #$1F
Bank01_LAE2D:
    .byte $44, $1D
    .byte $04, $1D, $1C, $1C, $1D
    .byte $04, $1C, $1D, $1C, $1C
    .byte $04, $1D, $1C, $1D, $1D
    .byte $FF

;Structure #$20
Bank01_LAE42:
    .byte $44, $33
    .byte $FF

;Structure #$22
Bank01_LAE4B:
    .byte $03, $28, $0E, $08
    .byte $03, $37, $08, $39
    .byte $03, $38, $39, $39
    .byte $03, $28, $3A, $0A
    .byte $02, $3B, $3C
    .byte $FF

;Structure #$23
Bank01_LAE5F:
    .byte $03, $1E, $1E, $1C
    .byte $03, $39, $08, $1E
    .byte $03, $0A, $09, $1E
    .byte $03, $3D, $0B, $0A
    .byte $FF

;Structure #$24
Bank01_LAE70:
    .byte $04, $1E, $1E, $1C, $1E
    .byte $44, $1E
    .byte $04, $1C, $1E, $1E, $1E
    .byte $04, $1E, $1E, $1C, $1E
    .byte $FF

;Structure #$25
Bank01_LAE85:
    .byte $01, $23
    .byte $01, $23
    .byte $01, $23
    .byte $01, $23
    .byte $FF

;Structure #$26
Bank01_LAE8E:
    .byte $02, $3E, $3F
    .byte $FF

;Structure #$30
Bank01_LAEE4:
    .byte $01, $17
Bank01_Struct_48:
    .byte $01, $17
Bank01_Struct_49:
    .byte $01, $17
    .byte $01, $17
    .byte $FF

;Structure #$31
Bank01_LAEED:
    .byte $01, $24
    .byte $FF

; Room $26 left ceiling and wall, ending with the two rows from $27.
Bank01_Room26Rock:
	.byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
	.byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
	.byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E
	.byte $08, $1E, $1E, $1E, $1C, $1E, $1C, $1C, $1E
	.byte $08, $2B, $03, $03, $2B, $03, $03, $03, $2B
	.byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $33, $33
	.byte $08, $2B, $03, $03, $2B, $03, $03, $03, $2B
    .byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E

;Structure #$27
Bank01_LAE92:
    .byte $48, $1E
    .byte $48, $1E
    .byte $FF

; $29, room $23 left post. The shaft is also structure $28.
Bank01_Room23TallPost:
    .byte $01, $3E
;Structure #$28
Bank01_LAEA5:
    .byte $01, $1F
    .byte $01, $1F
    .byte $01, $1F
    .byte $01, $1F
;Structure #$2F
Bank01_LAEE1:
    .byte $01, $1F
    .byte $FF

;Structure #$2A
Bank01_LAEB3:
    .byte $04, $2E, $2A, $2E, $2E
    .byte $04, $2E, $2E, $2E, $2A
    .byte $FF

; $46, room $25 right ledge.
Bank01_Room25Ledge:
    .byte $07, $1E, $1E, $1C, $1C, $1E, $1E, $1E
    .byte $07, $2B, $03, $03, $2B, $03, $03, $03
    .byte $FF

;Structure #$2B
Bank01_LAEBE:
    .byte $08, $2B, $03, $03, $2B, $03, $03, $03, $2B
    .byte $FF

;Structure #$2C
Bank01_LAEC8:
	.byte $42, $33
    .byte $01, $1B
    .byte $FF

;Structure #$2D
Bank01_LAECB:
    .byte $48, $1F
    .byte $48, $1F
    .byte $FF

;Structure #$2E
Bank01_LAEDE:
    .byte $01, $2F
    .byte $FF

; BONUS STRUCTS ;

;Structure #$32
Bank01_Struct_32:
    .byte $04, $1C, $08, $08, $08
    .byte $04, $08, $0A, $09, $0A
Bank01_Struct_36:
    .byte $01, $08
	.byte $FF

;Structure #$35
Bank01_Struct_35:
	.byte $42, $1E
	.byte $42, $1E
	.byte $FF

Bank01_Struct_38:
    .byte $07, $1E, $1E, $1C, $1C, $1E, $1E, $1E
    .byte $07, $1E, $1E, $1E, $1E, $1C, $1E, $1E
    .byte $FF

Bank01_Struct_39:
	.byte $44, $1D
    .byte $04, $1D, $1C, $1C, $1D
	.byte $FF

; Shortened #$0B (5 rows down to 4)
Bank01_Struct_3A:
    .byte $42, $36
    .byte $02, $1C, $08
    .byte $02, $08, $34
    .byte $42, $34
    .byte $FF

Bank01_Struct_3B:
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
    .byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E
    .byte $08, $1E, $1E, $1E, $1C, $1E, $1C, $1C, $1E
	.byte $08, $2B, $03, $03, $2B, $03, $03, $03, $2B
	.byte $08, $1E, $1E, $1C, $33, $33, $33, $33, $1E
	.byte $FF

; Shortened #$0B (5 rows down to 3)
Bank01_Struct_3C:
    .byte $42, $36
    .byte $02, $1C, $08
    .byte $02, $08, $34
    .byte $FF

;Structure #$1F (4 rows down to 1)
Bank01_Struct_40:
    .byte $44, $1D
    .byte $FF

; Shortened #$0B (5 rows down to 2)
Bank01_Struct_3D:
    .byte $42, $36
    .byte $02, $1C, $08
    .byte $FF

Bank01_Struct_3E:
	.byte $04, $08, $35, $08, $08
    .byte $04, $08, $1C, $08, $34
    .byte $04, $34, $08, $08, $08
	.byte $FF

;Structure #$06 (5 rows down to 3)
Bank01_Struct_3F:
    .byte $01, $08
    .byte $01, $33
    .byte $01, $33
	.byte $01, $33
    .byte $FF

;Structure #$0E (4 rows down to 3)
Bank01_Struct_4E:
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
    .byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E
    .byte $FF

; $37, room $23 left cap and floor. Falls through to $45.
Bank01_Room23LeftFloor:
    .byte $02, $3E, $3F
;Structure #$0E (4 rows down to 2)
Bank01_Struct_45:
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
    .byte $FF

;Structure #$15 (5 rows down to 4)
Bank01_Struct_47:
    .byte $01, $20
    .byte $01, $20
    .byte $01, $17
    .byte $01, $17
    .byte $FF

;Structures $48 and $49 are interleaved into other tables 

;Based on Structure #$24
Bank01_Struct_4A:
    .byte $04, $1E, $1E, $1C, $1E
    .byte $44, $1E
    .byte $04, $1C, $1E, $1E, $1E
    .byte $FF

;Based on Structure #$1E
Bank01_Struct_4B:
    .byte $04, $08, $35, $08, $08
    .byte $04, $08, $1C, $08, $34
    .byte $FF

;Based on Structure #$1E
Bank01_Struct_4C:
    .byte $01, $34
    .byte $01, $08
    .byte $FF

Bank01_Struct_4D:
	.byte $48, $1E
	.byte $08, $2B, $03, $03, $2B, $03, $03, $03, $2B
	.byte $48, $1E
	.byte $FF

Bank01_Struct_4F:
    .byte $06, $20, $20, $20, $1E, $1E, $1C
    .byte $06, $20, $1A, $20, $1E, $1E, $1E
    .byte $FF

Bank01_Struct_50:
    .byte $03, $1E, $1E, $1C
    .byte $03, $1E, $1C, $1C
	.byte $03, $1E, $1E, $1C
Bank01_Struct_51:
	.byte $43, $1E
    .byte $FF

Bank01_Struct_52:
	.byte $01, $1C
	.byte $FF

; Double wide Structure #$1E
Bank01_Struct_53:
    .byte $08, $08, $35, $08, $08, $08, $35, $08, $08
    .byte $08, $08, $1C, $08, $34, $08, $1C, $08, $34
    .byte $08, $34, $08, $08, $08, $34, $08, $08, $08
    .byte $08, $08, $08, $1C, $08, $08, $08, $1C, $08
    .byte $FF

Bank01_Struct_55:
	.byte $42, $33
	.byte $FF

Bank01_Struct_56:
    .byte $04, $1E, $1E, $1C, $1C
    .byte $44, $1E
    .byte $04, $1C, $1E, $1E, $1E
    .byte $04, $1E, $1E, $1E, $1C
    .byte $FF

Bank01_Struct_57:
    .byte $44, $1E
    .byte $04, $1C, $1E, $1E, $1E
    .byte $04, $1E, $1E, $1C, $1E
    .byte $04, $1E, $1C, $1C, $1E
    .byte $FF

Bank01_Struct_58:
    .byte $04, $1E, $1E, $1C, $1E
    .byte $44, $1E
	.byte $FF

; OUT OF ROOM HERE. More Structs scattered around wildly

.advance PalPntrTbl_Hi

    .byte >_Palette00, >_Palette01, >_Palette02, >_Palette03
    .byte >_Palette04, >_Palette05, >_Palette06, >_Palette06
    .byte >_Palette06, >_Palette06, >_Palette06, >_Palette06
    .byte >_Palette06, >_Palette06, >_Palette06, >_Palette06
    .byte >_Palette06, >_Palette06, >_Palette06, >_Palette06
    .byte >_Palette07, >_Palette08, >_Palette09, >_Palette0A
    .byte >_Palette0B, >_Palette0C, >_Palette0D, >_Palette0E

.advance PalPntrTbl_Lo
    .byte <_Palette00, <_Palette01, <_Palette02, <_Palette03
    .byte <_Palette04, <_Palette05, <_Palette06, <_Palette06
    .byte <_Palette06, <_Palette06, <_Palette06, <_Palette06
    .byte <_Palette06, <_Palette06, <_Palette06, <_Palette06
    .byte <_Palette06, <_Palette06, <_Palette06, <_Palette06
    .byte <_Palette07, <_Palette08, <_Palette09, <_Palette0A
    .byte <_Palette0B, <_Palette0C, <_Palette0D, <_Palette0E
;----------------------------------------------------------------------------------------------------

.advance SpecItmsTblPtr

Bank01_L9598:  .word _SpecItmsTbl       ;($A3D6)Beginning of special items table.

.advance AreaMusicFlag
Bank01_L95CD:  .byte $01           ;Brinstar music init flag.

.advance AreaEnemyDmg_LowByte
Bank01_L95CE:  .byte $80           ;Base damage caused by area enemies to lower health byte.
.advance AreaEnemyDmg_HiByte
Bank01_L95CF:  .byte $00           ;Base damage caused by area enemies to upper health byte.

.advance MusicTriggerRoomTbl
;Special room numbers(used to start item room music).
Bank01_L:  .byte $2B, $2C, $28, $0B, $1C, $0A, $1A

.advance StartingMapX
Bank01_L95D7:  .byte $03           	;Samus start x coord on world map.
.advance StartingMapY
Bank01_L95D8:  .byte $0E           	;Samus start y coord on world map.

.advance StartingPalette
Bank01_L95DA:  .byte $01
Bank01_L95DB:  .byte $00, $03		; unused ?

.advance $95DD
Bank01_L95DD:  .byte $43
Bank01_L95DE:  .byte $00, $00		; unused ? 

.advance $95E0      				; used in Bank07
Bank01_L95E0: .byte $00, $00, $00, $00 

.advance MemuByte
    .byte $69

.advance HandleBankEnemies
Bank01_L95E5:
    LDY EnDataIndex, X

    LDA Bank01_Jump_Table_Lo_Bytes, y
    STA CodePtr
    LDA Bank01_Jump_Table_Hi_Bytes, y
    STA CodePtr + 1
    JMP (CodePtr)

Bank01_Jump_Table_Hi_Bytes:
    .byte >Bank01_HandleBankEnemies0
    .byte >Bank01_HandleBankEnemies1
    .byte >Bank01_HandleBankEnemies2
    .byte >Bank01_HandleBankEnemies3
    .byte >Bank01_HandleBankEnemies4
    .byte >Bank01_HandleBankEnemies5
    .byte >Bank01_HandleBankEnemies6
    .byte >Bank01_HandleBankEnemies7
    .byte >Bank01_HandleBankEnemies8
    .byte >Bank01_HandleBankEnemies9
    .byte >Bank01_HandleBankEnemies9

Bank01_Jump_Table_Lo_Bytes:
    .byte <Bank01_HandleBankEnemies0
    .byte <Bank01_HandleBankEnemies1
    .byte <Bank01_HandleBankEnemies2
    .byte <Bank01_HandleBankEnemies3
    .byte <Bank01_HandleBankEnemies4
    .byte <Bank01_HandleBankEnemies5
    .byte <Bank01_HandleBankEnemies6
    .byte <Bank01_HandleBankEnemies7
    .byte <Bank01_HandleBankEnemies8
    .byte <Bank01_HandleBankEnemies9
    .byte <Bank01_HandleBankEnemies9

.advance $960B

Bank01_L960B:  .byte $27, $27, $29, $29, $2D, $2B, $31, $2F, $33, $33, $41, $41, $4B, $4B, $55, $53

Bank01_L961B:  .byte $72, $74, $00, $00, $00, $00, $69, $69, $69, $69, $00, $00, $00, $00, $00, $00

.advance EnemyHitPointTbl
Bank01_L962B:  .byte $08, $08, $04, $FF, $02, $02, $04, $01, $20, $FF, $FF, $04, $01, $00, $00, $00

Bank01_L963B:  .byte $05, $05, $0B, $0B, $17, $13, $1B, $19, $23, $23, $35, $35, $48, $48, $59, $57 

Bank01_L964B:  .byte $6C, $6F, $5B, $5D, $62, $67, $69, $69, $69, $69, $00, $00, $00, $00, $00, $00

.advance $965B
Bank01_L965B:  .byte $05, $05, $0B, $0B, $17, $13, $1B, $19, $23, $23, $35, $35, $48, $48, $50, $4D

Bank01_L966B:  .byte $6C, $6F, $5B, $5D, $5F, $64, $69, $69, $69, $69, $00, $00, $00, $00, $00, $00

.advance $967B
Bank01_L967B:  .byte $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $00, $00, $80, $00, $00, $00 

.advance $968B
Bank01_L968B:  .byte $01, $01, $01, $00, $86, $04, $89, $80, $81, $00, $00, $00, $82, $00, $00, $00 

Bank01_L969B:  .byte $01, $01, $01, $01, $01, $01, $01, $01, $20, $01, $01, $01, $40, $00, $00, $00 

Bank01_L96AB:  .byte $00, $00, $06, $00, $83, $00, $88, $00, $00, $00, $00, $00, $00, $00, $00, $00 

Bank01_L96BB:  .byte $08, $08, $01, $01, $01, $01, $10, $08, $10, $00, $00, $01, $01, $00, $00, $00

Bank01_L96CB:  .byte $00, $03, $06, $08, $0A, $10, $0C, $0E, $14, $17, $19, $10, $12, $00, $00, $00

.advance $96DB

Bank01_L96DB:  .word $97EF, $97F2, $97F5, $97F5, $97F5, $97F5, $97F5, $97F5
Bank01_L96EB:  .word $97F5, $97F5, $97F5, $9840, $988B, $988E, $9891, $98A5
Bank01_L96FB:  .word $98B9, $98B9, $98B9, $98B9, $98B9, $98B9, $98B9, $98B9
Bank01_L970B:  .word $98B9, $98C0, $98C7, $98CE, $98D5, $98D8, $98DB, $98F2
Bank01_L971B:  .word $9909, $9920, $9937, $994E

Bank01_L9723:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $7F, $40, $30, $C0, $D0, $00, $00, $7F
Bank01_L9733:  .byte $80, $00, $54, $70, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L9743:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L9753:  .byte $F6, $FC, $FE, $04, $02, $00, $00, $00, $0C, $FC, $FC, $00, $00, $00, $00, $00
Bank01_L9763:  .byte $00, $00, $00, $00, $00, $02, $02, $02, $02, $00, $00, $00, $02, $00, $02, $02
Bank01_L9773:  .byte $00, $00, $00, $00, $00, $00, $00, $00

.advance $977B
Bank01_L977B:  .byte $64, $6C, $21, $01, $04, $00, $4C, $40, $04, $00, $00, $40, $40, $00, $00, $00 

Bank01_L978B:  .byte $00, $00, $64, $67, $69, $69, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank01_L979B:  .byte $0C, $F4, $00, $00, $00, $00, $00, $00, $F4, $00, $00, $00

.advance $97A7
Bank01_L97A7:  .word Bank01_L9965, Bank01_L9974, Bank01_L9983, Bank01_L9992 

.advance TileFramePtrTbl_Hi
Bank01_L97AF:  .byte >Bank01_L9D36, >Bank01_L9D3B, >Bank01_L9D40, 		>Bank01_L9D45, 		>Bank01_L9D4A, 		>Bank01_L9D4F, 		>Bank01_L9D54, 		>Bank01_L9D59
Bank01_L97B7:  .byte >Bank01_L9D5E, >Bank01_L9D63, >EnemyAnimIndexTbl, 	>EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl
Bank01_L97BF:  .byte >EnemyAnimIndexTbl

.advance TileFramePtrTbl_Lo
Bank01_L97C0:  .byte <Bank01_L9D36, <Bank01_L9D3B, <Bank01_L9D40, 		<Bank01_L9D45, 		<Bank01_L9D4A, 		<Bank01_L9D4F, 		<Bank01_L9D54, 		<Bank01_L9D59
Bank01_L97C8:  .byte <Bank01_L9D5E, <Bank01_L9D63, <EnemyAnimIndexTbl, 	<EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl
Bank01_L97D0:  .byte <EnemyAnimIndexTbl

Bank01_L97D1:  .byte $01, $01, $02, $01, $03, $04, $00, $05, $00, $06, $00, $07, $00, $08, $00, $09
Bank01_L97E1:  .byte $00, $00, $00, $0B, $01, $0C, $0D, $00, $0E, $03, $0F, $10, $11, $0F

Bank01_L97EF:  .byte $20, $22, $FE

Bank01_L97F2:  .byte $20, $2A, $FE

Bank01_L97F5:  .byte $02, $F2, $04, $E2, $04, $D2, $05, $B2, $03, $92, $04, $02, $05, $12, $03, $32
Bank01_L9805:  .byte $05, $52, $04, $62, $02, $72, $02, $72, $04, $62, $04, $52, $05, $32, $03, $12
Bank01_L9815:  .byte $04, $02, $05, $92, $03, $B2, $05, $D2, $04, $E2, $02, $F2, $FD, $03, $D2, $06
Bank01_L9825:  .byte $B2, $08, $92, $05, $02, $07, $12, $05, $32, $04, $52, $03, $52, $06, $32, $08
Bank01_L9835:  .byte $12, $05, $02, $07, $92, $05, $B2, $04, $D2, $FD, $FF

Bank01_L9840:  .byte $02, $FA, $04, $EA, $04, $DA, $05, $BA, $03, $9A, $04, $0A, $05, $1A, $03, $3A
Bank01_L9850:  .byte $05, $5A, $04, $6A, $02, $7A, $02, $7A, $04, $6A, $04, $5A, $05, $3A, $03, $1A
Bank01_L9860:  .byte $04, $0A, $05, $9A, $03, $BA, $05, $DA, $04, $EA, $02, $FA, $FD, $03, $DA, $06
Bank01_L9870:  .byte $BA, $08, $9A, $05, $0A, $07, $1A, $05, $3A, $04, $5A, $03, $5A, $06, $3A, $08
Bank01_L9880:  .byte $1A, $05, $0A, $07, $9A, $05, $BA, $04, $DA, $FD, $FF

Bank01_L988B:  .byte $01, $01, $FF

Bank01_L988E:  .byte $01, $09, $FF

Bank01_L9891:  .byte $04, $22, $01, $42, $01, $22, $01, $42, $01, $62, $01, $42, $04, $62, $FC, $01
Bank01_L98A1:  .byte $00, $64, $00, $FB

Bank01_L98A5:  .byte $04, $2A, $01, $4A, $01, $2A, $01, $4A, $01, $6A, $01, $4A, $04, $6A, $FC, $01
Bank01_L98B5:  .byte $00, $64, $00, $FB

Bank01_L98B9:  .byte $14, $11, $0A, $00, $14, $19, $FE

Bank01_L98C0:  .byte $14, $19, $0A, $00, $14, $11, $FE

Bank01_L98C7:  .byte $1E, $11, $0A, $00, $1E, $19, $FE 

Bank01_L98CE:  .byte $1E, $19, $0A, $00, $1E, $11, $FE

Bank01_L98D5:  .byte $50, $04, $FF

Bank01_L98D8:  .byte $50, $0C, $FF

Bank01_L98DB:  .byte $02, $F3, $04, $E3, $04, $D3, $05, $B3, $03, $93, $04, $03, $05, $13, $03, $33
Bank01_L98EB:  .byte $05, $53, $04, $63, $50, $73, $FF

Bank01_L98F2:  .byte $02, $FB, $04, $EB, $04, $DB, $05, $BB, $03, $9B, $04, $0B, $05, $1B, $03, $3B
Bank01_L9902:  .byte $05, $5B, $04, $6B, $50, $7B, $FF

Bank01_L9909:  .byte $02, $F4, $04, $E4, $04, $D4, $05, $B4, $03, $94, $04, $04, $05, $14, $03, $34
Bank01_L9919:  .byte $05, $54, $04, $64, $50, $74, $FF

Bank01_L9920:  .byte $02, $FC, $04, $EC, $04, $DC, $05, $BC, $03, $9C, $04, $0C, $05, $1C, $03, $3C
Bank01_L9930:  .byte $05, $5C, $04, $6C, $50, $7C, $FF

Bank01_L9937:  .byte $02, $F2, $04, $E2, $04, $D2, $05, $B2, $03, $92, $04, $02, $05, $12, $03, $32
Bank01_L9947:  .byte $05, $52, $04, $62, $50, $72, $FF

Bank01_L994E:  .byte $02, $FA, $04, $EA, $04, $DA, $05, $BA, $03, $9A, $04, $0A, $05, $1A, $03, $3A
Bank01_L995E:  .byte $05, $5A, $04, $6A, $50, $7A, $FF

Bank01_L9965:  .byte $04, $B3, $05, $A3, $06, $93, $07, $03, $06, $13, $05, $23, $50, $33, $FF

Bank01_L9974:  .byte $09, $C2, $08, $A2, $07, $92, $07, $12, $08, $22, $09, $42, $50, $72, $FF

Bank01_L9983:  .byte $07, $C2, $06, $A2, $05, $92, $05, $12, $06, $22, $07, $42, $50, $72, $FF

Bank01_L9992:  .byte $05, $C2, $04, $A2, $03, $92, $03, $12, $04, $22, $05, $42, $50, $72, $FF


Bank01_HandleBankEnemies0:
Bank01_L99B8:  LDA #$09
Bank01_L99BA:  STA $85
Bank01_L99BC:  STA $86
Bank01_L99BE:  LDA EnStatus,X
Bank01_L99C1:  CMP #$03
Bank01_L99C3:  BEQ Bank01_L99C8
Bank01_L99C5:  JSR Bank07_LFB88

Bank01_L99C8:  LDA #$06
Bank01_L99CA:  STA $00

Bank01_L99A1:  LDA $81
Bank01_L99A3:  CMP #$01
Bank01_L99A5:  BEQ Bank01_L99B0
Bank01_L99A7:  CMP #$03
Bank01_L99A9:  BEQ Bank01_L99B5
Bank01_L99AB:  LDA $00
Bank01_L99AD:  JMP StartUpdateEnemyAnimation

Bank01_HandleBankEnemies1:
Bank01_L99D3:  LDA #$0F
Bank01_L99D5:  BNE Bank01_L99BA
			   ; safe

Bank01_HandleBankEnemies3:
Bank01_L99D8:  LDA EnStatus,X
Bank01_L99DB:  CMP #$03
Bank01_L99DD:  BEQ Bank01_L99C8
Bank01_L99DF:  JSR BankEnemyCommonHelper
Bank01_L99E2:  JMP Bank01_L99C8

Bank01_HandleBankEnemies2:
Bank01_L99E5:  LDA #$21
Bank01_L99E7:  STA $85
Bank01_L99E9:  LDA #$1E
			   bne Bank01_L99BC
			   ;safe

Bank01_L99B0:  LDA #$08
Bank01_L99B2:  JSR UpdateEnemyAnim

Bank01_L99B5:  JMP Start_Special_Attrs

;.advance $99FA

Bank01_HandleBankEnemies4:
Bank01_L99FA:  LDA $81
Bank01_L99FC:  CMP #$01
Bank01_L99FE:  BEQ Bank01_L99B0
Bank01_L9A00:  CMP #$03
Bank01_L9A02:  BEQ Bank01_L99B5
Bank01_L9A04:  LDA EnCounter,X
Bank01_L9A07:  CMP #$0F
Bank01_L9A09:  BCC Bank01_L9A3F
Bank01_L9A0B:  CMP #$11
Bank01_L9A0D:  BCS Bank01_L9A16
Bank01_L9A0F:  LDA #$3A
Bank01_L9A11:  STA $6B01,X
Bank01_L9A14:  BNE Bank01_L9A3F
Bank01_L9A16:  DEC $6B01,X
Bank01_L9A19:  BNE Bank01_L9A3F
Bank01_L9A1B:  LDA #$00
Bank01_L9A1D:  STA EnStatus,X
Bank01_L9A20:  LDY #$18
Bank01_L9A22:  LDA #$0A
Bank01_L9A24:  STA SpinnerStatus,Y
Bank01_L9A27:  LDA EnYRoomPos,X
Bank01_L9A2A:  STA SpinnerYPos,Y
Bank01_L9A2D:  LDA EnXRoomPos,X
Bank01_L9A30:  STA SpinnerXPos,Y
Bank01_L9A33:  LDA EnNameTable,X
Bank01_L9A36:  STA SpinnerNameTbl,Y
               lda IdentityTable - $08, y
               tay 
Bank01_L9A3D:  BPL Bank01_L9A22
Bank01_L9A3F:  LDA #$02
Bank01_L9A41:  JMP StartUpdateEnemyAnimation

;.advance $9A4C
Bank01_HandleBankEnemies5:

    txa
    lsr
    lsr
    lsr
    adc FrameCount
    lsr

Bank01_L9A4F:  AND #$03
Bank01_L9A51:  BEQ Bank01_L9A87
Bank01_L9A53:  LDA $81
Bank01_L9A55:  CMP #$01
Bank01_L9A57:  BEQ Bank01_L99B0
Bank01_L9A59:  CMP #$03
Bank01_L9A5B:  BEQ Bank01_L99B5
Bank01_L9A5D:  LDA EnStatus,X
Bank01_L9A60:  CMP #$03
Bank01_L9A62:  BEQ Bank01_L9A87
Bank01_L9A64:  LDA $040A,X
Bank01_L9A67:  AND #$03
Bank01_L9A69:  CMP #$01
Bank01_L9A6B:  BNE Bank01_L9A7E
Bank01_L9A6D:  LDY EnYRoomPos,X
Bank01_L9A70:  CPY #$E4
Bank01_L9A72:  BNE Bank01_L9A7E

Bank01_L9A74:  
	LDA $0405,X
	EOR #$01
	STA $0405,X
Bank01_L9A77:  LDA #$03
Bank01_L9A79:  STA $040A,X
Bank01_L9A7C:  BNE Bank01_L9A84
Bank01_L9A7E:  JSR Bank01_DispachBankEnemyHandler
Bank01_L9A81:
Bank01_L9AA8:  LDX PageIndex
Bank01_L9AAA:  BCS Bank01_L9A84
Bank01_L9AAC:  LDA $00
Bank01_L9AAE:  BEQ Bank01_L9AB0
	LDA $0405,X
	EOR #$01
	STA $0405,X
	BCC Bank01_L9A84
Bank01_L9AB0:  LDY $040A,X
Bank01_L9AB3:  DEY 
Bank01_L9AB4:  TYA 
Bank01_L9AB5:  AND #$03
Bank01_L9AB7:  STA $040A,X
Bank01_L9ABA:  JSR Bank01_L9A8F

Bank01_L9A84:
Bank01_L9AC6:  
	LDY $040A,X
	INY 
	TYA 
	AND #$03
Bank01_L9AC9:  JSR Bank01_DispachBankEnemyHandler
Bank01_L9ACC:  LDX PageIndex
Bank01_L9ACE:  BCC Bank01_L9A87
Bank01_L9AD0:  
	LDY $040A,X
	INY 
	TYA 
	AND #$03
Bank01_L9AD3:  STA $040A,X
Bank01_L9AD6:  JSR Bank01_L9A8F

Bank01_L9A87:  LDA #$03
Bank01_L9A89:  JSR UpdateEnemyAnim
Bank01_L9A8C:  JMP Start_Special_Attrs

Bank01_L9A8F:  LDA $0405,X
Bank01_L9A92:  LSR 
Bank01_L9A93:  LDA $040A,X
Bank01_L9A96:  AND #$03
Bank01_L9A98:  ROL 
Bank01_L9A99:  TAY 
Bank01_L9A9A:  LDA Bank01_L9AA0,Y
Bank01_L9A9D:  JMP SetAnimationIndex

Bank01_L9AA0:  .byte $35, $35, $3E, $38, $3B, $3B, $38, $3E 

.scope
Bank01_DispachBankEnemyHandler:
	LDY $0405,X
	STY $00
	LSR $00
	lsr 
	bcs _OddValuesCheck

		eor $0405,X
    	lsr 
    	bcc _Dispatch_0_And_5 
    	jmp Bank_Enemy_Dispatch_1_And_4 

_OddValuesCheck:
    beq _Dispatch_2_And_3 
    jmp Bank_Enemy_Dispatch_6_And_7 

_Dispatch_0_And_5:
    jmp Bank_Enemy_Dispatch_0_And_5 

_Dispatch_2_And_3:
    jmp Bank_Enemy_Dispatch_2_And_3 

.scend

Bank01_HandleBankEnemies6:
Bank01_L9AF5:  LDA $81
Bank01_L9AF7:  CMP #$01
Bank01_L9AF9:  BEQ Bank01_L9B2D
Bank01_L9AFB:  CMP #$03
Bank01_L9AFD:  BEQ Bank01_L9B2A
Bank01_L9AFF:  LDA #$80
Bank01_L9B01:  STA $6AFE,X
Bank01_L9B04:  LDA $0402,X
Bank01_L9B07:  BMI Bank01_L9B25
Bank01_L9B09:  LDA $0405,X
Bank01_L9B0C:  AND #$10
Bank01_L9B0E:  BEQ Bank01_L9B25
Bank01_L9B10:  LDA EnYRoomPos,X
Bank01_L9B13:  SEC 
Bank01_L9B14:  SBC SamusObjectY
Bank01_L9B17:  BPL Bank01_L9B1C
Bank01_L9B19:  JSR TwosCompliment
Bank01_L9B1C:  CMP #$10
Bank01_L9B1E:  BCS Bank01_L9B25
Bank01_L9B20:  LDA #$00
Bank01_L9B22:  STA $6AFE,X

Bank01_L9B25:  LDA #$03
Bank01_L9B27:  JMP StartUpdateEnemyAnimation
Bank01_L9B2A:  JMP Start_Special_Attrs
Bank01_L9B2D:  LDA #$08
Bank01_L9B2F:  JMP StartUpdateEnemyAnimation_2

Bank01_HandleBankEnemies7:
Bank01_L9B32:  LDA EnStatus,X
Bank01_L9B35:  CMP #$02
Bank01_L9B37:  BNE Bank01_L9B71
Bank01_L9B39:  LDA $0403,X
Bank01_L9B3C:  BNE Bank01_L9B71
Bank01_L9B3E:  LDA $6AFE,X
Bank01_L9B41:  BNE Bank01_L9B55
Bank01_L9B43:  LDA SamusObjectY
Bank01_L9B46:  SEC 
Bank01_L9B47:  SBC EnYRoomPos,X
Bank01_L9B4A:  CMP #$40
Bank01_L9B4C:  BCS Bank01_L9B71
Bank01_L9B4E:  LDA #$7F
Bank01_L9B50:  STA $6AFE,X
Bank01_L9B53:  BNE Bank01_L9B71
Bank01_L9B55:  LDA $0402,X
Bank01_L9B58:  BMI Bank01_L9B71
Bank01_L9B5A:  LDA #$00
Bank01_L9B5C:  STA $0402,X
Bank01_L9B5F:  STA EnCounter,X
Bank01_L9B62:  STA $6AFE,X
Bank01_L9B65:  LDA $0405,X
Bank01_L9B68:  AND #$01
Bank01_L9B6A:  TAY 
Bank01_L9B6B:  LDA BulletSpeedTable,Y
Bank01_L9B6E:  STA $0403,X

Bank01_L9B71:  LDA $0405,X
Bank01_L9B74:  ASL 
Bank01_L9B75:  BMI Bank01_L9B95
Bank01_L9B77:  LDA EnStatus,X
Bank01_L9B7A:  CMP #$02
Bank01_L9B7C:  BNE Bank01_L9B95
Bank01_L9B7E:  JSR ComeBackAndNameThisLater_5
Bank01_L9B81:  PHA 
Bank01_L9B82:  JSR Common_Collision_Func
Bank01_L9B85:  STA $05
Bank01_L9B87:  PLA 
Bank01_L9B88:  STA $04
Bank01_L9B8A:  JSR GetXEnemyRoomPosition_09_08_0B
Bank01_L9B8D:  JSR UpdateObjectLocation
Bank01_L9B90:  BCC Bank01_L9B9A
Bank01_L9B92:  JSR Bank01_L9C96
Bank01_L9B95:  LDA #$03
Bank01_L9B97:  JMP StartUpdateEnemyAnimation_2
Bank01_L9B9A:  LDA #$00
Bank01_L9B9C:  STA EnStatus,X
Bank01_L9B9F:  RTS

Bank01_HandleBankEnemies8:
Bank01_L9BA2:  LDA EnStatus,X
Bank01_L9BA5:  CMP #$03
Bank01_L9BA7:  BCC Bank01_L9BC2
Bank01_L9BA9:  BEQ Bank01_L9BAF
Bank01_L9BAB:  CMP #$05
Bank01_L9BAD:  BNE Bank01_L9BCB
Bank01_L9BAF:  LDA #$00
Bank01_L9BB1:  STA $6B04
Bank01_L9BB4:  STA $6B14
Bank01_L9BB7:  STA $6B24
Bank01_L9BBA:  STA $6B34
Bank01_L9BBD:  STA $6B44
Bank01_L9BC0:  BEQ Bank01_L9BCB
Bank01_L9BC2:  JSR Bank01_L9C1D
Bank01_L9BC5:  JSR Bank01_L9CCC
Bank01_L9BC8:  JSR Bank01_L9D05

Bank01_L9BCB:  LDA #$0A
Bank01_L9BCD:  STA $00
Bank01_L9BCF:  JMP Bank01_L99A1

Bank01_HandleBankEnemies9:
Bank01_L9BD2:  LDA $0405,X
Bank01_L9BD5:  AND #$02
Bank01_L9BD7:  BEQ Bank01_L9BE0
Bank01_L9BD9:  LDA EnStatus,X
Bank01_L9BDC:  CMP #$03
Bank01_L9BDE:  BNE Bank01_L9BE7
Bank01_L9BE0:  LDA #$00
Bank01_L9BE2:  STA EnStatus,X
Bank01_L9BE5:  BEQ Bank01_L9C12
Bank01_L9BE7:  LDA $0405,X
Bank01_L9BEA:  ASL 
Bank01_L9BEB:  BMI Bank01_L9C12
Bank01_L9BED:  LDA EnStatus,X
Bank01_L9BF0:  CMP #$02
Bank01_L9BF2:  BNE Bank01_L9C12
Bank01_L9BF4:  JSR ComeBackAndNameThisLater_2
Bank01_L9BF7:  LDX PageIndex
Bank01_L9BF9:  LDA $00
Bank01_L9BFB:  STA $0402,X
Bank01_L9BFE:  JSR ComeBackAndNameThisLater_3
Bank01_L9C01:  LDX PageIndex
Bank01_L9C03:  LDA $00
Bank01_L9C05:  STA $0403,X
Bank01_L9C08:  JSR Bank07_LFA1E
Bank01_L9C0B:  BCS Bank01_L9C12
Bank01_L9C0D:  LDA #$03
Bank01_L9C0F:  STA EnStatus,X
Bank01_L9C12:  LDA #$01
Bank01_L9C14:  JSR UpdateEnemyAnim
Bank01_L9C17:  JMP Start_Special_Attrs

Bank01_L9C1D:  LDX #$50
Bank01_L9C1F:  JSR Bank01_L9C2A
Bank01_L9C22:  TXA 
Bank01_L9C23:  SBX #$10
Bank01_L9C27:  BNE Bank01_L9C1F
Bank01_L9C29:  RTS

.advance $9C2A
Bank01_L9C2A:  LDY EnStatus,X
Bank01_L9C2D:  BEQ Bank01_L9C55
Bank01_L9C2F:  LDA EnDataIndex,X
Bank01_L9C32:  CMP #$0A
Bank01_L9C34:  BEQ Bank01_L9C3A
Bank01_L9C36:  CMP #$09
Bank01_L9C38:  BNE Bank01_L9CA7		; rts

Bank01_L9C3A:  LDA $0405,X
Bank01_L9C3D:  AND #$02
Bank01_L9C3F:  BEQ Bank01_L9C55
Bank01_L9C41:  DEY 
Bank01_L9C42:  BEQ Bank01_L9C60
Bank01_L9C44:  CPY #$02
Bank01_L9C46:  BEQ Bank01_L9C55
Bank01_L9C48:  CPY #$03
Bank01_L9C4A:  BNE Bank01_L9CA7		; rts
Bank01_L9C4C:  LDA $040C,X
Bank01_L9C4F:  CMP #$01
Bank01_L9C51:  BNE Bank01_L9CA7		; rts
Bank01_L9C53:  BEQ Bank01_L9C60
			   ; safe

Bank01_L9C55:  LDA #$00
Bank01_L9C57:  STA EnStatus,X
Bank01_L9C5A:  STA EnSpecialAttribs,X
Bank01_L9C5D:  JSR SetEnemyInitialHitpoints

Bank01_L9C60:  LDA $0405
Bank01_L9C63:  STA $0405,X
Bank01_L9C66:  LSR 
Bank01_L9C67:  PHP 
Bank01_L9C68:  TXA 
Bank01_L9C69:  LSR 
Bank01_L9C6A:  LSR 
Bank01_L9C6B:  LSR 
Bank01_L9C6C:  LSR 
Bank01_L9C6D:  TAY 
Bank01_L9C6E:  LDA Bank01_L9CB7,Y
Bank01_L9C71:  STA $04
Bank01_L9C73:  LDA Bank01_L9CC6,Y
Bank01_L9C76:  STA EnDataIndex,X
Bank01_L9C79:  TYA 
Bank01_L9C7A:  PLP 
Bank01_L9C7B:  ROL 
Bank01_L9C7C:  TAY 
Bank01_L9C7D:  LDA Bank01_L9CBB,Y
Bank01_L9C80:  STA $05
Bank01_L9C82:  LDX #$00
Bank01_L9C84:  JSR GetXEnemyRoomPosition_09_08_0B
Bank01_L9C87:  JSR UpdateObjectLocation
Bank01_L9C8A:  LDX PageIndex
Bank01_L9C8C:  BCC Bank01_L9CA7
Bank01_L9C8E:  LDA EnStatus,X
Bank01_L9C91:  BNE Bank01_L9C96
Bank01_L9C93:  INC EnStatus,X

Bank01_L9C96:  LDA $08
Bank01_L9C98:  STA EnYRoomPos,X
Bank01_L9C9B:  LDA $09
Bank01_L9C9D:  STA EnXRoomPos,X
Bank01_L9CA0:  LDA $0B
Bank01_L9CA2:  AND #$01
Bank01_L9CA4:  STA EnNameTable,X
Bank01_L9CA7:  RTS

nop
nop
nop
nop
nop

nop
nop
nop
nop
nop

nop
nop
nop
nop
nop

.advance $9CB7
Bank01_L9CB7:  RTS

Bank01_L9CB8:  .byte $F5, $FD, $05
Bank01_L9CBB:  .byte $F6, $FE, $0A, $F6, $0C, $F4, $0E, $F2, $F8, $08, $F4
Bank01_L9CC6:  .byte $0C, $09, $09, $09, $0A, $0A
 
Bank01_L9CCC:  LDY $7E
Bank01_L9CCE:  BNE Bank01_L9CD2
Bank01_L9CD0:  LDY #$80
Bank01_L9CD2:  LDA $2D
Bank01_L9CD4:  AND #$02
Bank01_L9CD6:  BNE Bank01_L9D04
Bank01_L9CD8:  DEY 
Bank01_L9CD9:  STY $7E
Bank01_L9CDB:  TYA 
Bank01_L9CDC:  ASL 
Bank01_L9CDD:  BMI Bank01_L9D04
Bank01_L9CDF:  AND #$0F
Bank01_L9CE1:  CMP #$0A
Bank01_L9CE3:  BNE Bank01_L9D04
Bank01_L9CE5:  LDA #$01
Bank01_L9CE7:  LDX #$10
Bank01_L9CE9:  CMP EnStatus,X
Bank01_L9CEC:  BEQ Bank01_L9CFF
Bank01_L9CEE:  LDX #$20
Bank01_L9CF0:  CMP EnStatus,X
Bank01_L9CF3:  BEQ Bank01_L9CFF
Bank01_L9CF5:  LDX #$30
Bank01_L9CF7:  CMP EnStatus,X
Bank01_L9CFA:  BEQ Bank01_L9CFF
Bank01_L9CFC:  INC $7E
Bank01_L9CFE:  RTS

Bank01_L9CFF:  LDA #$08
Bank01_L9D01:  STA EnDelay,X
Bank01_L9D04:  RTS

Bank01_L9D05:  LDY $7F
Bank01_L9D07:  BNE Bank01_L9D0B
Bank01_L9D09:  LDY #$60

Bank01_L9D0B:  LDA $2D
Bank01_L9D0D:  AND #$02
Bank01_L9D0F:  BNE Bank01_L9D2E
Bank01_L9D11:  DEY 
Bank01_L9D12:  STY $7F
Bank01_L9D14:  TYA 
Bank01_L9D15:  ASL 
Bank01_L9D16:  BMI Bank01_L9D2E
Bank01_L9D18:  AND #$0F
Bank01_L9D1A:  BNE Bank01_L9D2E
Bank01_L9D1C:  LDA #$01
Bank01_L9D1E:  LDX #$40
Bank01_L9D20:  CMP EnStatus,X
Bank01_L9D23:  BEQ Bank01_L9CFF
Bank01_L9D25:  LDX #$50
Bank01_L9D27:  CMP EnStatus,X
Bank01_L9D2A:  BEQ Bank01_L9CFF
Bank01_L9D2C:  INC $7F
Bank01_L9D2E:  RTS

;Bank01_L9D2F:  LDA #$08
;Bank01_L9D31:  STA EnDelay,X
;Bank01_L9D34:  RTS

; UNUSED
Bank01_Area_Routine:  
	.byte $60

Bank01_Tiles_Tbl:
	Bank01_L9D36: .byte $22, $FF, $FF, $FF, $FF 
	Bank01_L9D3B: .byte $22, $80, $81, $82, $83 
	Bank01_L9D40: .byte $22, $84, $85, $86, $87
	Bank01_L9D45: .byte $22, $88, $89, $8A, $8B
	Bank01_L9D4A: .byte $22, $8C, $8D, $8E, $8F
	Bank01_L9D4F: .byte $22, $94, $95, $96, $97
	Bank01_L9D54: .byte $22, $9C, $9D, $9D, $9C
	Bank01_L9D59: .byte $22, $9E, $9F, $9F, $9E
	Bank01_L9D5E: .byte $22, $90, $91, $92, $93
	Bank01_L9D63: .byte $32, $4E, $4E, $4E, $4E, $4E, $4E

;------------------------------[ Enemy sprite placement data tables ]--------------------------------

Bank01_L9F2E:  .byte $FC, $FC

;Enemy explode.
Bank01_L9F30:  .byte $80, $80, $81, $81, $82, $82, $83, $83, $84, $84, $85, $85, $F4, $F8, $F4, $00
Bank01_L9F40:  .byte $FC, $F8, $FC, $00, $04, $F8, $04, $00

Bank01_L9F48:  .byte $F0, $F4, $F0, $FC, $F0, $04, $F8, $F4, $F8, $FC, $F8, $04, $00, $F4, $00, $FC
Bank01_L9F58:  .byte $00, $04, $08, $F4, $08, $FC, $08, $04

Bank01_L9F60:  .byte $F8, $F4, $00, $F4, $F8, $FC, $00, $FC, $F4, $FC, $FC, $FC, $F8, $04, $00, $04

Bank01_L9F70:  .byte $02, $F4, $0A, $F4, $F8, $FC, $00, $FC, $02, $04, $0A, $04

Bank01_L9F7C:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00

Bank01_L9F84:  .byte $F4, $FC, $FC, $FC, $04, $FC, $FC, $04, $04, $04, $0C, $FC

Bank01_L9F90:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $F0, $00, $F0, $08, $F8, $08, $F0, $F0
Bank01_L9FA0:  .byte $F0, $F8, $F8, $F0, $00, $F0, $08, $F0, $08, $F8, $00, $08, $08, $00, $08, $08

Bank01_L9FB0:  .byte $F8, $FC, $00, $F8, $F4, $F4, $FC, $F4, $00, $00, $F4, $04, $FC, $04

Bank01_L9FBE:  .byte $FC, $F8, $FC, $00 

;Enemy frame drawing data.

Bank01_L9FC2:  .byte $00, $02, $02, $14, $FF

Bank01_L9FC7:  .byte $00, $02, $02, $24, $FF

Bank01_L9FCC:  .byte $00, $00, $00, $04, $FF

Bank01_L9FD1:  .byte $27, $06, $08, $FC, $04, $00, $D0, $D1, $FF

Bank01_L9FDA:  .byte $67, $06, $08, $FC, $04, $00, $D0, $D1, $FF

Bank01_L9FE3:  .byte $25, $08, $0A, $A3, $B3, $A4, $B4, $FE, $FE, $FD, $62, $A3, $B3, $FF

Bank01_L9FF1:  .byte $25, $08, $0A, $A5, $B3, $FE, $FE, $A4, $B4, $FD, $62, $A5, $B3, $FF

Bank01_L9FFF:  .byte $26, $08, $0A, $B5, $B3, $A4, $B4, $FD, $62, $B5, $B3, $FF

Bank01_LA00B:  .byte $A5, $08, $0A, $A3, $B3, $A4, $B4, $FE, $FE, $FD, $E2, $A3, $B3, $FF

Bank01_LA019:  .byte $A5, $08, $0A, $A5, $B3, $FE, $FE, $A4, $B4, $FD, $E2, $A5, $B3, $FF

Bank01_LA027:  .byte $A6, $08, $0A, $B5, $B3, $A4, $B4, $FD, $E2, $B5, $B3, $FF

Bank01_LA033:  .byte $27, $06, $08, $FC, $04, $00, $C0, $C1, $FF

Bank01_LA03C:  .byte $27, $06, $08, $E0, $E1, $FD, $A2, $E0, $E1, $FF

Bank01_LA046:  .byte $27, $06, $08, $F0, $F1, $FD, $A2, $F0, $F1, $FF

Bank01_LA050:  .byte $67, $06, $08, $FC, $04, $00, $C0, $C1, $FF

Bank01_LA059:  .byte $67, $06, $08, $E0, $E1, $FD, $E2, $E0, $E1, $FF

Bank01_LA063:  .byte $67, $06, $08, $F0, $F1, $FD, $E2, $F0, $F1, $FF

Bank01_LA06D:  .byte $28, $0C, $08, $CE, $FC, $00, $FC, $DE, $EE, $DF, $FD, $62, $EE, $FF

Bank01_LA07B:  .byte $28, $0C, $08, $CE, $CF, $EF, $FF

Bank01_LA082:  .byte $28, $0C, $08, $CE, $FD, $62, $CF, $EF, $FF

Bank01_LA08B:  .byte $21, $00, $00, $FC, $08, $FC, $A3, $FC, $00, $08, $A3, $FC, $00, $F8, $B3, $FC
Bank01_LA09B:  .byte $00, $08, $B3, $FF

Bank01_LA09F:  .byte $21, $00, $00, $FC, $00, $FC, $B3, $FC, $00, $08, $B3, $FC, $00, $F8, $A3, $FC
Bank01_LA0AF:  .byte $00, $08, $A3, $FF

Bank01_LA0B3:  .byte $21, $00, $00, $FC, $04, $00, $F1, $F0, $F1, $F0, $FF

Bank01_LA0BE:  .byte $21, $00, $00, $FC, $04, $00, $F0, $F1, $F0, $F1, $FF

Bank01_LA0C9:  .byte $21, $00, $00, $FC, $08, $00, $D1, $D0, $FF

Bank01_LA0D2:  .byte $21, $00, $00, $FC, $08, $00, $D0, $D1, $FF

Bank01_LA0DB:  .byte $21, $00, $00, $FC, $08, $00, $DE, $DF, $EE, $EE, $FF

Bank01_LA0E6:  .byte $27, $08, $08, $CC, $CD, $DC, $DD, $FF

Bank01_LA0EE:  .byte $67, $08, $08, $CC, $CD, $DC, $DD, $FF

Bank01_LA0F6:  .byte $27, $08, $08, $CA, $CB, $DA, $DB, $FF

Bank01_LA0FE:  .byte $A7, $08, $08, $CA, $CB, $DA, $DB, $FF

Bank01_LA106:  .byte $A7, $08, $08, $CC, $CD, $DC, $DD, $FF

Bank01_LA10E:  .byte $E7, $08, $08, $CC, $CD, $DC, $DD, $FF

Bank01_LA116:  .byte $67, $08, $08, $CA, $CB, $DA, $DB, $FF

Bank01_LA11E:  .byte $E7, $08, $08, $CA, $CB, $DA, $DB, $FF

Bank01_LA126:  .byte $21, $00, $00, $CC, $CD, $DC, $DD, $FF

Bank01_LA12E:  .byte $0A, $00, $00, $75, $FD, $60, $75, $FD, $A0, $75, $FD, $E0, $75, $FF

Bank01_LA13C:  .byte $0A, $00, $00, $FE, $FE, $FE, $FE, $3D, $3E, $4E, $FD, $60, $3E, $3D, $4E, $FD
Bank01_LA14C:  .byte $E0, $4E, $3E, $3D, $FD, $A0, $4E, $3D, $3E, $FF

Bank01_LA156:  .byte $2B, $08, $08, $E2, $E3, $E4, $FE, $FD, $62, $E3, $E4, $FF

Bank01_LA162:  .byte $2B, $08, $08, $E2, $E3, $FE, $E4, $FD, $62, $E3, $FE, $E4, $FF

Bank01_LA16F:  .byte $21, $00, $00, $96, $96, $98, $98, $FF

Bank01_LA177:  .byte $2A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank01_LA17F:  .byte $2A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank01_LA187:  .byte $21, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank01_LA18F:  .byte $6A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank01_LA197:  .byte $6A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank01_LA19F:  .byte $61, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank01_LA1A7:  .byte $20, $02, $04, $FC, $FF

Bank01_LA1AC:  .byte $00, $F8, $FF

Bank01_LA1AF:  .byte $60, $02, $04, $FC, $FF

Bank01_LA1B4:  .byte $00, $F8, $FF

Bank01_LA1B7:  .byte $20, $02, $02, $FC, $FE, $00, $D9, $FF

Bank01_LA1BF:  .byte $E0, $02, $02, $FC, $00, $02, $D8, $FF

Bank01_LA1C7:  .byte $E0, $02, $02, $FC, $02, $00, $D9, $FF

Bank01_LA1CF:  .byte $20, $02, $02, $FC, $00, $FE, $D8, $FF

Bank01_LA1D7:  .byte $60, $02, $02, $FC, $FE, $00, $D9, $FF

Bank01_LA1DF:  .byte $A0, $02, $02, $FC, $00, $FE, $D8, $FF

Bank01_LA1E7:  .byte $A0, $02, $02, $FC, $02, $00, $D9, $FF

Bank01_LA1EF:  .byte $60, $02, $02, $FC, $00, $02, $D8, $FF

Bank01_LA1F7:  .byte $06, $08, $04, $FE, $FE, $14, $24, $FF

Bank01_LA1FF:  .byte $00, $04, $04, $8A, $FF

Bank01_LA204:  .byte $00, $04, $04, $8A, $FF

Bank01_LA209:  .byte $3F, $04, $08, $FD, $03, $EC, $FD, $43, $EC, $FF

Bank01_LA213:  .byte $3F, $04, $08, $FD, $03, $ED, $FD, $43, $ED, $FF

Bank01_LA21D:  .byte $22, $10, $0C, $C5, $C6, $C7, $D5, $D6, $D7, $E5, $E6, $E7, $F5, $F6, $F7, $FF

Bank01_LA22D:  .byte $22, $10, $0C, $C5, $C6, $C7, $D5, $D6, $D7, $E5, $E6, $E7, $E8, $E9, $F9, $FF

Bank01_LA23D:  .byte $62, $10, $0C, $C5, $C6, $C7, $D5, $D6, $D7, $E5, $E6, $E7, $F5, $F6, $F7, $FF

Bank01_LA24D:  .byte $62, $10, $0C, $C5, $C6, $C7, $D5, $D6, $D7, $E5, $E6, $E7, $E8, $E9, $F9, $FF

Bank01_LA25D:  .byte $21, $00, $00, $C5, $C7, $D5, $D7, $E5, $E7, $FF

Bank01_LA267:  .byte $21, $00, $00, $C7, $C5, $D7, $D5, $E7, $E5, $FF

;----------------------------------------[ Palette data ]--------------------------------------------

_Palette00:
Bank01_LA271:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA272:  .byte $00           ;Lower byte of PPU palette adress.
Bank01_LA273:  .byte $20           ;Palette data length.
;The following values are written to the background palette:
Bank01_LA274:  .byte $0F, $22, $12, $1C, $0F, $22, $12, $1C, $0F, $27, $11, $07, $0F, $22, $12, $1C
;The following values are written to the sprite palette:
Bank01_LA284:  .byte $0F, $16, $19, $27, $0F, $12, $30, $21, $0F, $27, $2A, $3C, $0F, $15, $21, $38

Bank01_LA294:  .byte $00           ;End Palette00 info.

_Palette01:
Bank01_LA295:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA296:  .byte $12           ;Lower byte of PPU palette adress.
Bank01_LA297:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA298:  .byte $19, $27

Bank01_LA29A:  .byte $00           ;End Palette01 info.

_Palette03:
Bank01_LA29B:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA29C:  .byte $12           ;Lower byte of PPU palette adress.
Bank01_LA29D:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA29E:  .byte $2C, $27

Bank01_LA2A0:  .byte $00           ;End Palette02 info.

_Palette02:
Bank01_LA2A1:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2A2:  .byte $12           ;Lower byte of PPU palette adress.
Bank01_LA2A3:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2A4:  .byte $19, $35

Bank01_LA2A6:  .byte $00           ;End Palette03 info.

_Palette04:
Bank01_LA2A7:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2A8:  .byte $12           ;Lower byte of PPU palette adress.
Bank01_LA2A9:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2AA:  .byte $2C, $24

Bank01_LA2AC:  .byte $00           ;End Palette04 info.

_Palette05:
Bank01_LA2AD:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2AE:  .byte $00           ;Lower byte of PPU palette adress.
Bank01_LA2AF:  .byte $10           ;Palette data length.
;The following values are written to the background palette:
Bank01_LA2B0:  .byte $0F, $20, $10, $00, $0F, $28, $19, $17, $0F, $27, $11, $07, $0F, $28, $16, $17

Bank01_LA2C0:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2C1:  .byte $14           ;Lower byte of PPU palette adress.
Bank01_LA2C2:  .byte $0C           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2C3:  .byte $0F, $12, $30, $21, $0F, $26, $1A, $31, $0F, $15, $21, $38

Bank01_LA2CF:  .byte $00           ;End Palette05 info.

_Palette06:
Bank01_LA2D0:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2D1:  .byte $11           ;Lower byte of PPU palette adress.
Bank01_LA2D2:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2D3:  .byte $04, $09, $07

Bank01_LA2D6:  .byte $00           ;End Palette06 info.

_Palette07:
Bank01_LA2D7:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2D8:  .byte $11           ;Lower byte of PPU palette adress.
Bank01_LA2D9:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2DA:  .byte $05, $09, $17

Bank01_LA2DD:  .byte $00           ;End Palette07 info.

_Palette08:
Bank01_LA2DE:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2DF:  .byte $11           ;Lower byte of PPU palette adress.
Bank01_LA2E0:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2E1:  .byte $06, $0A, $26

Bank01_LA2E4:  .byte $00           ;End Palette08 info.

_Palette09:
Bank01_LA2E5:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2E6:  .byte $11           ;Lower byte of PPU palette adress.
Bank01_LA2E7:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2E8:  .byte $16, $19, $27

Bank01_LA2EB:  .byte $00           ;End Palette09 info.

_Palette0A:
Bank01_LA2EC:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2ED:  .byte $00           ;Lower byte of PPU palette adress.
Bank01_LA2EE:  .byte $04           ;Palette data length.
;The following values are written to the background palette:
Bank01_LA2EF:  .byte $0F, $30, $30, $21

Bank01_LA2F3:  .byte $00           ;End Palette0A info.

_Palette0B:
Bank01_LA2F4:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2F5:  .byte $10           ;Lower byte of PPU palette adress.
Bank01_LA2F6:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2F7:  .byte $0F, $15, $34, $17

Bank01_LA2FB:  .byte $00           ;End Palette0B info.

_Palette0C:
Bank01_LA2FC:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA2FD:  .byte $10           ;Lower byte of PPU palette adress.
Bank01_LA2FE:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA2FF:  .byte $0F, $15, $34, $19

Bank01_LA303:  .byte $00           ;End Palette0C info.

_Palette0D:
Bank01_LA304:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA305:  .byte $10           ;Lower byte of PPU palette adress.
Bank01_LA306:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA307:  .byte $0F, $15, $34, $28

Bank01_LA30B:  .byte $00           ;End Palette0D info.

_Palette0E:
Bank01_LA30C:  .byte $3F           ;Upper byte of PPU palette adress.
Bank01_LA30D:  .byte $10           ;Lower byte of PPU palette adress.
Bank01_LA30E:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank01_LA30F:  .byte $0F, $15, $34, $29

Bank01_LA313:  .byte $00           ;End Palette0E info.

.scend

;------------------------------------[ Special items table ]-----------------------------------------

;The way the bytes work int the special items table is as follows:
;Long entry(one with a data word in it):
;Byte 0=Y coordinate of room on the world map.
;Word 0=Address of next entry in the table that has a different Y coordinate.--> 
;   $FFFF=No more items with different Y coordinates.
;Byte 1=X coordinate of room in the world map.
;Byte 2=byte offset-1 of next special item in the table that has the same-->
;   Y coordinate(short entry). $FF=No more items with different X-->
;   coordinates until next long entry.
;Byte 3=Item type. See list below for special item types.
;Bytes 4 to end of entry(ends with #$00)=Data bytes for special item(s).-->
;   It is possible to have multiple special items in one room.
;
;Short entry(one without a data word in it):
;Byte 0=X coordinate of room in the world map(Y coordinate is the same-->
;   as the last long item entry in the table).
;Byte 1=byte offset-1 of next special item in the table that has the same-->
;   Y coordinate(short entry). $FF=No more items with different X-->
;   coordinates until next long entry.
;Byte 2=Item type. See list below for special item types.
;Bytes 3 to end of entry(ends with #$00)=Data bytes for special item(s).-->
;   It is possible to have multiple special items in one room.
;
;Special item types:
;#$01=Squeept.
;#$02=Power up.
;#$03=Mellows, Memus or Melias.
;#$04=Elevator.
;#$05=Mother brain room cannon.
;#$06=Mother brain.
;#$07=Zeebetite.
;#$08=Rinka.
;#$09=Door.
;#$0A=Palette change room.

_SpecItmsTbl:

Bank01_LA3D6:  .byte $02
Bank01_LA3D7:  .word Bank01_LA3E4

	Bank01_LA3D9:  .byte $03, $05

		.byte $04, $03				;Elevator to Tourian.
		.byte $00

	Bank01_LA3DE:  .byte $0F, $FF

		.byte $02, $05, $37			;Varia suit.
		.byte $00

Bank01_LA3E4:  .byte $03
Bank01_LA3E5:  .word Bank01_LA3F3

	Bank01_LA3E7:  .byte $18, $06

		.byte $02, $09, $67			;Missiles
		.byte $00

	Bank01_LA3ED:  .byte $1B, $FF

		.byte $02, $08, $87			;Energy tank.
		.byte $00

Bank01_LA3F3:  .byte $05
Bank01_LA3F4:  .word Bank01_LA402

	Bank01_LA3F6:  .byte $07, $06
	
		.byte $02, $02, $37			;Long beam.
		.byte $00

	Bank01_LA3FC:  .byte $19, $FF

		.byte $02, $00, $37			;Bombs.
		.byte $00

Bank01_LA402:  .byte $07
Bank01_LA403:  .word Bank01_LA40F

	Bank01_LA405:  .byte $0C, $04

		.byte $07					;Palette change room.
		.byte $00

	Bank01_LA409:  .byte $19, $FF

		.byte $02, $08, $87			;Energy tank.
		.byte $00

Bank01_LA40F:  .byte $09
Bank01_LA410:  .word Bank01_LA41C

	Bank01_LA412:  .byte $13, $06

		.byte $02, $07, $37			;Ice beam.
		.byte $00

	Bank01_LA418:  .byte $15, $FF

		.byte $03					;Mellows.
		.byte $00

Bank01_LA41C:  .byte $0B
Bank01_LA41D:  .word Bank01_LA42A

	Bank01_LA41F:  .byte $12, $06

		.byte $02, $09, $67			;Missiles.
		.byte $00

	Bank01_LA425:  .byte $16, $FF

		.byte $04, $01				;Elevator to Norfair.
		.byte $00

Bank01_LA42A:  .byte $0E
Bank01_LA42B:  .word Bank01_LA439

	Bank01_LA42D:  .byte $02, $06

		.byte $02, $04, $96		;Maru Mari.
		.byte $00

	Bank01_LA433:  .byte $09, $FF

		.byte $02, $08, $12		;Energy tank.
		.byte $00

Bank01_LA439:  .byte $12
Bank01_LA43A:  .word $FFFF

	Bank01_LA43C:  .byte $07, $FF

		.byte $04, $02			;Elevator to Kraid.
		.byte $00

;-----------------------------------------[ Room definitions ]---------------------------------------

; == Comment below is no longer accurate ===

;The first byte of the room definitions is attribute table data and is used to set the base color of
;the room. The object data is grouped into 3 byte segments and represents a structure in the room.
;The first byte of the structure data has the format yyyyxxxx and contains the y, x location of the
;structure in the room(measured in tiles). The second byte is an index into the StructPointerTable and
;identifies which structure to use.  The third byte is an attribute table byte and determines the
;color of the structure.  Most of the time, this byte will have the same value as the attribute byte
;for the base color of the room. Having a room base color byte reduces the calculations required to
;find the proper color for each structure as the structure attribute byte is skipped if it is the same
;as the room attribute byte. #$FD marks the end of the room objects portion of the room definition.
;Using the byte #$FE can be used as an empty place holder in the room data.  For example, if you
;wanted to remove a structure from a room, simply replace the three bytes associated with the structure
;with #$FE. The next portion of the room definition describes the enemies and doors in the room. The
;number of data bytes and their functions vary depending on what type of item is being loaded.

;Room #$00
Bank01_LA441:
	.byte $AA
	.word Bank01_Room_00_Top_Left
	.word Bank01_Room_00_Top_Right
	.word FFLabel
	.byte $FF

Bank01_Room_00_Top_Left:
	.byte $40, $01
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_00_Top_Right:
	.byte $48, $01
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

;Room #$01
Bank01_LA454:
	.byte $AA
	.word Bank01_Room_01_Top_Left
	.word FFLabel
	.word Bank01_Room_01_Bottom_Left
	.byte $FF

Bank01_Room_01_Top_Left:
	.byte $07, $02
	.byte $FF

Bank01_Room_01_Bottom_Left:
	.byte $87, $41
	.byte $FF

;Room #$02
Bank01_LA45C:
	.byte $FF
	.word Bank01_Room_02_Top_Left
	.word Bank01_Room_02_Top_Right
	.word Bank01_Room_02_Bottom_Left

Bank01_Room_02_Bottom_Right:
	.byte $5E, $0B
	.byte $AE, $0B
	.byte $FD
	.byte $11, $83, $8A			; Enemy
	.byte $FF

Bank01_Room_02_Top_Left:
	.byte $00, $0B
	.byte $50, $0B
	.byte $FD
	.byte $01, $03, $42			; Enemy
	.byte $FF

Bank01_Room_02_Top_Right:
	.byte $0E, $0B
	.byte $5E, $0B
	.byte $FD
	.byte $31, $02, $59			; Enemy
	.byte $FF

Bank01_Room_02_Bottom_Left:
	.byte $50, $0B
	.byte $A0, $0B
	.byte $FD
	.byte $21, $03, $B5			; Enemy
	.byte $41, $02, $A3			; Enemy
	.byte $FF

;Room #$03
Bank01_LA480:
	.byte $FF
	.word Bank01_Room_03_Top_Left
	.word Bank01_Room_03_Top_Right
	.word Bank01_Room_03_Bottom_Left

Bank01_Room_03_Bottom_Right:
	.byte $8B, $0A
	.byte $8E, $0B
	.byte $C7, $09
	.byte $DE, $3D
	.byte $FD
	.byte $11, $05, $BA			; Enemy
	.byte $FF

Bank01_Room_03_Top_Left:
	.byte $00, $0B
	.byte $02, $09
	.byte $50, $0B
	.byte $56, $0A
	.byte $FD
	.byte $01, $85, $47			; Enemy
	.byte $31, $83, $53			; Enemy
	.byte $FF

Bank01_Room_03_Top_Right:
	.byte $0E, $0B
	.byte $56, $0A
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $21, $03, $08			; Enemy
	.byte $FF

Bank01_Room_03_Bottom_Left:
	.byte $50, $0B
	.byte $92, $0A
	.byte $A0, $0B
	.byte $C7, $09
	.byte $FD
	.byte $41, $83, $97			; Enemy
	.byte $51, $03, $C5			; Enemy
	.byte $FF

;Room #$04
Bank01_LA4BB:
	.byte $FF
	.word Bank01_Room_04_Top_Left
	.word Bank01_Room_04_Top_Right
	.word Bank01_Room_04_Bottom_Left

Bank01_Room_04_Bottom_Right:
	.byte $5E, $0B
	.byte $9C, $0A
	.byte $AE, $0B
	.byte $B6, $0A
	.byte $FD
	.byte $51, $03, $BB			; Enemy
	.byte $FF

Bank01_Room_04_Top_Left:
	.byte $00, $0B
	.byte $04, $0A
	.byte $47, $09
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $41, $03, $45			; Enemy
	.byte $FF

Bank01_Room_04_Top_Right:
	.byte $0E, $0B
	.byte $47, $09
	.byte $5E, $0B
	.byte $FD
	.byte $31, $05, $39			; Enemy
	.byte $FF

Bank01_Room_04_Bottom_Left:
	.byte $80, $0B
	.byte $82, $0A
	.byte $B6, $0A
	.byte $C0, $3C
	.byte $FF

;Room #$05
Bank01_LA4ED:
	.byte $FF
	.word Bank01_Room_05_Top_Left
	.word Bank01_Room_05_Top_Right
	.word Bank01_Room_05_Bottom_Left

Bank01_Room_05_Bottom_Right:
	.byte $8B, $0A
	.byte $8E, $0B
	.byte $C6, $09
	.byte $CE, $3C
	.byte $FF

Bank01_Room_05_Top_Left:
	.byte $00, $0B
	.byte $15, $09
	.byte $50, $03
	.byte $57, $0A
	.byte $FD
	.byte $02, $B1				; Door
	.byte $01, $83, $43			; Enemy
	.byte $FF

Bank01_Room_05_Top_Right:
	.byte $0E, $0B
	.byte $15, $09
	.byte $57, $0A
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $31, $85, $48			; Enemy
	.byte $FF

Bank01_Room_05_Bottom_Left:
	.byte $80, $0B
	.byte $82, $0A
	.byte $B0, $3A
	.byte $C6, $09
	.byte $FD
	.byte $51, $05, $B7			; Enemy
	.byte $FF

;Room #$06
Bank01_LA524:
	.byte $FF
	.word Bank01_Room_06_Top
	.word FFLabel
	.word Bank01_Room_06_Bottom
	.byte $FF

Bank01_Room_06_Top:
	.byte $00, $0B
	.byte $0E, $0B
	.byte $12, $0A
	.byte $37, $0A
	.byte $50, $3C
	.byte $5E, $3C
	.byte $73, $0A
	.byte $FD
	.byte $31, $05, $64			; Enemy
	.byte $11, $03, $3C			; Enemy
	.byte $51, $85, $7B			; Enemy
	.byte $41, $05, $28			; Enemy
	.byte $FF

Bank01_Room_06_Bottom:
	.byte $80, $54
	.byte $8E, $54
	.byte $8A, $0A
	.byte $A0, $0B
	.byte $AE, $0B
	.byte $B6, $09
	.byte $FD
	.byte $01, $03, $B3			; Enemy
	.byte $21, $05, $A8			; Enemy
	.byte $FF

;Room #$07
Bank01_LA55A:
	.byte $FE
	.word Bank01_Room_07_Left
	.word Bank01_Room_07_Right
	.word FFLabel
	.byte $FF

Bank01_Room_07_Left:
	.byte $00, $0D
	.byte $54, $06
	.byte $67, $07
	.byte $A0, $0B
	.byte $C2, $36
	.byte $D2, $00
	.byte $D6, $00
	.byte $FD
	.byte $31, $05, $67			; Enemy
	.byte $51, $05, $B2			; Enemy
	.byte $FF

Bank01_Room_07_Right:
	.byte $08, $0D
	.byte $5A, $06
	.byte $AE, $0B
	.byte $CD, $36
	.byte $D2, $00
	.byte $D6, $00
	.byte $FD
	.byte $41, $05, $BD			; Enemy
	.byte $FF

;Room #$08
Bank01_LA587:
	.byte $FF
	.word Bank01_Room_08_Top_Left
	.word Bank01_Room_08_Top_Right
	.word Bank01_Room_08_Bottom_Left

Bank01_Room_08_Bottom_Right:
	.byte $78, $1E
	.byte $8C, $1E
	.byte $B8, $1E
	.byte $CC, $3E
	.byte $FF

Bank01_Room_08_Top_Left:
	.byte $00, $53
	.byte $40, $53
	.byte $74, $4B
	.byte $FF

Bank01_Room_08_Top_Right:
	.byte $08, $3E
	.byte $0C, $1E
	.byte $38, $1E
	.byte $4C, $1E
	.byte $FF

Bank01_Room_08_Bottom_Left:
	.byte $74, $1E
	.byte $80, $1E
	.byte $B0, $53
	.byte $FF

;Room #$09
Bank01_LA5B9:
	.byte $FF
	.word Bank01_Room_09_Left
	.word Bank01_Room_09_Right
	.word FFLabel
	.byte $FF

Bank01_Room_09_Left:
	.byte $00, $11
	.byte $20, $36
	.byte $35, $1D
	.byte $55, $0B
	.byte $C5, $0C
	.byte $C6, $0C
	.byte $D0, $10
	.byte $FD
	.byte $51, $05, $25			; Enemy
	.byte $FF

Bank01_Room_09_Right:
	.byte $08, $11
	.byte $28, $36
	.byte $3B, $1D
	.byte $5A, $0B
	.byte $C8, $0C
	.byte $CA, $0C
	.byte $D8, $10
	.byte $FD
	.byte $41, $05, $2B			; Enemy
	.byte $FF

;Room #$0A
Bank01_LA5DD:
	.byte $00
	.word Bank01_Room_0A_Left
	.word Bank01_Room_0A_Right
	.word FFLabel
	.byte $FF

Bank01_Room_0A_Left:
	.byte $00, $14
	.byte $10, $47
	.byte $14, $47
	.byte $25, $08
	.byte $50, $14
	.byte $60, $14
	.byte $70, $13
	.byte $80, $14
	.byte $90, $16
	.byte $B3, $47
	.byte $FF

Bank01_Room_0A_Right:
	.byte $08, $14
	.byte $0F, $15
	.byte $58, $0C
	.byte $5F, $04
	.byte $88, $14
	.byte $99, $16
	.byte $BC, $47
	.byte $FD
	.byte $02, $A0				; Door
	.byte $FF

;Room #$0B
Bank01_LA615:
	.byte $02
	.word Bank01_Room_0B_Top_Left
	.word Bank01_Room_0B_Top_Right
	.word Bank01_Room_0B_Bottom_Left

Bank01_Room_0B_Bottom_Right:
	.byte $87, $41
	.byte $89, $16
	.byte $FF

Bank01_Room_0B_Top_Left:
	.byte $00, $15
	.byte $01, $16
	.byte $50, $04
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_0B_Top_Right:
	.byte $08, $16
	.byte $0F, $15
	.byte $4F, $15
	.byte $FF

Bank01_Room_0B_Bottom_Left:
	.byte $80, $16
	.byte $87, $41
	.byte $FF

;Room #$0C
Bank01_LA635:
	.byte $AA
	.word Bank01_Room_0C_Left
	.word Bank01_Room_0C_Right
	.word FFLabel
	.byte $FF

Bank01_Room_0C_Left:
	.byte $00, $1B
	.byte $10, $1A
	.byte $50, $03
	.byte $80, $42
	.byte $82, $19
	.byte $C6, $1C
	.byte $D1, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_0C_Right:
	.byte $08, $1B
	.byte $BC, $19
	.byte $C6, $1C
	.byte $D8, $00
	.byte $FD
	.byte $31, $02, $AA			; Enemy
	.byte $51, $02, $5A			; Enemy
	.byte $FF

;Room #$0D
Bank01_LA661:
	.byte $AA
	.word Bank01_Room_0D_Left
	.word Bank01_Room_0D_Right
	.word FFLabel
	.byte $FF

Bank01_Room_0D_Left:
	.byte $00, $1B
	.byte $B7, $43
	.byte $C2, $44
	.byte $D0, $00
	.byte $D7, $00
	.byte $FD
	.byte $51, $02, $44			; Enemy
	.byte $31, $05, $B3			; Enemy
	.byte $FF

Bank01_Room_0D_Right:
	.byte $08, $1B
	.byte $1E, $1A
	.byte $5F, $03
	.byte $8C, $19
	.byte $8E, $42
	.byte $B7, $43
	.byte $D7, $00
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

;Room #$0E
Bank01_LA68D:
	.byte $AA
	.word Bank01_Room_0E_Left
	.word Bank01_Room_0E_Right
	.word FFLabel
	.byte $FF

Bank01_Room_0E_Left:
	.byte $00, $1B
	.byte $B4, $19
	.byte $D0, $00
	.byte $FD
	.byte $11, $05, $A5			; Enemy
	.byte $FF

Bank01_Room_0E_Right:
	.byte $08, $1B
	.byte $AC, $19
	.byte $B8, $1A
	.byte $D8, $00
	.byte $FD
	.byte $01, $82, $28			; Enemy
	.byte $21, $02, $8B			; Enemy
	.byte $31, $02, $BD			; Enemy
	.byte $FF

;Room #$0F
Bank01_LA6B1:
	.byte $AA
	.word Bank01_Room_0F_Left
	.word Bank01_Room_0F_Right
	.word FFLabel
	.byte $FF

Bank01_Room_0F_Left:
	.byte $00, $1B
	.byte $92, $19
	.byte $C0, $36
	.byte $D0, $00
	.byte $FD
	.byte $51, $85, $84			; Enemy
	.byte $FF

Bank01_Room_0F_Right:
	.byte $08, $1B
	.byte $59, $06
	.byte $AC, $19
	.byte $BB, $19
	.byte $D8, $00
	.byte $FD
	.byte $01, $02, $3B			; Enemy
	.byte $11, $02, $B8			; Enemy
	.byte $41, $05, $49			; Enemy
	.byte $FF

;Room #$10
Bank01_LA6DB:
	.byte $AA
	.word Bank01_Room_10_Top_Left
	.word Bank01_Room_10_Top_Right
	.word Bank01_Room_10_Bottom_Left

Bank01_Room_10_Bottom_Right:
	.byte $87, $1B
	.byte $8E, $1A
	.byte $BE, $1A
	.byte $D8, $12
	.byte $FF

Bank01_Room_10_Top_Left:
	.byte $00, $17
	.byte $40, $1C
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_10_Top_Right:
	.byte $08, $17
	.byte $48, $1C
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $01, $02, $5C			; Enemy
	.byte $FF

Bank01_Room_10_Bottom_Left:
	.byte $80, $1A
	.byte $82, $19
	.byte $86, $2E
	.byte $87, $1B
	.byte $B0, $1A
	.byte $D2, $12
	.byte $FD
	.byte $11, $02, $A7			; Enemy
	.byte $FF

;Room #$11
Bank01_LA715:
	.byte $FF
	.word Bank01_Room_11_Top_Left
	.word Bank01_Room_11_Top_Right
	.word Bank01_Room_11_Bottom_Left

Bank01_Room_11_Bottom_Right:
	.byte $5E, $0B
	.byte $AE, $0B
	.byte $FD
	.byte $01, $83, $DD			; Enemy
	.byte $FF

Bank01_Room_11_Top_Left:
	.byte $00, $0B
	.byte $02, $06
	.byte $50, $0B
	.byte $52, $06
	.byte $FD
	.byte $11, $03, $35			; Enemy
	.byte $21, $02, $7D			; Enemy
	.byte $FF

Bank01_Room_11_Bottom_Left:
	.byte $50, $0B
	.byte $52, $06
	.byte $A0, $0B
	.byte $A2, $06
	.byte $FF

Bank01_Room_11_Top_Right:
	.byte $0E, $0B
	.byte $5E, $0B
	.byte $FF

;Room #$12
Bank01_LA73C:
	.byte $FF
	.word Bank01_Room_12_Left
	.word Bank01_Room_12_Right
	.word FFLabel
	.byte $FF

Bank01_Room_12_Left:
	.byte $00, $0B
	.byte $02, $11
	.byte $50, $03
	.byte $80, $0B
	.byte $82, $0A
	.byte $D0, $10
	.byte $FD
	.byte $02, $B1				; Door
	.byte $01, $05, $C7			; Enemy
	.byte $31, $04, $1E			; Enemy
	.byte $FF

Bank01_Room_12_Right:
	.byte $0A, $60
	.byte $02, $11
	.byte $D8, $10
	.byte $FD
	.byte $11, $05, $CB			; Enemy
	.byte $51, $04, $3A			; Enemy
	.byte $41, $04, $29			; Enemy
	.byte $FF

;Room #$13
Bank01_LA768:
	.byte $FF
	.word Bank01_Room_13_Left
	.word Bank01_Room_13_Right
	.word FFLabel
	.byte $FF

Bank01_Room_13_Left:
	.byte $00, $11
	.byte $07, $10
	.byte $D0, $10
	.byte $FF

Bank01_Room_13_Right:
	.byte $07, $10
	.byte $0E, $0B
	.byte $5F, $03
	.byte $8A, $09
	.byte $8E, $0B
    .byte $D8, $10
	.byte $FD
	.byte $02, $A1				; Door
	.byte $01, $05, $7B			; Enemy
	.byte $11, $05, $C8			; Enemy
	.byte $FF

;Room #$14
Bank01_LA78B:
	.byte $55
	.word Bank01_Room_14_Left
	.word Bank01_Room_14_Right
	.word FFLabel
	.byte $FF

Bank01_Room_14_Left:
	.byte $00, $11
	.byte $D0, $10
	.byte $FD
	.byte $51, $04, $14			; Enemy
	.byte $FF

Bank01_Room_14_Right:
    .byte $08, $11
	.byte $D8, $10
	.byte $FD
	.byte $21, $04, $38			; Enemy
	.byte $41, $04, $2E			; Enemy
	.byte $FF

;Room #$15
Bank01_LA7A3:
	.byte $FF
	.word Bank01_Room_15_Left
	.word Bank01_Room_15_Right
	.word FFLabel
	.byte $FF

Bank01_Room_15_Right:
	.byte $08, $10
	.byte $96, $1F
	.byte $AA, $05
	.byte $AC, $1F
	.byte $BA, $10
	.byte $D8, $10
	.byte $FD
	.byte $51, $05, $89			; Enemy
	.byte $37, $87, $AB			; Zeb Hole
	.byte $FF

Bank01_Room_15_Left:
	.byte $00, $10
	.byte $90, $1F
	.byte $96, $1F
	.byte $C4, $05
	.byte $D0, $10
	.byte $FD
	.byte $21, $06, $23			; Enemy
	.byte $17, $07, $C5			; Zeb Hole
	.byte $FF

;Room #$16
Bank01_LA7D0:
	.byte $55
	.word Bank01_Room_16_Left
	.word Bank01_Room_16_Right
	.word FFLabel
	.byte $FF

Bank01_Room_16_Right:
	.byte $08, $11
	.byte $B6, $05
	.byte $B8, $05
	.byte $BC, $1F
	.byte $C6, $40
	.byte $D4, $00
	.byte $FD
	.byte $47, $87, $B9			; Zeb Hole
	.byte $FF

Bank01_Room_16_Left:
	.byte $00, $11
	.byte $B0, $1F
	.byte $B6, $05
	.byte $C6, $40
	.byte $D4, $00
	.byte $FD
	.byte $07, $07, $B7			; Zeb Hole
	.byte $FF

;Room #$17
Bank01_LA7F1:
	.byte $FF
	.word Bank01_Room_17_Top_Left
	.word Bank01_Room_17_Top_Right
	.word Bank01_Room_17_Bottom_Left

Bank01_Room_17_Bottom_Right:
	.byte $8B, $4C
	.byte $8C, $1E
	.byte $B9, $1D
	.byte $C8, $0C
	.byte $D8, $10
	.byte $FF

Bank01_Room_17_Top_Left:
	.byte $00, $11
	.byte $FF

Bank01_Room_17_Top_Right:
	.byte $08, $10
	.byte $4A, $4B
	.byte $6A, $4C
	.byte $6B, $4B
	.byte $FF

Bank01_Room_17_Bottom_Left:
	.byte $A6, $47
	.byte $B3, $1D
	.byte $C3, $0C
	.byte $D0, $10
	.byte $FD
	.byte $41, $05, $B4			; Enemy
	.byte $FF

;Room #$18
Bank01_LA81B:
	.byte $55
	.word Bank01_Room_18_Top_Left
	.word Bank01_Room_18_Top_Right
	.word Bank01_Room_18_Bottom_Left

Bank01_Room_18_Bottom_Right:
	.byte $88, $20
	.byte $8C, $1E
	.byte $A8, $55
	.byte $BE, $3A
	.byte $E8, $55
	.byte $FD
	.byte $21, $05, $D9			; Enemy
	.byte $FF

Bank01_Room_18_Top_Left:
	.byte $00, $0B
	.byte $01, $11
	.byte $50, $03
	.byte $64, $36
	.byte $65, $52
	.byte $66, $55
	.byte $FD
	.byte $02, $B1				; Door
	.byte $31, $05, $56			; Enemy
	.byte $FF

Bank01_Room_18_Top_Right:
	.byte $08, $52
	.byte $18, $36
 	.byte $09, $32
	.byte $0D, $36
	.byte $0E, $0B
	.byte $5F, $03
	.byte $68, $55 
	.byte $6A, $52
	.byte $6B, $36
	.byte $FD
	.byte $02, $A1				; Door
	.byte $01, $85, $5A			; Enemy
	.byte $FF

Bank01_Room_18_Bottom_Left:
	.byte $80, $1F
	.byte $84, $20
	.byte $A6, $55
	.byte $B0, $3A
	.byte $E6, $55
	.byte $FF

;Room #$19
Bank01_LA85B:
	.byte $55
	.word Bank01_Room_19_Left
	.word Bank01_Room_19_Right
	.word FFLabel
	.byte $FF

Bank01_Room_19_Left:
	.byte $00, $10
	.byte $04, $1F
	.byte $12, $31
	.byte $44, $1F
	.byte $84, $1F
	.byte $D0, $39
    .byte $D4, $39
	.byte $FD
	.byte $51, $05, $C0			; Enemy
	.byte $FF

Bank01_Room_19_Right:
    .byte $08, $1F
    .byte $0C, $32
    .byte $48, $1F
	.byte $88, $1F
    .byte $D8, $10
	.byte $FD
	.byte $41, $05, $CA			; Enemy
	.byte $31, $06, $3C			; Enemy
	.byte $FF

;Room #$1A
Bank01_LA88B:
	.byte $A2
	.word Bank01_Room_1A_Left
	.word Bank01_Room_1A_Right
	.word FFLabel
	.byte $FF

Bank01_Room_1A_Left:
	.byte $00, $28
	.byte $01, $2D
	.byte $50, $04
	.byte $80, $28
	.byte $81, $14
	.byte $95, $15
	.byte $D0, $2D
	.byte $FD
	.byte $02, $B0				; Door
	.byte $01, $05, $C7			; Enemy
	.byte $FF

Bank01_Room_1A_Right:
	.byte $01, $2D
	.byte $09, $2D
	.byte $D8, $2D
	.byte $81, $14
	.byte $FD
	.byte $11, $85, $CA			; Enemy
	.byte $FF

;Room #$1B
Bank01_LA8B1:
	.byte $0E
	.word Bank01_Room_1B_Left
	.word Bank01_Room_1B_Right
	.word FFLabel
	.byte $FF

Bank01_Room_1B_Left:
	.byte $00, $14
	.byte $04, $15
	.byte $97, $3F
	.byte $A6, $15
	.byte $B4, $3F
	.byte $C2, $36
	.byte $D0, $00
	.byte $A0, $0B				; Order Matters
	.byte $FD
	.byte $21, $06, $17			; Enemy
	.byte $11, $05, $A4			; Enemy
	.byte $FF

Bank01_Room_1B_Right:
	.byte $08, $14
	.byte $0A, $15
	.byte $97, $3F
	.byte $A8, $15
	.byte $BA, $3F
	.byte $D8, $00
	.byte $AE, $0B				; Order Matters
	.byte $FD
	.byte $41, $05, $AA			; Enemy
	.byte $FF

;Room #$1C
Bank01_LA8E7:
    .byte $02
    .word Bank01_Room_1C_Top_Left
    .word Bank01_Room_1C_Top_Right
    .word Bank01_Room_1C_Bottom_Left

Bank01_Room_1C_Bottom_Right:
    .byte $88, $14
    .byte $87, $41             ; Order matters
    .byte $9D, $51
    .byte $FF

Bank01_Room_1C_Top_Left:
    .byte $00, $15
    .byte $01, $0D
    .byte $37, $22
    .byte $50, $03
    .byte $FD
    .byte $02, $B1             ; Door Left Blue
    .byte $FF

Bank01_Room_1C_Top_Right:
    .byte $08, $36
    .byte $09, $38
    .byte $29, $52
    .byte $2A, $23
    .byte $2D, $50
    .byte $37, $22 
    .byte $6A, $4F
    .byte $FF

Bank01_Room_1C_Bottom_Left:
    .byte $80, $14
    .byte $87, $41 
    .byte $FF

;Room #$1D
Bank01_LA910:
	.byte $55
	.word Bank01_Room_1D_Left
	.word Bank01_Room_1D_Right
	.word FFLabel
	.byte $FF

Bank01_Room_1D_Left:
	.byte $00, $0E
	.byte $44, $56
	.byte $84, $0F
	.byte $94, $56
	.byte $B0, $0E
	.byte $FD
	.byte $31, $06, $42			; Enemy
	.byte $FF

Bank01_Room_1D_Right:
	.byte $08, $0E
	.byte $48, $57
	.byte $84, $0F
	.byte $98, $57
	.byte $B8, $0E
	.byte $FF

;Room #$1E
Bank01_LA92B:
	.byte $55
	.word Bank01_Room_1E_Top_Left
	.word Bank01_Room_1E_Top_Right
	.word Bank01_Room_1E_Bottom_Left

Bank01_Room_1E_Bottom_Right:
	.byte $88, $0E
	.byte $CC, $4A
	.byte $D4, $00
	.byte $FF

Bank01_Room_1E_Top_Left:
	.byte $00, $0E
	.byte $02, $2A
	.byte $07, $25
	.byte $10, $0E
	.byte $12, $2A
	.byte $17, $25
	.byte $50, $03
	.byte $74, $26
	.byte $FD
	.byte $02, $B1				; Door
	.byte $11, $02, $52			; Enemy
	.byte $FF

Bank01_Room_1E_Top_Right:
	.byte $08, $0E
	.byte $18, $0E
	.byte $5F, $03
	.byte $78, $26
	.byte $FD
	.byte $02, $A1				; Door
	.byte $01, $03, $C8			; Enemy
	.byte $FF

Bank01_Room_1E_Bottom_Left:
	.byte $80, $0E
	.byte $C0, $4A
	.byte $D4, $00
	.byte $FF

;Room #$1F
Bank01_LA96B:
	.byte $55
	.word Bank01_Room_1F_Left
	.word Bank01_Room_1F_Right
	.word FFLabel
	.byte $FF

Bank01_Room_1F_Left:
	.byte $00, $27
	.byte $10, $24
	.byte $50, $03
	.byte $80, $24
	.byte $A6, $26
	.byte $B0, $0E
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_1F_Right:
	.byte $08, $27
	.byte $CA, $26
	.byte $D8, $45
	.byte $FD
	.byte $01, $02, $2B			; Enemy
	.byte $11, $02, $BB			; Enemy
	.byte $21, $82, $5B			; Enemy
	.byte $31, $02, $8B			; Enemy
	.byte $FF

;Room #$20
Bank01_LA997:
	.byte $55
	.word Bank01_Room_20_Left
	.word Bank01_Room_20_Right
	.word FFLabel
	.byte $FF

Bank01_Room_20_Left:
	.byte $00, $27
	.byte $20, $24
	.byte $C4, $26
	.byte $D0, $45
	.byte $FD
	.byte $51, $02, $85			; Enemy
	.byte $41, $02, $C5			; Enemy
	.byte $21, $05, $C5			; Enemy
	.byte $FF

Bank01_Room_20_Right:
	.byte $08, $27
	.byte $1C, $24
	.byte $5F, $03
	.byte $8C, $24
	.byte $BA, $26
	.byte $C8, $4E
	.byte $FD
	.byte $02, $A1				; Door
	.byte $31, $05, $BA			; Enemy
	.byte $FF

;Room #$21
Bank01_LA9C6:
	.byte $55
	.word Bank01_Room_21_Left
	.word Bank01_Room_21_Right
	.word FFLabel
	.byte $FF

Bank01_Room_21_Left:
	.byte $00, $4E
	.byte $30, $0E
	.byte $A7, $26
	.byte $B0, $24
	.byte $B6, $58
	.byte $C4, $05
	.byte $D4, $35
	.byte $D6, $35
	.byte $FD
	.byte $07, $07, $C5			; Zeb Hole
	.byte $FF

Bank01_Room_21_Right:
	.byte $08, $4E
	.byte $38, $0E
	.byte $A7, $26
	.byte $B6, $58
	.byte $BC, $58
	.byte $D8, $00
	.byte $D8, $35
	.byte $FD
	.byte $11, $05, $AC			; Enemy
	.byte $21, $05, $A8			; Enemy
	.byte $51, $06, $7A			; Enemy
	.byte $FF

;Room #$22
Bank01_LA9F6:
	.byte $55
	.word Bank01_Room_22_Top_Left
	.word Bank01_Room_22_Top_Right
	.word Bank01_Room_22_Bottom_Left

Bank01_Room_22_Bottom_Right:
	.byte $B8, $0E
	.byte $FF

Bank01_Room_22_Top_Left:
	.byte $00, $0E
	.byte $30, $0E
	.byte $37, $25
	.byte $FD
	.byte $41, $06, $75			; Enemy
	.byte $FF

Bank01_Room_22_Top_Right:
	.byte $08, $0E
	.byte $48, $2A
	.byte $4C, $2A
	.byte $68, $0E
	.byte $78, $0E
	.byte $FF

Bank01_Room_22_Bottom_Left:
	.byte $A3, $26
	.byte $B0, $0E
	.byte $FD
	.byte $21, $03, $85			; Enemy
	.byte $FF

;Room #$23
Bank01_LAA20:
	.byte $69
	.word Bank01_Room_23_Left
	.word Bank01_Room_23_Right
	.word FFLabel
	.byte $FF

Bank01_Room_23_Left:
	.byte $00, $27
	.byte $63, $29
	.byte $C0, $37
	.byte $C6, $26
	.byte $FD
	.byte $01, $85, $63			; Enemy
	.byte $FF

Bank01_Room_23_Right:
	.byte $08, $27
	.byte $8B, $21
	.byte $D8, $5A
	.byte $FD
	.byte $11, $05, $8B			; Enemy
	.byte $21, $02, $6E			; Enemy
	.byte $47, $07, $DF			; Zeb Hole
	.byte $31, $83, $A8			; Enemy
	.byte $FF

;Room #$24
Bank01_LAA56:
	.byte $55
	.word Bank01_Room_24_Left
	.word Bank01_Room_24_Right
	.word FFLabel
	.byte $FF

Bank01_Room_24_Left:
	.byte $00, $3B
	.byte $60, $2B
	.byte $70, $4D
	.byte $A0, $13
	.byte $B0, $0E
	.byte $FD
	.byte $41, $05, $47			; Enemy
	.byte $FF

Bank01_Room_24_Right:
	.byte $08, $3B
	.byte $68, $13
	.byte $78, $4D
	.byte $A8, $2B
	.byte $B8, $0E
	.byte $FD
	.byte $01, $05, $4D			; Enemy
	.byte $11, $85, $6C			; Enemy
	.byte $21, $05, $8A			; Enemy
	.byte $31, $85, $AF			; Enemy
	.byte $FF

;Room #$25
Bank01_LAAA4:
	.byte $55
	.word Bank01_Room_25_Left
	.word Bank01_Room_25_Right
	.word FFLabel
	.byte $FF

Bank01_Room_25_Left:
	.byte $00, $27
	.byte $23, $4A
	.byte $52, $5D
	.byte $90, $33
	.byte $94, $59
	.byte $FF

Bank01_Room_25_Right:
	.byte $08, $5B
	.byte $2A, $5E
	.byte $59, $34
	.byte $79, $46
	.byte $98, $5F
	.byte $FD
	.byte $51, $05, $4F			; Enemy
	.byte $41, $05, $6E			; Enemy
	.byte $31, $05, $8E			; Enemy
	.byte $21, $02, $48			; Enemy
	.byte $FF

;Room #$26
Bank01_LAAE6:
	.byte $56
	.word Bank01_Room_26_Left
	.word Bank01_Room_26_Right
	.word FFLabel
	.byte $FF

Bank01_Room_26_Left:
	.byte $00, $5C
	.byte $D0, $00
	.byte $FD
	.byte $51, $05, $67			; Enemy
	.byte $11, $02, $C6			; Enemy
	.byte $FF

Bank01_Room_26_Right:
	.byte $08, $27
	.byte $58, $2C
	.byte $8B, $24
	.byte $D8, $00
	.byte $FD
	.byte $41, $05, $7E			; Enemy
	.byte $21, $05, $7B			; Enemy
	.byte $31, $03, $49			; Enemy
	.byte $FF

;Room #$27 (Left and Right only)
Bank01_LAB19:
	.byte $FF
	.word Bank01_Room_27_Left
	.word Bank01_Room_27_Right
	.word FFLabel
	.byte $FF

Bank01_Room_27_Left:
	.byte $00, $0B
	.byte $02, $11
	.byte $50, $04
	.byte $80, $0B
	.byte $82, $1E
	.byte $B6, $1D
	.byte $B7, $1D
	.byte $C2, $09
	.byte $D0, $10
	.byte $FD
	.byte $02, $B0				; Door
	.byte $31, $06, $27			; Enemy
	.byte $FF

Bank01_Room_27_Right:
	.byte $02, $11
	.byte $09, $11
	.byte $C8, $1D
	.byte $D8, $10
	.byte $FD
	.byte $11, $04, $38			; Enemy
	.byte $FF

;Room #$28
Bank01_LAB48:
	.byte $A2
	.word Bank01_Room_28_Left
	.word Bank01_Room_28_Right
	.word FFLabel
	.byte $FF

Bank01_Room_28_Left:
	.byte $00, $2D
	.byte $87, $14
	.byte $C3, $26
	.byte $D0, $2D
	.byte $FD
	.byte $01, $06, $23			; Enemy
	.byte $FF

Bank01_Room_28_Right:
	.byte $08, $2D
	.byte $0F, $28
	.byte $5F, $03
	.byte $87, $14
	.byte $8F, $28
	.byte $9A, $15
	.byte $D8, $2D
	.byte $FD
	.byte $02, $A1				; Door
	.byte $31, $05, $7D			; Enemy
	.byte $FF

;Room #$29
Bank01_LAB71:
	.byte $A6
	.word Bank01_Room_29_Left
	.word Bank01_Room_29_Right
	.word FFLabel
	.byte $FF

Bank01_Room_29_Left:
	.byte $00, $2D
	.byte $C2, $26
	.byte $C7, $26
	.byte $D0, $2D
	.byte $FD
	.byte $41, $86, $25			; Enemy
	.byte $FF

Bank01_Room_29_Right:
	.byte $08, $2D
	.byte $C7, $26
	.byte $C9, $26
	.byte $D8, $2D
	.byte $FD
	.byte $21, $05, $CB			; Enemy
	.byte $51, $06, $2A			; Enemy
	.byte $FF

;Room #$2A
;Room #$2B
Bank01_LABBF:
	.byte $AA
	.word Bank01_Room_2B_Left
	.word Bank01_Room_2B_Right
	.word Bank01_Room_2B_Statues

Bank01_Room_2B_Statues:           ; Both bottom quads use this feature stream.
	.byte $FD
	.byte $06
	.byte $FF

Bank01_Room_2B_Left:
	.byte $00, $30
	.byte $01, $1A
	.byte $02, $30
	.byte $03, $1A
	.byte $05, $1C
	.byte $10, $30
	.byte $14, $30
	.byte $35, $18
	.byte $41, $19
	.byte $44, $2F
	.byte $45, $18
	.byte $46, $2F
	.byte $50, $04
	.byte $53, $19
	.byte $64, $1C
	.byte $65, $1C
	.byte $80, $15
	.byte $81, $19
	.byte $C0, $48
	.byte $D1, $00
	.byte $D7, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_2B_Right:
	.byte $05, $1C
	.byte $0A, $1B
	.byte $0F, $30
	.byte $1F, $30
	.byte $2C, $18
	.byte $5F, $04
	.byte $65, $1C
	.byte $68, $2F
	.byte $8D, $19
	.byte $9C, $19
	.byte $9F, $15
	.byte $D7, $00
	.byte $DF, $49
	.byte $FD
	.byte $02, $A0				; Door
	.byte $06					; Statues	; TODO - I don't think this is needed anymore.
	.byte $FF

; Elevator to tourian
;Room #$2C
Bank01_LAC24:
	.byte $00
	.word Bank01_Room_2C_Top_Left
	.word Bank01_Room_2C_Top_Right
	.word Bank01_Room_2C_Bottom_Left

Bank01_Room_2C_Bottom_Right:
	.byte $87, $02
	.byte $89, $16
	.byte $AF, $15
	.byte $FF

Bank01_Room_2C_Top_Left:
	.byte $00, $16
	.byte $07, $16
	.byte $20, $15
	.byte $40, $30
	.byte $FF

Bank01_Room_2C_Top_Right:
	.byte $07, $16
	.byte $0E, $0C
	.byte $1E, $0C
	.byte $1F, $15
	.byte $5F, $04
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

Bank01_Room_2C_Bottom_Left:
	.byte $80, $16
	.byte $87, $02
	.byte $A0, $15
	.byte $FF

;Room #$2D
Bank01_LAC6A:
	.byte $FF
	.word Bank01_Room_2D_Top_Left
	.word Bank01_Room_2D_Top_Right
	.word Bank01_Room_2D_Bottom_Left

Bank01_Room_2D_Bottom_Right:
	.byte $5E, $0B
	.byte $AE, $0B
	.byte $FF

Bank01_Room_2D_Top_Left:
	.byte $00, $0B
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank01_Room_2D_Top_Right:
	.byte $0E, $0B
	.byte $5E, $0B
	.byte $FF

Bank01_Room_2D_Bottom_Left:
	.byte $80, $0B
	.byte $D0, $3D
	.byte $FF

;-----------------------------------[ Room Colors ]----------------------------------
; Reworking the palette data so each room just tags which changes it wants to make
; Right now this is wasteful and stupid

Brinstar_28_Attrs:
    .byte $E7, $A8
    .byte $EF, $AA
    .byte $F1, $A4
    .byte $F2, $A5
	.byte $F7, $AA
    .byte $00

Brinstar_1A_Attrs:
    .byte $E0, $A2
    .byte $E8, $AA
	.byte $F0, $AA
    .byte $F2, $22
    .byte $00

Brinstar_Left_Door_Attrs:
    .byte $D0, $AF
    .byte $D8, $AA
    .byte $00
	
Brinstar_Two_Door_Attrs:
    .byte $D0, $AF
    .byte $D8, $AA
Brinstar_Right_Door_Attrs:
	.byte $D7, $AF
    .byte $DF, $AA
    .byte $00

Brinstar_16_Attrs:
	.byte $04, $A5, $F2, $F3, $F4, $F5
	.byte $04, $AA, $FA, $FB, $FC, $FD
	.byte $EB, $FF
    .byte $EC, $FF
    .byte $00

Brinstar_Bridge_To_Tourian_Attrs:
	.byte $09, $88, $C0, $C1, $C8, $C9, $CA, $E0, $E8, $F0, $F8
	.byte $05, $22, $C7, $CF, $EF, $F7, $FF

    .byte $C2, $CA
    .byte $D0, $A8
	.byte $D2, $A8
    .byte $D7, $A2
    .byte $E7, $2A
    .byte $00

Brinstar_Elivator_To_Tourian_Attrs:
	.byte $08, $AA, $E3, $EB, $EC, $F3, $F4, $FB, $FC, $DF
	.byte $D7, $A0
	.byte $E3, $88
    .byte $E4, $22
	.byte $00

Brinstar_Lava_Floor_Attrs:
	.byte $04, $FF, $F0, $F7, $F8, $FF
    .byte $00

Brinstar_Norf_Kraid_Elevator_Attrs:
	.byte $05, $AA, $D8, $EB, $EC, $F3, $F4
    .byte $D0, $A0
    .byte $E3, $88
    .byte $E4, $22
    .byte $00

Brinstar_0F_Attrs:
	.byte $03, $FF, $D4, $DC, $E4
	.byte $F0, $AF
    .byte $00

Brinstar_1B_Attrs:
	.byte $04, $FF, $F0, $F7, $F8, $FF
    .byte $EB, $CC 
	.byte $EC, $CC
    .byte $F3, $AC
	.byte $F4, $AC
    .byte $00

; Fall through
Brinstar_1E_Attrs:
	.byte $08, $AA
		.byte $F2, $F3, $F4, $F5, $FA, $FB, $FC, $FD

; Fall through
Brinstar_1F_Attrs:
    .byte $D0, $A5
    .byte $D8, $AA

Brinstar_20_Attrs:
    .byte $D7, $A5
    .byte $DF, $AA
    .byte $00

Brinstar_21_Attrs:
	.byte $04, $AA, $F5, $FD, $FE, $FF
	.byte $F2, $5F
	.byte $F6, $A5
	.byte $F7, $A5
	.byte $00

Brinstar_23_Attrs:
    .byte $02, $A5, $D9, $E5
	.byte $02, $55, $F0, $F3
	.byte $F4, $6A
    .byte $F5, $5A
    .byte $F7, $FF
    .byte $FC, $06
    .byte $00

; Falls through to Brinstar_26_Attrs
; because there is so much overlap
Brinstar_24_Attrs:
	.byte $17, $50 
    	.byte $D4, $D5, $D6, $D7, $DD, $DE, $DF, $E0, $E1, $E2, $E3, $E4, $E5, $E6, $E7, $E8
    	.byte $E9, $EA, $EB, $EC, $ED, $EE, $EF

Brinstar_26_Attrs:
    .byte $09, $50, $D0, $D1, $D2, $D3, $D8, $D9, $DA, $DB, $DC
    .byte $00

Brinstar_25_Attrs:
	.byte $10, $50
    	.byte $D4, $D5, $D6, $D7, $DC, $DD, $DE, $DF, $E4, $E5, $E6, $E7, $EC, $ED, $EE, $EF
	.byte $E0, $AA
    .byte $E8, $5A
    .byte $EA, $53
    .byte $00

Brinstar_Chozo_Attrs:
    .byte $CA, $CC
    .byte $CB, $FF
    .byte $D2, $04
    .byte $D3, $0F
    .byte $D7, $B0
    .byte $DF, $AA
    .byte $00

; $33, room $25 left post and floor.
Bank01_Room25LeftFloor:
    .byte $01, $1F
    .byte $01, $1F
    .byte $08, $1E, $1E, $1C, $1C, $1E, $1E, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1E, $1E, $1E
    .byte $08, $1C, $1E, $1E, $1E, $1E, $1E, $1C, $1E
    .byte $08, $1E, $1E, $1E, $1C, $1E, $1C, $1C, $1E
    .byte $FF

; $5B, room $25 right ceiling.
Bank01_Room25Ceiling:
    .byte $08, $1E, $1E, $1E, $1E, $1C, $1C, $1E, $1E
    .byte $08, $1E, $1E, $1E, $1E, $1E, $1E, $1C, $1E
    .byte $FF

; $5E, room $25 upper-right rock below the ceiling.
Bank01_Room25UpperRock:
    .byte $06, $1C, $1E, $1E, $1E, $1E, $1E
    .byte $06, $1E, $1E, $1E, $1C, $1E, $1C
    .byte $46, $2B
    .byte $06, $1E, $1E, $1C, $1C, $1E, $1E
    .byte $06, $2B, $03, $03, $2B, $03, $03
    .byte $FF

; $21, room $23 right post. Stops above the floor.
Bank01_Room23ShortPost:
    .byte $01, $3E
    .byte $01, $1F
    .byte $01, $1F
    .byte $01, $1F
    .byte $01, $1F
    .byte $FF

; $5A, room $23 right floor with its end tiles included.
Bank01_Room23RightFloor:
    .byte $08, $01, $1E, $1E, $1C, $1C, $1E, $31, $32
    .byte $08, $00, $1E, $1E, $1E, $1E, $1C, $1E, $1E
    .byte $FF

; $5D, room $25 left rock. Its top row includes the exposed right edge.
Bank01_Room25LowerRock:
    .byte $05, $1E, $1E, $1C, $1E, $1E
    .byte $44, $1E
    .byte $04, $1C, $1E, $1E, $1E
    .byte $04, $1E, $1E, $1C, $1E
    .byte $FF

; $59, room $25 center post. Stops above the floor.
Bank01_Room25ShortPost:
    .byte $01, $08
    .byte $01, $33
    .byte $FF

;Intro and end tile patterns.
;Moved from bank 06
GFXIntroEnd:
Bank06_L89A0:  .byte $28, $28, $44, $83, $00, $83, $44, $28, $38, $38, $7C, $FF, $FF, $FF, $7C, $38
Bank06_L89B0:  .byte $00, $00, $00, $FF, $00, $FF, $00, $00, $00, $00, $00, $FF, $FF, $FF, $00, $00
Bank06_L89C0:  .byte $00, $00, $00, $E8, $92, $E8, $00, $00, $00, $10, $10, $D0, $EF, $D0, $10, $10
Bank06_L89D0:  .byte $00, $10, $6C, $D6, $D6, $6C, $10, $00, $10, $92, $54, $AA, $AA, $54, $92, $10
Bank06_L89E0:  .byte $10, $28, $6C, $92, $6C, $28, $10, $00, $10, $10, $38, $FE, $38, $10, $10, $00
Bank06_L89F0:  .byte $0C, $1E, $3F, $5F, $BE, $54, $28, $90, $00, $00, $18, $0C, $34, $50, $20, $80
Bank06_L8A00:  .byte $00, $04, $1A, $24, $24, $58, $20, $00, $01, $46, $3E, $3C, $3C, $7C, $62, $80
Bank06_L8A10:  .byte $00, $00, $28, $00, $28, $00, $00, $00, $00, $10, $38, $FE, $38, $10, $00, $00
Bank06_L8A20:  .byte $00, $10, $28, $28, $10, $28, $28, $38, $10, $10, $38, $10, $EE, $10, $38, $38
Bank06_L8A30:  .byte $28, $28, $28, $28, $28, $28, $28, $28, $38, $38, $38, $38, $38, $38, $38, $38
Bank06_L8A40:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank06_L8A50:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank06_L8A60:  .byte $00, $00, $00, $18, $18, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank06_L8A70:  .byte $00, $00, $00, $00, $00, $00, $04, $00, $00, $40, $00, $00, $00, $00, $00, $00
Bank06_L8A80:  .byte $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank06_L8A90:  .byte $00, $00, $04, $00, $00, $00, $00, $00, $00, $00, $00, $00, $40, $00, $00, $00

.advance RoomAttrTbl_Hi		
    .byte >Brinstar_DefaultAttrs        		;Room #$00
    .byte >Brinstar_DefaultAttrs        		;Room #$01
    .byte >Brinstar_DefaultAttrs        		;Room #$02
    .byte >Brinstar_Right_Door_Attrs    		;Room #$03
    .byte >Brinstar_Left_Door_Attrs     		;Room #$04
    .byte >Brinstar_Two_Door_Attrs      		;Room #$05
    .byte >Brinstar_DefaultAttrs        		;Room #$06
    .byte >Brinstar_Lava_Floor_Attrs    		;Room #$07
    .byte >Brinstar_DefaultAttrs        		;Room #$08
    .byte >Brinstar_DefaultAttrs        		;Room #$09
    .byte >Brinstar_Chozo_Attrs         		;Room #$0A
    .byte >Brinstar_Norf_Kraid_Elevator_Attrs   ;Room #$0B
    .byte >Brinstar_DefaultAttrs        		;Room #$0C
    .byte >Brinstar_DefaultAttrs        		;Room #$0D
    .byte >Brinstar_DefaultAttrs        		;Room #$0E
    .byte >Brinstar_0F_Attrs            		;Room #$0F
    .byte >Brinstar_DefaultAttrs        		;Room #$10
    .byte >Brinstar_DefaultAttrs        		;Room #$11
    .byte >Brinstar_Left_Door_Attrs     		;Room #$12
    .byte >Brinstar_Right_Door_Attrs    		;Room #$13
    .byte >Brinstar_DefaultAttrs        		;Room #$14
    .byte >Brinstar_DefaultAttrs        		;Room #$15
    .byte >Brinstar_16_Attrs            		;Room #$16
    .byte >Brinstar_DefaultAttrs        		;Room #$17
    .byte >Brinstar_Two_Door_Attrs      		;Room #$18
    .byte >Brinstar_DefaultAttrs        		;Room #$19
    .byte >Brinstar_1A_Attrs            		;Room #$1A
    .byte >Brinstar_1B_Attrs            		;Room #$1B
    .byte >Brinstar_Norf_Kraid_Elevator_Attrs   ;Room #$1C
    .byte >Brinstar_DefaultAttrs        		;Room #$1D
    .byte >Brinstar_1E_Attrs            		;Room #$1E
    .byte >Brinstar_1F_Attrs            		;Room #$1F
    .byte >Brinstar_20_Attrs            		;Room #$20
    .byte >Brinstar_21_Attrs            		;Room #$21
    .byte >Brinstar_DefaultAttrs        		;Room #$22
    .byte >Brinstar_23_Attrs            		;Room #$23
    .byte >Brinstar_24_Attrs            		;Room #$24
    .byte >Brinstar_25_Attrs            		;Room #$25
    .byte >Brinstar_26_Attrs            		;Room #$26
    .byte >Brinstar_Left_Door_Attrs     		;Room #$27
    .byte >Brinstar_28_Attrs            		;Room #$28
    .byte >Brinstar_DefaultAttrs            	;Room #$29
    .byte >Brinstar_DefaultAttrs        		;Room #$2A
    .byte >Brinstar_Bridge_To_Tourian_Attrs     ;Room #$2B
    .byte >Brinstar_Elivator_To_Tourian_Attrs   ;Room #$2C
    .byte >Brinstar_Left_Door_Attrs     		;Room #$2D

.advance RoomAttrTbl_Lo
    .byte <Brinstar_DefaultAttrs        		;Room #$00
    .byte <Brinstar_DefaultAttrs        		;Room #$01
    .byte <Brinstar_DefaultAttrs        		;Room #$02
    .byte <Brinstar_Right_Door_Attrs    		;Room #$03
    .byte <Brinstar_Left_Door_Attrs     		;Room #$04
    .byte <Brinstar_Two_Door_Attrs      		;Room #$05
    .byte <Brinstar_DefaultAttrs        		;Room #$06
    .byte <Brinstar_Lava_Floor_Attrs    		;Room #$07
    .byte <Brinstar_DefaultAttrs        		;Room #$08
    .byte <Brinstar_DefaultAttrs        		;Room #$09
    .byte <Brinstar_Chozo_Attrs         		;Room #$0A
    .byte <Brinstar_Norf_Kraid_Elevator_Attrs   ;Room #$0B
    .byte <Brinstar_DefaultAttrs        		;Room #$0C
    .byte <Brinstar_DefaultAttrs        		;Room #$0D
    .byte <Brinstar_DefaultAttrs        		;Room #$0E
    .byte <Brinstar_0F_Attrs            		;Room #$0F
    .byte <Brinstar_DefaultAttrs        		;Room #$10
    .byte <Brinstar_DefaultAttrs        		;Room #$11
    .byte <Brinstar_Left_Door_Attrs     		;Room #$12
    .byte <Brinstar_Right_Door_Attrs    		;Room #$13
    .byte <Brinstar_DefaultAttrs        		;Room #$14
    .byte <Brinstar_DefaultAttrs        		;Room #$15
    .byte <Brinstar_16_Attrs            		;Room #$16
    .byte <Brinstar_DefaultAttrs        		;Room #$17
    .byte <Brinstar_Two_Door_Attrs      		;Room #$18
    .byte <Brinstar_DefaultAttrs        		;Room #$19
    .byte <Brinstar_1A_Attrs            		;Room #$1A
    .byte <Brinstar_1B_Attrs            		;Room #$1B
    .byte <Brinstar_Norf_Kraid_Elevator_Attrs   ;Room #$1C
    .byte <Brinstar_DefaultAttrs        		;Room #$1D
    .byte <Brinstar_1E_Attrs            		;Room #$1E
    .byte <Brinstar_1F_Attrs            		;Room #$1F
    .byte <Brinstar_20_Attrs            		;Room #$20
    .byte <Brinstar_21_Attrs            		;Room #$21
    .byte <Brinstar_DefaultAttrs        		;Room #$22
    .byte <Brinstar_23_Attrs            		;Room #$23
    .byte <Brinstar_24_Attrs            		;Room #$24
    .byte <Brinstar_25_Attrs            		;Room #$25
    .byte <Brinstar_26_Attrs            		;Room #$26
    .byte <Brinstar_Left_Door_Attrs     		;Room #$27
    .byte <Brinstar_28_Attrs            		;Room #$28
    .byte <Brinstar_DefaultAttrs            	;Room #$29
    .byte <Brinstar_DefaultAttrs        		;Room #$2A
    .byte <Brinstar_Bridge_To_Tourian_Attrs     ;Room #$2B
    .byte <Brinstar_Elivator_To_Tourian_Attrs   ;Room #$2C
    .byte <Brinstar_Left_Door_Attrs     		;Room #$2D

;-----------------------------------[ Enemy animation data tables ]----------------------------------

Brinstar_DefaultAttrs:
    ; Will read a $00 and not change anything
.advance EnemyAnimIndexTbl
    .byte $00, $01, $FF
    .byte $02, $FF
    .byte $19, $1A, $FF
    .byte $1A, $1B, $FF
    .byte $1C, $1D, $FF
    .byte $1D, $1E, $FF
    .byte $22, $23, $24, $FF
    .byte $1F, $20, $21, $FF
    .byte $22, $FF
    .byte $1F, $FF
    .byte $23, $04, $FF
    .byte $20, $03, $FF
    .byte $27, $28, $29, $FF
    .byte $37, $FF
    .byte $38, $FF
    .byte $39, $FF
    .byte $3A, $FF
    .byte $3B, $FF
    .byte $3C, $FF
    .byte $3D, $FF
    .byte $58, $59, $FF
    .byte $5A, $5B, $FF
    .byte $5C, $5D, $FF
    .byte $5E, $5F, $FF
    .byte $60, $FF
    .byte $61, $F7, $62, $F7, $FF
    .byte $63, $64, $FF
    .byte $65, $FF
    .byte $66, $67, $FF
    .byte $69, $6A, $FF
    .byte $68, $FF
    .byte $6B, $FF
    .byte $66, $FF
    .byte $69, $FF
    .byte $6C, $FF
    .byte $6D, $FF
    .byte $6F, $70, $71, $6E, $FF
    .byte $73, $74, $75, $72, $FF
    .byte $8F, $90, $FF
    .byte $91, $92, $FF
    .byte $93, $94, $FF
    .byte $95, $FF
    .byte $96, $FF

;----------------------------[ Enemy sprite drawing pointer tables ]---------------------------------

.advance EnemyFramePtrTbl_Hi

    .byte >Bank01_L9FC2, >Bank01_L9FC7, >Bank01_L9FCC, >Bank01_L9FD1, >Bank01_L9FDA, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3
    .byte >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3
    .byte >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FE3
    .byte >Bank01_L9FE3, >Bank01_L9FE3, >Bank01_L9FF1, >Bank01_L9FFF, >Bank01_LA00B, >Bank01_LA019, >Bank01_LA027, >Bank01_LA033
    .byte >Bank01_LA03C, >Bank01_LA046, >Bank01_LA050, >Bank01_LA059, >Bank01_LA063, >Bank01_LA06D, >Bank01_LA06D, >Bank01_LA06D
    .byte >Bank01_LA07B, >Bank01_LA082, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B
    .byte >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B, >Bank01_LA08B
    .byte >Bank01_LA09F, >Bank01_LA0B3, >Bank01_LA0BE, >Bank01_LA0C9, >Bank01_LA0D2, >Bank01_LA0DB, >Bank01_LA0E6, >Bank01_LA0E6
    .byte >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6
    .byte >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6
    .byte >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6, >Bank01_LA0E6
    .byte >Bank01_LA0E6, >Bank01_LA0EE, >Bank01_LA0F6, >Bank01_LA0FE, >Bank01_LA106, >Bank01_LA10E, >Bank01_LA116, >Bank01_LA11E
    .byte >Bank01_LA126, >Bank01_LA12E, >Bank01_LA13C, >Bank01_LA156, >Bank01_LA162, >Bank01_LA16F, >Bank01_LA177, >Bank01_LA17F
    .byte >Bank01_LA187, >Bank01_LA18F, >Bank01_LA197, >Bank01_LA19F, >Bank01_LA1A7, >Bank01_LA1AF, >Bank01_LA1B7, >Bank01_LA1BF
    .byte >Bank01_LA1C7, >Bank01_LA1CF, >Bank01_LA1D7, >Bank01_LA1DF, >Bank01_LA1E7, >Bank01_LA1EF, >Bank01_LA1F7, >Bank01_LA1F7
    .byte >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7, >Bank01_LA1F7
    .byte >Bank01_LA1F7, >Bank01_LA1FF, >Bank01_LA204, >Bank01_LA204, >Bank01_LA204, >Bank01_LA204, >Bank01_LA204, >Bank01_LA204
    .byte >Bank01_LA204, >Bank01_LA204, >Bank01_LA209, >Bank01_LA209, >Bank01_LA209, >Bank01_LA209, >Bank01_LA209, >Bank01_LA209
    .byte >Bank01_LA213, >Bank01_LA21D, >Bank01_LA22D, >Bank01_LA23D, >Bank01_LA24D, >Bank01_LA25D, >Bank01_LA267

.advance EnemyFramePtrTbl_Lo

    .byte <Bank01_L9FC2, <Bank01_L9FC7, <Bank01_L9FCC, <Bank01_L9FD1, <Bank01_L9FDA, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3
    .byte <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3
    .byte <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FE3
    .byte <Bank01_L9FE3, <Bank01_L9FE3, <Bank01_L9FF1, <Bank01_L9FFF, <Bank01_LA00B, <Bank01_LA019, <Bank01_LA027, <Bank01_LA033
    .byte <Bank01_LA03C, <Bank01_LA046, <Bank01_LA050, <Bank01_LA059, <Bank01_LA063, <Bank01_LA06D, <Bank01_LA06D, <Bank01_LA06D
    .byte <Bank01_LA07B, <Bank01_LA082, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B
    .byte <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B, <Bank01_LA08B
    .byte <Bank01_LA09F, <Bank01_LA0B3, <Bank01_LA0BE, <Bank01_LA0C9, <Bank01_LA0D2, <Bank01_LA0DB, <Bank01_LA0E6, <Bank01_LA0E6
    .byte <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6
    .byte <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6
    .byte <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6, <Bank01_LA0E6
    .byte <Bank01_LA0E6, <Bank01_LA0EE, <Bank01_LA0F6, <Bank01_LA0FE, <Bank01_LA106, <Bank01_LA10E, <Bank01_LA116, <Bank01_LA11E
    .byte <Bank01_LA126, <Bank01_LA12E, <Bank01_LA13C, <Bank01_LA156, <Bank01_LA162, <Bank01_LA16F, <Bank01_LA177, <Bank01_LA17F
    .byte <Bank01_LA187, <Bank01_LA18F, <Bank01_LA197, <Bank01_LA19F, <Bank01_LA1A7, <Bank01_LA1AF, <Bank01_LA1B7, <Bank01_LA1BF
    .byte <Bank01_LA1C7, <Bank01_LA1CF, <Bank01_LA1D7, <Bank01_LA1DF, <Bank01_LA1E7, <Bank01_LA1EF, <Bank01_LA1F7, <Bank01_LA1F7
    .byte <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7, <Bank01_LA1F7
    .byte <Bank01_LA1F7, <Bank01_LA1FF, <Bank01_LA204, <Bank01_LA204, <Bank01_LA204, <Bank01_LA204, <Bank01_LA204, <Bank01_LA204
    .byte <Bank01_LA204, <Bank01_LA204, <Bank01_LA209, <Bank01_LA209, <Bank01_LA209, <Bank01_LA209, <Bank01_LA209, <Bank01_LA209
    .byte <Bank01_LA213, <Bank01_LA21D, <Bank01_LA22D, <Bank01_LA23D, <Bank01_LA24D, <Bank01_LA25D, <Bank01_LA267

.advance EnemyPlacePtrTbl_Hi

    .byte >Bank01_L9F2E, >Bank01_L9F30, >Bank01_L9F48, >Bank01_L9F60, >Bank01_L9F60, >Bank01_L9F60, >Bank01_L9F70, >Bank01_L9F7C
    .byte >Bank01_L9F84, >Bank01_L9F90, >Bank01_L9F90, >Bank01_L9FB0, >Bank01_L9FBE, >Bank01_L9FBE, >Bank01_L9FBE, >Bank01_L9FBE

.advance EnemyPlacePtrTbl_Lo

    .byte <Bank01_L9F2E, <Bank01_L9F30, <Bank01_L9F48, <Bank01_L9F60, <Bank01_L9F60, <Bank01_L9F60, <Bank01_L9F70, <Bank01_L9F7C
    .byte <Bank01_L9F84, <Bank01_L9F90, <Bank01_L9F90, <Bank01_L9FB0, <Bank01_L9FBE, <Bank01_L9FBE, <Bank01_L9FBE, <Bank01_L9FBE

;-------------------------------------[ Room Pointer Table ]-----------------------------------------

.advance RoomPointerTable_Hi

    .byte >Bank01_LA441, >Bank01_LA454, >Bank01_LA45C, >Bank01_LA480, >Bank01_LA4BB, >Bank01_LA4ED, >Bank01_LA524, >Bank01_LA55A
    .byte >Bank01_LA587, >Bank01_LA5B9, >Bank01_LA5DD, >Bank01_LA615, >Bank01_LA635, >Bank01_LA661, >Bank01_LA68D, >Bank01_LA6B1
    .byte >Bank01_LA6DB, >Bank01_LA715, >Bank01_LA73C, >Bank01_LA768, >Bank01_LA78B, >Bank01_LA7A3, >Bank01_LA7D0, >Bank01_LA7F1
    .byte >Bank01_LA81B, >Bank01_LA85B, >Bank01_LA88B, >Bank01_LA8B1, >Bank01_LA8E7, >Bank01_LA910, >Bank01_LA92B, >Bank01_LA96B
    .byte >Bank01_LA997, >Bank01_LA9C6, >Bank01_LA9F6, >Bank01_LAA20, >Bank01_LAA56, >Bank01_LAAA4, >Bank01_LAAE6, >Bank01_LAB19
    .byte >Bank01_LAB48, >Bank01_LAB71, >Bank01_LABBF, >Bank01_LABBF, >Bank01_LAC24, >Bank01_LAC6A 

.advance RoomPointerTable_Lo

    .byte <Bank01_LA441, <Bank01_LA454, <Bank01_LA45C, <Bank01_LA480, <Bank01_LA4BB, <Bank01_LA4ED, <Bank01_LA524, <Bank01_LA55A
    .byte <Bank01_LA587, <Bank01_LA5B9, <Bank01_LA5DD, <Bank01_LA615, <Bank01_LA635, <Bank01_LA661, <Bank01_LA68D, <Bank01_LA6B1
    .byte <Bank01_LA6DB, <Bank01_LA715, <Bank01_LA73C, <Bank01_LA768, <Bank01_LA78B, <Bank01_LA7A3, <Bank01_LA7D0, <Bank01_LA7F1
    .byte <Bank01_LA81B, <Bank01_LA85B, <Bank01_LA88B, <Bank01_LA8B1, <Bank01_LA8E7, <Bank01_LA910, <Bank01_LA92B, <Bank01_LA96B
    .byte <Bank01_LA997, <Bank01_LA9C6, <Bank01_LA9F6, <Bank01_LAA20, <Bank01_LAA56, <Bank01_LAAA4, <Bank01_LAAE6, <Bank01_LAB19
    .byte <Bank01_LAB48, <Bank01_LAB71, <Bank01_LABBF, <Bank01_LABBF, <Bank01_LAC24, <Bank01_LAC6A 

;----------------------------------------[ Macro definitions ]---------------------------------------

;The macro definitions are simply index numbers into the pattern tables that represent the 4 quadrants
;of the macro definition. The bytes correspond to the following position in order: lower right tile,
;lower left tile, upper right tile, upper left tile. 

.advance MacroUpperRight
    .byte $F1, $FF, $64, $D5, $A4, $FF, $A0, $A1, $00, $0B, $03, $08, $0E, $12, $FF, $FF
    .byte $FF, $FF, $34, $3A, $3C, $FF, $44, $45, $FF, $48, $48, $49, $4B, $51, $55, $59
    .byte $5C, $4F, $88, $84, $8C, $FF, $FF, $FF, $FF, $B0, $B4, $B8, $FF, $BB, $C7, $94
    .byte $0D, $FF, $FF, $80, $04, $06, $60, $C1, $0B, $BF, $C0, $FF, $C2, $30, $CD, $D1
    .byte $90

.advance MacroUpperLeft
    .byte $F1, $FF, $64, $D6, $FF, $A5, $A0, $A1, $01, $00, $0A, $09, $0F, $13, $FF, $33
    .byte $39, $FF, $35, $3B, $41, $FF, $44, $46, $47, $FF, $47, $49, $4C, $52, $56, $5B
    .byte $5D, $4F, $89, $85, $8D, $FF, $FF, $FF, $FF, $B1, $B5, $B8, $FF, $BB, $C8, $95
    .byte $FF, $FF, $FF, $81, $05, $06, $61, $00, $BE, $01, $01, $C1, $01, $00, $CE, $D2
    .byte $91

.advance MacroLowerRight
    .byte $F1, $F0, $64, $CB, $A4, $FF, $A0, $A1, $02, $FF, $0A, $02, $10, $14, $FF, $FF
    .byte $FF, $31, $37, $3E, $40, $43, $44, $45, $47, $47, $47, $4A, $4D, $53, $57, $59
    .byte $5E, $4F, $8A, $86, $8E, $FF, $FF, $FF, $FF, $B2, $B6, $B9, $BA, $BB, $C9, $96
    .byte $FF, $59, $5A, $82, $04, $07, $62, $00, $BC, $02, $C0, $FF, $FF, $BC, $CF, $D3
    .byte $92

.advance MacroLowerLeft
    .byte $F1, $F0, $64, $CC, $FF, $A5, $A0, $A1, $03, $0B, $FF, $03, $11, $0C, $30, $36
    .byte $3D, $32, $38, $3F, $42, $43, $44, $46, $48, $48, $48, $4A, $50, $54, $58, $5B
    .byte $5F, $4F, $8B, $87, $8F, $FF, $FF, $FF, $FF, $B3, $B7, $B9, $BA, $BB, $CA, $97
    .byte $FF, $5A, $5B, $83, $05, $07, $63, $08, $BD, $03, $03, $FF, $FF, $BD, $D0, $D4
    .byte $93

;------------------------------------------[ Area music data ]---------------------------------------

;There are 3 control bytes associated with the music data and the rest are musical note indexes.
;If the byte has the binary format 1011xxxx ($Bx), then the byte is an index into the corresponding
;musical notes table and is used to set the note length until it is set by another note length
;byte. The lower 4 bits are the index into the note length table. Another control byte is the loop
;and counter btye. The loop and counter byte has the format 11xxxxxx. Bits 0 thru 6 contain the
;number of times to loop.  The third control byte is #$FF. This control byte marks the end of a loop
;and decrements the loop counter. If #$00 is found in the music data, the music has reached the end.
;A #$00 in any of the different music channel data segments will mark the end of the music. The
;remaining bytes are indexes into the MusicNotesTbl_B1 and should only be even numbers as there are 2
;bytes of data per musical note.

BrinstarSQ1IndexData_B1:
Bank01_LB000:  .byte $C2           ;
Bank01_LB001:  .byte $B4           ;1 1/2 seconds  +
Bank01_LB002:  .byte $2E           ;B3     | Repeat 2 times
Bank01_LB003:  .byte $30           ;C4     +
Bank01_LB004:  .byte $FF           ;
Bank01_LB005:  .byte $C3           ;
Bank01_LB006:  .byte $B3           ;3/4 seconds    +
Bank01_LB007:  .byte $2E           ;B3     |
Bank01_LB008:  .byte $34           ;D4     | Repeat 3 times
Bank01_LB009:  .byte $30           ;C4     |
Bank01_LB00A:  .byte $3A           ;F4     +
Bank01_LB00B:  .byte $FF           ;
Bank01_LB00C:  .byte $B4           ;1 1/2 seconds
Bank01_LB00d:  .byte $2E           ;B3
Bank01_LB00E:  .byte $B3           ;3/4 seconds
Bank01_LB00F:  .byte $30           ;C4
Bank01_LB010:  .byte $34           ;D4
Bank01_LB011:  .byte $C3           ;
Bank01_LB012:  .byte $B6           ;1 3/16 seconds +
Bank01_LB013:  .byte $38           ;E4     |
Bank01_LB014:  .byte $B9           ;1/8 seconds    |
Bank01_LB015:  .byte $30           ;C4     |
Bank01_LB016:  .byte $26           ;G3     | Repeat 3 times
Bank01_LB017:  .byte $30           ;C4     |
Bank01_LB018:  .byte $B3           ;3/4 seconds    |
Bank01_LB019:  .byte $3A           ;F4     |
Bank01_LB01A:  .byte $34           ;D4     +
Bank01_LB01B:  .byte $FF           ;
Bank01_LB01C:  .byte $B4           ;1 1/2 seconds
Bank01_LB01D:  .byte $38           ;E4
Bank01_LB01E:  .byte $38           ;E4
Bank01_LB01F:  .byte $B2           ;3/8 seconds
Bank01_LB020:  .byte $3A           ;F4
Bank01_LB021:  .byte $30           ;C4
Bank01_LB022:  .byte $2A           ;A3
Bank01_LB023:  .byte $B9           ;1/8 seconds
Bank01_LB024:  .byte $30           ;C4
Bank01_LB025:  .byte $2C           ;A#3
Bank01_LB026:  .byte $30           ;C4
Bank01_LB027:  .byte $B2           ;3/8 seconds
Bank01_LB028:  .byte $34           ;D4
Bank01_LB029:  .byte $3A           ;F4
Bank01_LB02A:  .byte $B3           ;3/4 seconds
Bank01_LB02B:  .byte $30           ;C4
Bank01_LB02C:  .byte $B2           ;3/8 seconds
Bank01_LB02D:  .byte $36           ;D#4
Bank01_LB02E:  .byte $2A           ;A3
Bank01_LB02F:  .byte $22           ;F3
Bank01_LB030:  .byte $B9           ;1/8 seconds
Bank01_LB031:  .byte $18           ;C3
Bank01_LB032:  .byte $2C           ;A#3
Bank01_LB033:  .byte $18           ;C3
Bank01_LB034:  .byte $B2           ;3/8 seconds
Bank01_LB035:  .byte $1C           ;D3
Bank01_LB036:  .byte $22           ;F3
Bank01_LB037:  .byte $2C           ;A#3
Bank01_LB038:  .byte $B9           ;1/8 seconds
Bank01_LB039:  .byte $18           ;C3
Bank01_LB03A:  .byte $22           ;F3
Bank01_LB03B:  .byte $2A           ;A3
Bank01_LB03C:  .byte $B3           ;3/4 seconds
Bank01_LB03D:  .byte $2E           ;B3
Bank01_LB03E:  .byte $2A           ;A3
Bank01_LB03F:  .byte $26           ;G3
Bank01_LB040:  .byte $34           ;D4
Bank01_LB041:  .byte $B2           ;3/8 seconds
Bank01_LB042:  .byte $36           ;D#4
Bank01_LB043:  .byte $3A           ;F4
Bank01_LB044:  .byte $28           ;Ab3
Bank01_LB045:  .byte $B9           ;1/8 seconds
Bank01_LB046:  .byte $26           ;G3
Bank01_LB047:  .byte $22           ;F3
Bank01_LB048:  .byte $1E           ;D#3
Bank01_LB049:  .byte $B2           ;3/8 seconds
Bank01_LB04A:  .byte $22           ;F3
Bank01_LB04B:  .byte $2C           ;A#3
Bank01_LB04C:  .byte $26           ;G3
Bank01_LB04D:  .byte $B9           ;1/8 seconds
Bank01_LB04E:  .byte $22           ;F3
Bank01_LB04F:  .byte $44           ;A#4
Bank01_LB050:  .byte $34           ;D4
Bank01_LB051:  .byte $B4           ;1 1/2 seconds
Bank01_LB052:  .byte $34           ;D4
Bank01_LB053:  .byte $B3           ;3/4 seconds
Bank01_LB054:  .byte $2E           ;B3
Bank01_LB055:  .byte $26           ;G3
Bank01_LB056:  .byte $00           ;End Brinstar music

BrinstarSQ2IndexData_B1:
Bank01_LB057:  .byte $C2           ;
Bank01_LB058:  .byte $B2           ;3/8 seconds    +
Bank01_LB059:  .byte $0E           ;G2     |
Bank01_LB05A:  .byte $B9           ;1/8 seconds    |
Bank01_LB05B:  .byte $0E           ;G2     |
Bank01_LB05C:  .byte $06           ;D2     |
Bank01_LB05D:  .byte $0E           ;G2     |
Bank01_LB05E:  .byte $B2           ;3/8 seconds    |
Bank01_LB05F:  .byte $0E           ;G2     |
Bank01_LB060:  .byte $B9           ;1/8 seconds    |
Bank01_LB061:  .byte $0E           ;G2     |
Bank01_LB062:  .byte $06           ;D2     |
Bank01_LB063:  .byte $0E           ;G2     | Repeat 2 times
Bank01_LB064:  .byte $B2           ;3/8 seconds    |
Bank01_LB065:  .byte $14           ;A#2        |
Bank01_LB066:  .byte $B9           ;1/8 seconds    |
Bank01_LB067:  .byte $14           ;A#2        |
Bank01_LB068:  .byte $0A           ;F2     |
Bank01_LB069:  .byte $14           ;A#2        |
Bank01_LB06A:  .byte $B2           ;3/8 seconds    |
Bank01_LB06B:  .byte $14           ;A#2        |
Bank01_LB06C:  .byte $B9           ;1/8 seconds    |
Bank01_LB06D:  .byte $14           ;A#2        |
Bank01_LB06E:  .byte $0A           ;F2     |
Bank01_LB06F:  .byte $14           ;A#2        +
Bank01_LB070:  .byte $FF           ;
Bank01_LB071:  .byte $C3           ;
Bank01_LB072:  .byte $B4           ;1 1/2 seconds  +
Bank01_LB073:  .byte $3E           ;G4     |
Bank01_LB074:  .byte $B6           ;1 3/16 seconds |
Bank01_LB075:  .byte $44           ;A#4        |
Bank01_LB076:  .byte $B0           ;3/32 seconds   | Repeat 3 times
Bank01_LB077:  .byte $42           ;A4     |
Bank01_LB078:  .byte $44           ;A#4        |
Bank01_LB079:  .byte $42           ;A4     |
Bank01_LB07A:  .byte $3A           ;F4     +
Bank01_LB07B:  .byte $FF           ;
Bank01_LB07C:  .byte $B4           ;1 1/2 seconds
Bank01_LB07D:  .byte $3E           ;G4
Bank01_LB07E:  .byte $3E           ;G4
Bank01_LB07F:  .byte $C3           ;
Bank01_LB080:  .byte $B6           ;1 3/16 seconds +
Bank01_LB081:  .byte $48           ;C5     |
Bank01_LB082:  .byte $B2           ;3/8 seconds    |
Bank01_LB083:  .byte $3E           ;G4     |
Bank01_LB084:  .byte $B6           ;1 3/16 seconds |
Bank01_LB085:  .byte $44           ;A#4        | Repeat 3 times
Bank01_LB086:  .byte $B0           ;3/32 seconds   |
Bank01_LB087:  .byte $42           ;A4     |
Bank01_LB088:  .byte $44           ;A#4        |
Bank01_LB089:  .byte $42           ;A4     |
Bank01_LB08A:  .byte $3A           ;F4     +
Bank01_LB08B:  .byte $FF           ;
Bank01_LB08C:  .byte $B4           ;1 1/2 seconds
Bank01_LB08D:  .byte $3E           ;G4
Bank01_LB08E:  .byte $26           ;G3
Bank01_LB08F:  .byte $B6           ;1 3/16 seconds
Bank01_LB090:  .byte $42           ;A4
Bank01_LB091:  .byte $B9           ;1/8 seconds
Bank01_LB092:  .byte $42           ;A4
Bank01_LB093:  .byte $3E           ;G4
Bank01_LB094:  .byte $42           ;A4
Bank01_LB095:  .byte $B3           ;3/4 seconds
Bank01_LB096:  .byte $44           ;A#4
Bank01_LB097:  .byte $B2           ;3/8 seconds
Bank01_LB098:  .byte $3A           ;F4
Bank01_LB099:  .byte $B9           ;1/8 seconds
Bank01_LB09A:  .byte $30           ;C4
Bank01_LB09B:  .byte $3A           ;F4
Bank01_LB09C:  .byte $3E           ;G4
Bank01_LB09D:  .byte $B6           ;1 3/16 seconds
Bank01_LB09E:  .byte $42           ;A4
Bank01_LB09F:  .byte $B9           ;1/8 seconds
Bank01_LB0A0:  .byte $42           ;A4
Bank01_LB0A1:  .byte $3E           ;G4
Bank01_LB0A2:  .byte $42           ;A4
Bank01_LB0A3:  .byte $B3           ;3/4 seconds
Bank01_LB0A4:  .byte $44           ;A#4
Bank01_LB0A5:  .byte $B2           ;3/8 seconds
Bank01_LB0A6:  .byte $3A           ;F4
Bank01_LB0A7:  .byte $B9           ;1/8 seconds
Bank01_LB0A8:  .byte $3A           ;F4
Bank01_LB0A9:  .byte $44           ;A#4
Bank01_LB0AA:  .byte $48           ;C5
Bank01_LB0AB:  .byte $B4           ;1 1/2 seconds
Bank01_LB0AC:  .byte $4C           ;D5
Bank01_LB0AD:  .byte $B3           ;3/4 seconds
Bank01_LB0AE:  .byte $48           ;C5
Bank01_LB0AF:  .byte $46           ;B4
Bank01_LB0B0:  .byte $B6           ;1 3/16 seconds
Bank01_LB0B1:  .byte $48           ;C5
Bank01_LB0B2:  .byte $B9           ;1/8 seconds
Bank01_LB0B3:  .byte $4E           ;D#5
Bank01_LB0B4:  .byte $4C           ;D5
Bank01_LB0B5:  .byte $48           ;C5
Bank01_LB0B6:  .byte $B3           ;3/4 seconds
Bank01_LB0B7:  .byte $4C           ;D5
Bank01_LB0B8:  .byte $B2           ;3/8 seconds
Bank01_LB0B9:  .byte $44           ;A#4
Bank01_LB0BA:  .byte $B9           ;1/8 seconds
Bank01_LB0BB:  .byte $44           ;A#4
Bank01_LB0BC:  .byte $4C           ;D5
Bank01_LB0BD:  .byte $52           ;F5
Bank01_LB0BE:  .byte $B4           ;1 1/2 seconds
Bank01_LB0BF:  .byte $54           ;F#5
Bank01_LB0C0:  .byte $54           ;F#5

BrinstarTriangleIndexData_B1:
Bank01_LB0C1:  .byte $C4           ;
Bank01_LB0C2:  .byte $B4           ;1 1/2 seconds  + Repeat 4 times
Bank01_LB0C3:  .byte $02           ;No sound   +
Bank01_LB0C4:  .byte $FF           ;
Bank01_LB0C5:  .byte $C3           ;
Bank01_LB0C6:  .byte $B2           ;3/8 seconds    +
Bank01_LB0C7:  .byte $26           ;G3     |
Bank01_LB0C8:  .byte $B9           ;1/8 seconds    |
Bank01_LB0C9:  .byte $26           ;G3     |
Bank01_LB0CA:  .byte $3E           ;G4     |
Bank01_LB0CB:  .byte $34           ;D4     |
Bank01_LB0CC:  .byte $B2           ;3/8 seconds    |
Bank01_LB0CD:  .byte $26           ;G3     |
Bank01_LB0CE:  .byte $B9           ;1/8 seconds    |
Bank01_LB0CF:  .byte $26           ;G3     |
Bank01_LB0D0:  .byte $34           ;D4     | Repeat 3 times
Bank01_LB0D1:  .byte $26           ;G3     |
Bank01_LB0D2:  .byte $B2           ;3/8 seconds    |
Bank01_LB0D3:  .byte $2C           ;A#3        |
Bank01_LB0D4:  .byte $B9           ;1/8 seconds    |
Bank01_LB0D5:  .byte $2C           ;A#3        |
Bank01_LB0D6:  .byte $3A           ;F4     |
Bank01_LB0D7:  .byte $2C           ;A#3        |
Bank01_LB0D8:  .byte $B2           ;3/8 seconds    |
Bank01_LB0D9:  .byte $2C           ;A#3        |
Bank01_LB0DA:  .byte $B9           ;1/8 seconds    |
Bank01_LB0DB:  .byte $2C           ;A#3        |
Bank01_LBoDC:  .byte $3A           ;F4     |
Bank01_LB0DD:  .byte $2C           ;A#3        +
Bank01_LB0DE:  .byte $FF           ;
Bank01_LB0DF:  .byte $C4           ;
Bank01_LB0E0:  .byte $B2           ;3/8 seconds    +
Bank01_LB0E1:  .byte $26           ;G3     |
Bank01_LB0E2:  .byte $B9           ;1/8 seconds    | Repeat 4 times
Bank01_LB0E3:  .byte $34           ;D4     |
Bank01_LB0E4:  .byte $26           ;G3     |
Bank01_LB0E5:  .byte $26           ;G3     +
Bank01_LB0E6:  .byte $FF           ;
Bank01_LB0E7:  .byte $D0           ;
Bank01_LB0E8:  .byte $B9           ;1/8 seconds    +               
Bank01_LB0E9:  .byte $18           ;C3     |
Bank01_LB0EA:  .byte $26           ;G3     | Repeat 16 times
Bank01_LB0EB:  .byte $18           ;C3     |
Bank01_LB0EC:  .byte $B2           ;3/8 seconds    |
Bank01_LB0ED:  .byte $18           ;C3     +
Bank01_LB0EE:  .byte $FF           ;
Bank01_LB0EF:  .byte $C2           ;
Bank01_LB0F0:  .byte $B2           ;3/8 seconds    +
Bank01_LB0F1:  .byte $1E           ;D#3        |
Bank01_LB0F2:  .byte $B9           ;1/8 seconds    |
Bank01_LB0F3:  .byte $1E           ;D#3        |
Bank01_LB0F4:  .byte $18           ;C3     |
Bank01_LB0F5:  .byte $1E           ;D#3        |
Bank01_LB0F6:  .byte $B2           ;3/8 seconds    |
Bank01_LB0F7:  .byte $1E           ;D#3        |
Bank01_LB0F8:  .byte $B9           ;1/8 seconds    |
Bank01_LB0F9:  .byte $1E           ;D#3        |
Bank01_LB0FA:  .byte $18           ;C3     | Repeat 2 times
Bank01_LB0FB:  .byte $1E           ;D#3        |
Bank01_LB0FC:  .byte $B2           ;3/8 seconds    |
Bank01_LB0FD:  .byte $1C           ;D3     |
Bank01_LB0FE:  .byte $B9           ;1/8 seconds    |
Bank01_LB0FF:  .byte $1C           ;D3     |
Bank01_LB100:  .byte $14           ;A#2        |
Bank01_LB101:  .byte $1C           ;D3     |
Bank01_LB102:  .byte $B2           ;3/8 seconds    |
Bank01_LB103:  .byte $1C           ;D3     |
Bank01_LB104:  .byte $B9           ;1/8 seconds    |
Bank01_LB105:  .byte $1C           ;D3     |
Bank01_LB106:  .byte $14           ;A#2        |
Bank01_LB107:  .byte $1C           ;D3     +
Bank01_LB108:  .byte $FF           ;
Bank01_LB109:  .byte $B2           ;3/8 seconds
Bank01_LB10A:  .byte $26           ;G3
Bank01_LB10B:  .byte $12           ;A2
Bank01_LB10C:  .byte $16           ;B2
Bank01_LB10D:  .byte $18           ;C3
Bank01_LB10E:  .byte $1C           ;D3
Bank01_LB10F:  .byte $20           ;E3
Bank01_LB110:  .byte $24           ;F#3
Bank01_LB111:  .byte $26           ;G3
Bank01_LB112:  .byte $B2           ;3/8 seconds
Bank01_LB113:  .byte $28           ;Ab3
Bank01_LB114:  .byte $B9           ;1/8 seconds
Bank01_LB115:  .byte $28           ;Ab3
Bank01_LB116:  .byte $1E           ;D#3
Bank01_LB117:  .byte $18           ;C3
Bank01_LB118:  .byte $B2           ;3/8 seconds
Bank01_LB119:  .byte $10           ;Ab2
Bank01_LB11A:  .byte $B9           ;1/8 seconds
Bank01_LB11B:  .byte $30           ;C4
Bank01_LB11C:  .byte $2C           ;A#3
Bank01_LB11D:  .byte $28           ;Ab3
Bank01_LB11E:  .byte $B2           ;3/8 seconds
Bank01_LB11F:  .byte $1E           ;D#3
Bank01_LB120:  .byte $1C           ;D3
Bank01_LB121:  .byte $18           ;C3
Bank01_LB122:  .byte $14           ;A#2
Bank01_LB123:  .byte $2A           ;A3
Bank01_LB124:  .byte $2A           ;A3
Bank01_LB125:  .byte $2A           ;A3
Bank01_LB126:  .byte $2A           ;A3
Bank01_LB127:  .byte $CC           ;
Bank01_LB128:  .byte $B9           ;1/8 seconds    + Repeat 12 times
Bank01_LB129:  .byte $2A           ;A3     +
Bank01_LB12A:  .byte $FF           ;

BrinstarNoiseIndexData_B1:
Bank01_LB12B:  .byte $E8           ;
Bank01_LB12C:  .byte $B2           ;3/8 seconds    +
Bank01_LB12D:  .byte $04           ;Drumbeat 01    |
Bank01_LB12E:  .byte $04           ;Drumbeat 01    |
Bank01_LB12F:  .byte $04           ;Drumbeat 01    | Repeat 40 times
Bank01_LB130:  .byte $B9           ;1/8 seconds    |
Bank01_LB131:  .byte $04           ;Drumbeat 01    |
Bank01_LB132:  .byte $04           ;Drumbeat 01    |
Bank01_LB133:  .byte $04           ;Drumbeat 01    +
Bank01_LB134:  .byte $FF           ;

;----------------------------[ Cramming structs wherever they will fit]-----------------------------

; CODE CAVE (~ 6 x 16 bytes)

;------------------------------------------[ Sound Engine ]------------------------------------------

.advance SoundEngineOrg

.scope
    .include "Sound_Engine_Common_1.asm"

    ;The init music table loads addresses $062B thru $0637 with the initial data needed to play the
    ;selected music.  The data for each entry in the table have the following format:
    ;.byte $xx, $xx, $xx, $xx, $xx : .word $xxxx, $xxxx, $xxxx, $xxxx.
    ;The first five bytes have the following functions:
    ;Byte 0=index to proper note length table.  Will be either #$00, #$0B or #$17.
    ;Byte 1=Repeat music byte. #$00=no repeat, any other value and the music repeats.
    ;Byte 2=Controls length counter for triangle channel.
    ;Byte 3=Volume control byte for SQ1.
    ;Byte 4=Volume control byte for SQ2.
    ;Address 0=Base address of SQ1 music data.
    ;Address 1=Base address of SQ2 music data.
    ;Address 2=Base address of triangle music data.
    ;Address 3=Base address of noise music data.

    _InitMusicTbl:

    ;Mother brain music(not used this memory page).
    _LBD31:  .byte $0B, $FF, $F5, $00, $00
    _LBD36:  .word $0100, $0300, $0500, $0000

    ;Escape music(not used this memory page).
    _LBD3E:  .byte $0B, $FF, $00, $02, $02
    _LBD43:  .word $0100, $0300, $0500, $0700

    ;Norfair music(not used this memory page).
    _LBD4B:  .byte $0B, $FF, $F0, $04, $04
    _LBD50:  .word $0100, $0300, $0500, $0700

    ;Kraid area music(not used this memory page).
    _LBD58:  .byte $00, $FF, $F0, $00, $00
    _LBD5D:  .word $0100, $0300, $0500, $0000

    ;Item room music.
    _LBD65:  .byte $0B, $FF, $03, $00, $00
    _LBD6A:  .word _ItmRmSQ1Data, _ItmRmSQ2Data, _ItmRmTriData, $0000

    ;Ridley area music(not used this memory page).
    _LBD72:  .byte $0B, $FF, $F0, $01, $01
    _LBD77:  .word $0100, $0300, $0500, $0000

    ;End game music(not used this memory page).
    _LBD7F:  .byte $17, $00, $00, $02, $01
    _LBD84:  .word $0100, $0300, $0500, $0700

    ;Intro music(not used this memory page).
    _LBD8C:  .byte $17, $00, $F0, $02, $05
    _LBD91:  .word $0100, $0300, $0500, $0700

    ;Fade in music
    _LBD99:  .byte $0B, $00, $F0, $02, $00
    _LBD9E:  .word _FadeInSQ1Data, _FadeInSQ2Data, _FadeInTriData, $0000

    ;Power up music
    _LBDA6:  .byte $00, $00, $F0, $01, $00
    _LBDAB:  .word _PwrUpSQ1Data, _PwrUpSQ2Data, _PwrUpTriData, $0000

    ;Brinstar music
    _LBDB3:  .byte $0B, $FF, $00, $02, $03
    _LBDB8:  .word BrinstarSQ1IndexData_B1, BrinstarSQ2IndexData_B1, BrinstarTriangleIndexData_B1, BrinstarNoiseIndexData_B1

    ;Tourian music
    _LBDC0:  .byte $0B, $FF, $03, $00, $00
    _LBDC5:  .word _TourianSQ1Data, _TourianSQ2Data, _TourianTriData, $0000

    .include "Sound_Engine_Common_2.asm"
.scend

; Structure #$60
Bank01_Room12RightCeiling:
    .byte $06, $1C, $08, $08, $08, $08, $0A
    .byte $06, $08, $0A, $09, $0A, $28, $28
    .byte $01, $08
    .byte $FF

;-------------------------------- Struct Pointer Table -------------------------------------------

.advance StructPointerTable_Hi

    .byte >Common_Struct_00, 	>Bank01_LAC97,     			>Bank01_LACB0,     			>Bank01_LACC9,     >Bank01_LACD0,     >Bank01_LACD7,     >Bank01_LACDB,     >Bank01_LACE6 
    .byte >Bank01_LACF3,     	>Bank01_LACFF,     			>Bank01_LAD05,     			>Bank01_LAD0A,     >Bank01_LAD1A,     >Bank01_LAD1E,     >Bank01_LAD28,     >Bank01_LAD4D 
    .byte >Bank01_LAD57,     	>Bank01_LAD6A,     			>Bank01_LAD7F,     			>Bank01_LAD8E,     >Bank01_LAD98,     >Bank01_LADA2,     >Bank01_LADAD,     >Bank01_LADBE 
    .byte >Bank01_LADE3,     	>Bank01_LADE6,     			>Bank01_LADEC,     			>Bank01_LADF9,     >Bank01_LAE09,     >Bank01_LAE13,     >Bank01_LAE18,     >Bank01_LAE2D 
    .byte >Bank01_LAE42,     	>Bank01_Room23ShortPost,    >Bank01_LAE4B,     			>Bank01_LAE5F,     >Bank01_LAE70,     >Bank01_LAE85,     >Bank01_LAE8E,     >Bank01_LAE92
    .byte >Bank01_LAEA5,     	>Bank01_Room23TallPost,     >Bank01_LAEB3,     			>Bank01_LAEBE,     >Bank01_LAEC8,     >Bank01_LAECB,     >Bank01_LAEDE,     >Bank01_LAEE1
    .byte >Bank01_LAEE4,     	>Bank01_LAEED,     			>Bank01_Struct_32, 			>Bank01_Room25LeftFloor, >Bank01_Struct_34, >Bank01_Struct_35, >Bank01_Struct_36, >Bank01_Room23LeftFloor
	.byte >Bank01_Struct_38, 	>Bank01_Struct_39, 			>Bank01_Struct_3A, 			>Bank01_Struct_3B, >Bank01_Struct_3C, >Bank01_Struct_3D, >Bank01_Struct_3E, >Bank01_Struct_3F 
    .byte >Bank01_Struct_40, 	>Bank01_Struct_41, 			>Bank01_Struct_42, 			>Bank01_Struct_43, >Bank01_Struct_44, >Bank01_Struct_45, >Bank01_Room25Ledge, >Bank01_Struct_47
    .byte >Bank01_Struct_48, 	>Bank01_Struct_49, 			>Bank01_Struct_4A, 			>Bank01_Struct_4B, >Bank01_Struct_4C, >Bank01_Struct_4D, >Bank01_Struct_4E, >Bank01_Struct_4F 
	.byte >Bank01_Struct_50,	>Bank01_Struct_51, 			>Bank01_Struct_52, 			>Bank01_Struct_53, >Bank01_Struct_54, >Bank01_Struct_55, >Bank01_Struct_56, >Bank01_Struct_57
	.byte >Bank01_Struct_58,	>Bank01_Room25ShortPost,	>Bank01_Room23RightFloor, 	>Bank01_Room25Ceiling, >Bank01_Room26Rock, >Bank01_Room25LowerRock, >Bank01_Room25UpperRock, >Bank01_Room25RightFloor
    .byte >Bank01_Room12RightCeiling 

.advance StructPointerTable_Lo

    .byte <Common_Struct_00, 	<Bank01_LAC97,     			<Bank01_LACB0,     			<Bank01_LACC9,     <Bank01_LACD0,     <Bank01_LACD7,     <Bank01_LACDB,     <Bank01_LACE6 
    .byte <Bank01_LACF3,     	<Bank01_LACFF,     			<Bank01_LAD05,     			<Bank01_LAD0A,     <Bank01_LAD1A,     <Bank01_LAD1E,     <Bank01_LAD28,     <Bank01_LAD4D 
    .byte <Bank01_LAD57,     	<Bank01_LAD6A,     			<Bank01_LAD7F,     			<Bank01_LAD8E,     <Bank01_LAD98,     <Bank01_LADA2,     <Bank01_LADAD,     <Bank01_LADBE 
    .byte <Bank01_LADE3,     	<Bank01_LADE6,     			<Bank01_LADEC,     			<Bank01_LADF9,     <Bank01_LAE09,     <Bank01_LAE13,     <Bank01_LAE18,     <Bank01_LAE2D 
    .byte <Bank01_LAE42,     	<Bank01_Room23ShortPost,    <Bank01_LAE4B,     			<Bank01_LAE5F,     <Bank01_LAE70,     <Bank01_LAE85,     <Bank01_LAE8E,     <Bank01_LAE92
    .byte <Bank01_LAEA5,     	<Bank01_Room23TallPost,     <Bank01_LAEB3,     			<Bank01_LAEBE,     <Bank01_LAEC8,     <Bank01_LAECB,     <Bank01_LAEDE,     <Bank01_LAEE1
    .byte <Bank01_LAEE4,     	<Bank01_LAEED,     			<Bank01_Struct_32, 			<Bank01_Room25LeftFloor, <Bank01_Struct_34, <Bank01_Struct_35, <Bank01_Struct_36, <Bank01_Room23LeftFloor
	.byte <Bank01_Struct_38, 	<Bank01_Struct_39, 			<Bank01_Struct_3A, 			<Bank01_Struct_3B, <Bank01_Struct_3C, <Bank01_Struct_3D, <Bank01_Struct_3E, <Bank01_Struct_3F 
    .byte <Bank01_Struct_40, 	<Bank01_Struct_41, 			<Bank01_Struct_42, 			<Bank01_Struct_43, <Bank01_Struct_44, <Bank01_Struct_45, <Bank01_Room25Ledge, <Bank01_Struct_47
    .byte <Bank01_Struct_48, 	<Bank01_Struct_49, 			<Bank01_Struct_4A, 			<Bank01_Struct_4B, <Bank01_Struct_4C, <Bank01_Struct_4D, <Bank01_Struct_4E, <Bank01_Struct_4F 
	.byte <Bank01_Struct_50,	<Bank01_Struct_51, 			<Bank01_Struct_52, 			<Bank01_Struct_53, <Bank01_Struct_54, <Bank01_Struct_55, <Bank01_Struct_56, <Bank01_Struct_57
	.byte <Bank01_Struct_58,	<Bank01_Room25ShortPost, 	<Bank01_Room23RightFloor, 	<Bank01_Room25Ceiling, <Bank01_Room26Rock, <Bank01_Room25LowerRock, <Bank01_Room25UpperRock, <Bank01_Room25RightFloor
	.byte <Bank01_Room12RightCeiling 

;----------------------------------------------------------------------------------------------------

RESET_Bank01:
Bank01_LBFB0:  SEI                     ;Disables interrupt.
Bank01_LBFB1:  CLD                     ;Sets processor to binary mode.
Bank01_LBFB2:  LDX #$00                ;
Bank01_LBFB4:  STX PPUControl0         ;Clear PPU control registers.
Bank01_LBFB7:  STX PPUControl1         ;
Bank01_LBFBA:* LDA PPUStatus           ;
Bank01_LBFBD:  BPL -                   ;Wait for VBlank.
Bank01_LBFBF:* LDA PPUStatus           ;
Bank01_LBFC2:  BPL -                   ;
Bank01_LBFC4:  ORA #$FF                ;
Bank01_LBFC6:  STA MMC1Reg0            ;Reset MMC1 chip.
Bank01_LBFC9:  STA MMC1Reg1            ;(MSB is set).
Bank01_LBFCC:  STA MMC1Reg2            ;
Bank01_LBFCF:  STA MMC1Reg3            ;
Bank01_LBFD2:  JMP Startup             ;($C01A)Does preliminry housekeeping.

;----------------------------------------------------------------------------------------------------

.advance InterruptVectors

;Interrupt vectors.
.word NMI                      ;($C0D9)NMI vector.
.word RESET_Bank01             ;($FFB0)Reset vector.
.word RESET_Bank01             ;($FFB0)IRQ vector.