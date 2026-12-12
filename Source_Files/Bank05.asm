;Ridley hideout bank.

.include "Game_Start_Common.asm"

;------------------------------------------[ Graphics data ]-----------------------------------------

;Misc. tile patterns.
GFXMiscObjects1:
Bank05_L8D60:  .byte $73, $FD, $3B, $A0, $C0, $E0, $60, $80, $00, $00, $00, $1F, $10, $17, $14, $14
Bank05_L8D70:  .byte $E8, $9C, $7C, $1C, $44, $58, $5C, $5C, $00, $04, $0C, $FC, $24, $B8, $BC, $BC
Bank05_L8D80:  .byte $E0, $E7, $A0, $2F, $73, $7C, $00, $00, $17, $10, $1F, $0F, $33, $7C, $00, $00
Bank05_L8D90:  .byte $58, $D4, $14, $DC, $EC, $D8, $00, $00, $B8, $34, $F4, $DC, $EC, $D8, $00, $00
Bank05_L8DA0:  .byte $41, $41, $77, $14, $14, $14, $14, $14, $1D, $01, $7F, $0C, $0C, $0C, $0C, $0C
Bank05_L8DB0:  .byte $14, $14, $14, $14, $14, $7F, $41, $41, $0C, $0C, $0C, $0C, $0C, $01, $01, $1D
Bank05_L8DC0:  .byte $7F, $7F, $7F, $3E, $3E, $3E, $3C, $1C, $03, $03, $07, $06, $06, $06, $04, $04
Bank05_L8DD0:  .byte $7E, $7E, $7E, $7C, $7C, $3C, $38, $38, $06, $06, $0E, $0C, $0C, $0C, $08, $08
Bank05_L8DE0:  .byte $1C, $1C, $1C, $08, $08, $08, $08, $08, $04, $04, $04, $00, $00, $00, $00, $00
Bank05_L8DF0:  .byte $38, $10, $10, $10, $00, $00, $00, $00, $08, $00, $00, $00, $00, $00, $00, $00
Bank05_L8E00:  .byte $7E, $7E, $7E, $3E, $3E, $3C, $1C, $1C, $60, $60, $70, $30, $30, $30, $10, $10
Bank05_L8E10:  .byte $FE, $FE, $FE, $7C, $7C, $7C, $3C, $38, $C0, $C0, $E0, $60, $60, $60, $20, $20
Bank05_L8E20:  .byte $1C, $08, $08, $08, $00, $00, $00, $00, $10, $00, $00, $00, $00, $00, $00, $00
Bank05_L8E30:  .byte $38, $38, $38, $10, $10, $10, $10, $10, $20, $20, $20, $00, $00, $00, $00, $00
Bank05_L8E40:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L8E50:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L8E60:  .byte $00, $01, $03, $00, $0F, $03, $1F, $21, $00, $01, $01, $00, $01, $03, $07, $01
Bank05_L8E70:  .byte $7F, $FF, $F0, $D7, $8F, $DC, $98, $F8, $7F, $9F, $70, $D0, $83, $C4, $88, $E8
Bank05_L8E80:  .byte $80, $F0, $78, $BC, $FC, $7E, $6E, $4C, $80, $F0, $78, $3C, $BC, $7E, $6E, $4C
Bank05_L8E90:  .byte $3C, $3C, $3A, $7B, $77, $6F, $69, $3C, $3C, $2C, $2A, $5B, $51, $47, $61, $1C
Bank05_L8EA0:  .byte $D1, $89, $07, $C6, $20, $1C, $87, $00, $C1, $81, $07, $C6, $00, $00, $80, $00
Bank05_L8EB0:  .byte $F6, $02, $08, $1C, $1E, $1E, $07, $07, $F6, $22, $60, $C0, $98, $9C, $44, $26
Bank05_L8EC0:  .byte $70, $70, $0C, $32, $20, $1C, $10, $06, $30, $30, $0C, $12, $20, $0C, $10, $02
Bank05_L8ED0:  .byte $1C, $7E, $78, $F3, $F1, $E1, $C2, $73, $1C, $66, $58, $B3, $B1, $A1, $C2, $73
Bank05_L8EE0:  .byte $03, $03, $03, $01, $B1, $18, $0C, $CC, $12, $12, $22, $00, $90, $08, $04, $44
Bank05_L8EF0:  .byte $00, $07, $00, $03, $00, $01, $03, $0F, $00, $03, $00, $01, $00, $00, $01, $03
Bank05_L8F00:  .byte $01, $48, $46, $30, $1E, $C0, $81, $67, $01, $48, $46, $30, $1E, $C0, $80, $61
Bank05_L8F10:  .byte $E6, $F0, $31, $0B, $83, $00, $EF, $C9, $A2, $C0, $30, $08, $81, $00, $20, $C1
Bank05_L8F20:  .byte $02, $03, $77, $89, $BE, $2C, $00, $80, $00, $01, $77, $81, $8E, $0C, $00, $00
Bank05_L8F30:  .byte $0F, $02, $1F, $02, $0F, $1B, $11, $F0, $07, $02, $0F, $02, $07, $0B, $11, $D0
Bank05_L8F40:  .byte $1F, $3C, $70, $61, $07, $5E, $19, $7E, $07, $1C, $30, $20, $01, $46, $19, $7E
Bank05_L8F50:  .byte $26, $7E, $58, $D2, $23, $C1, $00, $00, $20, $22, $10, $52, $23, $C1, $00, $00
Bank05_L8F60:  .byte $00, $40, $70, $18, $C8, $ED, $F7, $3D, $00, $00, $40, $10, $00, $C9, $E1, $3D
Bank05_L8F70:  .byte $18, $70, $F0, $80, $00, $00, $00, $00, $10, $10, $F0, $80, $00, $00, $00, $00
Bank05_L8F80:  .byte $00, $00, $00, $70, $FC, $DE, $02, $E2, $00, $00, $00, $00, $70, $1E, $02, $C0
Bank05_L8F90:  .byte $45, $D7, $FF, $FF, $FD, $FF, $BF, $FB, $00, $00, $00, $00, $02, $00, $40, $04
Bank05_L8FA0:  .byte $FF, $BB, $FF, $FF, $EF, $FF, $7F, $FD, $00, $44, $00, $00, $10, $00, $80, $02
Bank05_L8FB0:  .byte $12, $12, $12, $12, $12, $12, $12, $12, $1D, $1D, $1D, $1D, $1D, $1D, $1D, $1D
Bank05_L8FC0:  .byte $58, $58, $58, $58, $58, $58, $58, $58, $F8, $F8, $F8, $F8, $F8, $F8, $F8, $F8
Bank05_L8FD0:  .byte $00, $00, $7F, $80, $80, $FF, $7F, $00, $00, $7F, $80, $7F, $FF, $FF, $7F, $00
Bank05_L8FE0:  .byte $00, $00, $FC, $01, $03, $FF, $FE, $00, $00, $FE, $03, $FF, $FF, $FF, $FE, $00
Bank05_L8FF0:  .byte $00, $00, $00, $00, $00, $FF, $00, $00, $FF, $FF, $FF, $FF, $FF, $00, $FF, $FF
Bank05_L9000:  .byte $FF, $00, $FF, $FF, $FF, $FF, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $00, $00
Bank05_L9010:  .byte $00, $00, $10, $00, $09, $10, $0A, $25, $00, $00, $10, $00, $09, $10, $0A, $25
Bank05_L9020:  .byte $00, $00, $00, $90, $68, $90, $F4, $BA, $00, $00, $00, $90, $68, $90, $74, $AA
Bank05_L9030:  .byte $0A, $07, $2B, $15, $02, $21, $04, $00, $0A, $07, $2B, $15, $02, $21, $04, $00
Bank05_L9040:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L9050:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L9060:  .byte $FC, $B4, $6A, $C8, $22, $28, $00, $00, $FC, $B4, $6A, $C8, $22, $28, $00, $00
Bank05_L9070:  .byte $22, $76, $FF, $FF, $FF, $7F, $FF, $7E, $00, $76, $F7, $7F, $DB, $7F, $FF, $5E
Bank05_L9080:  .byte $90, $60, $E0, $D0, $F0, $AC, $D0, $F8, $90, $40, $E0, $D0, $F0, $AC, $D0, $F8
Bank05_L9090:  .byte $FF, $EE, $BD, $7B, $3E, $50, $00, $00, $FF, $EE, $BD, $7B, $3E, $50, $00, $00
Bank05_L90A0:  .byte $E4, $40, $A8, $40, $40, $00, $00, $00, $E4, $40, $A8, $40, $40, $00, $00, $00
Bank05_L90B0:  .byte $3F, $C0, $80, $80, $00, $00, $FF, $80, $00, $3F, $7F, $7F, $00, $00, $00, $7F
Bank05_L90C0:  .byte $FC, $00, $00, $00, $00, $1C, $90, $20, $00, $FC, $FC, $FC, $00, $00, $0C, $9C
Bank05_L90D0:  .byte $80, $80, $00, $F0, $80, $80, $00, $00, $7F, $7F, $00, $00, $7F, $7F, $00, $00
Bank05_L90E0:  .byte $20, $20, $00, $3C, $40, $40, $00, $00, $9C, $1C, $00, $00, $BC, $BC, $00, $00
Bank05_L90F0:  .byte $10, $10, $10, $00, $08, $08, $08, $08, $6F, $6F, $6F, $00, $17, $17, $17, $17
Bank05_L9100:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $00, $FF, $FF, $FF, $FF
Bank05_L9110:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $E6, $E6, $E6, $00, $C8, $C8, $C8, $C8
Bank05_L9120:  .byte $7E, $FF, $C0, $C0, $C0, $CF, $C0, $4F, $00, $00, $3F, $2F, $3F, $30, $38, $30
Bank05_L9130:  .byte $7E, $FF, $03, $03, $03, $F3, $03, $F2, $00, $01, $FF, $F7, $FF, $FF, $0F, $FE
Bank05_L9140:  .byte $40, $CF, $C0, $C0, $C0, $C0, $FF, $7E, $38, $30, $38, $3F, $2F, $3F, $7F, $7E
Bank05_L9150:  .byte $02, $F3, $03, $03, $03, $03, $FF, $7E, $0E, $FF, $0F, $FF, $F7, $FF, $FF, $7E
Bank05_L9160:  .byte $73, $F9, $FF, $7F, $3F, $BF, $FF, $FF, $00, $79, $40, $5F, $10, $17, $54, $55
Bank05_L9170:  .byte $CC, $DC, $FC, $F4, $F0, $D4, $D4, $54, $00, $DC, $04, $F4, $10, $D4, $54, $54
Bank05_L9180:  .byte $FC, $FF, $B0, $7F, $C0, $F7, $00, $00, $54, $57, $10, $5F, $40, $77, $00, $00
Bank05_L9190:  .byte $50, $D4, $14, $F4, $04, $CC, $00, $00, $50, $94, $14, $E4, $04, $C8, $00, $00
Bank05_L91A0:  .byte $FE, $82, $92, $AA, $92, $82, $FE, $00, $00, $7E, $46, $5E, $56, $7E, $FE, $00

;Game over, Japaneese font tile patterns.
GFXGameOverJapaneseFont:

;----------------------------------------------------------------------------------------------------

.scope

.advance PalPntrTbl_Hi

    .byte >_Palette00         ;($A0EB)
    .byte >_Palette01         ;($A10F)
    .byte >_Palette02         ;($A11B)
    .byte >_Palette03         ;($A115)
    .byte >_Palette04         ;($A121)
    .byte >_Palette05         ;($A127)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette06         ;($A13B)
    .byte >_Palette07         ;($A142)
    .byte >_Palette08         ;($A149)
    .byte >_Palette09         ;($A150)
    .byte >_Palette0A         ;($A157)
    .byte >_Palette0B         ;($A15F)
    .byte >_Palette0C         ;($A167)
    .byte >_Palette0D         ;($A16F)
    .byte >_Palette0E         ;($A177)

.advance PalPntrTbl_Lo

    .byte <_Palette00         ;($A0EB)
    .byte <_Palette01         ;($A10F)
    .byte <_Palette02         ;($A11B)
    .byte <_Palette03         ;($A115)
    .byte <_Palette04         ;($A121)
    .byte <_Palette05         ;($A127)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette06         ;($A13B)
    .byte <_Palette07         ;($A142)
    .byte <_Palette08         ;($A149)
    .byte <_Palette09         ;($A150)
    .byte <_Palette0A         ;($A157)5
    .byte <_Palette0B         ;($A15F)
    .byte <_Palette0C         ;($A167)
    .byte <_Palette0D         ;($A16F)
    .byte <_Palette0E         ;($A177)

.advance SpecItmsTblPtr

Bank05_L9598:  .word _SpecItmsTbl       ;($A20D)Beginning of special items table.

.advance AreaMusicFlag
Bank05_L95CD:  .byte $80           ;Ridley hideout music init flag.

.advance AreaEnemyDmg_LowByte
Bank05_L95CE:  .byte $40           ;Base damage caused by area enemies to lower health byte.
.advance AreaEnemyDmg_HiByte
Bank05_L95CF:  .byte $02           ;Base damage caused by area enemies to upper health byte.

.advance MusicTriggerRoomTbl
;Special room numbers(used to start item room music).
Bank05_L95D0:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF

.advance StartingMapX
Bank05_L95D7:  .byte $19            ;Samus start x coord on world map.
.advance StartingMapY
Bank05_L95D8:  .byte $18            ;Samus start y coord on world map.

.advance StartingPalette
Bank05_L95DA:  .byte $06
Bank05_L95DB:  .byte $00, $03       ; unused ?

.advance $95DD
Bank01_L95DD:  .byte $58
Bank01_L95DE:  .byte $44, $4A       ; unused ?

.advance $95E0                      ; used in Bank07
Bank01_L95E0:  .byte $48, $4A, $4A, $36 

.advance MemuByte
    .byte $25

.advance HandleBankEnemies
Bank05_L95E5:  LDA EnDataIndex,X
Bank05_L95E8:  JSR ChooseRoutine

Bank05_L95EB:  .word $98D7
Bank05_L95ED:  .word $990C
Bank05_L95EF:  .word $9847
Bank05_L95F1:  .word $9862
Bank05_L95F3:  .word $982A
Bank05_L95F5:  .word $982A
Bank05_L95F7:  .word $9967
Bank05_L95F9:  .word $9867
Bank05_L95FB:  .word $982A
Bank05_L95FD:  .word $9A13
Bank05_L95FF:  .word $9A4A
Bank05_L9601:  .word $982A
Bank05_L9603:  .word $9B03
Bank05_L9605:  .word $982A
Bank05_L9607:  .word $9B16
Bank05_L9609:  .word $982A

.advance $960B
Bank05_L960B:  .byte $23, $23, $23, $23, $3A, $3A, $3C, $3C, $00, $00, $00, $00, $56, $56, $65, $63

Bank05_L961B:  .byte $00, $00, $11, $11, $13, $18, $28, $28, $32, $32, $34, $34, $00, $00, $00, $00

.advance EnemyHitPointTbl
Bank05_L962B:  .byte $08, $08, $08, $08, $01, $01, $02, $01, $01, $8C, $FF, $FF, $08, $06, $FF, $00

Bank05_L963B:  .byte $1D, $1D, $1D, $1D, $3E, $3E, $44, $44, $00, $00, $00, $00, $4A, $4A, $69, $67

Bank05_L964B:  .byte $00, $00, $05, $08, $13, $18, $1D, $1D, $2D, $28, $34, $34, $00, $00, $00, $00

.advance $965B
Bank05_L965B:  .byte $20, $20, $20, $20, $3E, $3E, $44, $44, $00, $00, $00, $00, $4A, $4A, $60, $5D

Bank05_L966B:  .byte $00, $00, $05, $08, $13, $18, $1D, $1D, $2D, $28, $34, $34, $00, $00, $00, $00

.advance $967B
Bank05_L967B:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $00, $00, $00, $82, $00, $00, $00

.advance $968B
Bank05_L968B:  .byte $89, $89, $89, $89, $00, $00, $04, $80, $80, $81, $00, $00, $05, $89, $00, $00

Bank05_L969B:  .byte $01, $01, $01, $01, $01, $01, $01, $01, $28, $10, $00, $00, $00, $01, $00, $00

Bank05_L96AB:  .byte $05, $05, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $86, $00, $00

Bank05_L96BB:  .byte $10, $01, $03, $03, $10, $10, $01, $08, $09, $10, $01, $10, $01, $20, $00, $00

Bank05_L96CB:  .byte $18, $1A, $00, $03, $00, $00, $08, $08, $00, $0A, $0C, $0F, $14, $16, $18, $00

.advance $96DB
Bank05_L96DB:  .word $97ED, $97ED, $97ED, $97ED, $97ED, $97F0, $97F3, $97F3
Bank05_L96EB:  .word $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3
Bank05_L96FB:  .word $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3
Bank05_L970B:  .word $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3, $97F3
Bank05_L971B:  .word $97F3, $97F3, $97F3, $97F3

Bank05_L9723:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $80, $00, $00, $7F, $7F, $81, $81
Bank05_L9733:  .byte $00, $00, $E0, $16, $15, $7F, $7F, $7F, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L9743:  .byte $00, $00, $00, $00, $C8, $00, $00, $00, $00, $00, $08, $20, $00, $00, $00, $00
Bank05_L9753:  .byte $0C, $0C, $02, $01, $F6, $FC, $0A, $04, $01, $FC, $06, $FE, $FE, $FA, $F9, $F9
Bank05_L9763:  .byte $FD, $00, $00, $00, $00, $02, $01, $01, $02, $02, $02, $02, $06, $00, $01, $01
Bank05_L9773:  .byte $01, $00, $00, $00, $03, $00, $00, $00

.advance $977B
Bank05_L977B:  .byte $4C, $4C, $64, $6C, $00, $00, $00, $40, $00, $64, $44, $44, $40, $00, $00, $00

Bank05_L978B:  .byte $00, $00, $00, $00, $34, $34, $44, $4A, $00, $00, $00, $00, $00, $00, $00, $00
Bank05_L979B:  .byte $08, $F8, $00, $00, $00, $00, $08, $F8, $00, $00, $00, $F8

.advance $97A7
Bank05_L97A7:  .word Bank05_L97FD, Bank05_L97FD, Bank05_L980C, Bank05_L981B 

.advance TileFramePtrTbl_Hi
Bank05_L97AF:  .byte >Bank05_L9B49, >Bank05_L9B4E, >Bank05_L9B53, >Bank05_L9B58, >Bank05_L9B5D,      >Bank05_L9B62,      >Bank05_L9B67,      >Bank05_L9B6C
Bank05_L97B7:  .byte >Bank05_L9B71, >Bank05_L9B76, >Bank05_L9B7B, >Bank05_L9B80, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl
Bank05_L97BF:  .byte >EnemyAnimIndexTbl

.advance TileFramePtrTbl_Lo
Bank05_L97C0:  .byte <Bank05_L9B49, <Bank05_L9B4E, <Bank05_L9B53, <Bank05_L9B58, <Bank05_L9B5D,      <Bank05_L9B62,      <Bank05_L9B67,      <Bank05_L9B6C
Bank05_L97C8:  .byte <Bank05_L9B71, <Bank05_L9B76, <Bank05_L9B7B, <Bank05_L9B80, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl
Bank05_L97D0:  .byte <EnemyAnimIndexTbl

Bank05_L97D1:  .byte $01, $04, $05, $01, $06, $07, $00, $02, $00, $09, $00, $0D, $01, $0E, $0F, $03
Bank05_L97E1:  .byte $00, $01, $02, $03, $00, $10, $00, $11, $00, $00, $00, $01

Bank05_L97ED:  .byte $01, $03, $FF

Bank05_L97F0:  .byte $01, $0B, $FF

Bank05_L97F3:  .byte $14, $90, $0A, $00, $FD, $30, $00, $14, $10, $FA

Bank05_L97FD:  .byte $09, $C2, $08, $A2, $07, $92, $07, $12, $08, $22, $09, $42, $50, $72, $FF

Bank05_L980C:  .byte $07, $C2, $06, $A2, $05, $92, $05, $12, $06, $22, $07, $42, $50, $72, $FF

Bank05_L981B:  .byte $05, $C2, $04, $A2, $03, $92, $03, $12, $04, $22, $05, $42, $50, $72, $FF

Bank05_L982A:  LDA #$00
Bank05_L982C:  STA $6AF4,X
Bank05_L982F:  RTS

Bank05_L9830:  LDA $81
Bank05_L9832:  CMP #$01
Bank05_L9834:  BEQ $983F
Bank05_L9836:  CMP #$03
Bank05_L9838:  BEQ $9844
Bank05_L983A:  LDA $00
Bank05_L983C:  JMP StartUpdateEnemyAnimation
Bank05_L983F:  LDA $01
Bank05_L9841:  JSR UpdateEnemyAnim
Bank05_L9844:  JMP Start_Special_Attrs
Bank05_L9847:  LDA #$42
Bank05_L9849:  STA $85
Bank05_L984B:  STA $86
Bank05_L984D:  LDA $6AF4,X
Bank05_L9850:  CMP #$03
Bank05_L9852:  BEQ $9857
Bank05_L9854:  JSR Bank07_LFB88
Bank05_L9857:  LDA #$06
Bank05_L9859:  STA $00
Bank05_L985B:  LDA #$08
Bank05_L985D:  STA $01
Bank05_L985F:  JMP $9830
Bank05_L9862:  LDA #$48
Bank05_L9864:  JMP $9849
Bank05_L9867:  LDA $6AF4,X
Bank05_L986A:  CMP #$02
Bank05_L986C:  BNE $98A6
Bank05_L986E:  LDA $0403,X
Bank05_L9871:  BNE $98A6
Bank05_L9873:  LDA $6AFE,X
Bank05_L9876:  BNE $988A
Bank05_L9878:  LDA SamusObjectY
               nop 
Bank05_L987B:  SEC 
Bank05_L987C:  SBC $0400,X
Bank05_L987F:  CMP #$40
Bank05_L9881:  BCS $98A6
Bank05_L9883:  LDA #$7F
Bank05_L9885:  STA $6AFE,X
Bank05_L9888:  BNE $98A6

Bank05_L988A:  LDA $0402,X
Bank05_L988D:  BMI $98A6
Bank05_L988F:  LDA #$00
Bank05_L9891:  STA $0402,X
Bank05_L9894:  STA $0406,X
Bank05_L9897:  STA $6AFE,X
Bank05_L989A:  LDA $0405,X
Bank05_L989D:  AND #$01
Bank05_L989F:  TAY 
Bank05_L98A0:  LDA $98D5,Y
Bank05_L98A3:  STA $0403,X
Bank05_L98A6:  LDA $0405,X
Bank05_L98A9:  ASL 
Bank05_L98AA:  BMI $98CA
Bank05_L98AC:  LDA $6AF4,X
Bank05_L98AF:  CMP #$02
Bank05_L98B1:  BNE $98CA
Bank05_L98B3:  JSR ComeBackAndNameThisLater_5
Bank05_L98B6:  PHA 
Bank05_L98B7:  JSR Common_Collision_Func
Bank05_L98BA:  STA $05
Bank05_L98BC:  PLA 
Bank05_L98BD:  STA $04
Bank05_L98BF:  JSR $9AE1
Bank05_L98C2:  JSR UpdateObjectLocation
Bank05_L98C5:  BCC $98CF
Bank05_L98C7:  JSR $9AF1
Bank05_L98CA:  LDA #$03
Bank05_L98CC:  JMP StartUpdateEnemyAnimation_2
Bank05_L98CF:  LDA #$00
Bank05_L98D1:  STA $6AF4,X
Bank05_L98D4:  RTS

Bank05_L98D5:  PHP 
Bank05_L98D6:  SED

Bank05_L98D7:  LDA #$03
Bank05_L98D9:  STA $00
Bank05_L98DB:  LDA #$08
Bank05_L98DD:  STA $01
Bank05_L98DF:  LDA $6AF4,X
Bank05_L98E2:  CMP #$01
Bank05_L98E4:  BNE $98F2
Bank05_L98E6:  LDA $0405,X
Bank05_L98E9:  AND #$10
Bank05_L98EB:  BEQ $98F2
Bank05_L98ED:  LDA #$01
Bank05_L98EF:  JSR $9958
Bank05_L98F2:  JSR $98F8
Bank05_L98F5:  JMP $9830
Bank05_L98F8:  LDA $6AF4,X
Bank05_L98FB:  CMP #$02
Bank05_L98FD:  BNE $990B
Bank05_L98FF:  LDA #$20
Bank05_L9901:  LDY $0402,X
Bank05_L9904:  BPL $9908
Bank05_L9906:  LDA #$1D
Bank05_L9908:  STA $6AF9,X
Bank05_L990B:  RTS

Bank05_L990C:  LDA $81
Bank05_L990E:  CMP #$01
Bank05_L9910:  BEQ $9922
Bank05_L9912:  CMP #$03
Bank05_L9914:  BEQ $9955
Bank05_L9916:  LDA $6AF4,X
Bank05_L9919:  CMP #$01
Bank05_L991B:  BNE $9927
Bank05_L991D:  LDA #$00
Bank05_L991F:  JSR $9958
Bank05_L9922:  LDA #$08
Bank05_L9924:  JMP StartUpdateEnemyAnimation_2
Bank05_L9927:  LDA #$80
Bank05_L9929:  STA $6AFE,X
Bank05_L992C:  LDA $0402,X
Bank05_L992F:  BMI $994D
Bank05_L9931:  LDA $0405,X
Bank05_L9934:  AND #$10
Bank05_L9936:  BEQ $994D
Bank05_L9938:  LDA $0400,X
Bank05_L993B:  SEC 
Bank05_L993C:  SBC SamusObjectY
               nop 
Bank05_L993F:  BPL $9944
Bank05_L9941:  JSR TwosCompliment
Bank05_L9944:  CMP #$10
Bank05_L9946:  BCS $994D
Bank05_L9948:  LDA #$00
Bank05_L994A:  STA $6AFE,X
Bank05_L994D:  JSR $98F8
Bank05_L9950:  LDA #$03
Bank05_L9952:  JMP StartUpdateEnemyAnimation
Bank05_L9955:  JMP Start_Special_Attrs
Bank05_L9958:  STA EnDataIndex,X
Bank05_L995B:  LDA $040B,X
Bank05_L995E:  PHA 
Bank05_L995F:  JSR SetEnemyInitialHitpoints
Bank05_L9962:  PLA 
Bank05_L9963:  STA $040B,X
Bank05_L9966:  RTS

Bank05_L9967:  JSR DoSomethingToFrameCount
Bank05_L996A:  AND #$03
Bank05_L996C:  BEQ $99A2
Bank05_L996E:  LDA $81
Bank05_L9970:  CMP #$01
Bank05_L9972:  BEQ $99AA
Bank05_L9974:  CMP #$03
Bank05_L9976:  BEQ $99A7
Bank05_L9978:  LDA $6AF4,X
Bank05_L997B:  CMP #$03
Bank05_L997D:  BEQ $99A2
Bank05_L997F:  LDA $040A,X
Bank05_L9982:  AND #$03
Bank05_L9984:  CMP #$01
Bank05_L9986:  BNE $9999
Bank05_L9988:  LDY $0400,X
Bank05_L998B:  CPY #$EB
Bank05_L998D:  BNE $9999
Bank05_L998F:  JSR $99DB
Bank05_L9992:  LDA #$03
Bank05_L9994:  STA $040A,X
Bank05_L9997:  BNE $999F
Bank05_L9999:  JSR $9A00
Bank05_L999C:  JSR $99C6
Bank05_L999F:  JSR $99E4
Bank05_L99A2:  LDA #$03
Bank05_L99A4:  JSR UpdateEnemyAnim
Bank05_L99A7:  JMP Start_Special_Attrs
Bank05_L99AA:  JMP StartUpdateEnemyAnimation_2
Bank05_L99AD:  LDA $0405,X
Bank05_L99B0:  LSR 
Bank05_L99B1:  LDA $040A,X
Bank05_L99B4:  AND #$03
Bank05_L99B6:  ROL 
Bank05_L99B7:  TAY 
Bank05_L99B8:  LDA $99BE,Y
Bank05_L99BB:  JMP SetAnimationIndex

Bank05_L99BE:  .byte $4A, $4A, $53, $4D, $50, $50, $4D, $53

Bank05_L99C6:  LDX $4B
Bank05_L99C8:  BCS $99E3
Bank05_L99CA:  LDA $00
Bank05_L99CC:  BNE $99DB
Bank05_L99CE:  LDY $040A,X
Bank05_L99D1:  DEY 
Bank05_L99D2:  TYA 
Bank05_L99D3:  AND #$03
Bank05_L99D5:  STA $040A,X
Bank05_L99D8:  JMP $99AD
Bank05_L99DB:  LDA $0405,X
Bank05_L99DE:  EOR #$01
Bank05_L99E0:  STA $0405,X
Bank05_L99E3:  RTS

Bank05_L99E4:  JSR $99F8
Bank05_L99E7:  JSR $9A00
Bank05_L99EA:  LDX $4B
Bank05_L99EC:  BCC $99F7
Bank05_L99EE:  JSR $99F8
Bank05_L99F1:  STA $040A,X
Bank05_L99F4:  JSR $99AD
Bank05_L99F7:  RTS

Bank05_L99F8:  LDY $040A,X
Bank05_L99FB:  INY 
Bank05_L99FC:  TYA 
Bank05_L99FD:  AND #$03
Bank05_L99FF:  RTS

Bank05_L9A00:  LDY $0405,X
Bank05_L9A03:  STY $00
Bank05_L9A05:  LSR $00
Bank05_L9A07:  ROL 
;Bank05_L9A08:  ASL 
Bank05_L9A09:  TAY 
Bank05_L9A0A:  LDA Bank_Enemy_Dispatch_Tbl_Hi,Y
Bank05_L9A0D:  PHA 
Bank05_L9A0E:  LDA Bank_Enemy_Dispatch_Tbl_Lo,Y
Bank05_L9A11:  PHA 
Bank05_L9A12:  RTS
               nop

Bank05_L9A13:  LDA $6AF4,X
Bank05_L9A16:  CMP #$03
Bank05_L9A18:  BCC $9A33
Bank05_L9A1A:  BEQ $9A20
Bank05_L9A1C:  CMP #$05
Bank05_L9A1E:  BNE $9A41
Bank05_L9A20:  LDA #$00
Bank05_L9A22:  STA $6B04
Bank05_L9A25:  STA $6B14
Bank05_L9A28:  STA $6B24
Bank05_L9A2B:  STA $6B34
Bank05_L9A2E:  STA $6B44
Bank05_L9A31:  BEQ $9A41
Bank05_L9A33:  LDA #$0B
Bank05_L9A35:  STA $85
Bank05_L9A37:  LDA #$0E
Bank05_L9A39:  STA $86
Bank05_L9A3B:  JSR Bank07_LFB88
Bank05_L9A3E:  JSR $9A79
Bank05_L9A41:  LDA #$03
Bank05_L9A43:  STA $00
Bank05_L9A45:  STA $01
Bank05_L9A47:  JMP $9830
Bank05_L9A4A:  LDA $0405,X
Bank05_L9A4D:  PHA 
Bank05_L9A4E:  LDA #$02
Bank05_L9A50:  STA $00
Bank05_L9A52:  STA $01
Bank05_L9A54:  JSR $9830
Bank05_L9A57:  PLA 
Bank05_L9A58:  LDX $4B
Bank05_L9A5A:  EOR $0405,X
Bank05_L9A5D:  LSR 
Bank05_L9A5E:  BCS $9A73
Bank05_L9A60:  LDA $0405,X
Bank05_L9A63:  LSR 
Bank05_L9A64:  BCS $9A78
Bank05_L9A66:  LDA $0401,X
Bank05_L9A69:  SEC 
Bank05_L9A6A:  SBC SamusObjectX
               nop 
Bank05_L9A6D:  BCC $9A78
Bank05_L9A6F:  CMP #$20
Bank05_L9A71:  BCC $9A78
Bank05_L9A73:  LDA #$00
Bank05_L9A75:  STA $6AF4,X
Bank05_L9A78:  RTS

Bank05_L9A79:  LDY $80
Bank05_L9A7B:  BNE $9A7F
Bank05_L9A7D:  LDY #$60
Bank05_L9A7F:  LDA $2D
Bank05_L9A81:  AND #$02
Bank05_L9A83:  BNE $9AA9
Bank05_L9A85:  DEY 
Bank05_L9A86:  STY $80
Bank05_L9A88:  TYA 
Bank05_L9A89:  ASL 
Bank05_L9A8A:  BMI $9AA9
Bank05_L9A8C:  AND #$0F
Bank05_L9A8E:  CMP #$0A
Bank05_L9A90:  BNE $9AA9
Bank05_L9A92:  LDX #$50
Bank05_L9A94:  LDA $6AF4,X
Bank05_L9A97:  BEQ $9AAA
Bank05_L9A99:  LDA $0405,X
Bank05_L9A9C:  AND #$02
Bank05_L9A9E:  BEQ $9AAA
Bank05_L9AA0:  TXA 
Bank05_L9AA1:  SEC 
Bank05_L9AA2:  SBC #$10
Bank05_L9AA4:  TAX 
Bank05_L9AA5:  BNE $9A94
Bank05_L9AA7:  INC $7E
Bank05_L9AA9:  RTS

Bank05_L9AAA:  TXA 
Bank05_L9AAB:  TAY 
Bank05_L9AAC:  LDX #$00
Bank05_L9AAE:  JSR $9AE1
Bank05_L9AB1:  TYA 
Bank05_L9AB2:  TAX 
Bank05_L9AB3:  LDA $0405
Bank05_L9AB6:  STA $0405,X
Bank05_L9AB9:  AND #$01
Bank05_L9ABB:  TAY 
Bank05_L9ABC:  LDA $9ADF,Y
Bank05_L9ABF:  STA $05
Bank05_L9AC1:  LDA #$F8
Bank05_L9AC3:  STA $04
Bank05_L9AC5:  JSR UpdateObjectLocation
Bank05_L9AC8:  BCC $9AA9
Bank05_L9ACA:  LDA #$00
Bank05_L9ACC:  STA $040F,X
Bank05_L9ACF:  LDA #$0A
Bank05_L9AD1:  STA EnDataIndex,X
Bank05_L9AD4:  LDA #$01
Bank05_L9AD6:  STA $6AF4,X
Bank05_L9AD9:  JSR $9AF1
Bank05_L9ADC:  JMP SetEnemyInitialHitpoints
Bank05_L9ADF:  PHP 
Bank05_L9AE0:  SED 
Bank05_L9AE1:  LDA $0400,X
Bank05_L9AE4:  STA $08
Bank05_L9AE6:  LDA $0401,X
Bank05_L9AE9:  STA $09
Bank05_L9AEB:  LDA EnNameTable,X
Bank05_L9AEE:  STA $0B
Bank05_L9AF0:  RTS

Bank05_L9AF1:  LDA $0B
Bank05_L9AF3:  AND #$01
Bank05_L9AF5:  STA EnNameTable,X
Bank05_L9AF8:  LDA $08
Bank05_L9AFA:  STA $0400,X
Bank05_L9AFD:  LDA $09
Bank05_L9AFF:  STA $0401,X
Bank05_L9B02:  RTS

Bank05_L9B03:  LDA $6AF4,X
Bank05_L9B06:  CMP #$02
Bank05_L9B08:  BNE $9B0D
Bank05_L9B0A:  JSR BankEnemyCommonHelper
Bank05_L9B0D:  LDA #$02
Bank05_L9B0F:  STA $00
Bank05_L9B11:  STA $01
Bank05_L9B13:  JMP $9830
Bank05_L9B16:  LDA #$00
Bank05_L9B18:  STA $6AF5,X
Bank05_L9B1B:  STA $6AF6,X
Bank05_L9B1E:  LDA #$10
Bank05_L9B20:  STA $0405,X
Bank05_L9B23:  TXA 
Bank05_L9B24:  LSR 
Bank05_L9B25:  LSR 
Bank05_L9B26:  LSR 
Bank05_L9B27:  LSR 
Bank05_L9B28:  ADC $2D
Bank05_L9B2A:  AND #$07
Bank05_L9B2C:  BNE Bank05_L9B48
Bank05_L9B2E:  LSR $0405,X
Bank05_L9B31:  LDA #$03
Bank05_L9B33:  STA $87
Bank05_L9B35:  LDA $2E
Bank05_L9B37:  LSR 
Bank05_L9B38:  ROL $0405,X
Bank05_L9B3B:  AND #$03
Bank05_L9B3D:  BEQ Bank05_L9B48
Bank05_L9B3F:  STA $88
Bank05_L9B41:  LDA #$02
Bank05_L9B43:  STA $85
Bank05_L9B45:  JMP Bank07_LF870

Bank05_Area_Routine:
Bank05_L9B48:  RTS

Bank05_L9B49:  .byte $22, $FF, $FF, $FF, $FF

Bank05_L9B4E:  .byte $22, $80, $81, $82, $83

Bank05_L9B53:  .byte $22, $84, $85, $86, $87

Bank05_L9B58:  .byte $22, $88, $89, $8A, $8B

Bank05_L9B5D:  .byte $22, $8C, $8D, $8E, $8F

Bank05_L9B62:  .byte $22, $94, $95, $96, $97

Bank05_L9B67:  .byte $22, $9C, $9D, $9D, $9C

Bank05_L9B6C:  .byte $22, $9E, $9F, $9F, $9E

Bank05_L9B71:  .byte $22, $90, $91, $92, $93

Bank05_L9B76:  .byte $22, $70, $71, $72, $73

Bank05_L9B7B:  .byte $22, $74, $75, $76, $77

Bank05_L9B80:  .byte $22, $78, $79, $7A, $7B

;------------------------------[ Enemy sprite placement data tables ]--------------------------------

Bank05_L9D22:  .byte $FC, $FC

Bank05_L9D24:  .byte $80, $80, $81, $81, $82, $82, $83, $83, $84, $84, $85, $85, $F4, $F8, $F4, $00
Bank05_L9D34:  .byte $FC, $F8, $FC, $00, $04, $F8, $04, $00

Bank05_L9D3C:  .byte $EC, $F8, $EC, $00, $F4, $F8, $F4, $00, $FC, $F8, $FC, $00, $04, $E8, $04, $F0
Bank05_L9D4C:  .byte $04, $F8, $04, $00, $0C, $F0, $0C, $F8, $0C, $00, $F4, $F4, $F4, $EC, $FC, $F4
Bank05_L9D5C:  .byte $12, $E8, $14, $F8

Bank05_L9D60:  .byte $F4, $F4, $F4, $04

Bank05_L9D64:  .byte $F8, $F4, $F8, $FC, $F8, $04, $00, $F8, $00, $00

Bank05_L9D6E:  .byte $FC, $F8, $FC, $00

Bank05_L9D72:  .byte $F0, $F8, $F0, $00

Bank05_L9D76:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $08, $F8, $08, $00

Bank05_L9D82:  .byte $F8, $E8, $F8, $10, $F8, $F0, $F8, $08

Bank05_L9D8A:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $F0, $00, $F0, $08, $F8, $08, $F0, $F0
Bank05_L9D9A:  .byte $F0, $F8, $F8, $F0, $00, $F0, $08, $F0, $08, $F8, $00, $08, $08, $00, $08, $08

Bank05_L9DAA:  .byte $F8, $FC, $00, $F8, $F4, $F4, $FC, $F4, $00, $00, $F4, $04, $FC, $04

Bank05_L9DB8:  .byte $F8, $FC, $00, $FC

Bank05_L9DBC:  .byte $F8, $F4, $00, $F4, $F8, $FC, $00, $FC, $F4, $FC, $FC, $FC, $F8, $04, $00, $04

Bank05_L9DCC:  .byte $02, $F4, $0A, $F4, $F8, $FC, $00, $FC, $02, $04, $0A, $04

;Enemy frame drawing data.

Bank05_L9DD8:  .byte $00, $02, $02, $14, $FF

Bank05_L9DDD:  .byte $00, $02, $02, $24, $FF

Bank05_L9DE2:  .byte $00, $00, $00, $04, $FF

Bank05_L9DE7:  .byte $22, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank05_L9DF7:  .byte $F9, $F8, $FF

Bank05_L9DFA:  .byte $22, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank05_L9D0A:  .byte $D8, $FE, $E8, $FF

Bank05_L9E0E:  .byte $22, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank05_L9E1E:  .byte $F9, $F8, $FE, $D5, $FA, $FF

Bank05_L9E24:  .byte $22, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank05_L9E34:  .byte $D8, $FE, $E8, $D5, $FA, $FF

Bank05_L9E3A:  .byte $62, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank05_L9E4A:  .byte $F9, $F8, $FF

Bank05_L9E4D:  .byte $62, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank05_L9E5D:  .byte $D8, $FE, $E8, $FF

Bank05_L9E61:  .byte $62, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank05_L9E71:  .byte $F9, $F8, $FE, $D5, $FA, $FF

Bank05_L9E77:  .byte $62, $13, $14, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank05_L9E87:  .byte $D8, $FE, $E8, $D5, $FA, $FF

Bank05_L9E8D:  .byte $21, $00, $00, $C6, $C7, $D6, $D7, $E6, $E7, $FF

Bank05_L9E97:  .byte $30, $07, $07, $EC, $FF

Bank05_L9E9C:  .byte $30, $07, $07, $FB, $FF

Bank05_L9EA1:  .byte $F0, $07, $07, $EC, $FF

Bank05_L9EA6:  .byte $F0, $07, $07, $FB, $FF

Bank05_L9EAB:  .byte $70, $07, $07, $EC, $FF

Bank05_L9EB0:  .byte $70, $07, $07, $FB, $FF

Bank05_L9EB5:  .byte $B0, $07, $07, $EC, $FF

Bank05_L9EBA:  .byte $B0, $07, $07, $FB, $FF

Bank05_L9EBF:  .byte $25, $08, $08, $CE, $CF, $FD, $62, $CE, $FD, $22, $DF, $FD, $62, $DF, $FF

Bank05_L9ECE:  .byte $25, $08, $08, $CE, $CF, $FD, $62, $CE, $FD, $22, $DE, $FD, $62, $DE, $FF

Bank05_L9EDD:  .byte $A5, $08, $08, $FD, $22, $CE, $CF, $FD, $62, $CE, $FD, $A2, $DF, $FD, $E2, $DF
Bank05_L9EED:  .byte $FF

Bank05_L9EEE:  .byte $A5, $08, $08, $FD, $22, $CE, $CF, $FD, $62, $CE, $FD, $A2, $DE, $FD, $E2, $DE
Bank05_L9EFE:  .byte $FF

Bank05_L9EFF:  .byte $21, $00, $00, $CE, $CE, $DF, $DF, $FF

Bank05_L9F07:  .byte $29, $04, $08, $E6, $FD, $62, $E6, $FF

Bank05_L9F0F:  .byte $29, $04, $08, $E5, $FD, $62, $E5, $FF

Bank05_L9F17:  .byte $27, $08, $08, $EE, $EF, $FD, $E2, $EF, $FD, $A2, $EF, $FF

Bank05_L9F23:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $22, $EF, $ED, $FD, $A2, $EF, $FF

Bank05_L9F31:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $22, $EF, $FD, $E2, $EF, $EE, $FF

Bank05_L9F3F:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $E2, $ED, $EF, $FD, $A2, $EF, $FF

Bank05_L9F4D:  .byte $67, $08, $08, $EE, $EF, $FD, $A2, $EF, $FD, $E2, $EF, $FF

Bank05_L9F59:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $62, $EF, $ED, $FD, $E2, $EF, $FF

Bank05_L9F67:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $62, $EF, $FD, $A2, $EF, $EE, $FF

Bank05_L9F75:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $A2, $ED, $EF, $FD, $E2, $EF, $FF

Bank05_L9F83:  .byte $21, $00, $00, $FC, $04, $00, $EE, $EF, $EF, $EF, $FF

Bank05_L9F8E:  .byte $2D, $08, $0A, $E2, $F2, $E3, $F3, $FE, $FE, $FD, $62, $E2, $F2, $FF

Bank05_L9F9C:  .byte $2D, $08, $0A, $E4, $F2, $FE, $FE, $E3, $F3, $FD, $62, $E4, $F2, $FF

Bank05_L9FAA:  .byte $2E, $08, $0A, $F4, $F2, $E3, $F3, $FD, $62, $F4, $F2, $FF

Bank05_L9FB6:  .byte $AD, $08, $0A, $E2, $F2, $E3, $F3, $FE, $FE, $FD, $E2, $E2, $F2, $FF

Bank05_L9FC4:  .byte $AD, $08, $0A, $E4, $F2, $FE, $FE, $E3, $F3, $FD, $E2, $E4, $F2, $FF

Bank05_L9FD2:  .byte $AE, $08, $0A, $F4, $F2, $E3, $F3, $FD, $E2, $F4, $F2, $FF

Bank05_L9FDE:  .byte $21, $00, $00, $FC, $08, $FC, $E2, $FC, $00, $08, $E2, $FC, $00, $F8, $F2, $FC
Bank05_L9FEE:  .byte $00, $08, $F2, $FF

Bank05_L9FF2:  .byte $21, $00, $00, $FC, $00, $FC, $F2, $FC, $00, $08, $F2, $FC, $00, $F8, $E2, $FC
Bank05_LA002:  .byte $00, $08, $E2, $FF

Bank05_LA006:  .byte $20, $04, $04, $C0, $FF

Bank05_LA00B:  .byte $20, $00, $00, $FC, $F8, $00, $D0, $FF

Bank05_LA013:  .byte $23, $00, $00, $D1, $FD, $62, $D1, $FF

Bank05_LA01B:  .byte $27, $08, $08, $CC, $FD, $62, $CC, $FD, $22, $DC, $DD, $FF

Bank05_LA027:  .byte $67, $08, $08, $FD, $22, $CD, $FD, $62, $CD, $DC, $DD, $FF

Bank05_LA033:  .byte $27, $08, $08, $FD, $A2, $DA, $FD, $22, $CB, $DA, $DB, $FF

Bank05_LA03F:  .byte $A7, $08, $08, $CA, $CB, $FD, $22, $CA, $FD, $A2, $DB, $FF

Bank05_LA04B:  .byte $A7, $08, $08, $CC, $FD, $E2, $CC, $FD, $A2, $DC, $DD, $FF

Bank05_LA057:  .byte $E7, $08, $08, $FD, $A2, $CD, $FD, $E2, $CD, $DC, $DD, $FF

Bank05_LA063:  .byte $67, $08, $08, $FD, $E2, $DA, $FD, $62, $CB, $DA, $DB, $FF

Bank05_LA06F:  .byte $E7, $08, $08, $CA, $CB, $FD, $62, $CA, $FD, $E2, $DB, $FF

Bank05_LA07B:  .byte $21, $00, $00, $CC, $CD, $DC, $DD, $FF

Bank05_LA083:  .byte $0A, $00, $00, $75, $FD, $60, $75, $FD, $A0, $75, $FD, $E0, $75, $FF

Bank05_LA091:  .byte $0A, $00, $00, $FE, $FE, $FE, $FE, $3D, $3E, $4E, $FD, $60, $3E, $3D, $4E, $FD
Bank05_LA0A1:  .byte $E0, $4E, $3E, $3D, $FD, $A0, $4E, $3D, $3E, $FF

Bank05_LA0AB:  .byte $2A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank05_LA0B3:  .byte $2A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank05_LA0BB:  .byte $21, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank05_LA0C3:  .byte $6A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank05_LA0CB:  .byte $6A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank05_LA0D3:  .byte $61, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank05_LA0DB:  .byte $0C, $08, $04, $14, $24, $FF

Bank05_LA0E1:  .byte $00, $04, $04, $8A, $FF

Bank05_LA0E6:  .byte $00, $04, $04, $8A, $FF


;------------------------------------------[ Palette data ]------------------------------------------

_Palette00:
Bank05_LA0EB:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA0EC:  .byte $00           ;Lower byte of PPU palette adress.
Bank05_LA0ED:  .byte $20           ;Palette data length.
;The following values are written to the background palette:
Bank05_LA0EE:  .byte $0F, $20, $10, $00, $0F, $21, $14, $13, $0F, $28, $1B, $02, $0F, $15, $16, $04
;The following values are written to the sprite palette:
Bank05_LA0FE:  .byte $0F, $16, $19, $27, $0F, $12, $30, $21, $0F, $14, $13, $29, $0F, $13, $15, $27

Bank05_LA10E:  .byte $00           ;End Palette00 info.

_Palette01:
Bank05_LA10F:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA110:  .byte $12           ;Lower byte of PPU palette adress.
Bank05_LA111:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA112:  .byte $19, $27

Bank05_LA114:  .byte $00           ;End Palette01 info.

_Palette03:
Bank05_LA115:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA116:  .byte $12           ;Lower byte of PPU palette adress.
Bank05_LA117:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA118:  .byte $2C, $27

Bank05_LA11A:  .byte $00           ;End Palette03 info.

_Palette02:
Bank05_LA11B:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA11C:  .byte $12           ;Lower byte of PPU palette adress.
Bank05_LA11D:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA11E:  .byte $19, $35

Bank05_LA120:  .byte $00           ;End Palette02 info.

_Palette04:
Bank05_LA121:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA122:  .byte $12           ;Lower byte of PPU palette adress.
Bank05_LA123:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA124:  .byte $2C, $24

Bank05_LA126:  .byte $00           ;End Palette04 info.

_Palette05:
Bank05_LA127:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA128:  .byte $00           ;Lower byte of PPU palette adress.
Bank05_LA129:  .byte $10           ;Palette data length.
;The following values are written to the background palette:
Bank05_LA12A:  .byte $0F, $20, $16, $04, $0F, $21, $14, $13, $0F, $27, $16, $02, $0F, $15, $16, $04

Bank05_LA13A:  .byte $00           ;End Palette05 info.

_Palette06:
Bank05_LA13B:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA13C:  .byte $11           ;Lower byte of PPU palette adress.
Bank05_LA13D:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA13E:  .byte $04, $09, $07

Bank05_LA141:  .byte $00           ;End Palette06 info.

_Palette07:
Bank05_LA142:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA143:  .byte $11           ;Lower byte of PPU palette adress.
Bank05_LA144:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA145:  .byte $05, $09, $17

Bank05_LA148:  .byte $00           ;End Palette07 info.

_Palette08:
Bank05_LA149:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA14A:  .byte $11           ;Lower byte of PPU palette adress.
Bank05_LA14B:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA14C:  .byte $06, $0A, $26

Bank05_LA14F:  .byte $00           ;End Palette08 info.

_Palette09:
Bank05_LA150:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA151:  .byte $11           ;Lower byte of PPU palette adress.
Bank05_LA152:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA153:  .byte $16, $19, $27

Bank05_LA156:  .byte $00           ;End Palette09 info.

_Palette0A:
Bank05_LA157:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA158:  .byte $00           ;Lower byte of PPU palette adress.
Bank05_LA159:  .byte $04           ;Palette data length.
;The following values are written to the background palette:
Bank05_LA15A:  .byte $0F, $30, $30, $21

Bank05_LA15E:  .byte $00           ;End Palette0A info.

_Palette0B:
Bank05_LA15F:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA160:  .byte $10           ;Lower byte of PPU palette adress.
Bank05_LA161:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA162:  .byte $0F, $15, $34, $17

Bank05_LA166:  .byte $00           ;End Palette0B info.

_Palette0C:
Bank05_LA167:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA168:  .byte $10           ;Lower byte of PPU palette adress.
Bank05_LA169:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA16A:  .byte $0F, $15, $34, $19

Bank05_LA16E:  .byte $00           ;End Palette0C info.

_Palette0D:
Bank05_LA16F:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA170:  .byte $10           ;Lower byte of PPU palette adress.
Bank05_LA171:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA172:  .byte $0F, $15, $34, $28

Bank05_LA176:  .byte $00           ;End Palette0D info.

_Palette0E:
Bank05_LA177:  .byte $3F           ;Upper byte of PPU palette adress.
Bank05_LA178:  .byte $10           ;Lower byte of PPU palette adress.
Bank05_LA179:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank05_LA17A:  .byte $0F, $15, $34, $29

Bank05_LA17E:  .byte $00           ;End Palette0E info.

;-----------------------------------[ Special items table ]-----------------------------------------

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

;Missiles.
Bank05_LA20D:  .byte $18
Bank05_LA20E:  .word Bank05_LA21B
Bank05_LA210:  .byte $12, $06, $02, $09, $6D, $00

;Elevator to Norfair.
Bank05_LA216:  .byte $19, $FF, $04, $84, $00

;Energy tank.
Bank05_LA21B:  .byte $19
Bank05_LA21C:  .word Bank05_LA224
Bank05_LA21E:  .byte $11, $FF, $02, $08, $74, $0

;Missiles.
Bank05_LA224:  .byte $1B
Bank05_LA225:  .word Bank05_LA22D
Bank05_LA227:  .byte $18, $FF, $02, $09, $6D, $00

;Energy tank.
Bank05_LA22D:  .byte $1D
Bank05_LA22E:  .word Bank05_LA236
Bank05_LA230:  .byte $0F, $FF, $02, $08, $66, $00

;Missiles.
Bank05_LA236:  .byte $1E
Bank05_LA237:  .word $FFFF
Bank05_LA239:  .byte $14, $FF, $02, $09, $6D, $00

;-----------------------------------------[ Room definitions ]---------------------------------------

;The first byte of the room definitions is attribute table data and is used to set the base color of
;the room. The object data is grouped into 3 byte segments and represents a structure in the room.
;The first byte of the structure data has the format yyyyxxxx and contains the y, x location of the
;structure in the room(measured in tiles). The second byte is an index into the StrctPtrTbl and
;identifies which structure to use.  The third byte is an attribute table byte and determines the
;color of the structure.  Most of the time, this byte will have the same value as the attribute byte
;for the base color of the room. Having a room base color byte reduces the calculations required to
;find the proper color for each structure as the structure attribute byte is skipped if it is the same
;as the room attribute byte. #$FD marks the end of the room objects portion of the room definition.
;Using the byte #$FE can be used as an empty place holder in the room data.  For example, if you
;wanted to remove a structure from a room, simply replace the three bytes associated with the structure
;with #$FE. The next portion of the room definition describes the enemies and doors in the room. The
;number of data bytes and their functions vary depending on what type of item is being loaded.

; Room $00 — horizontal half-room
; Room $01 reuses this definition.
Bank05_LA23F:
    .byte $AA
    .word Bank05_Room_01_Top_Left
    .word FFLabel
    .word Bank05_Room_01_Bottom_Left
    .byte $FF      ; unused fourth quadrant

Bank05_Room_01_Top_Left:
    .byte $07, $1D
    .byte $47, $1D
    .byte $FF

Bank05_Room_01_Bottom_Left:
    .byte $87, $1D
    .byte $B7, $1D
    .byte $FF

; Room $02 — vertical half-room
Bank05_LA247:
    .byte $FF
    .word Bank05_Room_02_Top
    .word FFLabel
    .word Bank05_Room_02_Bottom
    .byte $FF      ; unused fourth quadrant

; Room $03
Bank05_LA273:
    .byte $FF    ; original base $0C -> palette 3
    .word Bank05_Room_03_Top_Left
    .word Bank05_Room_03_Top_Right
    .word Bank05_Room_03_Bottom_Left
Bank05_Room_03_Bottom_Right:
    .byte $88, $09
    .byte $8C, $08
    .byte $BC, $08
    .byte $D8, $24
    .byte $FF
Bank05_Room_03_Top_Left:
    .byte $00, $07
    .byte $46, $2F
    .byte $47, $44
    .byte $66, $2F
    .byte $50, $01
    .byte $FD
    .byte $02, $B1    ; Door
    .byte $FF
Bank05_Room_03_Top_Right:
    .byte $0E, $07
    .byte $48, $44
    .byte $49, $2F
    .byte $69, $2F
    .byte $5F, $01
    .byte $FD
    .byte $02, $A1    ; Door
    .byte $FF
Bank05_Room_03_Bottom_Left:
    .byte $80, $08
    .byte $84, $09
    .byte $B0, $08
    .byte $D4, $24
    .byte $FF

; Room $04 — vertical half-room
Bank05_LA29E:
    .byte $FF
    .word Bank05_Room_04_Top
    .word FFLabel
    .word Bank05_Room_04_Bottom
    .byte $FF      ; unused fourth quadrant

; Room $05 — horizontal half-room
Bank05_LA2B2:
    .byte $FF
    .word Bank05_Room_05_Top_Left
    .word Bank05_Room_05_Top_Right
    .word Bank05_Room_05_Bottom_Left

Bank05_Room_05_Right:
    .byte $78, $08
    .byte $7C, $08
    .byte $B8, $08
    .byte $BC, $08
    .byte $FF      ; unused fourth quadrant

Bank05_Room_05_Top_Left:
    .byte $00, $08
    .byte $04, $08
    .byte $40, $08
    .byte $44, $08
    .byte $FF

Bank05_Room_05_Top_Right:
    .byte $08, $08
    .byte $0C, $08
    .byte $48, $08
    .byte $4C, $08
    .byte $FF

Bank05_Room_05_Bottom_Left:
    .byte $70, $08
    .byte $74, $08
    .byte $B0, $08
    .byte $B4, $08
    .byte $FF

; Room $06
Bank05_LA2E4:
    .byte $FF    ; original base $0C -> palette 3
    .word Bank05_Room_06_Top_Left
    .word Bank05_Room_06_Top_Right
    .word Bank05_Room_06_Bottom_Left
Bank05_Room_06_Bottom_Right:
    .byte $88, $09
    .byte $98, $23
    .byte $8C, $09
    .byte $8E, $07
    .byte $AE, $07
    .byte $FF
Bank05_Room_06_Top_Left:
    .byte $00, $07
    .byte $05, $2F
    .byte $06, $44
    .byte $07, $44
    .byte $25, $2F
    .byte $50, $01
    .byte $FD
    .byte $02, $B1    ; Door
    .byte $FF
Bank05_Room_06_Top_Right:
    .byte $08, $2F
    .byte $28, $2F
    .byte $0E, $07
    .byte $5F, $01
    .byte $68, $23
    .byte $78, $09
    .byte $FD
    .byte $02, $A1    ; Door
    .byte $FF
Bank05_Room_06_Bottom_Left:
    .byte $80, $07
    .byte $82, $09
    .byte $B0, $21
    .byte $E0, $40
    .byte $FF

; Room $07
Bank05_LA30F:
    .byte $FF    ; original base $0C -> palette 3
    .word Bank05_Room_07_Top_Left
    .word Bank05_Room_07_Top_Right
    .word Bank05_Room_07_Bottom_Left

Bank05_Room_07_Bottom_Right:
    .byte $8E, $22
    .byte $89, $09
    .byte $AE, $07
    .byte $DC, $04
    .byte $EB, $09
    .byte $FD
    .byte $17, $87, $DD                 ; Zeb hole
    .byte $FF
    
Bank05_Room_07_Top_Left:
    .byte $00, $07
    .byte $26, $04
    .byte $35, $1F
    .byte $37, $3C
    .byte $50, $01
    .byte $FD
    .byte $02, $B1                      ; Door
    .byte $07, $87, $27                 ; Zeb hole
    .byte $FF

Bank05_Room_07_Top_Right:
    .byte $0E, $07
    .byte $38, $25
    .byte $5E, $21
    .byte $FD
    .byte $31, $86, $7B                 ; Enemy
    .byte $FF

Bank05_Room_07_Bottom_Left:
    .byte $80, $07
    .byte $82, $09
    .byte $B2, $05
    .byte $C4, $09
    .byte $D0, $2F
    .byte $D1, $25
    .byte $E1, $3B
    .byte $FD
    .byte $21, $86, $B5                 ; Enemy
    .byte $FF

; Room $08 — vertical half-room
Bank05_LA34D:
    .byte $FF
    .word Bank05_Room_08_Top
    .word FFLabel
    .word Bank05_Room_08_Bottom
    .byte $FF      ; unused fourth quadrant

; Room $09
Bank05_LA383:
    .byte $FF    ; original base $0C -> palette 3
    .word Bank05_Room_09_Top_Left
    .word Bank05_Room_09_Top_Right
    .word Bank05_Room_09_Bottom_Left
Bank05_Room_09_Bottom_Right:
    .byte $88, $08
    .byte $8C, $08
    .byte $CC, $23
    .byte $DC, $42
    .byte $D8, $24
    .byte $FF
Bank05_Room_09_Top_Left:
    .byte $00, $07
    .byte $26, $1F
    .byte $50, $01
    .byte $FD
    .byte $02, $B1    ; Door
    .byte $FF
Bank05_Room_09_Top_Right:
    .byte $0E, $07
    .byte $28, $20
    .byte $2D, $06
    .byte $5C, $09
    .byte $5E, $21
    .byte $FD
    .byte $31, $86, $18    ; Enemy
    .byte $41, $86, $78    ; Enemy
    .byte $FF
Bank05_Room_09_Bottom_Left:
    .byte $80, $08
    .byte $84, $08
    .byte $C0, $23
    .byte $D0, $42
    .byte $D4, $24
    .byte $FF

; Room $0A
Bank05_LA3B8:
    .byte $00    ; original base $00 -> palette 0
    .word Bank05_Room_0A_Top_Left
    .word Bank05_Room_0A_Top_Right
    .word Bank05_Room_0A_Bottom_Left
Bank05_Room_0A_Bottom_Right:
    .byte $8C, $09
    .byte $8E, $07
    .byte $AB, $19
    .byte $BE, $21
    .byte $EE, $40
    .byte $E8, $26
    .byte $FD
    .byte $21, $06, $9B    ; Enemy
    .byte $51, $86, $D8    ; Enemy
    .byte $FF
Bank05_Room_0A_Top_Left:
    .byte $00, $07
    .byte $07, $19
    .byte $45, $19
    .byte $50, $21
    .byte $72, $26
    .byte $FD
    .byte $01, $06, $34    ; Enemy
    .byte $FF
Bank05_Room_0A_Top_Right:
    .byte $0E, $07
    .byte $4C, $19
    .byte $5F, $01
    .byte $FD
    .byte $02, $A1    ; Door
    .byte $11, $86, $3C    ; Enemy
    .byte $FF
Bank05_Room_0A_Bottom_Left:
    .byte $80, $22
    .byte $82, $27
    .byte $A0, $07
    .byte $B4, $19
    .byte $FD
    .byte $31, $86, $A4    ; Enemy
    .byte $FF

; Room $0B — vertical half-room
Bank05_LA3F9:
    .byte $FF
    .word Bank05_Room_0B_Top
    .word FFLabel
    .word Bank05_Room_0B_Bottom
    .byte $FF      ; unused fourth quadrant

; Room $0C
Bank05_LA429:
    .byte $FF    ; original base $0C -> palette 3
    .word Bank05_Room_0C_Top_Left
    .word Bank05_Room_0C_Top_Right
    .word Bank05_Room_09_Bottom_Left
Bank05_Room_0C_Bottom_Right:
    .byte $88, $09
    .byte $8C, $08
    .byte $CC, $23
    .byte $DC, $42
    .byte $D8, $24
    .byte $FF
Bank05_Room_0C_Top_Left:
    .byte $00, $07
    .byte $50, $21
    .byte $FD
    .byte $31, $82, $74    ; Enemy
    .byte $FF
Bank05_Room_0C_Top_Right:
    .byte $0E, $07
    .byte $5F, $01
    .byte $FD
    .byte $02, $A1    ; Door
    .byte $41, $82, $79    ; Enemy
    .byte $FF

; Room $0D — horizontal half-room
Bank05_LA455:
    .byte $00
    .word Bank05_Room_0D_Left
    .word Bank05_Room_0D_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $0E — horizontal half-room
Bank05_LA48C:
    .byte $00
    .word Bank05_Room_0E_Top_Left
    .word Bank05_Room_0E_Top_Right
    .word Bank05_Room_0E_Bottom_Left

Bank05_Room_0E_Bottom_Right:
    .byte $88, $4B
    .byte $FF      ; unused fourth quadrant

Bank05_Room_0E_Top_Left:
    .byte $00, $0B
    .byte $04, $0B
    .byte $50, $01
    .byte $FD
    .byte $02, $B1
    .byte $FF

Bank05_Room_0E_Bottom_Left:
    .byte $80, $4B
    .byte $FF

Bank05_Room_0E_Top_Right:
    .byte $08, $0B
    .byte $0C, $0B
    .byte $0E, $0D
    .byte $1E, $0D
    .byte $5F, $01
    .byte $FD
    .byte $02, $A1
    .byte $FF

; Room $0F — horizontal half-room
Bank05_LA4C3:
    .byte $00
    .word Bank05_Room_0F_Left
    .word Bank05_Room_0F_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $10 — horizontal half-room
Bank05_LA4F6:
    .byte $00
    .word Bank05_Room_10_Left
    .word Bank05_Room_10_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $11 — horizontal half-room
Bank05_LA525:
    .byte $FF
    .word Bank05_Room_11_Left
    .word Bank05_Room_11_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $12 — horizontal half-room
Bank05_LA555:
    .byte $FF
    .word Bank05_Room_12_Left
    .word Bank05_Room_12_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $13 — horizontal half-room
Bank05_LA5A1:
    .byte $55
    .word Bank05_Room_13_Left
    .word Bank05_Room_13_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $14 — horizontal half-room
Bank05_LA5E5:
    .byte $55
    .word Bank05_Room_14_Left
    .word Bank05_Room_14_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $15 — horizontal half-room
Bank05_LA618:
    .byte $55
    .word Bank05_Room_15_Left
    .word Bank05_Room_15_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $16 — horizontal half-room
Bank05_LA653:
    .byte $55
    .word Bank05_Room_16_Left
    .word Bank05_Room_16_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $17 — horizontal half-room
Bank05_LA67C:
    .byte $55
    .word Bank05_Room_17_Left
    .word Bank05_Room_17_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $18 — horizontal half-room
Bank05_LA6A9:
    .byte $55
    .word Bank05_Room_18_Left
    .word Bank05_Room_18_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

Bank05_Room_18_Left:
    .byte $00, $14
    .byte $30, $14
    .byte $52, $4A
    .byte $62, $48
    .byte $72, $48
    .byte $61, $06
    .byte $82, $4A
    .byte $C0, $14
    .byte $C3, $04
    .byte $FD
    .byte $01, $80, $67
    .byte $47, $87, $C4
    .byte $FF

Bank05_Room_18_Right:
    .byte $08, $14
    .byte $38, $14
    .byte $5A, $4A
    .byte $6A, $48
    .byte $7A, $48
    .byte $8A, $4A
    .byte $C8, $14
    .byte $CB, $04
    .byte $FD
    .byte $57, $87, $CC
    .byte $FF

; Room $19 — horizontal half-room
Bank05_LA6D6:
    .byte $55
    .word Bank05_Room_19_Left
    .word Bank05_Room_19_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $1A — horizontal half-room
Bank05_LA6FF:
    .byte $00
    .word Bank05_Room_1A_Left
    .word Bank05_Room_1A_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $1B — horizontal half-room
Bank05_LA72C:
    .byte $55
    .word Bank05_Room_1B_Left
    .word Bank05_Room_1B_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $1C — horizontal half-room
Bank05_LA76B:
    .byte $AA
    .word Bank05_Room_1C_Left
    .word Bank05_Room_1C_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $1D — horizontal half-room
Bank05_LA79D:
    .byte $AA
    .word Bank05_Room_1D_Left
    .word Bank05_Room_1D_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

Bank05_Room_1C_Right:
    .byte $08, $18
    .byte $28, $0A
    .byte $5F, $19
    .byte $8C, $19
    .byte $CA, $41    ; Only the six exposed macros above the floor
    .byte $D8, $00
    .byte $FD
    .byte $01, $8C, $39
    .byte $11, $0C, $3D
    .byte $21, $8C, $6B
    .byte $FF

Bank05_Room_1D_Right:
    .byte $08, $39    ; Shared five-row ceiling
    .byte $5F, $01
    .byte $8C, $17
    .byte $B8, $36    ; $17 already covers $BC-$BF
    .byte $FD
    .byte $02, $A1
    .byte $FF

; Structure $41 - Room $1C right, positions $CA-$CF.
Bank05_Struct_41:
    .byte $46, $1E
    .byte $FF

; Room $1E — horizontal half-room
Bank05_LA7CF:
    .byte $00
    .word Bank05_Room_1E_Left
    .word Bank05_Room_1E_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $1F — horizontal half-room
Bank05_LA7FC:
    .byte $AA
    .word Bank05_Room_1F_Left
    .word Bank05_Room_1F_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $20 — horizontal half-room
Bank05_LA826:
    .byte $00
    .word Bank05_Room_20_Left
    .word Bank05_Room_20_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $21 — horizontal half-room
Bank05_LA849:
    .byte $AA
    .word Bank05_Room_21_Left
    .word Bank05_Room_21_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $22 — horizontal half-room
Bank05_LA867:
    .byte $00
    .word Bank05_Room_22_Left
    .word Bank05_Room_22_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $23 — horizontal half-room
Bank05_LA88D:
    .byte $00
    .word Bank05_Room_23_Left
    .word Bank05_Room_23_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $24 — horizontal half-room
Bank05_LA8BF:
    .byte $55
    .word Bank05_Room_24_Left
    .word Bank05_Room_24_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $25 — horizontal half-room
Bank05_LA8EC:
    .byte $AA
    .word Bank05_Room_25_Left
    .word Bank05_Room_25_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $26 — horizontal half-room
Bank05_LA92A:
    .byte $AA
    .word Bank05_Room_26_Left
    .word Bank05_Room_26_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $27 — horizontal half-room
Bank05_LA95D:
    .byte $55
    .word Bank05_Room_27_Left
    .word Bank05_Room_27_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $28 — horizontal half-room
Bank05_LA97B:
    .byte $55
    .word Bank05_Room_28_Left
    .word Bank05_Room_28_Right
    .word FFLabel
    .byte $FF      ; unused fourth quadrant

; Room $29
Bank05_LA9A5:
    .byte $00    ; original base $00 -> palette 0
    .word Bank05_Room_29_Top_Left
    .word Bank05_Room_29_Top_Right
    .word Bank05_Room_29_Bottom_Left
Bank05_Room_29_Bottom_Right:
    .byte $8C, $28
    .byte $AF, $38
    .byte $EF, $3E
    .byte $FF
Bank05_Room_29_Top_Left:
    .byte $00, $0B
    .byte $50, $01
    .byte $FD
    .byte $02, $B1    ; Door
    .byte $FF
Bank05_Room_29_Top_Right:
    .byte $0C, $0B
    .byte $5C, $28
    .byte $7C, $29
    .byte $FF
Bank05_Room_29_Bottom_Left:
    .byte $80, $0B
    .byte $D0, $28
    .byte $FF


;--------------------------------[ Shared half-room streams ]---------------------------------

Bank05_Room_02_Top:
    .byte $00, $07
    .byte $01, $08
    .byte $06, $09
    .byte $0B, $08
    .byte $0E, $07
    .byte $50, $21
    .byte $5E, $21
    .byte $FF

Bank05_Room_02_Bottom:
    .byte $80, $22
    .byte $8E, $22
    .byte $93, $0A
    .byte $96, $09
    .byte $9C, $0A
    .byte $A0, $07
    .byte $AE, $07
    .byte $E2, $23
    .byte $EA, $23
    .byte $FF

Bank05_Room_04_Top:
    .byte $00, $07
    .byte $0E, $07
    .byte $50, $21
    .byte $5E, $21
    .byte $FF

Bank05_Room_04_Bottom:
    .byte $80, $22
    .byte $8E, $22
    .byte $A0, $07
    .byte $AE, $07
    .byte $FF

Bank05_Room_08_Top:
    .byte $00, $07
    .byte $0E, $07
    .byte $22, $05
    .byte $26, $09
    .byte $50, $21
    .byte $5E, $21
    .byte $62, $09
    .byte $79, $09
    .byte $FD
    .byte $51, $06, $17
    .byte $01, $86, $6B
    .byte $FF

Bank05_Room_08_Bottom:
    .byte $80, $22
    .byte $8E, $22
    .byte $95, $04
    .byte $A0, $07
    .byte $A4, $09
    .byte $AE, $07
    .byte $E8, $09
    .byte $FD
    .byte $27, $87, $96
    .byte $11, $86, $DA
    .byte $FF

Bank05_Room_0B_Top:
    .byte $00, $07
    .byte $0E, $07
    .byte $16, $19
    .byte $50, $21
    .byte $53, $19
    .byte $5E, $21
    .byte $FD
    .byte $41, $86, $06
    .byte $01, $06, $43
    .byte $11, $86, $76
    .byte $FF

Bank05_Room_0B_Bottom:
    .byte $80, $22
    .byte $8E, $22
    .byte $86, $19
    .byte $A0, $07
    .byte $AE, $07
    .byte $B9, $19
    .byte $BD, $06
    .byte $FD
    .byte $21, $86, $A9
    .byte $FF

Bank05_Room_0D_Left:
    .byte $00, $0B
    .byte $04, $0B
    .byte $50, $01
    .byte $80, $0B
    .byte $82, $0B
    .byte $86, $0C
    .byte $D0, $28
    .byte $C0, $28
    .byte $D2, $28
    .byte $C2, $28
    .byte $C6, $49
    .byte $C7, $49
    .byte $FD
    .byte $02, $B1
    .byte $FF

Bank05_Room_0D_Right:
    .byte $08, $0B
    .byte $0C, $0B
    .byte $5F, $01
    .byte $88, $0B
    .byte $8C, $0B
    .byte $D8, $28
    .byte $DC, $28
    .byte $FD
    .byte $02, $A0
    .byte $FF

Bank05_Room_0F_Left:
    .byte $00, $0E
    .byte $04, $0E
    .byte $B0, $28
    .byte $B4, $28
    .byte $D0, $00
    .byte $FD
    .byte $51, $80, $27
    .byte $01, $02, $A4
    .byte $FF

Bank05_Room_0F_Right:
    .byte $08, $0E
    .byte $0C, $0E
    .byte $7D, $26
    .byte $8D, $47
    .byte $AD, $27
    .byte $B8, $0C
    .byte $B9, $28
    .byte $BE, $38
    .byte $BF, $3F
    .byte $CF, $49
    .byte $D8, $00
    .byte $FD
    .byte $11, $02, $AA
    .byte $FF

Bank05_Room_10_Left:
    .byte $00, $0E
    .byte $04, $0E
    .byte $D0, $0F
    .byte $D4, $24
    .byte $FD
    .byte $51, $80, $27
    .byte $FF

Bank05_Room_10_Right:
    .byte $08, $0E
    .byte $0B, $0E
    .byte $0F, $0A
    .byte $5F, $02
    .byte $8C, $08
    .byte $CC, $23
    .byte $D8, $0F
    .byte $DC, $42
    .byte $FD
    .byte $02, $A2
    .byte $21, $80, $29
    .byte $11, $80, $2B
    .byte $FF

Bank05_Room_11_Left:
    .byte $00, $1E
    .byte $FF

Bank05_Room_11_Right:
    .byte $08, $0E
    .byte $0C, $0E
    .byte $D8, $0F
    .byte $DC, $0F
    .byte $FD
    .byte $31, $80, $2E
    .byte $41, $80, $2B
    .byte $FF

Bank05_Room_12_Left:
    .byte $00, $07
    .byte $02, $11
    .byte $06, $2A
    .byte $13, $10
    .byte $14, $2B
    .byte $22, $0A
    .byte $50, $02
    .byte $80, $07
    .byte $84, $11
    .byte $92, $19
    .byte $95, $2A
    .byte $96, $2A
    .byte $C0, $21
    .byte $D4, $24
    .byte $D2, $24
    .byte $D7, $2E
    .byte $FD
    .byte $02, $B2
    .byte $01, $49, $66
    .byte $FF

Bank05_Room_12_Right:
    .byte $08, $2A
    .byte $0A, $11
    .byte $0E, $07
    .byte $1A, $37
    .byte $18, $37
    .byte $1C, $10
    .byte $5F, $02
    .byte $AF, $3C
    .byte $BF, $25
    .byte $8F, $2F
    .byte $CF, $3B
    .byte $98, $2C
    .byte $99, $11
    .byte $AE, $19
    .byte $D8, $2D
    .byte $DB, $24
    .byte $D8, $24
    .byte $DF, $2F
    .byte $FD
    .byte $02, $A1
    .byte $FF

Bank05_Room_13_Left:
    .byte $00, $07
    .byte $01, $0E
    .byte $05, $30
    .byte $06, $30
    .byte $07, $30
    .byte $22, $11
    .byte $26, $2A
    .byte $50, $02
    .byte $80, $07
    .byte $81, $11
    .byte $A7, $0A
    .byte $E0, $40
    .byte $B0, $21
    .byte $D4, $24
    .byte $D2, $24
    .byte $FD
    .byte $02, $B1
    .byte $41, $80, $35
    .byte $11, $86, $97
    .byte $FF

Bank05_Room_13_Right:
    .byte $08, $30
    .byte $09, $0E
    .byte $0F, $30
    .byte $0D, $30
    .byte $0E, $30
    .byte $28, $2A
    .byte $8B, $0A
    .byte $BF, $31
    .byte $D8, $2D
    .byte $DC, $24
    .byte $DA, $24
    .byte $FD
    .byte $21, $06, $7B
    .byte $51, $83, $3E
    .byte $31, $86, $AF
    .byte $FF

Bank05_Room_14_Left:
    .byte $00, $0E
    .byte $04, $0E
    .byte $86, $0A
    .byte $A2, $0A
    .byte $A3, $0A
    .byte $D0, $00
    .byte $FD
    .byte $11, $86, $76
    .byte $41, $80, $27
    .byte $01, $86, $92
    .byte $FF

Bank05_Room_14_Right:
    .byte $08, $0E
    .byte $0C, $0E
    .byte $8A, $0A
    .byte $BE, $31
    .byte $D8, $00
    .byte $FD
    .byte $21, $86, $7A
    .byte $31, $06, $AE
    .byte $FF

Bank05_Room_15_Left:
    .byte $00, $0E
    .byte $04, $0E
    .byte $85, $0A
    .byte $86, $0A
    .byte $A2, $0A
    .byte $D0, $00
    .byte $D6, $2D
    .byte $FD
    .byte $01, $86, $75
    .byte $21, $80, $23
    .byte $51, $86, $92
    .byte $FF

Bank05_Room_15_Right:
    .byte $08, $0E
    .byte $0C, $0B
    .byte $5F, $01
    .byte $8C, $11
    .byte $9E, $07
    .byte $B9, $31
    .byte $CE, $21
    .byte $DA, $24
    .byte $D8, $24
    .byte $FD
    .byte $02, $A1
    .byte $31, $80, $28
    .byte $FF

Bank05_Room_16_Left:
    .byte $00, $14
    .byte $10, $13
    .byte $50, $01
    .byte $80, $13
    .byte $94, $05
    .byte $C0, $14
    .byte $FD
    .byte $02, $B1
    .byte $41, $80, $37
    .byte $FF

Bank05_Room_16_Right:
    .byte $08, $14
    .byte $CA, $32
    .byte $D8, $00
    .byte $FD
    .byte $51, $80, $3C
    .byte $01, $80, $3E
    .byte $FF

Bank05_Room_17_Left:
    .byte $00, $14
    .byte $30, $14
    .byte $90, $14
    .byte $92, $04
    .byte $94, $04
    .byte $C0, $14
    .byte $FD
    .byte $17, $87, $93
    .byte $27, $07, $95
    .byte $FF

Bank05_Room_17_Right:
    .byte $08, $14
    .byte $38, $14
    .byte $98, $14
    .byte $9B, $04
    .byte $C8, $14
    .byte $FD
    .byte $37, $87, $9C
    .byte $FF

Bank05_Room_19_Left:
    .byte $00, $14
    .byte $C0, $14
    .byte $D0, $00
    .byte $D6, $2D
    .byte $D5, $2D
    .byte $FD
    .byte $11, $80, $33
    .byte $21, $00, $35
    .byte $31, $80, $37
    .byte $FF

Bank05_Room_19_Right:
    .byte $08, $14
    .byte $1C, $13
    .byte $5F, $01
    .byte $8C, $13
    .byte $CA, $32
    .byte $D9, $24
    .byte $D8, $24
    .byte $FD
    .byte $02, $A1
    .byte $FF

Bank05_Room_1A_Left:
    .byte $00, $14
    .byte $30, $14
    .byte $D0, $00
    .byte $D2, $33
    .byte $E2, $48
    .byte $D7, $34
    .byte $FD
    .byte $41, $00, $64
    .byte $FF

Bank05_Room_1A_Right:
    .byte $08, $14
    .byte $38, $14
    .byte $D8, $43
    .byte $D9, $43
    .byte $DA, $34
    .byte $D8, $04
    .byte $DB, $24
    .byte $DC, $4A    ; clipped to four macros; prior $33 crossed x=$0F
    .byte $EC, $48
    .byte $FD
    .byte $51, $80, $68
    .byte $01, $00, $6C
    .byte $17, $87, $D9
    .byte $FF

Bank05_Room_1B_Left:
    .byte $00, $14
    .byte $30, $13
    .byte $34, $13
    .byte $40, $16
    .byte $41, $15
    .byte $44, $15
    .byte $90, $14
    .byte $92, $04
    .byte $C0, $14
    .byte $FD
    .byte $27, $87, $93
    .byte $FF

Bank05_Room_1B_Right:
    .byte $08, $14
    .byte $38, $13
    .byte $3C, $13
    .byte $48, $15
    .byte $4C, $15
    .byte $4F, $16
    .byte $98, $14
    .byte $9B, $04
    .byte $C8, $14
    .byte $FD
    .byte $37, $87, $9C
    .byte $FF

Bank05_Room_1C_Left:
    .byte $00, $39    ; Shared five-row ceiling
    .byte $50, $3A    ; Door column and block below it
    .byte $C0, $18
    .byte $FD
    .byte $02, $B1
    .byte $31, $0C, $66
    .byte $FF

Bank05_Room_1D_Left:
    .byte $00, $18
    .byte $70, $19
    .byte $94, $19
    .byte $C0, $03    ; Exposed top row followed by the standard floor
    .byte $FD
    .byte $01, $8C, $33
    .byte $11, $0C, $36
    .byte $41, $8C, $92
    .byte $51, $0C, $A6
    .byte $FF

; Structure $03 - Room $1D left. Continue into $00 for rows $D-$E.
Bank05_LA9E0:
    .byte $48, $1E

; Structure $00
Bank05_LA9BF:
    .byte $48, $00     ; repeat 8 macros
    .byte $48, $01     ; repeat 8 macros
    .byte $FF

Bank05_Room_1E_Left:
    .byte $00, $18
    .byte $30, $0A
    .byte $55, $0A
    .byte $A0, $18
    .byte $D0, $00
    .byte $FD
    .byte $31, $0C, $97
    .byte $FF

Bank05_Room_1E_Right:
    .byte $08, $18
    .byte $49, $19
    .byte $5D, $0A
    .byte $A8, $18
    .byte $D8, $00
    .byte $FD
    .byte $21, $8C, $38
    .byte $41, $8C, $99
    .byte $51, $0C, $9B
    .byte $FF

Bank05_Room_1F_Left:
    .byte $00, $17
    .byte $04, $17
    .byte $70, $17
    .byte $74, $17
    .byte $D0, $00
    .byte $FD
    .byte $01, $8C, $42
    .byte $11, $0C, $45
    .byte $FF

Bank05_Room_1F_Right:
    .byte $08, $17
    .byte $0C, $17
    .byte $78, $17
    .byte $7C, $17
    .byte $D8, $00
    .byte $FD
    .byte $21, $8C, $48
    .byte $FF

Bank05_Room_20_Left:
    .byte $00, $0B
    .byte $04, $45
    .byte $24, $35
    .byte $50, $01
    .byte $80, $0B
    .byte $C0, $18
    .byte $FD
    .byte $02, $B1
    .byte $31, $03, $85
    .byte $FF

Bank05_Room_20_Right:
    .byte $18, $46
    .byte $08, $35
    .byte $28, $35
    .byte $0C, $0B
    .byte $C8, $18
    .byte $FD
    .byte $21, $82, $5B
    .byte $41, $83, $88
    .byte $FF

Bank05_Room_21_Left:
    .byte $20, $18
    .byte $A0, $18
    .byte $D0, $00
    .byte $FD
    .byte $41, $83, $53
    .byte $FF

Bank05_Room_21_Right:
    .byte $28, $18
    .byte $A8, $18
    .byte $D8, $00
    .byte $FD
    .byte $01, $82, $98
    .byte $11, $02, $9E
    .byte $FF

Bank05_Room_22_Left:
    .byte $00, $0B
    .byte $04, $45
    .byte $24, $35
    .byte $C0, $18
    .byte $FD
    .byte $11, $02, $57
    .byte $31, $83, $85
    .byte $FF

Bank05_Room_22_Right:
    .byte $18, $46
    .byte $08, $35
    .byte $28, $35
    .byte $0C, $0B
    .byte $5F, $01
    .byte $8C, $0B
    .byte $C8, $18
    .byte $FD
    .byte $02, $A1
    .byte $41, $83, $88
    .byte $51, $03, $8A
    .byte $FF

Bank05_Room_23_Left:
    .byte $00, $07
    .byte $02, $2B
    .byte $06, $37
    .byte $50, $01
    .byte $80, $21
    .byte $82, $0B
    .byte $B0, $21
    .byte $D2, $24
    .byte $D6, $2D
    .byte $E0, $40
    .byte $FD
    .byte $02, $B1
    .byte $FF

Bank05_Room_23_Right:
    .byte $08, $37
    .byte $0A, $2B
    .byte $0E, $37
    .byte $8F, $38
    .byte $B9, $28
    .byte $CF, $3E
    .byte $D8, $00
    .byte $FD
    .byte $01, $80, $18
    .byte $11, $80, $1E
    .byte $31, $86, $7F
    .byte $21, $86, $AB
    .byte $FF

Bank05_Room_24_Left:
    .byte $00, $12
    .byte $92, $04
    .byte $94, $04
    .byte $A2, $0B
    .byte $D0, $00
    .byte $FD
    .byte $07, $87, $93
    .byte $47, $87, $95
    .byte $FF

Bank05_Room_24_Right:
    .byte $08, $12
    .byte $99, $0B
    .byte $BF, $38
    .byte $D8, $00
    .byte $FD
    .byte $11, $00, $1A
    .byte $21, $80, $1F
    .byte $51, $86, $8B
    .byte $FF

Bank05_Room_25_Left:
    .byte $00, $0B
    .byte $04, $0E
    .byte $37, $0A
    .byte $50, $01
    .byte $77, $0A
    .byte $80, $17
    .byte $C0, $18
    .byte $C4, $1B
    .byte $D4, $1C
    .byte $FD
    .byte $02, $B0
    .byte $01, $82, $27
    .byte $21, $83, $B5
    .byte $FF

Bank05_Room_25_Right:
    .byte $08, $0E
    .byte $0C, $0E
    .byte $8D, $1A
    .byte $C8, $18
    .byte $D8, $1C
    .byte $DC, $1C
    .byte $FD
    .byte $11, $82, $2B
    .byte $31, $83, $BA
    .byte $FF

Bank05_Room_26_Left:
    .byte $00, $0E
    .byte $04, $0E
    .byte $87, $1A
    .byte $C0, $18
    .byte $D0, $1C
    .byte $D4, $1C
    .byte $FD
    .byte $21, $82, $26
    .byte $41, $83, $B3
    .byte $FF

Bank05_Room_26_Right:
    .byte $08, $0E
    .byte $0C, $0E
    .byte $C8, $18
    .byte $CF, $1B
    .byte $D8, $1C
    .byte $DC, $1C
    .byte $FD
    .byte $31, $02, $2B
    .byte $51, $03, $BC
    .byte $FF

Bank05_Room_27_Left:
    .byte $00, $14
    .byte $B2, $04
    .byte $C0, $14
    .byte $D0, $00
    .byte $FD
    .byte $07, $87, $B3
    .byte $FF

Bank05_Room_27_Right:
    .byte $08, $14
    .byte $C9, $32
    .byte $CF, $43
    .byte $D8, $00
    .byte $FD
    .byte $11, $03, $29
    .byte $FF

Bank05_Room_28_Left:
    .byte $00, $14
    .byte $10, $0A
    .byte $60, $0A
    .byte $B0, $31
    .byte $B5, $04
    .byte $C7, $43
    .byte $E2, $33
    .byte $C1, $32
    .byte $D4, $24
    .byte $D1, $24
    .byte $FD
    .byte $11, $80, $27
    .byte $27, $87, $B6
    .byte $11, $82, $B7
    .byte $FF

Bank05_Room_28_Right:
    .byte $08, $14
    .byte $D8, $34
    .byte $C8, $34
    .byte $CA, $32
    .byte $D8, $2E
    .byte $D8, $00
    .byte $FF

;---------------------------------------[ Structure definitions ]------------------------------------

;The first byte of the structure definition states how many macros are in the first row of the
;structure. The the number of bytes after the macro number byte is equal to the value of the macro
;number byte and those bytes define what each macro in the row are. For example, if the macro number
;byte is #$08, the next 8 bytes represent 8 macros. The macro description bytes are the macro numbers
;and are multiplied by 4 to find the index to the desired macro in MacroDefs.  Any further bytes in
;the structure definition represent the next rows.  #$FF marks the end of the structure definition.


; $00 and $03 are stored together after the $1D left list.
; $41 follows the $1D right list.

; Structure $01
Bank05_LA9D2:
    .byte $01, $12
    .byte $01, $12
    .byte $01, $12
    .byte $FF

; Structure $02
Bank05_LA9D9:
    .byte $01, $13
    .byte $01, $13
    .byte $01, $13
    .byte $FF

; Structure $04
Bank05_LA9F9:
    .byte $02, $06, $07
    .byte $FF

; Structure $05
Bank05_LA9FD:
    .byte $01, $0A
    .byte $01, $0A
    .byte $FF

; Structure $06
Bank05_LAA02:
    .byte $01, $0B
    .byte $01, $0B
    .byte $FF

; Structure $07
Bank05_LAA07:
    .byte $42, $08     ; repeat 2 macros
    .byte $02, $08, $05
    .byte $02, $09, $08
; Structure $22 - Last two rows of $07
Bank05_Struct_22:
    .byte $42, $08     ; repeat 2 macros
    .byte $02, $05, $08
    .byte $FF

; Structure $08
Bank05_LAA17:
    .byte $44, $08     ; repeat 4 macros
    .byte $04, $08, $09, $09, $08
    .byte $04, $08, $09, $09, $08

; Structure $23 — shared cropped/rectangular pattern
Bank05_Struct_23:
    .byte $44, $08     ; repeat 4 macros
    .byte $FF

; Structure $0A
Bank05_LAA32:
    .byte $01, $14
    .byte $01, $05
    .byte $01, $05
    .byte $01, $05
    .byte $01, $14
    .byte $FF

; Structure $0B
Bank05_LAA3D:
    .byte $44, $15     ; repeat 4 macros
    .byte $44, $15     ; repeat 4 macros
    .byte $44, $15     ; repeat 4 macros
; Structure $28 - Last two rows of $0B
Bank05_Struct_28:
    .byte $44, $15     ; repeat 4 macros
; Structure $29 - Last row of $0B
Bank05_Struct_29:
    .byte $44, $15     ; repeat 4 macros
    .byte $FF

; Structure $0C
Bank05_LAA57:
    .byte $42, $16     ; repeat 2 macros
    .byte $42, $16     ; repeat 2 macros
    .byte $42, $16     ; repeat 2 macros
    .byte $42, $16     ; repeat 2 macros
    .byte $FF

; Structure $0D
Bank05_LAA64:
    .byte $01, $17
    .byte $01, $17
    .byte $01, $17
    .byte $01, $17
    .byte $FF

; Structure $0E
Bank05_LAA6D:
    .byte $44, $11     ; repeat 4 macros
    .byte $44, $11     ; repeat 4 macros
    .byte $FF

; Structure $0F
Bank05_LAA78:
    .byte $44, $18     ; repeat 4 macros
    .byte $44, $19     ; repeat 4 macros
    .byte $FF

; Structure $10
Bank05_LAA83:
    .byte $01, $1B
    .byte $FF

; Structure $11
Bank05_LAA86:
    .byte $44, $1A     ; repeat 4 macros
    .byte $FF

; Structure $12
Bank05_LAA8C:
    .byte $08, $0F, $0F, $0F, $0F, $10, $10, $10, $10
    .byte $FF

; Structure $13
Bank05_LAA96:
    .byte $44, $0D     ; repeat 4 macros
    .byte $04, $0D, $0E, $0E, $0D
    .byte $04, $0D, $0E, $0E, $0D
    .byte $44, $0D     ; repeat 4 macros
    .byte $FF

; Structure $14
Bank05_LAAAB:
    .byte $48, $0D     ; repeat 8 macros
    .byte $08, $0D, $0E, $0E, $0E, $0E, $0E, $0E, $0D
    .byte $48, $0D     ; repeat 8 macros
    .byte $FF

; Structure $15
Bank05_LAAC7:
    .byte $44, $1C     ; repeat 4 macros
    .byte $44, $1C     ; repeat 4 macros
    .byte $FF

; Structure $16
Bank05_LAAD2:
    .byte $01, $1D
    .byte $01, $1D
    .byte $01, $1D
    .byte $FF

; Structure $36 - Room $1D right. The upper $17 supplies the right
; four macros of row $B. Draw only the left four, then both blocks.
Bank05_Struct_36:
    .byte $44, $1E
    .byte $08, $1E, $05, $05, $1E, $1E, $05, $05, $1E
    .byte $08, $1E, $05, $05, $1E, $1E, $05, $05, $1E
    .byte $48, $1E
    .byte $FF

; Structure $3A - Room $1C left. Continue into $17 after the door.
Bank05_Struct_3A:
    .byte $01, $12
    .byte $01, $12
    .byte $01, $12

; Structure $17
Bank05_LAAD9:
    .byte $44, $1E     ; repeat 4 macros
    .byte $04, $1E, $05, $05, $1E
    .byte $04, $1E, $05, $05, $1E
; Structure $35 - Last row of $17
Bank05_Struct_35:
    .byte $44, $1E     ; repeat 4 macros
    .byte $FF

; Structure $39 - Rooms $1C left and $1D right. Two stacked $18
; blocks share their middle row, so emit two rows and continue into $18.
Bank05_Struct_39:
    .byte $48, $1E
    .byte $08, $1E, $09, $09, $09, $09, $09, $09, $1E

; Structure $18
Bank05_LAAEE:
    .byte $48, $1E     ; repeat 8 macros
    .byte $08, $1E, $09, $09, $09, $09, $09, $09, $1E
    .byte $48, $1E     ; repeat 8 macros
    .byte $FF

; Structure $19
Bank05_LAB0A:
    .byte $01, $14
    .byte $01, $05
    .byte $01, $14
    .byte $FF

; Structure $1A
Bank05_LAB11:
    .byte $01, $04
    .byte $01, $04
    .byte $01, $04
    .byte $01, $04
    .byte $FF

; Structure $1B
Bank05_LAB1A:
    .byte $01, $1F
    .byte $FF

; Structure $1C
Bank05_LAB1D:
    .byte $44, $20     ; repeat 4 macros
    .byte $FF

; Structure $1D — shared cropped/rectangular pattern
; Elevator tracks
Bank05_Struct_1D:
    .byte $02, $02, $03
    .byte $02, $02, $03
    .byte $02, $02, $03
    .byte $02, $02, $03
    .byte $FF

; Structure $1E - Room $11 left half, one row per macro Y.
Bank05_Struct_1E:
    .byte $48, $08
    .byte $08, $08, $09, $09, $08, $08, $09, $09, $08
    .byte $08, $08, $09, $09, $08, $08, $09, $09, $08
    .byte $48, $08
    .byte $06, $08, $08, $15, $15, $15, $15
    .byte $06, $08, $09, $15, $15, $15, $15
    .byte $06, $08, $09, $15, $15, $15, $15
    .byte $07, $08, $08, $15, $15, $15, $15, $14
    .byte $07, $08, $09, $15, $15, $15, $15, $05
    .byte $07, $08, $09, $15, $15, $15, $15, $05
    .byte $07, $08, $08, $15, $15, $15, $15, $05
    .byte $48, $08
    .byte $08, $08, $09, $09, $08, $08, $09, $09, $08
    .byte $08, $08, $09, $09, $08, $08, $09, $09, $08
    .byte $48, $08
    .byte $FF

; Structure $1F — shared cropped/rectangular pattern
Bank05_Struct_1F:
    .byte $02, $08, $09
    .byte $FF

; Structure $21 — shared cropped/rectangular pattern
Bank05_Struct_21:
    .byte $42, $08     ; repeat 2 macros
    .byte $02, $08, $05
; Structure $20 — shared cropped/rectangular pattern
Bank05_Struct_20:
    .byte $02, $09, $08
    .byte $FF

; Structure $24 — shared cropped/rectangular pattern
Bank05_Struct_24:
    .byte $44, $00     ; repeat 4 macros
    .byte $44, $01     ; repeat 4 macros
    .byte $FF

; Structure $27 — shared cropped/rectangular pattern
Bank05_Struct_27:
    .byte $01, $05
; Structure $26 — shared cropped/rectangular pattern
Bank05_Struct_26:
    .byte $01, $14
    .byte $FF

; Structure $2A — shared cropped/rectangular pattern
Bank05_Struct_2A:
    .byte $42, $1A     ; repeat 2 macros
    .byte $FF

; Structure $2B — shared cropped/rectangular pattern
Bank05_Struct_2B:
    .byte $44, $0F     ; repeat 4 macros
    .byte $FF

; Structure $2C — shared cropped/rectangular pattern
Bank05_Struct_2C:
    .byte $01, $1A
    .byte $FF

; Structure $2D — shared cropped/rectangular pattern
Bank05_Struct_2D:
    .byte $42, $00     ; repeat 2 macros
    .byte $42, $01     ; repeat 2 macros
    .byte $FF

; Structure $2E — shared cropped/rectangular pattern
Bank05_Struct_2E:
    .byte $01, $00
    .byte $01, $01
    .byte $FF

; Structure $2F — shared cropped/rectangular pattern
Bank05_Struct_2F:
    .byte $01, $08

; Structure $25 — shared cropped/rectangular pattern
Bank05_Struct_25:
    .byte $01, $08
    .byte $FF

; Structure $30 — shared cropped/rectangular pattern
Bank05_Struct_30:
    .byte $01, $11
    .byte $01, $11
    .byte $FF

; Structure $31 — shared cropped/rectangular pattern
Bank05_Struct_31:
    .byte $01, $14
    .byte $01, $05

; Structure $47 — shared cropped/rectangular pattern
Bank05_Struct_47:
    .byte $01, $05

; Structure $3B — shared cropped/rectangular pattern
Bank05_Struct_3B:
    .byte $01, $05
    .byte $FF

; Structure $32 — shared cropped/rectangular pattern
Bank05_Struct_32:
    .byte $46, $0D     ; repeat 6 macros
    .byte $06, $0D, $0E, $0E, $0E, $0E, $0E
; Structure $33 — shared cropped/rectangular pattern
Bank05_Struct_33:
    .byte $46, $0D     ; repeat 6 macros
    .byte $FF

; Structure $34 — shared cropped/rectangular pattern
Bank05_Struct_34:
    .byte $01, $0D

; Structure $3D — shared cropped/rectangular pattern
Bank05_Struct_3D:
    .byte $01, $0D
    .byte $FF

; Structure $37 — shared cropped/rectangular pattern
Bank05_Struct_37:
    .byte $42, $10     ; repeat 2 macros
    .byte $FF

; Structure $38 — shared cropped/rectangular pattern
Bank05_Struct_38:
    .byte $01, $15
    .byte $01, $15
    .byte $01, $15
; Structure $3E — shared cropped/rectangular pattern
Bank05_Struct_3E:
    .byte $01, $15
    .byte $FF

; Structure $3C — shared cropped/rectangular pattern
Bank05_Struct_3C:
    .byte $01, $09
    .byte $FF

; Structure $40 — shared cropped/rectangular pattern
Bank05_Struct_40:
    .byte $42, $08     ; repeat 2 macros
    .byte $FF

; Structure $42 — shared cropped/rectangular pattern
Bank05_Struct_42:
    .byte $04, $08, $09, $09, $08
; Structure $09
Bank05_LAA2C:
    .byte $04, $08, $09, $09, $08
    .byte $FF

; Structure $43 — shared cropped/rectangular pattern
Bank05_Struct_43:
    .byte $01, $0D
    .byte $01, $0E
    .byte $FF

; Structure $44 — shared cropped/rectangular pattern
Bank05_Struct_44:
    .byte $01, $08
    .byte $01, $09
    .byte $01, $09
    .byte $01, $08
    .byte $FF

; Structure $45 — shared cropped/rectangular pattern
Bank05_Struct_45:
    .byte $44, $1E     ; repeat 4 macros
    .byte $04, $1E, $09, $09, $09
    .byte $FF

; Structure $46 — shared cropped/rectangular pattern
Bank05_Struct_46:
    .byte $04, $09, $09, $09, $1E
    .byte $FF

; Structure $48 — shared cropped/rectangular pattern
Bank05_Struct_48:
    .byte $04, $0D, $0E, $0E, $0D
    .byte $FF

; Structure $49 — shared cropped/rectangular pattern
Bank05_Struct_49:
    .byte $01, $16
    .byte $01, $16

; Structure $3F — shared cropped/rectangular pattern
Bank05_Struct_3F:
    .byte $01, $16
    .byte $FF

; Structure $4A — four $0D macros, bounds-safe form of $33 at x=$0C
Bank05_Struct_4A:
    .byte $44, $0D
    .byte $FF

Bank05_Struct_4B:
    .byte $48, $15
    .byte $48, $15
    .byte $48, $15
    .byte $48, $15
    .byte $48, $15
    .byte $48, $15
    .byte $48, $15
    .byte $FF

; Attribute Table

Bank05_DefaultAttrs:
    .byte $00

Bank05_Room_02_Attrs:
    .byte $E9, $33
    .byte $F1, $33
    .byte $EE, $CC
    .byte $F6, $CC
    .byte $E1, $3F
    .byte $E6, $CF
    .byte $00

Bank05_Room_03_Attrs:
    .byte $DF, $BB
    .byte $D7, $BF
    .byte $D8, $EE
    .byte $D0, $EF
    .byte $00

Bank05_Room_07_Attrs:
    .byte $E9, $DF
    .byte $D8, $EE
    .byte $D0, $EF
    .byte $F1, $FD
    .byte $00

Bank05_Room_08_Attrs:
    .byte $C9, $DD
    .byte $00

Bank05_Room_09_Attrs:
    .byte $CE, $77
    .byte $D8, $EE
    .byte $D0, $EF
    .byte $00

Bank05_Room_0A_Attrs:
    .byte $0C, $FF, $C0, $C7, $C8, $CF, $D0, $D8, $E0, $E7, $E8, $EF, $F0, $F7
    .byte $03, $0F, $E6, $F8, $FF
    .byte $DF, $88
    .byte $D7, $8F
    .byte $00

Bank05_Room_0B_Attrs:
    .byte $D9, $33
    .byte $F4, $33
    .byte $D1, $3F
    .byte $EC, $3F
    .byte $CB, $CC
    .byte $E3, $CC
    .byte $EE, $7F
    .byte $C3, $CF
    .byte $F6, $F7
    .byte $EB, $FC
    .byte $00

Bank05_Room_0C_Attrs:
    .byte $DF, $BB
    .byte $D7, $BF
    .byte $00

Bank05_Room_0D_Attrs:
    .byte $D0, $20
    .byte $D8, $22
    .byte $D7, $80
    .byte $DF, $88
    .byte $00

Bank05_Room_0F_Attrs:
    .byte $08, $0F, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $08, $F0, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $00

Bank05_Room_10_Attrs:
    .byte $08, $0F, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $06, $F0, $F0, $F1, $F2, $F3, $F4, $F5
    .byte $06, $FF, $E6, $E7, $EE, $EF, $F6, $F7
    .byte $D7, $80
    .byte $DF, $88
    .byte $00

Bank05_Room_11_Attrs:
    .byte $0C, $00, $C4, $C5, $C6, $C7, $D1, $D2, $D9, $DA, $E1, $E2, $E9, $EA
    .byte $E3, $CC
    .byte $EB, $CC
    .byte $DB, $CF
    .byte $00

Bank05_Room_12_Attrs:
    .byte $04, $CC, $C9, $D1, $E9, $EF
    .byte $D9, $FC
    .byte $F7, $FC
    .byte $DF, $BB
    .byte $D7, $BF
    .byte $E1, $CF
    .byte $D8, $EE
    .byte $D0, $EF
    .byte $00

Bank05_Room_13_Attrs:
    .byte $0D, $5F, $C9, $CA, $CB, $CC, $E1, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $07, $00, $C1, $C2, $C3, $C4, $C5, $C6, $C7
    .byte $04, $F5, $F1, $F2, $F4, $F6
    .byte $04, $FF, $C8, $E0, $E8, $F0
    .byte $03, $11, $E5, $EB, $ED
    .byte $03, $F1, $F3, $F5, $F7
    .byte $EF, $15
    .byte $C0, $33
    .byte $E2, $57
    .byte $D8, $66
    .byte $D0, $6F
    .byte $00

Bank05_Room_14_Attrs:
    .byte $09, $00, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $E9
    .byte $08, $5F, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $04, $44, $E3, $E5, $EB, $ED
    .byte $04, $F5, $F0, $F2, $F4, $F6
    .byte $03, $F4, $F3, $F5, $F7
    .byte $EF, $45
    .byte $F1, $F0
    .byte $00

Bank05_Room_15_Attrs:
    .byte $0A, $00, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $CE, $CF
    .byte $09, $5F, $E6, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $03, $44, $E3, $E9, $EB
    .byte $03, $F5, $F0, $F5, $F6
    .byte $03, $FF, $E7, $EF, $F7
    .byte $E2, $11
    .byte $EA, $11
    .byte $F2, $F1
    .byte $F4, $F1
    .byte $F1, $F4
    .byte $F3, $F4
    .byte $EC, $15
    .byte $D6, $50
    .byte $D7, $90
    .byte $DF, $99
    .byte $00

Bank05_Room_16_Attrs:
    .byte $04, $5F, $FC, $FD, $FE, $FF
    .byte $04, $F5, $F4, $F5, $F6, $F7
    .byte $D0, $65
    .byte $D8, $66
    .byte $00

Bank05_Room_17_Attrs:
    .byte $E1, $F5
    .byte $E2, $F5
    .byte $E6, $75
    .byte $E5, $D5
    .byte $00

Bank05_Room_18_Attrs:
    .byte $F2, $57
    .byte $F6, $57
    .byte $F1, $5D
    .byte $F5, $5D
    .byte $00

Bank05_Room_19_Attrs:
    .byte $06, $5F, $F8, $F9, $FA, $FB, $FC, $FD
    .byte $06, $F5, $F0, $F1, $F2, $F3, $F4, $F5
    .byte $FE, $57
    .byte $F6, $75
    .byte $D7, $95
    .byte $DF, $99
    .byte $00

Bank05_Room_1A_Attrs:
    .byte $18, $55, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $C8, $C9, $CA, $CB, $CC, $CD, $CE, $CF, $D0, $D1, $D2, $D3, $D4, $D5, $D6, $D7
    .byte $05, $05, $F9, $FA, $FC, $FE, $FF
    .byte $04, $50, $F1, $F2, $F6, $F7
    .byte $F0, $F0
    .byte $F4, $F0
    .byte $FB, $07
    .byte $FD, $0D
    .byte $F8, $0F
    .byte $F3, $70
    .byte $F5, $D0
    .byte $00

Bank05_Room_1B_Attrs:
    .byte $E6, $75
    .byte $E5, $D5
    .byte $E1, $F5
    .byte $00

Bank05_Room_1C_Attrs:
    .byte $04, $AF, $FC, $FD, $FE, $FF
    .byte $04, $FA, $F4, $F5, $F6, $F7
    .byte $03, $88, $CC, $D4, $E6
    .byte $DC, $A8
    .byte $EE, $A8
    .byte $DF, $22
    .byte $D7, $2A
    .byte $00

Bank05_Room_1D_Attrs:
    .byte $04, $AF, $F8, $F9, $FA, $FB
    .byte $04, $FA, $F0, $F1, $F2, $F3
    .byte $E0, $88
    .byte $EA, $88
    .byte $D8, $8A
    .byte $E2, $8A
    .byte $00

Bank05_Room_1E_Attrs:
    .byte $10, $AA, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $E8, $E9, $EA, $EB, $EC, $ED, $EE, $EF
    .byte $08, $0A, $C8, $C9, $CA, $CB, $CC, $CD, $CE, $CF
    .byte $08, $0F, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $08, $FA, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $00

Bank05_Room_1F_Attrs:
    .byte $08, $AF, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $08, $FA, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $00

Bank05_Room_20_Attrs:
    .byte $0C, $0A, $CA, $CB, $CC, $CD, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $0C, $AA, $C2, $C3, $C4, $C5, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $D0, $20
    .byte $D8, $22
    .byte $00

Bank05_Room_22_Attrs:
    .byte $0C, $0A, $CA, $CB, $CC, $CD, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $0C, $AA, $C2, $C3, $C4, $C5, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $D7, $80
    .byte $DF, $88
    .byte $00

Bank05_Init:
    LDA #$00                ;GameMode = play.
    STA GameMode            ;
    JSR ScreenNmiOff        ;($C45D)Disable screen and Vblank.
    lda #$06
RidleyGFX_Loop:
    pha 
    tax 
    ldy RidleyGFXTable, x
    JSR LoadGFX
    pla 
    sec  
    sbc #$01 
    bpl RidleyGFX_Loop
    jsr LoadEntry_19_and_16_GFX
    JMP NmiOn               ;($C487)Turn on VBlank interrupts.

;-----------------------------------[ Enemy animation data tables ]----------------------------------

.advance RoomAttrTbl_Hi
    .byte >Bank05_DefaultAttrs     ; Room $00
    .byte >Bank05_DefaultAttrs     ; Room $01
    .byte >Bank05_Room_02_Attrs    ; Room $02
    .byte >Bank05_Room_03_Attrs    ; Room $03
    .byte >Bank05_DefaultAttrs     ; Room $04
    .byte >Bank05_DefaultAttrs     ; Room $05
    .byte >Bank05_Room_03_Attrs    ; Room $06
    .byte >Bank05_Room_07_Attrs    ; Room $07
    .byte >Bank05_Room_08_Attrs    ; Room $08
    .byte >Bank05_Room_09_Attrs    ; Room $09
    .byte >Bank05_Room_0A_Attrs    ; Room $0A
    .byte >Bank05_Room_0B_Attrs    ; Room $0B
    .byte >Bank05_Room_0C_Attrs    ; Room $0C
    .byte >Bank05_Room_0D_Attrs    ; Room $0D
    .byte >Bank05_Room_0D_Attrs    ; Room $0E
    .byte >Bank05_Room_0F_Attrs    ; Room $0F
    .byte >Bank05_Room_10_Attrs    ; Room $10
    .byte >Bank05_Room_11_Attrs    ; Room $11
    .byte >Bank05_Room_12_Attrs    ; Room $12
    .byte >Bank05_Room_13_Attrs    ; Room $13
    .byte >Bank05_Room_14_Attrs    ; Room $14
    .byte >Bank05_Room_15_Attrs    ; Room $15
    .byte >Bank05_Room_16_Attrs    ; Room $16
    .byte >Bank05_Room_17_Attrs    ; Room $17
    .byte >Bank05_Room_18_Attrs    ; Room $18
    .byte >Bank05_Room_19_Attrs    ; Room $19
    .byte >Bank05_Room_1A_Attrs    ; Room $1A
    .byte >Bank05_Room_1B_Attrs    ; Room $1B
    .byte >Bank05_Room_1C_Attrs    ; Room $1C
    .byte >Bank05_Room_1D_Attrs    ; Room $1D
    .byte >Bank05_Room_1E_Attrs    ; Room $1E
    .byte >Bank05_Room_1F_Attrs    ; Room $1F
    .byte >Bank05_Room_20_Attrs    ; Room $20
    .byte >Bank05_Room_1F_Attrs    ; Room $21
    .byte >Bank05_Room_22_Attrs    ; Room $22
    .byte >Bank05_Room_23_Attrs    ; Room $23
    .byte >Bank05_Room_24_Attrs    ; Room $24
    .byte >Bank05_Room_25_Attrs    ; Room $25
    .byte >Bank05_Room_26_Attrs    ; Room $26
    .byte >Bank05_Room_27_Attrs    ; Room $27
    .byte >Bank05_Room_28_Attrs    ; Room $28
    .byte >Bank05_Room_29_Attrs    ; Room $29

.advance RoomAttrTbl_Lo
    .byte <Bank05_DefaultAttrs     ; Room $00
    .byte <Bank05_DefaultAttrs     ; Room $01
    .byte <Bank05_Room_02_Attrs    ; Room $02
    .byte <Bank05_Room_03_Attrs    ; Room $03
    .byte <Bank05_DefaultAttrs     ; Room $04
    .byte <Bank05_DefaultAttrs     ; Room $05
    .byte <Bank05_Room_03_Attrs    ; Room $06
    .byte <Bank05_Room_07_Attrs    ; Room $07
    .byte <Bank05_Room_08_Attrs    ; Room $08
    .byte <Bank05_Room_09_Attrs    ; Room $09
    .byte <Bank05_Room_0A_Attrs    ; Room $0A
    .byte <Bank05_Room_0B_Attrs    ; Room $0B
    .byte <Bank05_Room_0C_Attrs    ; Room $0C
    .byte <Bank05_Room_0D_Attrs    ; Room $0D
    .byte <Bank05_Room_0D_Attrs    ; Room $0E
    .byte <Bank05_Room_0F_Attrs    ; Room $0F
    .byte <Bank05_Room_10_Attrs    ; Room $10
    .byte <Bank05_Room_11_Attrs    ; Room $11
    .byte <Bank05_Room_12_Attrs    ; Room $12
    .byte <Bank05_Room_13_Attrs    ; Room $13
    .byte <Bank05_Room_14_Attrs    ; Room $14
    .byte <Bank05_Room_15_Attrs    ; Room $15
    .byte <Bank05_Room_16_Attrs    ; Room $16
    .byte <Bank05_Room_17_Attrs    ; Room $17
    .byte <Bank05_Room_18_Attrs    ; Room $18
    .byte <Bank05_Room_19_Attrs    ; Room $19
    .byte <Bank05_Room_1A_Attrs    ; Room $1A
    .byte <Bank05_Room_1B_Attrs    ; Room $1B
    .byte <Bank05_Room_1C_Attrs    ; Room $1C
    .byte <Bank05_Room_1D_Attrs    ; Room $1D
    .byte <Bank05_Room_1E_Attrs    ; Room $1E
    .byte <Bank05_Room_1F_Attrs    ; Room $1F
    .byte <Bank05_Room_20_Attrs    ; Room $20
    .byte <Bank05_Room_1F_Attrs    ; Room $21
    .byte <Bank05_Room_22_Attrs    ; Room $22
    .byte <Bank05_Room_23_Attrs    ; Room $23
    .byte <Bank05_Room_24_Attrs    ; Room $24
    .byte <Bank05_Room_25_Attrs    ; Room $25
    .byte <Bank05_Room_26_Attrs    ; Room $26
    .byte <Bank05_Room_27_Attrs    ; Room $27
    .byte <Bank05_Room_28_Attrs    ; Room $28
    .byte <Bank05_Room_29_Attrs    ; Room $29

Ridley_DefaultAttrs:
    ; Will read a $00 and not change anything

.advance EnemyAnimIndexTbl
    .byte $00, $01, $FF 
    .byte $02, $FF  
    .byte $03, $04, $FF 
    .byte $07, $08, $FF 
    .byte $05, $06, $FF 
    .byte $09, $0A, $FF 
    .byte $0B, $FF  
    .byte $0C, $0D, $0E, $0F, $FF   
    .byte $10, $11, $12, $13, $FF   
    .byte $17, $18, $FF 
    .byte $19, $1A, $FF 
    .byte $1B, $FF  
    .byte $21, $22, $FF 
    .byte $27, $28, $29, $2A, $FF   
    .byte $2B, $2C, $2D, $2E, $FF   
    .byte $2F, $FF  
    .byte $42, $FF  
    .byte $43, $44, $F7, $FF    
    .byte $37, $FF, $38, $FF    
    .byte $30, $31, $FF 
    .byte $31, $32, $FF 
    .byte $33, $34, $FF 
    .byte $34, $35, $FF 
    .byte $58, $59, $FF 
    .byte $5A, $5B, $FF 
    .byte $5C, $5D, $FF 
    .byte $5E, $5F, $FF 
    .byte $60, $FF  
    .byte $61, $F7, $62, $F7, $FF   
    .byte $66, $67, $FF 
    .byte $69, $6A, $FF 
    .byte $68, $FF  
    .byte $6B, $FF  
    .byte $66, $FF  
    .byte $69, $FF

;----------------------------[ Enemy sprite drawing pointer tables ]---------------------------------

.advance EnemyFramePtrTbl_Hi

    .byte >Bank05_L9DD8, >Bank05_L9DDD, >Bank05_L9DE2, >Bank05_L9DE7, >Bank05_L9DFA, >Bank05_L9E0E, >Bank05_L9E24, >Bank05_L9E3A
    .byte >Bank05_L9E4D, >Bank05_L9E61, >Bank05_L9E77, >Bank05_L9E8D, >Bank05_L9E97, >Bank05_L9E9C, >Bank05_L9EA1, >Bank05_L9EA6
    .byte >Bank05_L9EAB, >Bank05_L9EB0, >Bank05_L9EB5, >Bank05_L9EBA, >Bank05_L9EBF, >Bank05_L9EBF, >Bank05_L9EBF, >Bank05_L9EBF
    .byte >Bank05_L9ECE, >Bank05_L9EDD, >Bank05_L9EEE, >Bank05_L9EFF, >Bank05_L9F07, >Bank05_L9F07, >Bank05_L9F07, >Bank05_L9F07
    .byte >Bank05_L9F07, >Bank05_L9F07, >Bank05_L9F0F, >Bank05_L9F17, >Bank05_L9F17, >Bank05_L9F17, >Bank05_L9F17, >Bank05_L9F17
    .byte >Bank05_L9F23, >Bank05_L9F31, >Bank05_L9F3F, >Bank05_L9F4D, >Bank05_L9F59, >Bank05_L9F67, >Bank05_L9F75, >Bank05_L9F83
    .byte >Bank05_L9F8E, >Bank05_L9F9C, >Bank05_L9FAA, >Bank05_L9FB6, >Bank05_L9FC4, >Bank05_L9FD2, >Bank05_L9FDE, >Bank05_L9FDE
    .byte >Bank05_L9FF2, >Bank05_LA006, >Bank05_LA006, >Bank05_LA006, >Bank05_LA006, >Bank05_LA006, >Bank05_LA006, >Bank05_LA006
    .byte >Bank05_LA006, >Bank05_LA006, >Bank05_LA006, >Bank05_LA00B, >Bank05_LA013, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B
    .byte >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B
    .byte >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B, >Bank05_LA01B
    .byte >Bank05_LA01B, >Bank05_LA027, >Bank05_LA033, >Bank05_LA03F, >Bank05_LA04B, >Bank05_LA057, >Bank05_LA063, >Bank05_LA06F
    .byte >Bank05_LA07B, >Bank05_LA083, >Bank05_LA091, >Bank05_LA0AB, >Bank05_LA0AB, >Bank05_LA0AB, >Bank05_LA0AB, >Bank05_LA0B3
    .byte >Bank05_LA0BB, >Bank05_LA0C3, >Bank05_LA0CB, >Bank05_LA0D3, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB
    .byte >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB
    .byte >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB, >Bank05_LA0DB
    .byte >Bank05_LA0DB, >Bank05_LA0E1, >Bank05_LA0E6, >Bank05_LA0E6, >Bank05_LA0E6, >Bank05_LA0E6, >Bank05_LA0E6, >Bank05_LA0E6
    .byte >Bank05_LA0E6, >Bank05_LA0E6

.advance EnemyFramePtrTbl_Lo

    .byte <Bank05_L9DD8, <Bank05_L9DDD, <Bank05_L9DE2, <Bank05_L9DE7, <Bank05_L9DFA, <Bank05_L9E0E, <Bank05_L9E24, <Bank05_L9E3A
    .byte <Bank05_L9E4D, <Bank05_L9E61, <Bank05_L9E77, <Bank05_L9E8D, <Bank05_L9E97, <Bank05_L9E9C, <Bank05_L9EA1, <Bank05_L9EA6
    .byte <Bank05_L9EAB, <Bank05_L9EB0, <Bank05_L9EB5, <Bank05_L9EBA, <Bank05_L9EBF, <Bank05_L9EBF, <Bank05_L9EBF, <Bank05_L9EBF
    .byte <Bank05_L9ECE, <Bank05_L9EDD, <Bank05_L9EEE, <Bank05_L9EFF, <Bank05_L9F07, <Bank05_L9F07, <Bank05_L9F07, <Bank05_L9F07
    .byte <Bank05_L9F07, <Bank05_L9F07, <Bank05_L9F0F, <Bank05_L9F17, <Bank05_L9F17, <Bank05_L9F17, <Bank05_L9F17, <Bank05_L9F17
    .byte <Bank05_L9F23, <Bank05_L9F31, <Bank05_L9F3F, <Bank05_L9F4D, <Bank05_L9F59, <Bank05_L9F67, <Bank05_L9F75, <Bank05_L9F83
    .byte <Bank05_L9F8E, <Bank05_L9F9C, <Bank05_L9FAA, <Bank05_L9FB6, <Bank05_L9FC4, <Bank05_L9FD2, <Bank05_L9FDE, <Bank05_L9FDE
    .byte <Bank05_L9FF2, <Bank05_LA006, <Bank05_LA006, <Bank05_LA006, <Bank05_LA006, <Bank05_LA006, <Bank05_LA006, <Bank05_LA006
    .byte <Bank05_LA006, <Bank05_LA006, <Bank05_LA006, <Bank05_LA00B, <Bank05_LA013, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B
    .byte <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B
    .byte <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B, <Bank05_LA01B
    .byte <Bank05_LA01B, <Bank05_LA027, <Bank05_LA033, <Bank05_LA03F, <Bank05_LA04B, <Bank05_LA057, <Bank05_LA063, <Bank05_LA06F
    .byte <Bank05_LA07B, <Bank05_LA083, <Bank05_LA091, <Bank05_LA0AB, <Bank05_LA0AB, <Bank05_LA0AB, <Bank05_LA0AB, <Bank05_LA0B3
    .byte <Bank05_LA0BB, <Bank05_LA0C3, <Bank05_LA0CB, <Bank05_LA0D3, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB
    .byte <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB
    .byte <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB, <Bank05_LA0DB
    .byte <Bank05_LA0DB, <Bank05_LA0E1, <Bank05_LA0E6, <Bank05_LA0E6, <Bank05_LA0E6, <Bank05_LA0E6, <Bank05_LA0E6, <Bank05_LA0E6
    .byte <Bank05_LA0E6, <Bank05_LA0E6

.advance EnemyPlacePtrTbl_Hi

    .byte >Bank05_L9D22, >Bank05_L9D24, >Bank05_L9D3C, >Bank05_L9D60, >Bank05_L9D72, >Bank05_L9D64, >Bank05_L9D6E, >Bank05_L9D76
    .byte >Bank05_L9D82, >Bank05_L9D8A, >Bank05_L9D8A, >Bank05_L9DAA, >Bank05_L9DB8, >Bank05_L9DBC, >Bank05_L9DCC

.advance EnemyPlacePtrTbl_Lo

    .byte <Bank05_L9D22, <Bank05_L9D24, <Bank05_L9D3C, <Bank05_L9D60, <Bank05_L9D72, <Bank05_L9D64, <Bank05_L9D6E, <Bank05_L9D76
    .byte <Bank05_L9D82, <Bank05_L9D8A, <Bank05_L9D8A, <Bank05_L9DAA, <Bank05_L9DB8, <Bank05_L9DBC, <Bank05_L9DCC

;----------------------------[ Room and structure pointer tables ]-----------------------------------
.advance RoomPointerTable_Hi
    .byte >Bank05_LA23F    ; Room $00
    .byte >Bank05_LA23F    ; Room $01
    .byte >Bank05_LA247    ; Room $02
    .byte >Bank05_LA273    ; Room $03
    .byte >Bank05_LA29E    ; Room $04
    .byte >Bank05_LA2B2    ; Room $05
    .byte >Bank05_LA2E4    ; Room $06
    .byte >Bank05_LA30F    ; Room $07
    .byte >Bank05_LA34D    ; Room $08
    .byte >Bank05_LA383    ; Room $09
    .byte >Bank05_LA3B8    ; Room $0A
    .byte >Bank05_LA3F9    ; Room $0B
    .byte >Bank05_LA429    ; Room $0C
    .byte >Bank05_LA455    ; Room $0D
    .byte >Bank05_LA48C    ; Room $0E
    .byte >Bank05_LA4C3    ; Room $0F
    .byte >Bank05_LA4F6    ; Room $10
    .byte >Bank05_LA525    ; Room $11
    .byte >Bank05_LA555    ; Room $12
    .byte >Bank05_LA5A1    ; Room $13
    .byte >Bank05_LA5E5    ; Room $14
    .byte >Bank05_LA618    ; Room $15
    .byte >Bank05_LA653    ; Room $16
    .byte >Bank05_LA67C    ; Room $17
    .byte >Bank05_LA6A9    ; Room $18
    .byte >Bank05_LA6D6    ; Room $19
    .byte >Bank05_LA6FF    ; Room $1A
    .byte >Bank05_LA72C    ; Room $1B
    .byte >Bank05_LA76B    ; Room $1C
    .byte >Bank05_LA79D    ; Room $1D
    .byte >Bank05_LA7CF    ; Room $1E
    .byte >Bank05_LA7FC    ; Room $1F
    .byte >Bank05_LA826    ; Room $20
    .byte >Bank05_LA849    ; Room $21
    .byte >Bank05_LA867    ; Room $22
    .byte >Bank05_LA88D    ; Room $23
    .byte >Bank05_LA8BF    ; Room $24
    .byte >Bank05_LA8EC    ; Room $25
    .byte >Bank05_LA92A    ; Room $26
    .byte >Bank05_LA95D    ; Room $27
    .byte >Bank05_LA97B    ; Room $28
    .byte >Bank05_LA9A5    ; Room $29

.advance RoomPointerTable_Lo
    .byte <Bank05_LA23F    ; Room $00
    .byte <Bank05_LA23F    ; Room $01
    .byte <Bank05_LA247    ; Room $02
    .byte <Bank05_LA273    ; Room $03
    .byte <Bank05_LA29E    ; Room $04
    .byte <Bank05_LA2B2    ; Room $05
    .byte <Bank05_LA2E4    ; Room $06
    .byte <Bank05_LA30F    ; Room $07
    .byte <Bank05_LA34D    ; Room $08
    .byte <Bank05_LA383    ; Room $09
    .byte <Bank05_LA3B8    ; Room $0A
    .byte <Bank05_LA3F9    ; Room $0B
    .byte <Bank05_LA429    ; Room $0C
    .byte <Bank05_LA455    ; Room $0D
    .byte <Bank05_LA48C    ; Room $0E
    .byte <Bank05_LA4C3    ; Room $0F
    .byte <Bank05_LA4F6    ; Room $10
    .byte <Bank05_LA525    ; Room $11
    .byte <Bank05_LA555    ; Room $12
    .byte <Bank05_LA5A1    ; Room $13
    .byte <Bank05_LA5E5    ; Room $14
    .byte <Bank05_LA618    ; Room $15
    .byte <Bank05_LA653    ; Room $16
    .byte <Bank05_LA67C    ; Room $17
    .byte <Bank05_LA6A9    ; Room $18
    .byte <Bank05_LA6D6    ; Room $19
    .byte <Bank05_LA6FF    ; Room $1A
    .byte <Bank05_LA72C    ; Room $1B
    .byte <Bank05_LA76B    ; Room $1C
    .byte <Bank05_LA79D    ; Room $1D
    .byte <Bank05_LA7CF    ; Room $1E
    .byte <Bank05_LA7FC    ; Room $1F
    .byte <Bank05_LA826    ; Room $20
    .byte <Bank05_LA849    ; Room $21
    .byte <Bank05_LA867    ; Room $22
    .byte <Bank05_LA88D    ; Room $23
    .byte <Bank05_LA8BF    ; Room $24
    .byte <Bank05_LA8EC    ; Room $25
    .byte <Bank05_LA92A    ; Room $26
    .byte <Bank05_LA95D    ; Room $27
    .byte <Bank05_LA97B    ; Room $28
    .byte <Bank05_LA9A5    ; Room $29

;----------------------------------------[ Macro definitions ]---------------------------------------

;The macro definitions are simply index numbers into the pattern tables that represent the 4 quadrants
;of the macro definition. The bytes correspond to the following position in order: lower right tile,
;lower left tile, upper right tile, upper left tile. 

.advance MacroUpperRight
    .byte $FF, $F1, $A4, $FF, $80, $45, $FF, $FF, $60, $0C, $EC, $FF, $1C, $20, $25, $26
    .byte $2A, $18, $A0, $A1, $10, $04, $E0, $70, $FF, $44, $14, $88, $E8, $78, $55, $90
    .byte $C7

.advance MacroUpperLeft
    .byte $FF, $F1, $FF, $A5, $81, $46, $FF, $FF, $61, $0D, $FF, $EE, $1D, $21, $25, $27
    .byte $2B, $19, $A0, $A1, $11, $05, $E1, $71, $FF, $44, $15, $89, $E9, $79, $56, $91
    .byte $C8

.advance MacroLowerRight
    .byte $F0, $F1, $A4, $FF, $82, $45, $59, $5A, $62, $0E, $ED, $FF, $1E, $22, $24, $28
    .byte $2C, $1A, $A0, $A1, $12, $06, $E2, $72, $43, $44, $16, $8A, $EA, $7A, $57, $92
    .byte $C9

.advance MacroLowerLeft
    .byte $F0, $F1, $FF, $A5, $83, $46, $5A, $5B, $63, $0F, $FF, $EF, $1F, $23, $24, $29
    .byte $2D, $1B, $A0, $A1, $13, $07, $E3, $73, $43, $44, $17, $8B, $EB, $7B, $58, $93
    .byte $CA

;------------------------------------------[ Area music data ]---------------------------------------

;There are 3 control bytes associated with the music data and the rest are musical note indexes.
;If the byte has the binary format 1011xxxx ($Bx), then the byte is an index into the corresponding
;musical notes table and is used to set the note length until it is set by another note length
;byte. The lower 4 bits are the index into the note length table. Another control byte is the loop
;and counter btye. The loop and counter byte has the format 11xxxxxx. Bits 0 thru 6 contain the
;number of times to loop.  The third control byte is #$FF. This control byte marks the end of a loop
;and decrements the loop counter. If #$00 is found in the music data, the music has reached the end.
;A #$00 in any of the different music channel data segments will mark the end of the music. The
;remaining bytes are indexes into the MusicNotesTbl_B5 and should only be even numbers as there are 2
;bytes of data per musical note.

RidleyTriangleIndexData_B5:
Bank05_LB000:  .byte $B6           ;1 3/16 seconds
Bank05_LB001:  .byte $20           ;E3
Bank05_LB002:  .byte $B2           ;3/8 seconds
Bank05_LB003:  .byte $28           ;Ab3
Bank05_LB004:  .byte $B3           ;3/4 seconds
Bank05_LB005:  .byte $2C           ;A#3
Bank05_LB006:  .byte $34           ;D4
Bank05_LB007:  .byte $B4           ;1 1/2 seconds
Bank05_LB008:  .byte $30           ;C4
Bank05_LB009:  .byte $30           ;C4
Bank05_LB00A:  .byte $B3           ;3/4 seconds
Bank05_LB00B:  .byte $3C           ;F#4
Bank05_LB00C:  .byte $38           ;E4
Bank05_LB00D:  .byte $30           ;C4
Bank05_LB00E:  .byte $28           ;Ab3
Bank05_LB00F:  .byte $B4           ;1 1/2 seconds
Bank05_LB010:  .byte $24           ;F#3
Bank05_LB011:  .byte $24           ;F#3
Bank05_LB012:  .byte $1E           ;D#3
Bank05_LB013:  .byte $B3           ;3/4 seconds
Bank05_LB014:  .byte $2A           ;A3
Bank05_LB015:  .byte $26           ;G3
Bank05_LB016:  .byte $B4           ;1 1/2 seconds
Bank05_LB017:  .byte $2E           ;B3
Bank05_LB018:  .byte $2E           ;B3
Bank05_LB019:  .byte $B3           ;3/4 seconds
Bank05_LB01A:  .byte $32           ;C#4
Bank05_LB01B:  .byte $36           ;D#4
Bank05_LB01C:  .byte $2E           ;B3
Bank05_LB01D:  .byte $32           ;C#4
Bank05_LB01E:  .byte $B4           ;1 1/2 seconds
Bank05_LB01F:  .byte $2A           ;A3
Bank05_LB020:  .byte $2A           ;A3
Bank05_LB021:  .byte $00           ;End Ridley area music.

RidleySQ1IndexData_B5:
Bank05_LB022:  .byte $BA           ;3/64 seconds
Bank05_LB023:  .byte $02           ;No sound
Bank05_LB024:  .byte $D0           ;
Bank05_LB025:  .byte $B1           ;3/16 seconds   +
Bank05_LB026:  .byte $3C           ;F#4        |
Bank05_LB027:  .byte $40           ;Ab4        | Repeat 16 times
Bank05_LB028:  .byte $44           ;A#4        |
Bank05_LB029:  .byte $40           ;Ab4        +
Bank05_LB02A:  .byte $FF           ;
Bank05_LB02B:  .byte $D0           ;
Bank05_LB02C:  .byte $42           ;A4     +
Bank05_LB02D:  .byte $46           ;B4     | Repeat 16 times
Bank05_LB02E:  .byte $4A           ;C#5        |
Bank05_LB02F:  .byte $46           ;B4     +
Bank05_LB030:  .byte $FF           ;

RidleySQ2IndexData_B5:
Bank05_LB031:  .byte $D0           ;
Bank05_LB032:  .byte $B1           ;3/16 seconds   +
Bank05_LB033:  .byte $44           ;A#4        |
Bank05_LB034:  .byte $48           ;C5     | Repeat 16 times
Bank05_LB035:  .byte $4C           ;D5     |
Bank05_LB036:  .byte $48           ;C5     +
Bank05_LB037:  .byte $FF           ;
Bank05_LB038:  .byte $D0           ;
Bank05_LB039:  .byte $4A           ;C#5        +
Bank05_LB03A:  .byte $4E           ;D#5        | Repeat 16 times
Bank05_LB03B:  .byte $52           ;F5     |
Bank05_LB03C:  .byte $4E           ;D#5        +
Bank05_LB03D:  .byte $FF           ;
Bank05_LB03E:  .byte $00           ;End Ridley area music.

KraidSQ1IndexData_B5:
Bank05_LB03F:  .byte $B8           ;11/64 seconds
Bank05_LB040:  .byte $02           ;No sound

;SQ1 music data runs down into the SQ2 music data.
KraidSQ2IndexData_B5:
Bank05_LB041:  .byte $C4           ;
Bank05_LB042:  .byte $B3           ;1/2 seconds    +
Bank05_LB043:  .byte $38           ;E4     |
Bank05_LB044:  .byte $B2           ;1/4 seconds    |
Bank05_LB045:  .byte $2E           ;B3     |
Bank05_LB046:  .byte $B3           ;1/2 seconds    |
Bank05_LB047:  .byte $42           ;A4     |
Bank05_LB048:  .byte $B2           ;1/4 seconds    |
Bank05_LB049:  .byte $30           ;C4     | Repeat 4 times
Bank05_LB04A:  .byte $B3           ;1/2 seconds    |
Bank05_LB04B:  .byte $3C           ;F#4        |
Bank05_LB04C:  .byte $B2           ;1/4 seconds    |
Bank05_LB04D:  .byte $34           ;D4     |
Bank05_LB04E:  .byte $B3           ;1/2 seconds    |
Bank05_LB04F:  .byte $2E           ;B3     |
Bank05_LB050:  .byte $B2           ;1/4 seconds    |
Bank05_LB051:  .byte $2C           ;A#3        +
Bank05_LB052:  .byte $FF           ;
Bank05_LB053:  .byte $C2           ;
Bank05_LB054:  .byte $B3           ;1/2 seconds    +
Bank05_LB055:  .byte $3E           ;G4     |
Bank05_LB056:  .byte $B2           ;1/4 seconds    |
Bank05_LB057:  .byte $34           ;D4     |
Bank05_LB058:  .byte $B3           ;1/2 seconds    |
Bank05_LB059:  .byte $38           ;E4     |
Bank05_LB05A:  .byte $B2           ;1/4 seconds    |
Bank05_LB05B:  .byte $2E           ;B3     | Repeat 2 times
Bank05_LB05C:  .byte $B3           ;1/2 seconds    |
Bank05_LB05D:  .byte $3C           ;F#4        |
Bank05_LB05E:  .byte $B2           ;1/4 seconds    |
Bank05_LB05F:  .byte $34           ;D4     |
Bank05_LB060:  .byte $B3           ;1/2 seconds    |
Bank05_LB061:  .byte $42           ;A4     |
Bank05_LB062:  .byte $B2           ;1/4 seconds    |
Bank05_LB063:  .byte $38           ;E4     +
Bank05_LB064:  .byte $FF           ;
Bank05_LB065:  .byte $C4           ;
Bank05_LB066:  .byte $B1           ;1/8 seconds    +
Bank05_LB067:  .byte $3E           ;G4     |
Bank05_LB068:  .byte $2E           ;B3     |
Bank05_LB069:  .byte $3E           ;G4     |
Bank05_LB06A:  .byte $2E           ;B3     |
Bank05_LB06B:  .byte $3E           ;G4     |
Bank05_LB06C:  .byte $2E           ;B3     |
Bank05_LB06D:  .byte $44           ;A#4        |
Bank05_LB06E:  .byte $38           ;E4     |
Bank05_LB06F:  .byte $44           ;A#4        |
Bank05_LB070:  .byte $38           ;E4     |
Bank05_LB071:  .byte $44           ;A#4        | Repeat 4 times
Bank05_LB072:  .byte $38           ;E4     |
Bank05_LB073:  .byte $42           ;A4     |
Bank05_LB074:  .byte $30           ;C4     |
Bank05_LB075:  .byte $42           ;A4     |
Bank05_LB076:  .byte $30           ;C4     |
Bank05_LB077:  .byte $42           ;A4     |
Bank05_LB078:  .byte $30           ;C4     |
Bank05_LB079:  .byte $42           ;A4     |
Bank05_LB07A:  .byte $36           ;D#4        |
Bank05_LB07B:  .byte $3C           ;F#4        |
Bank05_LB07C:  .byte $36           ;D#4        |
Bank05_LB07D:  .byte $46           ;B4     |
Bank05_LB07E:  .byte $36           ;D#4        +
Bank05_LB07F:  .byte $FF           ;
Bank05_LB080:  .byte $C2           ;
Bank05_LB081:  .byte $3C           ;F#4        +
Bank05_LB082:  .byte $3E           ;G4     |
Bank05_LB083:  .byte $42           ;A4     |
Bank05_LB084:  .byte $46           ;B4     |
Bank05_LB085:  .byte $4C           ;D5     |
Bank05_LB086:  .byte $46           ;B4     |
Bank05_LB087:  .byte $54           ;F#5        |
Bank05_LB088:  .byte $4C           ;D5     |
Bank05_LB089:  .byte $42           ;A4     |
Bank05_LB08A:  .byte $3E           ;G4     |
Bank05_LB08B:  .byte $3C           ;F#4        | Repeat 2 times
Bank05_LB08C:  .byte $46           ;B4     |
Bank05_LB08D:  .byte $5A           ;A5     |
Bank05_LB08E:  .byte $54           ;F#5        |
Bank05_LB08F:  .byte $4C           ;D5     |
Bank05_LB090:  .byte $42           ;A4     |
Bank05_LB091:  .byte $3E           ;G4     |
Bank05_LB092:  .byte $3C           ;F#4        |
Bank05_LB093:  .byte $38           ;E4     |
Bank05_LB094:  .byte $3E           ;G4     |
Bank05_LB095:  .byte $42           ;A4     |
Bank05_LB096:  .byte $4C           ;D5     |
Bank05_LB097:  .byte $50           ;E5     |
Bank05_LB098:  .byte $02           ;No sound   +
Bank05_LB099:  .byte $FF           ;
Bank05_LB09A:  .byte $C4           ;
Bank05_LB09B:  .byte $B1           ;1/8 seconds    +
Bank05_LB09C:  .byte $5A           ;A5     |
Bank05_LB09D:  .byte $02           ;No sound   |
Bank05_LB09E:  .byte $56           ;G5     |
Bank05_LB09F:  .byte $02           ;No sound   |
Bank05_LB0A0:  .byte $54           ;F#5        |
Bank05_LB0A1:  .byte $02           ;No sound   | Repeat 4 times
Bank05_LB0A2:  .byte $50           ;E5     |
Bank05_LB0A3:  .byte $02           ;No sound   |
Bank05_LB0A4:  .byte $54           ;F#5        |
Bank05_LB0A5:  .byte $02           ;No sound   |
Bank05_LB0A6:  .byte $56           ;G5     |
Bank05_LB0A7:  .byte $02           ;No sound   +
Bank05_LB0A8:  .byte $FF           ;
Bank05_LB0A9:  .byte $00           ;End Kraid area music.

KraidTriangleIndexData_B5:
Bank05_LB0AA:  .byte $D0           ;
Bank05_LB0AB:  .byte $B2           ;1/4 seconds    +
Bank05_LB0AC:  .byte $20           ;E3     | Repeat 16 times
Bank05_LB0AD:  .byte $B3           ;1/2 seconds    |
Bank05_LB0AE:  .byte $38           ;E4     +
Bank05_LB0AF:  .byte $FF           ;
Bank05_LB0B0:  .byte $C2           ;
Bank05_LB0B1:  .byte $B2           ;1/4 seconds    +
Bank05_LB0B2:  .byte $18           ;C3     |
Bank05_LB0B3:  .byte $B3           ;1/2 seconds    |
Bank05_LB0B4:  .byte $30           ;C4     |
Bank05_LB0B5:  .byte $B2           ;1/4 seconds    |
Bank05_LB0B6:  .byte $18           ;C3     |
Bank05_LB0B7:  .byte $B3           ;1/2 seconds    |
Bank05_LB0B8:  .byte $30           ;C4     | Repeat 2 times
Bank05_LB0B9:  .byte $B2           ;1/4 seconds    |
Bank05_LB0BA:  .byte $1C           ;D3     |
Bank05_LB0BB:  .byte $B3           ;1/2 seconds    |
Bank05_LB0BC:  .byte $34           ;D4     |
Bank05_LB0BD:  .byte $B2           ;1/4 seconds    |
Bank05_LB0BE:  .byte $1C           ;D3     |
Bank05_LB0BF:  .byte $B3           ;1/2 seconds    |
Bank05_LB0C0:  .byte $34           ;D4     +
Bank05_LB0C1:  .byte $FF           ;
Bank05_LB0C2:  .byte $C4           ;
Bank05_LB0C3:  .byte $B2           ;1/4 seconds    +
Bank05_LB0C4:  .byte $20           ;E3     |
Bank05_LB0C5:  .byte $38           ;E4     |
Bank05_LB0C6:  .byte $50           ;E5     |
Bank05_LB0C7:  .byte $24           ;F#3        |
Bank05_LB0C8:  .byte $3C           ;F#4        | Repeat 4 times
Bank05_LB0C9:  .byte $54           ;F#5        |
Bank05_LB0CA:  .byte $22           ;F3     |
Bank05_LB0CB:  .byte $3A           ;F4     |
Bank05_LB0CC:  .byte $52           ;F5     |
Bank05_LB0CD:  .byte $16           ;B2     |
Bank05_LB0CE:  .byte $2E           ;B3     |
Bank05_LB0CF:  .byte $46           ;B4     +
Bank05_LB0D0:  .byte $FF           ;
Bank05_LB0D1:  .byte $C2           ;
Bank05_LB0D2:  .byte $B3           ;1/2 seconds    +
Bank05_LB0D3:  .byte $20           ;E3     |
Bank05_LB0D4:  .byte $B2           ;1/4 seconds    |
Bank05_LB0D5:  .byte $2E           ;B3     |
Bank05_LB0D6:  .byte $B3           ;1/2 seconds    |
Bank05_LB0D7:  .byte $30           ;C4     |
Bank05_LB0D8:  .byte $B2           ;1/4 seconds    |
Bank05_LB0D9:  .byte $2E           ;B3     | Repeat 2 times
Bank05_LB0DA:  .byte $B3           ;1/2 seconds    |
Bank05_LB0DB:  .byte $18           ;C3     |
Bank05_LB0DC:  .byte $B2           ;1/4 seconds    |
Bank05_LB0DD:  .byte $26           ;G3     |
Bank05_LB0DE:  .byte $B3           ;1/2 seconds    |
Bank05_LB0DF:  .byte $2A           ;A3     |
Bank05_LB0E0:  .byte $B2           ;1/4 seconds    |
Bank05_LB0E1:  .byte $2E           ;B3     +
Bank05_LB0E2:  .byte $FF           ;
Bank05_LB0E3:  .byte $C8           ;
Bank05_LB0E4:  .byte $B4           ;1 second   + Repeat 8 times
Bank05_LB0E5:  .byte $08           ;E2     +
Bank05_LB0E6:  .byte $FF           ;

.scend

Bank05_Room_23_Attrs:
    .byte $0F, $0F, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $07, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $05, $FF, $C0, $C8, $E0, $E8, $F0
    .byte $D8, $22
    .byte $D0, $2F
    .byte $00

Bank05_Room_24_Attrs:
    .byte $10, $5F, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $04, $F5, $E1, $E2, $F0, $F3
    .byte $03, $00, $E9, $EA, $ED
    .byte $03, $F0, $F1, $F2, $F5
    .byte $E4, $15
    .byte $EF, $15
    .byte $F4, $F1
    .byte $F7, $F1
    .byte $E5, $05
    .byte $EC, $11
    .byte $EE, $44
    .byte $E6, $45
    .byte $F6, $F4
    .byte $00

Bank05_Room_25_Attrs:
    .byte $0A, $00, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $C8, $C9
    .byte $04, $22, $D3, $DB, $E3, $EB
    .byte $E6, $66
    .byte $EE, $66
    .byte $D0, $A0
    .byte $D1, $A0
    .byte $CB, $2A
    .byte $00

Bank05_Room_26_Attrs:
    .byte $08, $00, $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7
    .byte $E3, $66
    .byte $EB, $66
    .byte $00

Bank05_Room_27_Attrs:
    .byte $09, $F5, $E9, $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $08, $5F, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $00

Bank05_Room_28_Attrs:
    .byte $07, $5F, $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $07, $F5, $F1, $F2, $F3, $F4, $F5, $F6, $F7
    .byte $05, $44, $C8, $D0, $D8, $E0, $E8
    .byte $C0, $45
    .byte $F8, $5C
    .byte $EB, $75
    .byte $F0, $C4
    .byte $EA, $D5
    .byte $00

Bank05_Room_29_Attrs:
    .byte $D0, $20
    .byte $D8, $22
    .byte $00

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

    ;Kraid area music.
    _LBD58:  .byte $00, $FF, $F0, $00, $00
    _LBD5D:  .word KraidSQ1IndexData_B5, KraidSQ2IndexData_B5, KraidTriangleIndexData_B5, $0000

    ;Item room music.
    _LBD65:  .byte $0B, $FF, $03, $00, $00
    _LBD6A:  .word _ItmRmSQ1Data, _ItmRmSQ2Data, _ItmRmTriData, $0000

    ;Ridley area music.
    _LBD72:  .byte $0B, $FF, $F0, $01, $01
    _LBD77:  .word RidleySQ1IndexData_B5, RidleySQ2IndexData_B5, RidleyTriangleIndexData_B5, $0000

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

    ;Brinstar music(not used this memory page).
    _LBDB3:  .byte $0B, $FF, $00, $02, $03
    _LBDB8:  .word $0100, $0300, $0500, $0700

    ;Tourian music
    _LBDC0:  .byte $0B, $FF, $03, $00, $00
    _LBDC5:  .word _TourianSQ1Data, _TourianSQ2Data, _TourianTriData, $0000

    .include "Sound_Engine_Common_2.asm"
.scend

;----------------------------------- Struct Pointer Table -------------------------------------------
.advance StructPointerTable_Hi
    .byte >Bank05_LA9BF         ; Struct $00
    .byte >Bank05_LA9D2         ; Struct $01
    .byte >Bank05_LA9D9         ; Struct $02
    .byte >Bank05_LA9E0         ; Struct $03
    .byte >Bank05_LA9F9         ; Struct $04
    .byte >Bank05_LA9FD         ; Struct $05
    .byte >Bank05_LAA02         ; Struct $06
    .byte >Bank05_LAA07         ; Struct $07
    .byte >Bank05_LAA17         ; Struct $08
    .byte >Bank05_LAA2C         ; Struct $09
    .byte >Bank05_LAA32         ; Struct $0A
    .byte >Bank05_LAA3D         ; Struct $0B
    .byte >Bank05_LAA57         ; Struct $0C
    .byte >Bank05_LAA64         ; Struct $0D
    .byte >Bank05_LAA6D         ; Struct $0E
    .byte >Bank05_LAA78         ; Struct $0F
    .byte >Bank05_LAA83         ; Struct $10
    .byte >Bank05_LAA86         ; Struct $11
    .byte >Bank05_LAA8C         ; Struct $12
    .byte >Bank05_LAA96         ; Struct $13
    .byte >Bank05_LAAAB         ; Struct $14
    .byte >Bank05_LAAC7         ; Struct $15
    .byte >Bank05_LAAD2         ; Struct $16
    .byte >Bank05_LAAD9         ; Struct $17
    .byte >Bank05_LAAEE         ; Struct $18
    .byte >Bank05_LAB0A         ; Struct $19
    .byte >Bank05_LAB11         ; Struct $1A
    .byte >Bank05_LAB1A         ; Struct $1B
    .byte >Bank05_LAB1D         ; Struct $1C
    .byte >Bank05_Struct_1D     ; Struct $1D
    .byte >Bank05_Struct_1E     ; Struct $1E
    .byte >Bank05_Struct_1F     ; Struct $1F
    .byte >Bank05_Struct_20     ; Struct $20
    .byte >Bank05_Struct_21     ; Struct $21
    .byte >Bank05_Struct_22     ; Struct $22
    .byte >Bank05_Struct_23     ; Struct $23
    .byte >Bank05_Struct_24     ; Struct $24
    .byte >Bank05_Struct_25     ; Struct $25
    .byte >Bank05_Struct_26     ; Struct $26
    .byte >Bank05_Struct_27     ; Struct $27
    .byte >Bank05_Struct_28     ; Struct $28
    .byte >Bank05_Struct_29     ; Struct $29
    .byte >Bank05_Struct_2A     ; Struct $2A
    .byte >Bank05_Struct_2B     ; Struct $2B
    .byte >Bank05_Struct_2C     ; Struct $2C
    .byte >Bank05_Struct_2D     ; Struct $2D
    .byte >Bank05_Struct_2E     ; Struct $2E
    .byte >Bank05_Struct_2F     ; Struct $2F
    .byte >Bank05_Struct_30     ; Struct $30
    .byte >Bank05_Struct_31     ; Struct $31
    .byte >Bank05_Struct_32     ; Struct $32
    .byte >Bank05_Struct_33     ; Struct $33
    .byte >Bank05_Struct_34     ; Struct $34
    .byte >Bank05_Struct_35     ; Struct $35
    .byte >Bank05_Struct_36     ; Struct $36
    .byte >Bank05_Struct_37     ; Struct $37
    .byte >Bank05_Struct_38     ; Struct $38
    .byte >Bank05_Struct_39     ; Struct $39
    .byte >Bank05_Struct_3A     ; Struct $3A
    .byte >Bank05_Struct_3B     ; Struct $3B
    .byte >Bank05_Struct_3C     ; Struct $3C
    .byte >Bank05_Struct_3D     ; Struct $3D
    .byte >Bank05_Struct_3E     ; Struct $3E
    .byte >Bank05_Struct_3F     ; Struct $3F
    .byte >Bank05_Struct_40     ; Struct $40
    .byte >Bank05_Struct_41     ; Struct $41
    .byte >Bank05_Struct_42     ; Struct $42
    .byte >Bank05_Struct_43     ; Struct $43
    .byte >Bank05_Struct_44     ; Struct $44
    .byte >Bank05_Struct_45     ; Struct $45
    .byte >Bank05_Struct_46     ; Struct $46
    .byte >Bank05_Struct_47     ; Struct $47
    .byte >Bank05_Struct_48     ; Struct $48
    .byte >Bank05_Struct_49     ; Struct $49
    .byte >Bank05_Struct_4A     ; Struct $4A
    .byte >Bank05_Struct_4B     ; Struct $4B

.advance StructPointerTable_Lo
    .byte <Bank05_LA9BF         ; Struct $00
    .byte <Bank05_LA9D2         ; Struct $01
    .byte <Bank05_LA9D9         ; Struct $02
    .byte <Bank05_LA9E0         ; Struct $03
    .byte <Bank05_LA9F9         ; Struct $04
    .byte <Bank05_LA9FD         ; Struct $05
    .byte <Bank05_LAA02         ; Struct $06
    .byte <Bank05_LAA07         ; Struct $07
    .byte <Bank05_LAA17         ; Struct $08
    .byte <Bank05_LAA2C         ; Struct $09
    .byte <Bank05_LAA32         ; Struct $0A
    .byte <Bank05_LAA3D         ; Struct $0B
    .byte <Bank05_LAA57         ; Struct $0C
    .byte <Bank05_LAA64         ; Struct $0D
    .byte <Bank05_LAA6D         ; Struct $0E
    .byte <Bank05_LAA78         ; Struct $0F
    .byte <Bank05_LAA83         ; Struct $10
    .byte <Bank05_LAA86         ; Struct $11
    .byte <Bank05_LAA8C         ; Struct $12
    .byte <Bank05_LAA96         ; Struct $13
    .byte <Bank05_LAAAB         ; Struct $14
    .byte <Bank05_LAAC7         ; Struct $15
    .byte <Bank05_LAAD2         ; Struct $16
    .byte <Bank05_LAAD9         ; Struct $17
    .byte <Bank05_LAAEE         ; Struct $18
    .byte <Bank05_LAB0A         ; Struct $19
    .byte <Bank05_LAB11         ; Struct $1A
    .byte <Bank05_LAB1A         ; Struct $1B
    .byte <Bank05_LAB1D         ; Struct $1C
    .byte <Bank05_Struct_1D     ; Struct $1D
    .byte <Bank05_Struct_1E     ; Struct $1E
    .byte <Bank05_Struct_1F     ; Struct $1F
    .byte <Bank05_Struct_20     ; Struct $20
    .byte <Bank05_Struct_21     ; Struct $21
    .byte <Bank05_Struct_22     ; Struct $22
    .byte <Bank05_Struct_23     ; Struct $23
    .byte <Bank05_Struct_24     ; Struct $24
    .byte <Bank05_Struct_25     ; Struct $25
    .byte <Bank05_Struct_26     ; Struct $26
    .byte <Bank05_Struct_27     ; Struct $27
    .byte <Bank05_Struct_28     ; Struct $28
    .byte <Bank05_Struct_29     ; Struct $29
    .byte <Bank05_Struct_2A     ; Struct $2A
    .byte <Bank05_Struct_2B     ; Struct $2B
    .byte <Bank05_Struct_2C     ; Struct $2C
    .byte <Bank05_Struct_2D     ; Struct $2D
    .byte <Bank05_Struct_2E     ; Struct $2E
    .byte <Bank05_Struct_2F     ; Struct $2F
    .byte <Bank05_Struct_30     ; Struct $30
    .byte <Bank05_Struct_31     ; Struct $31
    .byte <Bank05_Struct_32     ; Struct $32
    .byte <Bank05_Struct_33     ; Struct $33
    .byte <Bank05_Struct_34     ; Struct $34
    .byte <Bank05_Struct_35     ; Struct $35
    .byte <Bank05_Struct_36     ; Struct $36
    .byte <Bank05_Struct_37     ; Struct $37
    .byte <Bank05_Struct_38     ; Struct $38
    .byte <Bank05_Struct_39     ; Struct $39
    .byte <Bank05_Struct_3A     ; Struct $3A
    .byte <Bank05_Struct_3B     ; Struct $3B
    .byte <Bank05_Struct_3C     ; Struct $3C
    .byte <Bank05_Struct_3D     ; Struct $3D
    .byte <Bank05_Struct_3E     ; Struct $3E
    .byte <Bank05_Struct_3F     ; Struct $3F
    .byte <Bank05_Struct_40     ; Struct $40
    .byte <Bank05_Struct_41     ; Struct $41
    .byte <Bank05_Struct_42     ; Struct $42
    .byte <Bank05_Struct_43     ; Struct $43
    .byte <Bank05_Struct_44     ; Struct $44
    .byte <Bank05_Struct_45     ; Struct $45
    .byte <Bank05_Struct_46     ; Struct $46
    .byte <Bank05_Struct_47     ; Struct $47
    .byte <Bank05_Struct_48     ; Struct $48
    .byte <Bank05_Struct_49     ; Struct $49
    .byte <Bank05_Struct_4A     ; Struct $4A
    .byte <Bank05_Struct_4B     ; Struct $4B
;----------------------------------------------------------------------------------------------------

RESET_Bank05:
Bank05_LBFB0:  SEI                     ;Disables interrupt.
Bank05_LBFB1:  CLD                     ;Sets processor to binary mode.
Bank05_LBFB2:  LDX #$00                ;
Bank05_LBFB4:  STX PPUControl0         ;Clear PPU control registers.
Bank05_LBFB7:  STX PPUControl1         ;
Bank05_LBFBA:* LDA PPUStatus           ;
Bank05_LBFBD:  BPL -                   ;Wait for VBlank.
Bank05_LBFBF:* LDA PPUStatus           ;
Bank05_LBFC2:  BPL -                   ;
Bank05_LBFC4:  ORA #$FF                ;
Bank05_LBFC6:  STA MMC1Reg0            ;Reset MMC1 chip.
Bank05_LBFC9:  STA MMC1Reg1            ;(MSB is set).
Bank05_LBFCC:  STA MMC1Reg2            ;
Bank05_LBFCF:  STA MMC1Reg3            ;
Bank05_LBFD2:  JMP Startup             ;($C01A)Does preliminry housekeeping.

;----------------------------------------------------------------------------------------------------

.advance InterruptVectors

;Interrupt vectors.
.word NMI               ;($C0D9)NMI vector.
.word RESET_Bank05      ;($FFB0)Reset vector.
.word RESET_Bank05      ;($FFB0)IRQ vector.