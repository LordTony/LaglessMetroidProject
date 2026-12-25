;Norfair bank.

.include "Game_Start_Common.asm"

;------------------------------------------[ Graphics data ]-----------------------------------------

;Norfair enemy tile patterns.
GFXNorfairEnemies:
Bank02_L8D60:  .byte $38, $7C, $A6, $FA, $BE, $FA, $6C, $38, $30, $6C, $06, $FA, $BA, $D2, $0C, $38
Bank02_L8D70:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8D80:  .byte $03, $FF, $1F, $3F, $3F, $7F, $7F, $FF, $00, $00, $04, $08, $00, $00, $00, $00
Bank02_L8D90:  .byte $C0, $F0, $FE, $FE, $FE, $FF, $BF, $2C, $00, $00, $0E, $1E, $1E, $1C, $38, $20
Bank02_L8DA0:  .byte $C0, $F0, $F8, $FC, $FE, $FF, $9F, $0C, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8DB0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8DC0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8DD0:  .byte $00, $08, $10, $60, $80, $80, $00, $00, $04, $04, $06, $0E, $9C, $BC, $7C, $7C
Bank02_L8DE0:  .byte $00, $0C, $02, $03, $1C, $29, $41, $08, $00, $00, $00, $00, $02, $05, $05, $04
Bank02_L8DF0:  .byte $00, $08, $10, $60, $80, $80, $00, $00, $04, $04, $06, $0E, $9C, $B8, $70, $70
Bank02_L8E00:  .byte $01, $2B, $0D, $27, $5B, $07, $5B, $2F, $01, $2B, $0D, $27, $5B, $07, $5B, $2F
Bank02_L8E10:  .byte $00, $46, $69, $B8, $E4, $E8, $8C, $66, $00, $40, $60, $B8, $E4, $E0, $80, $06
Bank02_L8E20:  .byte $00, $00, $00, $02, $51, $0B, $2D, $1F, $00, $00, $00, $02, $51, $0B, $2D, $1F
Bank02_L8E30:  .byte $20, $48, $62, $AC, $F9, $EF, $FA, $FF, $20, $48, $62, $AC, $F9, $EF, $FA, $FF
Bank02_L8E40:  .byte $1C, $78, $FE, $FF, $E5, $CC, $C8, $40, $00, $00, $40, $40, $00, $80, $C8, $40
Bank02_L8E50:  .byte $3C, $7E, $FF, $3C, $DB, $E7, $5A, $3C, $00, $20, $00, $00, $C3, $E7, $42, $00
Bank02_L8E60:  .byte $00, $00, $00, $08, $5A, $A3, $DB, $5A, $00, $00, $00, $10, $24, $6E, $68, $04
Bank02_L8E70:  .byte $00, $00, $00, $00, $10, $28, $3E, $18, $00, $00, $00, $00, $08, $1C, $06, $08
Bank02_L8E80:  .byte $03, $01, $20, $0C, $1E, $7F, $3F, $0E, $00, $00, $20, $00, $00, $00, $08, $00
Bank02_L8E90:  .byte $08, $90, $F8, $E0, $60, $60, $60, $30, $00, $02, $02, $06, $0E, $0A, $03, $00
Bank02_L8EA0:  .byte $28, $B8, $FC, $DE, $5E, $4E, $60, $30, $20, $3A, $1E, $1E, $1E, $0E, $03, $00
Bank02_L8EB0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8EC0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8ED0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FC, $F8, $F8, $F8, $B8, $7C, $DC, $3C
Bank02_L8EE0:  .byte $18, $30, $24, $20, $22, $01, $00, $06, $06, $06, $03, $01, $01, $00, $00, $00
Bank02_L8EF0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $E0, $F0, $F8, $F8, $B8, $7C, $DC, $3C
Bank02_L8F00:  .byte $07, $0A, $01, $03, $04, $01, $00, $00, $07, $0A, $01, $03, $04, $01, $00, $00
Bank02_L8F10:  .byte $66, $8C, $E8, $E6, $FA, $55, $64, $1A, $06, $80, $E0, $E6, $FA, $45, $40, $02
Bank02_L8F20:  .byte $7E, $7D, $7D, $B0, $B6, $6B, $99, $24, $7E, $7C, $3C, $10, $30, $29, $99, $24
Bank02_L8F30:  .byte $7A, $BE, $BC, $08, $6C, $D2, $82, $04, $7A, $3E, $3C, $08, $08, $90, $80, $00
Bank02_L8F40:  .byte $3C, $F0, $98, $68, $90, $B0, $E0, $40, $00, $00, $00, $60, $F0, $F0, $E0, $40
Bank02_L8F50:  .byte $3C, $F0, $98, $68, $00, $00, $00, $00, $00, $00, $00, $60, $00, $00, $00, $00
Bank02_L8F60:  .byte $00, $00, $02, $0D, $06, $2A, $1B, $0F, $00, $00, $00, $00, $00, $03, $07, $1F
Bank02_L8F70:  .byte $00, $00, $80, $20, $C0, $B0, $E8, $A0, $00, $00, $00, $00, $00, $C0, $C0, $90
Bank02_L8F80:  .byte $00, $00, $28, $5B, $FB, $BF, $7F, $2E, $00, $00, $00, $14, $2B, $3D, $1A, $04
Bank02_L8F90:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8FA0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L8FB0:  .byte $09, $A7, $5F, $BF, $33, $ED, $76, $C9, $00, $00, $00, $00, $00, $6C, $46, $C0
Bank02_L8FC0:  .byte $00, $00, $0A, $1F, $33, $6D, $46, $C1, $00, $00, $00, $00, $00, $6C, $46, $C0
Bank02_L8FD0:  .byte $03, $5F, $3F, $B3, $FD, $7E, $DF, $37, $00, $50, $3A, $99, $74, $3E, $DC, $30
Bank02_L8FE0:  .byte $10, $10, $00, $00, $40, $00, $00, $40, $0B, $0D, $2F, $36, $3C, $18, $78, $30
Bank02_L8FF0:  .byte $40, $00, $00, $00, $00, $00, $00, $00, $34, $F8, $B8, $D0, $00, $00, $00, $00
Bank02_L9000:  .byte $00, $01, $71, $13, $FF, $3C, $F3, $2F, $03, $0E, $0C, $00, $00, $00, $00, $00
Bank02_L9010:  .byte $08, $07, $06, $0D, $1C, $1C, $0E, $06, $00, $00, $00, $00, $04, $00, $02, $00
Bank02_L9020:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L9030:  .byte $9E, $7F, $3F, $07, $4E, $3D, $03, $0A, $F0, $68, $30, $3C, $5A, $3F, $07, $0B
Bank02_L9040:  .byte $12, $04, $2F, $2F, $3F, $3F, $5F, $2F, $13, $0F, $3D, $3E, $34, $78, $70, $68
Bank02_L9050:  .byte $00, $80, $60, $F0, $E8, $F8, $F0, $FC, $C0, $70, $98, $0C, $14, $06, $0E, $02
Bank02_L9060:  .byte $37, $3F, $4A, $B6, $7F, $25, $58, $00, $0F, $0F, $1E, $1D, $00, $00, $00, $00
Bank02_L9070:  .byte $C8, $F0, $C0, $D0, $40, $00, $00, $00, $E0, $C0, $A0, $00, $80, $00, $00, $00
Bank02_L9080:  .byte $00, $00, $14, $1A, $5F, $BD, $FE, $74, $00, $00, $00, $28, $54, $BC, $58, $20
Bank02_L9090:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L90A0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L90B0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L90C0:  .byte $03, $0F, $17, $3B, $9D, $6A, $1F, $07, $00, $00, $12, $09, $54, $26, $0C, $00
Bank02_L90D0:  .byte $E0, $F0, $E4, $CE, $D1, $C0, $A6, $30, $00, $00, $08, $10, $00, $0E, $1F, $41
Bank02_L90E0:  .byte $00, $00, $40, $00, $00, $10, $00, $00, $10, $71, $32, $3A, $18, $0C, $0F, $03
Bank02_L90F0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $C0, $20, $20, $20, $60, $C0, $80
Bank02_L9100:  .byte $08, $27, $7C, $F3, $C7, $87, $05, $02, $04, $00, $00, $13, $42, $05, $05, $02
Bank02_L9110:  .byte $08, $27, $7C, $F1, $C3, $81, $00, $00, $04, $00, $00, $11, $43, $01, $00, $00

; STRANGE GRAPHICS BYTES
;Bank02_L9120:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank02_L9130:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank02_L9140:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $00, $00, $00, $00, $00, $00, $00, $00
;Bank02_L9150:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

;Tourian enemy tile patterns.
GFXTourianEnemies:
Bank02_L9160:  .byte $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $00, $01, $03, $06, $0D
Bank02_L9170:  .byte $00, $00, $00, $00, $00, $00, $98, $64, $00, $00, $00, $7E, $C3, $00, $00, $00
Bank02_L9180:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $80, $C0, $60, $30
Bank02_L9190:  .byte $00, $00, $00, $00, $00, $02, $06, $0C, $00, $00, $03, $04, $08, $12, $16, $2C
Bank02_L91A0:  .byte $00, $00, $00, $00, $80, $78, $04, $04, $00, $FF, $00, $00, $00, $00, $00, $00
Bank02_L91B0:  .byte $00, $00, $00, $00, $00, $00, $10, $20, $00, $00, $C0, $20, $10, $08, $04, $04
Bank02_L91C0:  .byte $00, $15, $0F, $05, $3F, $2F, $7E, $3D, $00, $00, $00, $00, $01, $07, $06, $0D
Bank02_L91D0:  .byte $03, $07, $17, $13, $0F, $1F, $1D, $1F, $01, $04, $03, $03, $07, $06, $05, $1D
Bank02_L91E0:  .byte $E0, $A0, $B0, $18, $0F, $00, $00, $00, $A0, $00, $80, $10, $02, $00, $00, $00
Bank02_L91F0:  .byte $00, $00, $00, $00, $80, $00, $00, $00, $7F, $7F, $7F, $7F, $FF, $3F, $3F, $3F
Bank02_L9200:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L9210:  .byte $F0, $20, $40, $80, $80, $C0, $70, $10, $A0, $00, $00, $00, $87, $1F, $2E, $EF
Bank02_L9220:  .byte $00, $00, $10, $30, $60, $60, $F0, $60, $00, $00, $10, $30, $E0, $68, $F4, $66
Bank02_L9230:  .byte $00, $00, $0C, $06, $03, $00, $10, $30, $2C, $27, $3D, $56, $5B, $CC, $D7, $F0
Bank02_L9240:  .byte $00, $00, $00, $03, $1E, $0C, $08, $00, $00, $00, $00, $03, $9E, $EC, $F8, $F0
Bank02_L9250:  .byte $00, $00, $00, $07, $0F, $1F, $1E, $1C, $00, $00, $00, $00, $03, $04, $08, $08
Bank02_L9260:  .byte $03, $02, $04, $0A, $09, $13, $03, $01, $1B, $1A, $30, $30, $60, $60, $60, $78
Bank02_L9270:  .byte $18, $3C, $3C, $3C, $DB, $E7, $E7, $E7, $00, $00, $00, $18, $00, $00, $81, $00
Bank02_L9280:  .byte $40, $80, $80, $40, $88, $D0, $C0, $80, $10, $18, $0C, $0C, $06, $06, $06, $1E
Bank02_L9290:  .byte $08, $00, $00, $00, $0D, $33, $03, $01, $28, $40, $40, $40, $80, $81, $81, $F0
Bank02_L92A0:  .byte $18, $3C, $3C, $3C, $DB, $E7, $E7, $E7, $00, $18, $3C, $18, $81, $C3, $E7, $C3
Bank02_L92B0:  .byte $20, $20, $40, $4C, $90, $C0, $C0, $80, $02, $02, $02, $01, $01, $81, $81, $0F
Bank02_L92C0:  .byte $3F, $5E, $5B, $3B, $37, $0B, $01, $00, $0F, $0E, $03, $09, $01, $00, $00, $00
Bank02_L92D0:  .byte $1F, $0B, $0F, $1C, $06, $0F, $07, $02, $07, $03, $07, $00, $02, $01, $00, $00
Bank02_L92E0:  .byte $00, $00, $E0, $70, $20, $00, $00, $00, $03, $07, $E7, $7F, $2F, $1F, $1F, $1F
Bank02_L92F0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $F1, $FE, $FF, $FF, $FF, $FF, $FF, $FF
Bank02_L9300:  .byte $80, $C0, $60, $70, $78, $38, $30, $00, $80, $C0, $60, $76, $7B, $3B, $77, $47
Bank02_L9310:  .byte $18, $08, $08, $1C, $08, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank02_L9320:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $8F, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank02_L9330:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $F0, $FE, $FF, $FF, $FF, $FF
Bank02_L9340:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $F8, $F8, $F4, $FC, $FE, $FE, $FA, $FE
Bank02_L9350:  .byte $00, $00, $00, $01, $07, $0E, $0C, $18, $00, $00, $00, $00, $03, $04, $08, $08
Bank02_L9360:  .byte $00, $30, $38, $38, $30, $10, $08, $00, $4E, $03, $00, $20, $20, $10, $08, $00
Bank02_L9370:  .byte $C3, $00, $00, $00, $81, $C3, $C3, $66, $00, $C3, $FF, $3C, $99, $C3, $C3, $66
Bank02_L9380:  .byte $00, $0C, $1C, $1C, $0C, $08, $10, $00, $72, $C0, $00, $04, $04, $08, $10, $00
Bank02_L9390:  .byte $00, $30, $38, $38, $31, $11, $09, $00, $8C, $87, $41, $20, $21, $11, $09, $00
Bank02_L93A0:  .byte $C3, $00, $00, $00, $00, $81, $00, $81, $00, $00, $C3, $7E, $3C, $99, $00, $81
Bank02_L93B0:  .byte $00, $0C, $1C, $1C, $8C, $88, $90, $00, $31, $E1, $82, $04, $84, $88, $90, $00
Bank02_L93C0:  .byte $4A, $BE, $7A, $34, $58, $3C, $3C, $14, $08, $1C, $38, $34, $18, $18, $18, $14
Bank02_L93D0:  .byte $18, $18, $18, $10, $18, $18, $10, $10, $18, $18, $18, $10, $18, $18, $10, $10
Bank02_L93E0:  .byte $00, $00, $03, $07, $01, $00, $00, $80, $1F, $1F, $1F, $1F, $1F, $1F, $0F, $8F
Bank02_L93F0:  .byte $00, $C0, $E0, $E0, $C2, $03, $01, $41, $FF, $DF, $EF, $EF, $CD, $1C, $FE, $FE
Bank02_L9400:  .byte $00, $10, $10, $18, $10, $10, $10, $00, $00, $08, $08, $18, $08, $08, $08, $00
Bank02_L9410:  .byte $00, $00, $00, $10, $1C, $0C, $07, $02, $00, $00, $00, $08, $0C, $0A, $01, $02
Bank02_L9420:  .byte $00, $00, $00, $3E, $08, $00, $00, $00, $00, $00, $00, $08, $3E, $00, $00, $00
Bank02_L9430:  .byte $3C, $7E, $FF, $FF, $FF, $FF, $7E, $3C, $00, $20, $40, $00, $00, $00, $00, $00
Bank02_L9440:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $DE, $FE, $FC, $FC, $FC, $F8, $F8, $F8
Bank02_L9450:  .byte $00, $00, $00, $00, $01, $04, $00, $08, $00, $00, $00, $00, $01, $04, $00, $08
Bank02_L9460:  .byte $00, $3D, $4A, $81, $4A, $3D, $00, $00, $00, $3D, $7A, $FF, $7A, $3D, $00, $00
Bank02_L9470:  .byte $05, $18, $39, $66, $46, $4C, $78, $00, $05, $1A, $3D, $7E, $7E, $7C, $78, $00
Bank02_L9480:  .byte $15, $0A, $11, $1B, $11, $11, $0A, $04, $15, $0E, $15, $1F, $1F, $1F, $0E, $04
Bank02_L9490:  .byte $00, $00, $00, $18, $3C, $10, $0A, $00, $81, $4A, $28, $3C, $FD, $34, $4A, $89
Bank02_L94A0:  .byte $00, $00, $30, $4A, $68, $1D, $20, $08, $00, $00, $30, $7A, $78, $15, $22, $08
Bank02_L94B0:  .byte $00, $10, $00, $00, $0C, $12, $00, $00, $3C, $DF, $E6, $BD, $DF, $DF, $72, $1C
Bank02_L94C0:  .byte $34, $18, $18, $30, $14, $00, $08, $00, $10, $18, $00, $10, $00, $00, $08, $00
Bank02_L94D0:  .byte $18, $10, $10, $10, $00, $10, $00, $10, $18, $10, $10, $10, $00, $10, $00, $10
Bank02_L94E0:  .byte $80, $80, $C0, $70, $59, $CF, $80, $80, $8F, $05, $43, $13, $41, $04, $80, $80
Bank02_L94F0:  .byte $E1, $41, $41, $C2, $83, $03, $03, $04, $BD, $9C, $9E, $1E, $3D, $7C, $B8, $2C
Bank02_L9500:  .byte $00, $42, $3C, $3C, $3C, $3C, $42, $00, $00, $00, $18, $24, $24, $18, $00, $00
Bank02_L9510:  .byte $10, $52, $24, $03, $C0, $24, $4A, $08, $34, $5E, $E5, $43, $C2, $A7, $7A, $2C

; STRANGE GRAPHICS BYTES
;Bank02_L9520:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank02_L9530:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank02_L9540:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $00, $00, $00, $00, $00, $00, $00, $00
;Bank02_L9550:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

;----------------------------------------------------------------------------------------------------

; Structure #$5B (Finish the bottom three rows of the left column)
Bank02_ColumnBase:
    .byte $44, $34
    .byte $42, $34
    .byte $42, $34
    .byte $FF

; Structure #$5C. (Only the left column belongs to this half of the elevator.)
Bank02_ElevatorLeftEdge:
    .byte $01, $24
    .byte $01, $25
    .byte $01, $0A
    .byte $01, $28
    .byte $FF

; Structure #$5D. (Two blocks under the item statue)
Bank02_StatueBase:
    .byte $01, $23
    .byte $01, $23
    .byte $FF

; Structure #$5E. (Full width of a ceiling quadrant in $0D and $11)
Bank02_RockCeiling:
    .byte $08, $0F, $0C, $0C, $0B, $0F, $0C, $0C, $0B
    .byte $08, $0B, $0F, $0B, $0C, $0B, $0F, $0B, $0C
    .byte $08, $0C, $0F, $0C, $0B, $0C, $0F, $0C, $0B
    .byte $08, $0F, $0B, $0F, $0C, $0F, $0B, $0F, $0C
    .byte $FF

; Structure $5F. (Half of the old eight-macro platform)
Bank02_ShortPlatform:
    .byte $44, $2E
    .byte $44, $2F
    .byte $FF

.scope

.advance PalPntrTbl_Hi

    .byte >_Palette00         ;($A178)
    .byte >_Palette01         ;($A19C)
    .byte >_Palette02         ;($A1A8)
    .byte >_Palette03         ;($A1A2)
    .byte >_Palette04         ;($A1AE)
    .byte >_Palette05         ;($A1B4)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette06         ;($A1D7)
    .byte >_Palette07         ;($A1DE)
    .byte >_Palette08         ;($A1E5)
    .byte >_Palette09         ;($A1EC)
    .byte >_Palette0A         ;($A1F3)
    .byte >_Palette0B         ;($A1FB)
    .byte >_Palette0C         ;($A203)
    .byte >_Palette0D         ;($A20B)
    .byte >_Palette0E         ;($A213)

.advance PalPntrTbl_Lo

    .byte <_Palette00         ;($A178)
    .byte <_Palette01         ;($A19C)
    .byte <_Palette02         ;($A1A8)
    .byte <_Palette03         ;($A1A2)
    .byte <_Palette04         ;($A1AE)
    .byte <_Palette05         ;($A1B4)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette06         ;($A1D7)
    .byte <_Palette07         ;($A1DE)
    .byte <_Palette08         ;($A1E5)
    .byte <_Palette09         ;($A1EC)
    .byte <_Palette0A         ;($A1F3)
    .byte <_Palette0B         ;($A1FB)
    .byte <_Palette0C         ;($A203)
    .byte <_Palette0D         ;($A20B)
    .byte <_Palette0E         ;($A213)

.advance SpecItmsTblPtr

Bank02_L9598:  .word _SpecItmsTbl       ;($A2D9)Beginning of special items table.

.advance AreaMusicFlag
Bank02_L95CD:  .byte $08           ;Norfair music init flag.

.advance AreaEnemyDmg_LowByte
Bank02_L95CE:  .byte $00           ;Base damage caused by area enemies to lower health byte.
.advance AreaEnemyDmg_HiByte
Bank02_L95CF:  .byte $01           ;Base damage caused by area enemies to upper health byte.

.advance MusicTriggerRoomTbl
;Special room numbers(used to start item room music).
Bank02_L95D0:  .byte $10, $05, $27, $04, $0F, $FF, $FF

.advance StartingMapX
Bank02_L95D7:  .byte $16           	;Samus start x coord on world map.
.advance StartingMapY
Bank02_L95D8:  .byte $0D           	;Samus start y coord on world map.

.advance StartingPalette
Bank02_L95DA:  .byte $01
Bank02_L95DB:  .byte $00, $03		; unused ?

.advance $95DD
Bank02_L95DD:  .byte $77
Bank02_L95DE:  .byte $53, $57		; unused ?

.advance $95E0						; used in Bank07
Bank02_L95E0:  .byte $55, $59, $5B, $4F

.advance MemuByte
    .byte $32

.advance HandleBankEnemies
	LDA EnDataIndex,X
	JSR ChooseRoutine	

	.word Bank02_EnemyHandler_0 				; 0000
	.word Bank02_EnemyHandler_1 				; 0001
	.word Bank02_EnemyHandler_2 				; 0010
	.word KillObject 							;		0011
	.word KillObject 							;		0100
	.word KillObject 							;		0101
	.word Bank02_EnemyHandler_6 				; 0110
	.word Bank02_EnemyHandler_7 				; 0111
	.word KillObject 							; 		1000
	.word KillObject 							; 		1001
	.word KillObject 							; 		1010
	.word Bank02_EnemyHandler_0B 				; 1011
	.word Bank02_Bouncy_Ball_Enemy_Handler 		; 1100			Bouncy Ball?
	.word Bank02_EnemyHandler_0D 				; 1101	
	.word Bank02_EnemyHandler_0E 				; 1110			Norfair Fire Pit ball things
	.word KillObject 

.advance $960B
Bank02_L960B:  .byte $28, $28, $28, $28, $30, $30, $00, $00, $00, $00, $00, $00, $75, $75, $84, $82

Bank02_L961B:  .byte $00, $00, $11, $11, $13, $18, $35, $35, $41, $41, $4B, $4B, $00, $00, $00, $00

.advance EnemyHitPointTbl
Bank02_L962B:  .byte $08, $08, $FF, $01, $01, $01, $02, $01, $01, $20, $FF, $FF, $08, $06, $FF, $00

Bank02_L963B:  .byte $22, $22, $22, $22, $2A, $2D, $00, $00, $00, $00, $00, $00, $69, $69, $88, $86

Bank02_L964B:  .byte $00, $00, $05, $08, $13, $18, $20, $20, $3C, $37, $43, $47, $00, $00, $00, $00

.advance $965B
Bank02_L965B:  .byte $25, $25, $25, $25, $2A, $2D, $00, $00, $00, $00, $00, $00, $69, $69, $7F, $7C

Bank02_L966B:  .byte $00, $00, $05, $08, $13, $18, $1D, $1D, $3C, $37, $43, $47, $00, $00, $00, $00

.advance $967B
Bank02_L967B:  .byte $00, $00, $80, $82, $00, $00, $00, $00, $80, $00, $00, $00, $82, $00, $00, $00

.advance $968B
Bank02_L968B:  .byte $89, $89, $00, $42, $00, $00, $04, $80, $80, $81, $00, $00, $05, $89, $00, $00

Bank02_L969B:  .byte $01, $01, $01, $01, $01, $01, $01, $01, $28, $10, $00, $00, $00, $01, $00, $00

Bank02_L96AB:  .byte $05, $05, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $8C, $00, $00

Bank02_L96BB:  .byte $10, $01, $01, $01, $10, $10, $01, $08, $09, $10, $01, $10, $01, $20, $00, $00

Bank02_L96CB:  .byte $12, $14, $00, $00, $00, $00, $02, $02, $00, $04, $06, $09, $0E, $10, $12, $00

.advance $96DB
Bank02_L96DB:  .word $97E7, $97E7, $97E7, $97E7, $97E7, $97EA, $97ED, $97ED
Bank02_L96EB:  .word $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED
Bank02_L96FB:  .word $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED
Bank02_L970B:  .word $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED, $97ED
Bank02_L971B:  .word $97ED, $97ED, $97ED, $97ED

Bank02_L9723:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $80, $00, $00, $00, $00, $00, $00
Bank02_L9733:  .byte $00, $00, $E0, $16, $15, $7F, $7F, $7F, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L9743:  .byte $00, $00, $38, $38, $C8, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L9753:  .byte $0C, $0C, $02, $01, $00, $00, $01, $01, $01, $FC, $06, $FE, $FE, $F8, $F9, $FB
Bank02_L9763:  .byte $FD, $00, $00, $00, $00, $02, $01, $01, $00, $00, $FA, $FC, $06, $00, $01, $01
Bank02_L9773:  .byte $01, $00, $01, $01, $03, $00, $00, $00

.advance $977B
Bank02_L977B:  .byte $4C, $4C, $01, $00, $00, $00, $00, $40, $00, $64, $44, $44, $40, $00, $00, $00

Bank02_L978B:  .byte $00, $00, $00, $00, $4D, $4D, $53, $57, $00, $00, $00, $00, $00, $00, $00, $00
Bank02_L979B:  .byte $08, $F8, $00, $00, $00, $00, $08, $F8, $00, $00, $00, $F8 

.advance $97A7
Bank02_L97A7:  .word Bank02_L97F7, Bank02_L9806, Bank02_L9815, Bank02_L9824 

.advance TileFramePtrTbl_Hi
Bank02_L97AF:  .byte >Bank02_L9B9E, 	>Bank02_L9BA3, 	>Bank02_L9BA8,	>Bank02_L9BAD,	>Bank02_L9BB2, 		>Bank02_L9BB7, 		>Bank02_L9BBC, 		>Bank02_L9BC1
Bank02_L97B7:  .byte >Bank02_L9BC6, 	>Bank02_L9BCB, 	>Bank02_L9BD0, 	>Bank02_L9BD5, 	>EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl, >EnemyAnimIndexTbl
Bank02_L97BF:  .byte >EnemyAnimIndexTbl

.advance TileFramePtrTbl_Lo
Bank02_L97C0:  .byte <Bank02_L9B9E, 	<Bank02_L9BA3, 	<Bank02_L9BA8,	<Bank02_L9BAD,	<Bank02_L9BB2, 		<Bank02_L9BB7, 		<Bank02_L9BBC, 		<Bank02_L9BC1
Bank02_L97C8:  .byte <Bank02_L9BC6, 	<Bank02_L9BCB, 	<Bank02_L9BD0, 	<Bank02_L9BD5, 	<EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl, <EnemyAnimIndexTbl
Bank02_L97D0:  .byte <EnemyAnimIndexTbl

Bank02_L97D1:  .byte $00, $02, $00, $09, $00, $0D, $01, $0E, $0F, $03, $00, $01, $02, $03, $00, $10
Bank02_L97E1:  .byte $00, $11, $00, $00, $00, $01

Bank02_L97E7:  .byte $01, $03, $FF

Bank02_L97EA:  .byte $01, $0B, $FF

Bank02_L97ED:  .byte $14, $90, $0A, $00, $FD, $30, $00, $14, $10, $FA

Bank02_L97F7:  .byte $0A, $D3, $07, $B3, $07, $93, $07, $03, $07, $13, $07, $23, $50, $33, $FF

Bank02_L9806:  .byte $09, $C2, $08, $A2, $07, $92, $07, $12, $08, $22, $09, $42, $50, $72, $FF

Bank02_L9815:  .byte $07, $C2, $06, $A2, $05, $92, $05, $12, $06, $22, $07, $42, $50, $72, $FF

Bank02_L9824:  .byte $05, $C2, $04, $A2, $03, $92, $03, $12, $04, $22, $05, $42, $50, $72, $FF

;Bank02_L9833:  LDA #$00
;Bank02_L9835:  STA EnStatus,X
;Bank02_L9838:  RTS

nop
nop
nop
nop
nop
nop

.advance $9839
Bank02_L9839:  LDA $81
Bank02_L983B:  CMP #$01
Bank02_L983D:  BEQ Bank02_L9848
Bank02_L983F:  CMP #$03
Bank02_L9841:  BEQ Bank02_L984D
Bank02_L9843:  LDA $00
Bank02_L9845:  JMP StartUpdateEnemyAnimation

Bank02_L9848:  LDA $01
Bank02_L984A:  JSR UpdateEnemyAnim
Bank02_L984D:  JMP Start_Special_Attrs

Bank02_EnemyHandler_7:
Bank02_L9850:  LDA $6AF4,X
Bank02_L9853:  CMP #$02
Bank02_L9855:  BNE $988F
Bank02_L9857:  LDA $0403,X
Bank02_L985A:  BNE $988F
Bank02_L985C:  LDA $6AFE,X
Bank02_L985F:  BNE $9873
Bank02_L9861:  LDA SamusObjectY
			   nop
Bank02_L9864:  SEC 
Bank02_L9865:  SBC $0400,X
Bank02_L9868:  CMP #$40
Bank02_L986A:  BCS $988F
Bank02_L986C:  LDA #$7F
Bank02_L986E:  STA $6AFE,X
Bank02_L9871:  BNE $988F
Bank02_L9873:  LDA $0402,X
Bank02_L9876:  BMI $988F
Bank02_L9878:  LDA #$00
Bank02_L987A:  STA $0402,X
Bank02_L987D:  STA $0406,X
Bank02_L9880:  STA $6AFE,X
Bank02_L9883:  LDA $0405,X
Bank02_L9886:  AND #$01
Bank02_L9888:  TAY 
Bank02_L9889:  LDA $98BE,Y
Bank02_L988C:  STA $0403,X
Bank02_L988F:  LDA $0405,X
Bank02_L9892:  ASL 
Bank02_L9893:  BMI $98B3
Bank02_L9895:  LDA $6AF4,X
Bank02_L9898:  CMP #$02
Bank02_L989A:  BNE $98B3
Bank02_L989C:  JSR ComeBackAndNameThisLater_5
Bank02_L989F:  PHA 
Bank02_L98A0:  JSR Common_Collision_Func
Bank02_L98A3:  STA $05
Bank02_L98A5:  PLA 
Bank02_L98A6:  STA $04
Bank02_L98A8:  JSR $9A42
Bank02_L98AB:  JSR UpdateObjectLocation
Bank02_L98AE:  BCC $98B8
Bank02_L98B0:  JSR $9A52
Bank02_L98B3:  LDA #$03
Bank02_L98B5:  JMP StartUpdateEnemyAnimation_2
Bank02_L98B8:  LDA #$00
Bank02_L98BA:  STA $6AF4,X
Bank02_L98BD:  RTS

Bank02_L98BE:  PHP 
Bank02_L98BF:  SED 

Bank02_EnemyHandler_2:
Bank02_L98C0:  LDA $6AF4,X
Bank02_L98C3:  CMP #$03
Bank02_L98C5:  BEQ $98CA
Bank02_L98C7:  JSR BankEnemyCommonHelper
Bank02_L98CA:  LDA #$03
Bank02_L98CC:  STA $00
Bank02_L98CE:  STA $01
Bank02_L98D0:  JMP $9839

Bank02_EnemyHandler_0:
Bank02_L98D3:  LDA #$03
Bank02_L98D5:  STA $00
Bank02_L98D7:  LDA #$08
Bank02_L98D9:  STA $01
Bank02_L98DB:  LDA $6AF4,X
Bank02_L98DE:  CMP #$01
Bank02_L98E0:  BNE $98EE
Bank02_L98E2:  LDA $0405,X
Bank02_L98E5:  AND #$10
Bank02_L98E7:  BEQ $98EE
Bank02_L98E9:  LDA #$01
Bank02_L98EB:  JSR $9954
Bank02_L98EE:  JSR $98F4
Bank02_L98F1:  JMP $9839
Bank02_L98F4:  LDA $6AF4,X
Bank02_L98F7:  CMP #$02
Bank02_L98F9:  BNE $9907
Bank02_L98FB:  LDA #$25
Bank02_L98FD:  LDY $0402,X
Bank02_L9900:  BPL $9904
Bank02_L9902:  LDA #$22
Bank02_L9904:  STA $6AF9,X
Bank02_L9907:  RTS

Bank02_EnemyHandler_1:
Bank02_L9908:  LDA $81
Bank02_L990A:  CMP #$01
Bank02_L990C:  BEQ $991E
Bank02_L990E:  CMP #$03
Bank02_L9910:  BEQ $9951
Bank02_L9912:  LDA $6AF4,X
Bank02_L9915:  CMP #$01
Bank02_L9917:  BNE $9923
Bank02_L9919:  LDA #$00
Bank02_L991B:  JSR $9954
Bank02_L991E:  LDA #$08
Bank02_L9920:  JMP StartUpdateEnemyAnimation_2
Bank02_L9923:  LDA #$80
Bank02_L9925:  STA $6AFE,X
Bank02_L9928:  LDA $0402,X
Bank02_L992B:  BMI $9949
Bank02_L992D:  LDA $0405,X
Bank02_L9930:  AND #$10
Bank02_L9932:  BEQ $9949
Bank02_L9934:  LDA $0400,X
Bank02_L9937:  SEC 
Bank02_L9938:  SBC SamusObjectY
			   nop 
Bank02_L993B:  BPL $9940
Bank02_L993D:  JSR TwosCompliment
Bank02_L9940:  CMP #$10
Bank02_L9942:  BCS $9949
Bank02_L9944:  LDA #$00
Bank02_L9946:  STA $6AFE,X
Bank02_L9949:  JSR $98F4
Bank02_L994C:  LDA #$03
Bank02_L994E:  JMP StartUpdateEnemyAnimation
Bank02_L9951:  JMP Start_Special_Attrs
Bank02_L9954:  STA EnDataIndex,X
Bank02_L9957:  LDA $040B,X
Bank02_L995A:  PHA 
Bank02_L995B:  JSR SetEnemyInitialHitpoints
Bank02_L995E:  PLA 
Bank02_L995F:  STA $040B,X
Bank02_L9962:  RTS

Bank02_L9963:  JSR Bank07_LFB88
Bank02_L9966:  LDA #$06
Bank02_L9968:  STA $00
Bank02_L996A:  JMP $9839
Bank02_L996D:  JSR Bank07_LFB88
Bank02_L9970:  LDA #$06
Bank02_L9972:  STA $00
Bank02_L9974:  JMP $9839
Bank02_L9977:  JSR Bank07_LFB88
Bank02_L997A:  LDA #$06
Bank02_L997C:  STA $00
Bank02_L997E:  LDA $81
Bank02_L9980:  CMP #$02
Bank02_L9982:  BNE $9993
Bank02_L9984:  CMP $6AF4,X
Bank02_L9987:  BNE $9993
Bank02_L9989:  JSR DoSomethingToFrameCount
Bank02_L998C:  AND #$03
Bank02_L998E:  BNE $9993
Bank02_L9990:  JMP $984D
Bank02_L9993:  JMP $9839

Bank02_EnemyHandler_6:
Bank02_L9996:  JSR DoSomethingToFrameCount
Bank02_L9999:  AND #$03
Bank02_L999B:  BEQ $99D1
Bank02_L999D:  LDA $81
Bank02_L999F:  CMP #$01
Bank02_L99A1:  BEQ $99D9
Bank02_L99A3:  CMP #$03
Bank02_L99A5:  BEQ $99D6
Bank02_L99A7:  LDA $6AF4,X
Bank02_L99AA:  CMP #$03
Bank02_L99AC:  BEQ $99D1
Bank02_L99AE:  LDA $040A,X
Bank02_L99B1:  AND #$03
Bank02_L99B3:  CMP #$01
Bank02_L99B5:  BNE $99C8
Bank02_L99B7:  LDY $0400,X
Bank02_L99BA:  CPY #$EB
Bank02_L99BC:  BNE $99C8
Bank02_L99BE:  JSR $9A0A
Bank02_L99C1:  LDA #$03
Bank02_L99C3:  STA $040A,X
Bank02_L99C6:  BNE $99CE
Bank02_L99C8:  JSR $9A2F
Bank02_L99CB:  JSR $99F5
Bank02_L99CE:  JSR $9A13
Bank02_L99D1:  LDA #$03
Bank02_L99D3:  JSR UpdateEnemyAnim
Bank02_L99D6:  JMP Start_Special_Attrs
Bank02_L99D9:  JMP StartUpdateEnemyAnimation_2
Bank02_L99DC:  LDA $0405,X
Bank02_L99DF:  LSR 
Bank02_L99E0:  LDA $040A,X
Bank02_L99E3:  AND #$03
Bank02_L99E5:  ROL 
Bank02_L99E6:  TAY 
Bank02_L99E7:  LDA $99ED,Y
Bank02_L99EA:  JMP SetAnimationIndex

Bank02_L99ED:  .byte $69, $69, $72, $6C, $6F, $6F, $6C, $72

Bank02_L99F5:  LDX $4B
Bank02_L99F7:  BCS $9A12
Bank02_L99F9:  LDA $00
Bank02_L99FB:  BNE $9A0A
Bank02_L99FD:  LDY $040A,X
Bank02_L9A00:  DEY 
Bank02_L9A01:  TYA 
Bank02_L9A02:  AND #$03
Bank02_L9A04:  STA $040A,X
Bank02_L9A07:  JMP $99DC
Bank02_L9A0A:  LDA $0405,X
Bank02_L9A0D:  EOR #$01
Bank02_L9A0F:  STA $0405,X
Bank02_L9A12:  RTS

Bank02_L9A13:  JSR $9A27
Bank02_L9A16:  JSR $9A2F
Bank02_L9A19:  LDX $4B
Bank02_L9A1B:  BCC $9A26
Bank02_L9A1D:  JSR $9A27
Bank02_L9A20:  STA $040A,X
Bank02_L9A23:  JSR $99DC
Bank02_L9A26:  RTS

Bank02_L9A27:  LDY $040A,X
Bank02_L9A2A:  INY 
Bank02_L9A2B:  TYA 
Bank02_L9A2C:  AND #$03
Bank02_L9A2E:  RTS

Bank02_L9A2F:  LDY $0405,X
Bank02_L9A32:  STY $00
Bank02_L9A34:  LSR $00
Bank02_L9A36:  ROL 
;Bank02_L9A37:  ASL 
Bank02_L9A38:  TAY 
Bank02_L9A39:  LDA Bank_Enemy_Dispatch_Tbl_Hi,Y
Bank02_L9A3C:  PHA 
Bank02_L9A3D:  LDA Bank_Enemy_Dispatch_Tbl_Lo,Y
Bank02_L9A40:  PHA 
Bank02_L9A41:  RTS
			   nop

Bank02_L9A42:  LDA $0400,X
Bank02_L9A45:  STA $08
Bank02_L9A47:  LDA $0401,X
Bank02_L9A4A:  STA $09
Bank02_L9A4C:  LDA EnNameTable,X
Bank02_L9A4F:  STA $0B
Bank02_L9A51:  RTS

Bank02_L9A52:  LDA $0B
Bank02_L9A54:  AND #$01
Bank02_L9A56:  STA EnNameTable,X
Bank02_L9A59:  LDA $08
Bank02_L9A5B:  STA $0400,X
Bank02_L9A5E:  LDA $09
Bank02_L9A60:  STA $0401,X
Bank02_L9A63:  RTS

Bank02_EnemyHandler_0B:
Bank02_L9A64:  LDA $81
Bank02_L9A66:  CMP #$01
Bank02_L9A68:  BNE $9A88
Bank02_L9A6A:  LDA $6AF4,X
Bank02_L9A6D:  CMP #$03
Bank02_L9A6F:  BEQ $9ACA
Bank02_L9A71:  CMP #$02
Bank02_L9A73:  BNE $9A88
Bank02_L9A75:  LDY $0408,X
Bank02_L9A78:  LDA $9AD2,Y
Bank02_L9A7B:  STA $0402,X
Bank02_L9A7E:  LDA #$40
Bank02_L9A80:  STA $6AFE,X
Bank02_L9A83:  LDA #$00
Bank02_L9A85:  STA $0406,X
Bank02_L9A88:  LDA $6AF4,X
Bank02_L9A8B:  CMP #$03
Bank02_L9A8D:  BEQ $9ACA
Bank02_L9A8F:  LDA $81
Bank02_L9A91:  CMP #$01
Bank02_L9A93:  BEQ $9ACA
Bank02_L9A95:  CMP #$03
Bank02_L9A97:  BEQ $9ACF
Bank02_L9A99:  JSR ComeBackAndNameThisLater_5
Bank02_L9A9C:  LDX $4B
Bank02_L9A9E:  LDA #$00
Bank02_L9AA0:  STA $05
Bank02_L9AA2:  LDA #$1D
Bank02_L9AA4:  LDY $00
Bank02_L9AA6:  STY $04
Bank02_L9AA8:  BMI $9AAC
Bank02_L9AAA:  LDA #$20
Bank02_L9AAC:  STA $6AF9,X
Bank02_L9AAF:  JSR $9A42
Bank02_L9AB2:  JSR UpdateObjectLocation
Bank02_L9AB5:  LDA #$E8
Bank02_L9AB7:  BCC $9ABD
Bank02_L9AB9:  CMP $08
Bank02_L9ABB:  BCS $9AC7
Bank02_L9ABD:  STA $08
Bank02_L9ABF:  LDA $0405,X
Bank02_L9AC2:  ORA #$20
Bank02_L9AC4:  STA $0405,X
Bank02_L9AC7:  JSR $9A52
Bank02_L9ACA:  LDA #$02
Bank02_L9ACC:  JSR UpdateEnemyAnim
Bank02_L9ACF:  JMP Start_Special_Attrs
Bank02_L9AD2:  INC $F8,X
Bank02_L9AD4:  INC $FA,X

Bank02_Bouncy_Ball_Enemy_Handler:
Bank02_L9AD6:  LDA $6AF4,X
Bank02_L9AD9:  CMP #$02
Bank02_L9ADB:  BNE Bank02_L9AE0
Bank02_L9ADD:  JSR BankEnemyCommonHelper
Bank02_L9AE0:  LDA #$02
Bank02_L9AE2:  STA $00
Bank02_L9AE4:  STA $01
Bank02_L9AE6:  JMP Bank02_L9839
				; safe

Bank02_EnemyHandler_0D:
Bank02_L9AE9:  LDA $6AF4,X
Bank02_L9AEC:  CMP #$01
Bank02_L9AEE:  BNE $9AF5
Bank02_L9AF0:  LDA #$E8
Bank02_L9AF2:  STA $0400,X
Bank02_L9AF5:  CMP #$02
Bank02_L9AF7:  BNE $9B4F
Bank02_L9AF9:  LDA $0406,X
Bank02_L9AFC:  BEQ $9B4F
Bank02_L9AFE:  LDA $6B01,X
Bank02_L9B01:  BNE $9B4F
Bank02_L9B03:  LDA $2D
Bank02_L9B05:  AND #$1F
Bank02_L9B07:  BNE $9B3C
Bank02_L9B09:  LDA $2E
Bank02_L9B0B:  AND #$03
Bank02_L9B0D:  BEQ $9B59

Bank02_L9B0F:  LDA #$02
Bank02_L9B11:  STA $87

Bank02_L9B13:  LDA #$00
Bank02_L9B15:  STA $88

Bank02_L9B17:  LDA #$43
Bank02_L9B19:  STA $83

Bank02_L9B1B:  LDA #$47
Bank02_L9B1D:  STA $84

Bank02_L9B1F:  LDA #$03
Bank02_L9B21:  STA $85

Bank02_L9B23:  JSR Bank07_LF870
Bank02_L9B26:  LDA NoiseSFXFlag
nop
Bank02_L9B29:  ORA #$04
Bank02_L9B2B:  STA NoiseSFXFlag
nop
Bank02_L9B2E:  LDA $0405,X
Bank02_L9B31:  AND #$01
Bank02_L9B33:  TAY 
Bank02_L9B34:  LDA $0083,Y
Bank02_L9B37:  JSR SetAnimationIndex
Bank02_L9B3A:  BEQ $9B59
Bank02_L9B3C:  CMP #$0F
Bank02_L9B3E:  BCC $9B59
Bank02_L9B40:  LDA $0405,X
Bank02_L9B43:  AND #$01
Bank02_L9B45:  TAY 
Bank02_L9B46:  LDA $9B62,Y
Bank02_L9B49:  JSR SetAnimationIndex
Bank02_L9B4C:  JMP $9B59
Bank02_L9B4F:  LDA $6AF4,X
Bank02_L9B52:  CMP #$03
Bank02_L9B54:  BEQ $9B59
Bank02_L9B56:  JSR BankEnemyCommonHelper
Bank02_L9B59:  LDA #$01
Bank02_L9B5B:  STA $00
Bank02_L9B5D:  STA $01
Bank02_L9B5F:  JMP $9839
Bank02_L9B62:  EOR $49

Bank02_EnemyHandler_0E:
Bank02_L9B64:  LDA #$00
Bank02_L9B66:  STA $6AF5,X
Bank02_L9B69:  STA $6AF6,X
Bank02_L9B6C:  LDA #$10
Bank02_L9B6E:  STA $0405,X
Bank02_L9B71:  TXA 
Bank02_L9B72:  ASL 
Bank02_L9B73:  ASL 
Bank02_L9B74:  STA $00
Bank02_L9B76:  TXA 
Bank02_L9B77:  LSR 
Bank02_L9B78:  LSR 
Bank02_L9B79:  LSR 
Bank02_L9B7A:  LSR 
Bank02_L9B7B:  ADC $2D
Bank02_L9B7D:  ADC $00
Bank02_L9B7F:  AND #$47
Bank02_L9B81:  BNE Bank02_L9B9D
Bank02_L9B83:  LSR $0405,X
Bank02_L9B86:  LDA #$03
Bank02_L9B88:  STA $87
Bank02_L9B8A:  LDA $2E
Bank02_L9B8C:  LSR 
Bank02_L9B8D:  ROL $0405,X
Bank02_L9B90:  AND #$03
Bank02_L9B92:  BEQ Bank02_L9B9D
Bank02_L9B94:  STA $88
Bank02_L9B96:  LDA #$02
Bank02_L9B98:  STA $85
Bank02_L9B9A:  JMP Bank07_LF870
Bank02_L9B9D:  RTS

Bank02_L9B9E:  .byte $22, $FF, $FF, $FF, $FF

Bank02_L9BA3:  .byte $22, $80, $81, $82, $83

Bank02_L9BA8:  .byte $22, $84, $85, $86, $87

Bank02_L9BAD:  .byte $22, $88, $89, $8A, $8B

Bank02_L9BB2:  .byte $22, $8C, $8D, $8E, $8F

Bank02_L9BB7:  .byte $22, $94, $95, $96, $97

Bank02_L9BBC:  .byte $22, $9C, $9D, $9D, $9C

Bank02_L9BC1:  .byte $22, $9E, $9F, $9F, $9E

Bank02_L9BC6:  .byte $22, $90, $91, $92, $93

Bank02_L9BCB:  .byte $22, $70, $71, $72, $73

Bank02_L9BD0:  .byte $22, $74, $75, $75, $74

Bank02_L9BD5:  .byte $22, $76, $76, $76, $76

;------------------------------[ Enemy sprite placement data tables ]--------------------------------

Bank02_L9D94:  .byte $FC, $FC

Bank02_L9D96:  .byte $80, $80, $81, $81, $82, $82, $83, $83, $84, $84, $85, $85, $F4, $F8, $F4, $00
Bank02_L9DA6:  .byte $FC, $F8, $FC, $00, $04, $F8, $04, $00

Bank02_L9DAE:  .byte $F4, $F4, $F4, $04

Bank02_L9DB2:  .byte $F8, $F4, $F8, $FC, $F8, $04, $00, $F8, $00, $00

Bank02_L9DBC:  .byte $FC, $F8, $FC, $00

Bank02_L9DC0:  .byte $F0, $F8, $F0, $00

Bank02_L9DC4:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $08, $F8, $08, $00

Bank02_L9DD0:  .byte $F8, $E8, $F8, $10, $F8, $F0, $F8, $08

Bank02_L9DD8:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $F0, $00, $F0, $08, $F8, $08, $F0, $F0
Bank02_L9DE8:  .byte $F0, $F8, $F8, $F0, $00, $F0, $08, $F0, $08, $F8, $00, $08, $08, $00, $08, $08

Bank02_L9DF8:  .byte $F8, $FC, $00, $F8, $F4, $F4, $FC, $F4, $00, $00, $F4, $04, $FC, $04

Bank02_L9E06:  .byte $F8, $FC, $00, $FC

;Enemy frame drawing data.

Bank02_L9E0A:  .byte $00, $02, $02, $14, $FF

Bank02_L9E0F:  .byte $00, $02, $02, $24, $FF

Bank02_L9E14:  .byte $00, $00, $00, $04, $FF

Bank02_L9E19:  .byte $22, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank02_L9E29:  .byte $F9, $F8, $FF

Bank02_L9E2C:  .byte $22, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank02_L9E3C:  .byte $D8, $FE, $E8, $FF

Bank02_L9E40:  .byte $22, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank02_L9E50:  .byte $F9, $F8, $FE, $D5, $FA, $FF

Bank02_L9E56:  .byte $22, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank02_L9E66:  .byte $D8, $FE, $E8, $D5, $FA, $FF

Bank02_L9E6C:  .byte $62, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank02_L9E7C:  .byte $F9, $F8, $FF

Bank02_L9E7F:  .byte $62, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $D5, $E5, $E6, $E7, $F5, $F6, $F7
Bank02_L9E8F:  .byte $D8, $FE, $E8, $FF

Bank02_L9E93:  .byte $62, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank02_L9EA3:  .byte $F9, $F8, $FE, $D5, $FA, $FF

Bank02_L9EA9:  .byte $62, $13, $08, $C8, $C9, $C6, $C7, $D6, $D7, $FE, $D9, $E6, $E7, $E9, $EA, $EB
Bank02_L9EB9:  .byte $D8, $FE, $E8, $D5, $FA, $FF

Bank02_L9EBF:  .byte $21, $00, $00, $C6, $C7, $D6, $D7, $E6, $E7, $FF

Bank02_L9EC9:  .byte $20, $04, $04, $EC, $FF

Bank02_L9ECE:  .byte $20, $04, $04, $FB, $FF

Bank02_L9ED3:  .byte $E0, $04, $04, $EC, $FF

Bank02_L9ED8:  .byte $E0, $04, $04, $FB, $FF

Bank02_L9EDD:  .byte $60, $04, $04, $EC, $FF

Bank02_L9EE2:  .byte $60, $04, $04, $FB, $FF

Bank02_L9EE7:  .byte $A0, $04, $04, $EC, $FF

Bank02_L9EEC:  .byte $A0, $04, $04, $FB, $FF

Bank02_L9EF1:  .byte $27, $08, $08, $EA, $FD, $62, $EA, $FD, $22, $FB, $FD, $62, $FB, $FF

Bank02_L9EFF:  .byte $27, $08, $08, $EA, $FD, $62, $EA, $FD, $22, $FA, $FD, $62, $FA, $FF

Bank02_L9F0D:  .byte $27, $08, $08, $EA, $FD, $62, $EA, $FD, $22, $EB, $FD, $62, $EB, $FF

Bank02_L9F1B:  .byte $25, $08, $08, $CE, $CF, $FD, $62, $CE, $FD, $22, $DF, $FD, $62, $DF, $FF

Bank02_L9F2A:  .byte $25, $08, $08, $CE, $CF, $FD, $62, $CE, $FD, $22, $DE, $FD, $62, $DE, $FF

Bank02_L9F39:  .byte $A5, $08, $08, $FD, $22, $CE, $CF, $FD, $62, $CE, $FD, $A2, $DF, $FD, $E2, $DF
Bank02_L9F49:  .byte $FF

Bank02_L9F4A:  .byte $A5, $08, $08, $FD, $22, $CE, $CF, $FD, $62, $CE, $FD, $A2, $DE, $FD, $E2, $DE
Bank02_L9F5A:  .byte $FF

Bank02_L9F5B:  .byte $21, $00, $00, $CE, $CE, $DF, $DF, $FF

Bank02_L9F63:  .byte $39, $04, $08, $F6, $F7, $FF

Bank02_L9F69:  .byte $39, $04, $08, $E7, $F7, $FF

Bank02_L9F6F:  .byte $79, $04, $08, $F6, $F7, $FF

Bank02_L9F75:  .byte $79, $04, $08, $E7, $F7, $FF

Bank02_L9F7B:  .byte $31, $00, $00, $F6, $F7, $FF

Bank02_L9F81:  .byte $29, $04, $08, $E6, $FD, $62, $E6, $FF

Bank02_L9F89:  .byte $29, $04, $08, $E5, $FD, $62, $E5, $FF

Bank02_L9F91:  .byte $21, $00, $00, $EA, $EA, $EB, $EB, $FF

Bank02_L9F99:  .byte $27, $08, $08, $EE, $EF, $FD, $E2, $EF, $FD, $A2, $EF, $FF

Bank02_L9FA5:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $22, $EF, $ED, $FD, $A2, $EF, $FF

Bank02_L9FB3:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $22, $EF, $FD, $E2, $EF, $EE, $FF

Bank02_L9FC1:  .byte $27, $08, $08, $FD, $62, $EF, $FD, $E2, $ED, $EF, $FD, $A2, $EF, $FF

Bank02_L9FCF:  .byte $67, $08, $08, $EE, $EF, $FD, $A2, $EF, $FD, $E2, $EF, $FF

Bank02_L9FDB:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $62, $EF, $ED, $FD, $E2, $EF, $FF

Bank02_L9FE9:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $62, $EF, $FD, $A2, $EF, $EE, $FF

Bank02_L9FF7:  .byte $67, $08, $08, $FD, $22, $EF, $FD, $A2, $ED, $EF, $FD, $E2, $EF, $FF

Bank02_LA005:  .byte $21, $00, $00, $FC, $04, $00, $EE, $EF, $EF, $EF, $FF

Bank02_LA010:  .byte $24, $08, $08, $FC, $08, $00, $C8, $C9, $D8, $D9, $E8, $E9, $F8, $F9, $FF

Bank02_LA01F:  .byte $24, $08, $08, $FC, $08, $00, $C8, $C7, $D8, $D7, $E8, $E9, $F8, $F9, $FF

Bank02_LA02E:  .byte $64, $08, $08, $FC, $08, $00, $C8, $C9, $D8, $D9, $E8, $E9, $F8, $F9, $FF

Bank02_LA03D:  .byte $64, $08, $08, $FC, $08, $00, $C8, $C7, $D8, $D7, $E8, $E9, $F8, $F9, $FF

Bank02_LA04C:  .byte $21, $00, $00, $FC, $FC, $00, $C8, $C9, $D8, $D9, $E8, $E9, $FF

Bank02_LA059:  .byte $37, $04, $04, $E0, $E1, $F0, $F1, $FF

Bank02_LA061:  .byte $B7, $04, $04, $E0, $E1, $F0, $F1, $FF

Bank02_LA069:  .byte $77, $04, $04, $E0, $E1, $F0, $F1, $FF

Bank02_LA071:  .byte $F7, $04, $04, $E0, $E1, $F0, $F1, $FF

Bank02_LA079:  .byte $37, $00, $00, $E2, $FD, $63, $E2, $FF

Bank02_LA081:  .byte $38, $00, $00, $E2, $FD, $62, $E2, $FF

Bank02_LA089:  .byte $38, $00, $00, $FE, $FE, $E2, $FD, $62, $E2, $FF

Bank02_LA093:  .byte $30, $04, $04, $C0, $FF

Bank02_LA098:  .byte $30, $00, $00, $FC, $F8, $00, $D0, $FF

Bank02_LA0A0:  .byte $33, $00, $00, $D1, $FD, $63, $D1, $FF

Bank02_LA0A8:  .byte $27, $08, $08, $CC, $FD, $62, $CC, $FD, $22, $DC, $DD, $FF

Bank02_LA0B4:  .byte $67, $08, $08, $FD, $22, $CD, $FD, $62, $CD, $DC, $DD, $FF

Bank02_LA0C0:  .byte $27, $08, $08, $FD, $A2, $DA, $FD, $22, $CB, $DA, $DB, $FF

Bank02_LA0CC:  .byte $A7, $08, $08, $CA, $CB, $FD, $22, $CA, $FD, $A2, $DB, $FF

Bank02_LA0D8:  .byte $A7, $08, $08, $CC, $FD, $E2, $CC, $FD, $A2, $DC, $DD, $FF

Bank02_LA0E4:  .byte $E7, $08, $08, $FD, $A2, $CD, $FD, $E2, $CD, $DC, $DD, $FF

Bank02_LA0F0:  .byte $67, $08, $08, $FD, $E2, $DA, $FD, $62, $CB, $DA, $DB, $FF

Bank02_LA0FC:  .byte $E7, $08, $08, $CA, $CB, $FD, $62, $CA, $FD, $E2, $DB, $FF

Bank02_LA108:  .byte $21, $00, $00, $CC, $CD, $DC, $DD, $FF

Bank02_LA110:  .byte $0A, $00, $00, $75, $FD, $60, $75, $FD, $A0, $75, $FD, $E0, $75, $FF

Bank02_LA11E:  .byte $0A, $00, $00, $FE, $FE, $FE, $FE, $3D, $3E, $4E, $FD, $60, $3E, $3D, $4E, $FD
Bank02_LA12E:  .byte $E0, $4E, $3E, $3D, $FD, $A0, $4E, $3D, $3E, $FF

Bank02_LA138:  .byte $2A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank02_LA140:  .byte $2A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank02_LA148:  .byte $21, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank02_LA150:  .byte $6A, $08, $08, $C2, $C3, $D2, $D3, $FF

Bank02_LA158:  .byte $6A, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank02_LA160:  .byte $61, $08, $08, $C2, $C4, $D2, $D4, $FF

Bank02_LA168:  .byte $0C, $08, $04, $14, $24, $FF

Bank02_LA16E:  .byte $00, $04, $04, $8A, $FF

Bank02_LA173:  .byte $00, $04, $04, $8A, $FF

;-----------------------------------------[ Palette data ]-------------------------------------------

_Palette00:
Bank02_LA178:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA179:  .byte $00           ;Lower byte of PPU palette adress.
Bank02_LA17A:  .byte $20           ;Palette data length.
;The following values are written to the background palette:
Bank02_LA17B:  .byte $0F, $20, $10, $00, $0F, $28, $16, $04, $0F, $16, $11, $04, $0F, $31, $13, $15
;The following values are written to the sprite palette:
Bank02_LA18B:  .byte $0F, $16, $19, $27, $0F, $12, $30, $21, $0F, $14, $23, $2C, $0F, $16, $24, $37

Bank02_LA19B:  .byte $00           ;End Palette00 info.

_Palette01:
Bank02_LA19C:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA19D:  .byte $12           ;Lower byte of PPU palette adress.
Bank02_LA19E:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA19F:  .byte $19, $27

Bank02_LA1A0:  .byte $00           ;End Palette01 info.

_Palette03:
Bank02_LA1A2:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1A3:  .byte $12           ;Lower byte of PPU palette adress.
Bank02_LA1A4:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1A5:  .byte $2C, $27

Bank02_LA1A7:  .byte $00           ;End Palette02 info.

_Palette02:
Bank02_LA1A8:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1A9:  .byte $12           ;Lower byte of PPU palette adress.
Bank02_LA1AA:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1AB:  .byte $19, $35

Bank02_LA1AD:  .byte $00           ;End Palette03 info.

_Palette04:
Bank02_LA1AE:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1AF:  .byte $12           ;Lower byte of PPU palette adress.
Bank02_LA1B0:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1B1:  .byte $2C, $24

Bank02_LA1B3:  .byte $00           ;End Palette04 info.

_Palette05:
Bank02_LA1B4:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1B5:  .byte $00           ;Lower byte of PPU palette adress.
Bank02_LA1B6:  .byte $10           ;Palette data length.
;The following values are written to the background palette:
Bank02_LA1B7:  .byte $0F, $20, $10, $00, $0F, $28, $16, $04, $0F, $16, $11, $04, $0F, $35, $1B, $16
Bank02_LAC17:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1C8:  .byte $14           ;Lower byte of PPU palette adress.
Bank02_LA1C9:  .byte $0C           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1CA:  .byte $0F, $12, $30, $21, $0F, $14, $23, $2C, $0F, $16, $24, $37

Bank02_LA1D6:  .byte $00           ;End Palette05 info.

_Palette06:
Bank02_LA1D7:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1D8:  .byte $11           ;Lower byte of PPU palette adress.
Bank02_LA1D9:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1DA:  .byte $04, $09, $07

Bank02_LA1DD:  .byte $00           ;End Palette06 info.

_Palette07:
Bank02_LA1DE:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1DF:  .byte $11           ;Lower byte of PPU palette adress.
Bank02_LA1E0:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1E1:  .byte $05, $09, $17

Bank02_LA1E4:  .byte $00           ;End Palette07 info.

_Palette08:
Bank02_LA1E5:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1E6:  .byte $11           ;Lower byte of PPU palette adress.
Bank02_LA1E7:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1E8:  .byte $06, $0A, $26

Bank02_LA1EB:  .byte $00           ;End Palette08 info.

_Palette09:
Bank02_LA1EC:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1ED:  .byte $11           ;Lower byte of PPU palette adress.
Bank02_LA1EE:  .byte $03           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1EF:  .byte $16, $19, $27

Bank02_LA1F2:  .byte $00           ;End Palette09 info.

_Palette0A:
Bank02_LA1F3:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1F4:  .byte $00           ;Lower byte of PPU palette adress.
Bank02_LA1F5:  .byte $04           ;Palette data length.
;The following values are written to the background palette:
Bank02_LA1F6:  .byte $0F, $30, $30, $21

Bank02_LA1FA:  .byte $00           ;End Palette0A info.

_Palette0B:
Bank02_LA1FB:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA1FC:  .byte $10           ;Lower byte of PPU palette adress.
Bank02_LA1FD:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA1FE:  .byte $0F, $15, $34, $17

Bank02_LA202:  .byte $00           ;End Palette0B info.

_Palette0C:
Bank02_LA203:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA204:  .byte $10           ;Lower byte of PPU palette adress.
Bank02_LA205:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA206:  .byte $0F, $15, $34, $19

Bank02_LA20A:  .byte $00           ;End Palette0C info.

_Palette0D:
Bank02_LA20B:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA20C:  .byte $10           ;Lower byte of PPU palette adress.
Bank02_LA20D:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA20E:  .byte $0F, $15, $34, $28

Bank02_LA212:  .byte $00           ;End Palette0D info.

_Palette0E:
Bank02_LA213:  .byte $3F           ;Upper byte of PPU palette adress.
Bank02_LA214:  .byte $10           ;Lower byte of PPU palette adress.
Bank02_LA215:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank02_LA216:  .byte $0F, $15, $34, $29

Bank02_LA21A:  .byte $00           ;End Palette0E info.

;---------------------------------[ Special items table ]-----------------------------------------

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

Bank02_LA2D9:  .byte $0A
Bank02_LA2DA:  .word Bank02_LA2E8

	;Missiles.
	Bank02_LA2DC:  .byte $1B, $06, $02, $09, $34, $00

	;Missiles.
	Bank02_LA2E2:  .byte $1C, $FF, $02, $09, $34, $00


Bank02_LA2E8:  .byte $0B
Bank02_LA2E9:  .word Bank02_LA302

	;Elevator from Brinstar.
	Bank02_LA2EB:  .byte $16, $05, $04, $81, $00

	;Missiles.
	Bank02_LA2F0:  .byte $1A, $06, $02, $09, $34, $00

	;Missiles.
	Bank02_LA2F6:  .byte $1B, $06, $02, $09, $34, $00

	;Missiles.
	Bank02_LA2FC:  .byte $1C, $FF, $02, $09, $34, $00

Bank02_LA302:  .byte $0C
Bank02_LA303:  .word Bank02_LA30B

	;Ice beam.
	Bank02_LA305:  .byte $1A, $FF, $02, $07, $37, $00

Bank02_LA30B:  .byte $0D
Bank02_LA30C:  .word Bank02_LA313

	;Elevator to Brinstar.
	Bank02_LA30E:  .byte $16, $FF, $04, $81, $00

Bank02_LA313:  .byte $0E
Bank02_LA314:  .word Bank02_LA31C

	;Missiles.
	Bank02_LA316:  .byte $12, $FF, $02, $09, $34, $00

Bank02_LA31C:  .byte $0F
Bank02_LA31D:  .word Bank02_LA33B

	;Missiles and Melias.
	Bank02_LA31F:  .byte $11, $07, $02, $09, $34, $03, $00

	;Missiles.
	Bank02_LA326:  .byte $13, $06, $02, $09, $34, $00

	;Missiles.
	Bank02_LA32C:  .byte $14, $06, $02, $09, $34, $00

	;Squeept.
	Bank02_LA332:  .byte $15, $FF, $41, $8B, $E9, $51, $02, $9B, $00

Bank02_LA33B:  .byte $10
Bank02_LA33C:  .word Bank02_LA344

	;Screw attack.
	Bank02_LA33E:  .byte $0F, $FF, $02, $03, $37, $00

Bank02_LA344:  .byte $11
Bank02_LA345:  .word Bank02_LA36D

	;Palette change room.
	Bank02_LA347:  .byte $16, $04, $07, $00

	;Squeept.
	Bank02_LA34B:  .byte $18, $09, $31, $0B, $E9, $41, $02, $9A, $00

	;Squeept.
	Bank02_LA354:  .byte $19, $09, $21, $8B, $E9, $51, $02, $9A, $00

	;High jump.
	Bank02_LA35D:  .byte $1B, $FF, $02, $01, $37, $00

Bank02_LA36D:  .byte $13
Bank02_LA36E:  .word Bank02_LA376

	;Energy tank.
	Bank02_LA370:  .byte $1A, $FF, $02, $08, $42, $00

;
Bank02_LA376:  .byte $14
Bank02_LA377:  .word Bank02_LA389

	;Missiles.
	Bank02_LA383:  .byte $1C, $FF, $02, $09, $34, $00

Bank02_LA389:  .byte $15
Bank02_LA38A:  .word Bank02_LA397

	;Wave beam.
	Bank02_LA38C:  .byte $12, $FF, $02, $06, $37, $00


Bank02_LA397:  .byte $16
Bank02_LA398:  .word $FFFF

	;Missiles.
	Bank02_LA39A:  .byte $13, $06, $02, $09, $34, $00

	;Missiles.
	Bank02_LA3A0:  .byte $14, $06, $02, $09, $34, $00

	;Elevator to Ridley hideout.
	Bank02_LA3A6:  .byte $19, $FF, $04, $04, $00

;-----------------------------------------[ Room definitions ]---------------------------------------

;The first byte of the room definitions is attribute table data and is used to set the base color of
;the room. The object data is grouped into 3 byte segments and represents a structure in the room.
;The first byte of the structure data has the format yyyyxxxx and contains the y, x location of the
;structure in the room(measured in tiles). The second byte is an index into the _StrctPtrTbl and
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
Bank02_LA3AB:
	.byte $AA
	.word Bank02_Room_00_Top_Left
	.word Bank02_Room_00_Top_Right
	.word FFLabel

Bank02_Room_00_Bottom_Right:
	.byte $FF

Bank02_Room_00_Top_Left:
	.byte $40, $01
	.byte $50, $04
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_00_Top_Right:
	.byte $48, $01
	.byte $5F, $04
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

;Room #$01
Bank02_LA3BE:
	.byte $AA
	.word Bank02_Room_01_Top
	.word FFLabel
	.word Bank02_Room_01_Bottom
	.byte $FF

Bank02_Room_01_Top:
	.byte $07, $02
	.byte $47, $02
	.byte $FF

Bank02_Room_01_Bottom:
	.byte $87, $02
	.byte $B7, $02
	.byte $FF

;Room #$02
Bank02_LA3C6:
	.byte $FF
	.word Bank02_Room_02_Top
	.word FFLabel
	.word Bank02_Room_02_Bottom
    .byte $FF

Bank02_Room_02_Top:
	.byte $00, $0B
	.byte $04, $06
    .byte $08, $06
    .byte $0C, $0B
	.byte $40, $07
    .byte $4E, $07
	.byte $76, $08
    .byte $79, $08
	.byte $FF

Bank02_Room_02_Bottom:
	.byte $40, $07
	.byte $4E, $07
	.byte $76, $08
    .byte $79, $08
	.byte $90, $07
    .byte $9E, $07
	.byte $96, $09
	.byte $A4, $06
    .byte $A8, $06
	.byte $B7, $0A
	.byte $E0, $06
	.byte $EC, $06
	.byte $FF

;Room #$03
Bank02_LA3F8:
	.byte $FF
	.word Bank02_Room_03_Top_Left
	.word Bank02_Room_03_Top_Right
	.word Bank02_Room_03_Bottom_Left

Bank02_Room_03_Bottom_Right:
	.byte $88, $0B
	.byte $8C, $0B
	.byte $C8, $31
	.byte $E8, $35
	.byte $8D, $44				; Order matters here
	.byte $FF

Bank02_Room_03_Top_Left:
	.byte $00, $07
	.byte $36, $06
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_03_Top_Right:
	.byte $0E, $07
	.byte $2B, $06
	.byte $36, $06
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

Bank02_Room_03_Bottom_Left:
	.byte $80, $0B
	.byte $84, $0B
	.byte $C0, $31
	.byte $E0, $35
	.byte $FF

;Room #$04
Bank02_LA42F:
	.byte $02
	.word Bank02_Room_04_Left
	.word Bank02_Room_04_Right
	.word FFLabel
	.byte $FF

Bank02_Room_04_Left:
	.byte $00, $0D
	.byte $10, $0C
	.byte $14, $0C
	.byte $25, $0F
	.byte $50, $0D
	.byte $63, $0D
	.byte $70, $0D
	.byte $80, $11
	.byte $90, $0E
	.byte $94, $0D
	.byte $B0, $0C
	.byte $D1, $00
	.byte $FF

Bank02_Room_04_Right:
	.byte $08, $0D
	.byte $1F, $1F
	.byte $5F, $04
	.byte $63, $0D
	.byte $88, $0D
	.byte $78, $5D
	.byte $94, $0D
	.byte $9C, $0E
	.byte $BF, $0C
	.byte $D7, $00
	.byte $FD
	.byte $02, $A0				; Door
	.byte $FF

;Room #$05
Bank02_LA473:
	.byte $A2
	.word Bank02_Room_05_Top_Left
	.word Bank02_Room_05_Top_Right
	.word Bank02_Room_05_Bottom_Left

; Elevator to Ridley
Bank02_Room_05_Bottom_Right:
	.byte $88, $0D
	.byte $87, $02				; Needs to draw over the struct above
	.byte $B7, $02
	.byte $FF

Bank02_Room_05_Top_Left:
	.byte $00, $07
	.byte $02, $06
	.byte $06, $13
	.byte $12, $0A
	.byte $47, $5C
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_05_Top_Right:
	.byte $06, $13
	.byte $0A, $14
	.byte $0E, $07
	.byte $2B, $56
	.byte $47, $13
	.byte $4C, $14
	.byte $4E, $0C
	.byte $6B, $09
	.byte $7A, $09
	.byte $FF

Bank02_Room_05_Bottom_Left:
	.byte $80, $0D
	.byte $87, $02
	.byte $B7, $02
	.byte $FF

;Room #$06
Bank02_LA4AB:
	.byte $FF
	.word Bank02_Room_06_Top_Left
	.word Bank02_Room_06_Top_Right
	.word Bank02_Room_06_Bottom_Left

Bank02_Room_06_Bottom_Right:
	.byte $88, $16
	.byte $D8, $31
	.byte $FF

Bank02_Room_06_Top_Left:
	.byte $00, $31
	.byte $20, $35
	.byte $30, $16
	.byte $FF

Bank02_Room_06_Top_Right:
	.byte $08, $31
	.byte $28, $35
	.byte $38, $16
	.byte $FF

Bank02_Room_06_Bottom_Left:
	.byte $80, $16
	.byte $D0, $31
	.byte $FF

;Room #$07
Bank02_LA4F5:
	.byte $FF
	.word Bank02_Room_07_Top_Left
	.word Bank02_Room_07_Top_Right
	.word Bank02_Room_07_Bottom_Left

Bank02_Room_07_Bottom_Right:
	.byte $88, $0B
	.byte $8C, $0B
	.byte $BC, $0B
	.byte $C8, $3B
	.byte $FF

Bank02_Room_07_Top_Left:
	.byte $00, $0B
	.byte $04, $0B
	.byte $40, $0B
	.byte $44, $0B
	.byte $74, $0B
	.byte $FF

Bank02_Room_07_Top_Right:
	.byte $08, $0B
	.byte $0C, $0B
	.byte $48, $0B
	.byte $4C, $0B
	.byte $FF

Bank02_Room_07_Bottom_Left:
	.byte $80, $0B
	.byte $B0, $0B
	.byte $B4, $0B
	.byte $FF

;Room #$08
Bank02_LA527:
	.byte $FF
	.word Bank02_Room_08_Top_Left
	.word Bank02_Room_08_Top_Right
	.word Bank02_Room_08_Bottom_Left

Bank02_Room_08_Bottom_Right:
	.byte $8D, $1E
	.byte $A9, $10
	.byte $FD
	.byte $41, $02, $8B			; Enemy
	.byte $FF

Bank02_Room_08_Top_Left:
	.byte $00, $50
	.byte $32, $06
	.byte $FD
	.byte $51, $06, $76			; Enemy
	.byte $FF

Bank02_Room_08_Top_Right:
	.byte $08, $06
	.byte $0E, $07
	.byte $1D, $18
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

Bank02_Room_08_Bottom_Left:
	.byte $50, $50
	.byte $86, $10
	.byte $FD
	.byte $21, $82, $A3			; Enemy
	.byte $FF

;Room #$09
Bank02_LA55F:
	.byte $FF
	.word Bank02_Room_09_Top_Left
	.word Bank02_Room_09_Top_Right
	.word Bank02_Room_09_Bottom_Left

Bank02_Room_09_Bottom_Right:
	.byte $6E, $07
	.byte $87, $51
	.byte $BE, $36
	.byte $D4, $06
	.byte $FF

Bank02_Room_09_Top_Left:
	.byte $00, $07
	.byte $33, $32
	.byte $50, $37
	.byte $FD
	.byte $41, $06, $79			; Enemy
	.byte $FF

Bank02_Room_09_Top_Right:
	.byte $0E, $36
	.byte $2A, $06
	.byte $35, $06
	.byte $4E, $3A
	.byte $FF

Bank02_Room_09_Bottom_Left:
	.byte $80, $37
	.byte $87, $51
	.byte $C0, $38
	.byte $D4, $06
	.byte $FD
	.byte $01, $86, $25			; Enemy
	.byte $11, $82, $C5			; Enemy
	.byte $FF

;Room #$0A
Bank02_LA598:
	.byte $FF
	.word Bank02_Room_0A_Top_Left
	.word Bank02_Room_0A_Top_Right
	.word Bank02_Room_0A_Bottom_Left

Bank02_Room_0A_Bottom_Right:
	.byte $84, $00
	.byte $8C, $3F
	.byte $A8, $3E
	.byte $FF

Bank02_Room_0A_Top_Left:
	.byte $00, $37
	.byte $05, $06
	.byte $40, $07
	.byte $57, $06
	.byte $FD
	.byte $31, $02, $36			; Enemy
	.byte $FF

Bank02_Room_0A_Top_Right:
	.byte $05, $06
	.byte $0C, $18
	.byte $0E, $07
	.byte $57, $06
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $41, $86, $48			; Enemy
	.byte $FF

Bank02_Room_0A_Bottom_Left:
	.byte $80, $0B
	.byte $84, $00
	.byte $A4, $3D
	.byte $C0, $3B
	.byte $FF

;Room #$0B
Bank02_LA5D9:
	.byte $FF
	.word Bank02_Room_0B_Top_Left
	.word Bank02_Room_0B_Top_Right
	.word Bank02_Room_0B_Bottom_Left

Bank02_Room_0B_Bottom_Right:
	.byte $88, $0B
	.byte $8D, $3C
	.byte $8C, $17
	.byte $B8, $0B
	.byte $BC, $17
	.byte $BD, $3C
	.byte $EC, $41
	.byte $ED, $40
	.byte $FF

Bank02_Room_0B_Top_Left:
	.byte $00, $07
	.byte $12, $06
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_0B_Top_Right:
	.byte $0E, $07
	.byte $39, $06
	.byte $5E, $55
	.byte $FD
	.byte $41, $06, $2B			; Enemy
	.byte $51, $02, $1A			; Enemy
	.byte $FF

Bank02_Room_0B_Bottom_Left:
	.byte $80, $3B
	.byte $84, $0B
	.byte $B0, $0B
	.byte $C4, $3B
	.byte $FF

;Room #$0C
Bank02_LA617:
	.byte $FF
	.word Bank02_Room_0C_Top
	.word FFLabel
	.word Bank02_Room_0C_Bottom
	.byte $FF

Bank02_Room_0C_Top:
	.byte $00, $07
	.byte $0D, $18
	.byte $0E, $07
	.byte $4D, $18
	.byte $50, $07
	.byte $5E, $07
	.byte $FD
	.byte $01, $02, $33			; Enemy
	.byte $FF

Bank02_Room_0C_Bottom:
	.byte $50, $07
	.byte $5E, $07
	.byte $A0, $07
	.byte $8D, $18
	.byte $AE, $07
	.byte $CD, $18
	.byte $FD
	.byte $31, $82, $88			; Enemy
	.byte $FF

;Room #$0D
Bank02_LA63E:
	.byte $FF
	.word Bank02_Room_0D_Top_Left
	.word Bank02_Room_0D_Top_Right
	.word Bank02_Room_0D_Bottom_Left

Bank02_Room_0D_Bottom_Right:
	.byte $86, $06
	.byte $8A, $06
	.byte $8E, $07
	.byte $97, $0A
	.byte $CC, $3B
	.byte $D8, $5F
	.byte $FF

Bank02_Room_0D_Top_Left:
	.byte $10, $5E
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_0D_Top_Right:
	.byte $18, $5E
	.byte $5F, $03
	.byte $FD
	.byte $02, $A1				; Door
	.byte $FF

Bank02_Room_0D_Bottom_Left:
	.byte $80, $07
	.byte $81, $17
	.byte $82, $06
	.byte $86, $06
	.byte $97, $0A
	.byte $C0, $3B
	.byte $D4, $5F
	.byte $FD
	.byte $21, $0D, $E5			; Enemy
	.byte $FF

;Room #$0E
Bank02_LA678:
	.byte $FF
	.word Bank02_Room_0E_Top_Left
	.word Bank02_Room_0E_Top_Right
	.word Bank02_Room_0E_Bottom_Left

Bank02_Room_0E_Bottom_Right:
	.byte $5E, $07
	.byte $AE, $07
	.byte $B5, $06
	.byte $FD
	.byte $31, $02, $EA			; Enemy
	.byte $FF

Bank02_Room_0E_Top_Left:
	.byte $00, $07
	.byte $30, $06
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_0E_Top_Right:
	.byte $0E, $07
	.byte $2B, $06
	.byte $4A, $06
	.byte $5E, $07
	.byte $FD
	.byte $21, $02, $39			; Enemy
	.byte $FF

Bank02_Room_0E_Bottom_Left:
	.byte $80, $07
	.byte $81, $06
	.byte $B0, $37
	.byte $B5, $06
	.byte $FD
	.byte $11, $86, $A6			; Enemy
	.byte $FF

;Room #$0F
Bank02_LA6AA:
    .byte $02           			;Attribute table data.
	.word Bank02_Room_0F_Left
	.word Bank02_Room_0F_Right
	.word FFLabel
	.byte $FF

;Room object data:
Bank02_Room_0F_Left:  
    .byte $00, $0E
    .byte $04, $0D
    .byte $10, $0C
    .byte $50, $04
    .byte $80, $09
    .byte $90, $0C
    .byte $92, $09
    .byte $D0, $0E
    .byte $D3, $00
    .byte $FD
    .byte $02, $B0			; Door
    .byte $01, $0D, $E7		; Enemy
    .byte $FF

Bank02_Room_0F_Right:
    .byte $08, $0D
	.byte $AF, $39
    .byte $B9, $09
	.byte $D8, $00
	.byte $FD
	.byte $11, $8D, $ED		; Enemy
    .byte $31, $06, $AA		; Enemy
	.byte $FF

;Room #$10
Bank02_LA6DF:
	.byte $02
	.word Bank02_Room_10_Left
	.word Bank02_Room_10_Right
	.word FFLabel
	.byte $FF

Bank02_Room_10_Left:
	.byte $00, $0D
	.byte $94, $09
	.byte $D0, $00
	.byte $FD
	.byte $21, $0D, $E2			; Enemy
	.byte $31, $06, $85			; Enemy
	.byte $FF

Bank02_Room_10_Right:
	.byte $04, $0D
	.byte $0C, $0E
	.byte $1F, $0C
	.byte $5F, $03
	.byte $8C, $09
	.byte $9F, $0C
	.byte $DC, $0E
	.byte $D5, $00				; Overdraw
	.byte $FD
	.byte $02, $A1				; Door
	.byte $41, $0D, $EA			; Enemy
	.byte $FF

;Room #$11
;Unique Room
Bank02_LA70E:
	.byte $FF
	.word Bank02_Room_11_Top_Left
	.word Bank02_Room_11_Top_Right
	.word Bank02_Room_11_Bottom_Left

Bank02_Room_11_Bottom_Right:
	.byte $88, $06
	.byte $8C, $0B
	.byte $B8, $5F
	.byte $CD, $57
	.byte $D8, $3F
	.byte $BC, $17			; Overdraw
	.byte $FF

Bank02_Room_11_Top_Left:
	.byte $10, $5E
	.byte $50, $03
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_11_Top_Right:
	.byte $18, $5E
	.byte $5C, $3B
	.byte $FF

Bank02_Room_11_Bottom_Left:
	.byte $80, $07
	.byte $81, $17
	.byte $82, $06
	.byte $86, $06
	.byte $B0, $0B
	.byte $B4, $5F
	.byte $D4, $3F
	.byte $FF

;Room #$12
Bank02_LA749:
	.byte $FE
	.word Bank02_Room_12_Left
	.word Bank02_Room_12_Right
	.word FFLabel
	.byte $FF

Bank02_Room_12_Left:
	.byte $00, $52
	.byte $80, $1B
	.byte $B6, $47
	.byte $D4, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_12_Right:
	.byte $08, $2D
	.byte $9A, $53
	.byte $BE, $47
	.byte $D8, $00
	.byte $FD
	.byte $01, $00, $1C			; Enemy
	.byte $21, $0D, $EC			; Enemy
	.byte $41, $00, $18			; Enemy
	.byte $FF

;Room #$13
Bank02_LA77E:
	.byte $FE
	.word Bank02_Room_13_Left
	.word Bank02_Room_13_Right
	.word FFLabel
	.byte $FF

Bank02_Room_13_Left:
	.byte $00, $2D
	.byte $12, $0A
	.byte $A3, $1D
	.byte $B0, $54
	.byte $FD
	.byte $31, $86, $94			; Enemy
	.byte $41, $0D, $E2			; Enemy
	.byte $51, $80, $24			; Enemy
	.byte $FF

Bank02_Room_13_Right:
	.byte $08, $2D
	.byte $1E, $48
	.byte $5F, $03
	.byte $69, $4D
	.byte $8D, $49
	.byte $CE, $4A
	.byte $D6, $00
	.byte $FD
	.byte $02, $A1				; Door
	.byte $11, $86, $69			; Enemy
	.byte $FF

;Room #$14
Bank02_LA7B3:
	.byte $DE
	.word Bank02_Room_14_Left
	.word Bank02_Room_14_Right
	.word FFLabel
	.byte $FF

Bank02_Room_14_Left:
	.byte $00, $2D
	.byte $16, $0A
	.byte $30, $1A
	.byte $B7, $47
	.byte $D0, $00
	.byte $FD
	.byte $31, $0D, $E6			; Enemy
	.byte $FF

Bank02_Room_14_Right:
	.byte $08, $2D
	.byte $16, $0A
	.byte $3A, $1A
	.byte $D8, $00
	.byte $FD
	.byte $51, $8D, $EB			; Enemy
	.byte $FF

; This room sucks
;Room #$15
Bank02_LA7E6:
	.byte $FF
	.word Bank02_Room_15_Left
	.word Bank02_Room_15_Right
	.word FFLabel
	.byte $FF

Bank02_Room_15_Left:
	.byte $00, $2D
	.byte $52, $1C
	.byte $64, $4D
	.byte $86, $4C
	.byte $A0, $4B
	.byte $FD
	.byte $01, $86, $54			; Enemy
	.byte $FF

Bank02_Room_15_Right:
	.byte $08, $2D
	.byte $1C, $0A
	.byte $58, $1C
	.byte $5A, $1C
	.byte $8C, $4C
	.byte $8E, $4C
	.byte $D8, $4E
	.byte $FD
	.byte $31, $0C, $1B			; Enemy
	.byte $21, $86, $48			; Enemy
	.byte $51, $06, $7C			; Enemy
	.byte $FF

;Room #$16
Bank02_LA82B:
	.byte $FE
	.word Bank02_Room_16_Left
	.word Bank02_Room_16_Right
	.word FFLabel
	.byte $FF

Bank02_Room_16_Left:
	.byte $00, $2D
	.byte $12, $0A
	.byte $A2, $1D
	.byte $D0, $00
	.byte $FD
	.byte $11, $86, $94			; Enemy
	.byte $FF

Bank02_Room_16_Right:
	.byte $08, $2D
	.byte $1C, $0A
	.byte $AB, $1D
	.byte $D8, $00
	.byte $FD
	.byte $01, $0D, $E8			; Enemy
	.byte $21, $86, $9C			; Enemy
	.byte $51, $00, $18			; Enemy
	.byte $FF

;Room #$17 (unused)
Bank02_LA852:

;Room #$18
Bank02_LA87F:
	.byte $FE
	.word Bank02_Room_18_Left
	.word Bank02_Room_18_Right
	.word FFLabel
	.byte $FF

Bank02_Room_18_Bottom_Right:
	.byte $BE, $1C
	.byte $D8, $00
	.byte $FD
	.byte $01, $0D, $EC			; Enemy
	.byte $FF

Bank02_Room_18_Left:
	.byte $00, $2D
	.byte $24, $1C
	.byte $54, $18
	.byte $A2, $4C
	.byte $A7, $1D
	.byte $D0, $00
	.byte $FD
	.byte $21, $8B, $E6			; Enemy
	.byte $31, $00, $17			; Enemy
	.byte $41, $06, $97			; Enemy
	.byte $FF

Bank02_Room_18_Right:
	.byte $08, $2D
	.byte $1A, $0A
	.byte $3E, $18
	.byte $7E, $18
	.byte $A7, $1D
	.byte $BE, $47
	.byte $D8, $00
	.byte $FD
	.byte $01, $0D, $EC			; Enemy
	.byte $FF

;Room #$19
Bank02_LA8B2:
	.byte $02
	.word Bank02_Room_19_Left
	.word Bank02_Room_19_Right
	.word FFLabel
	.byte $FF

Bank02_Room_19_Left:
	.byte $00, $0D
	.byte $10, $1F
	.byte $44, $1F
	.byte $80, $12
	.byte $81, $0D
	.byte $90, $1F
	.byte $D0, $00
	.byte $FD
	.byte $31, $80, $17			; Enemy
	.byte $FF

Bank02_Room_19_Right:
	.byte $08, $0D
	.byte $81, $0D
	.byte $98, $1F
	.byte $AE, $58
	.byte $BB, $1F
	.byte $D8, $00
	.byte $FF

;Room #$1A
Bank02_LA8DC:
	.byte $56
	.word Bank02_Room_1A_Left
	.word Bank02_Room_1A_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1A_Left:
	.byte $00, $30
	.byte $80, $0D
	.byte $84, $05
	.byte $86, $05
	.byte $94, $20
	.byte $D0, $00
	.byte $FD
	.byte $27, $87, $85			; Zeb Hole
	.byte $37, $87, $87			; Zeb Hole
	.byte $FF

Bank02_Room_1A_Right:
	.byte $08, $30
	.byte $88, $0D
	.byte $8C, $20
	.byte $D8, $00
	.byte $FD
	.byte $41, $00, $29			; Enemy
	.byte $51, $00, $2C			; Enemy
	.byte $FF

;Room #$1B
Bank02_LA909:
	.byte $56
	.word Bank02_Room_1B_Left
	.word Bank02_Room_1B_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1B_Left:
	.byte $00, $30
	.byte $10, $2E
	.byte $50, $03
	.byte $80, $2E
	.byte $A2, $20
	.byte $C0, $5B
	.byte $D2, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $41, $8B, $E6			; Enemy
	.byte $FF

Bank02_Room_1B_Right:
	.byte $08, $30
	.byte $2C, $2E
	.byte $6C, $20
	.byte $8C, $21

	.byte $98, $20
	.byte $9C, $2E
	.byte $D8, $00
	.byte $FD
	.byte $01, $0C, $98			; Enemy
	.byte $31, $8C, $3A			; Enemy
	.byte $11, $0C, $38			; Enemy
	.byte $FF

;Room #$1C
Bank02_LA947:
	.byte $AA
	.word Bank02_Room_1C_Left
	.word Bank02_Room_1C_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1C_Left:
	.byte $00, $22
	.byte $04, $22
	.byte $B0, $22
	.byte $B1, $23
	.byte $B4, $22
	.byte $D0, $00
	.byte $FD
	.byte $41, $0E, $B1			; Enemy
	.byte $FF

Bank02_Room_1C_Right:
	.byte $08, $22
	.byte $0C, $34
	.byte $1C, $22
	.byte $5F, $03
	.byte $8C, $22
	.byte $A8, $22
	.byte $D8, $00
	.byte $FD
	.byte $31, $00, $49			; Enemy
	.byte $02, $A1				; Door
	.byte $FF

;Room #$1D
Bank02_LA979:
	.byte $AA
	.word Bank02_Room_1D_Left
	.word Bank02_Room_1D_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1D_Left:
	.byte $00, $34
	.byte $04, $22
	.byte $10, $22
	.byte $50, $03
	.byte $80, $22
	.byte $B4, $22
	.byte $D0, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_1D_Right:
	.byte $08, $22
	.byte $0C, $22
	.byte $B8, $22
	.byte $BC, $22
	.byte $BD, $23
	.byte $D8, $00
	.byte $FD
	.byte $01, $0E, $BD			; Enemy
	.byte $21, $00, $49			; Enemy
	.byte $FF

;Room #$1E
Bank02_LA9AB:
	.byte $AA
	.word Bank02_Room_1E_Left
	.word Bank02_Room_1E_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1E_Left:
	.byte $00, $22
	.byte $04, $22
	.byte $B6, $59
	.byte $C1, $34
	.byte $D0, $00
	.byte $FD
	.byte $51, $0E, $B7			; Enemy
	.byte $31, $86, $B3			; Enemy
	.byte $FF

Bank02_Room_1E_Right:
	.byte $08, $22
	.byte $0C, $22
	.byte $B6, $59
	.byte $CB, $34
	.byte $D8, $00
	.byte $FD
	.byte $11, $06, $BD			; Enemy
	.byte $FF

;Room #$1F
Bank02_LA9D5:
	.byte $AA
	.word Bank02_Room_1F_Left
	.word Bank02_Room_1F_Right
	.word FFLabel
	.byte $FF

Bank02_Room_1F_Left:
	.byte $00, $22
	.byte $04, $22
	.byte $90, $22
	.byte $A7, $23
	.byte $B4, $22
	.byte $D0, $00
	.byte $FD
	.byte $41, $0E, $A7			; Enemy
	.byte $FF

Bank02_Room_1F_Right:
	.byte $08, $22
	.byte $0C, $22
	.byte $9C, $22
	.byte $A7, $23
	.byte $B8, $22
	.byte $D8, $00
	.byte $FD
	.byte $11, $02, $99			; Enemy
	.byte $FF

;Room #$20
Bank02_LA9FF:
	.byte $FE
	.word Bank02_Room_20_Left
	.word Bank02_Room_20_Right
	.word FFLabel
	.byte $FF

Bank02_Room_20_Left:
	.byte $00, $2F
	.byte $21, $25
	.byte $22, $06
	.byte $B0, $25
	.byte $B3, $23
	.byte $B7, $24
	.byte $C2, $24
	.byte $D0, $00
	.byte $FD
	.byte $21, $0C, $43			; Enemy
	.byte $41, $0E, $B3			; Enemy
	.byte $FF

Bank02_Room_20_Right:
	.byte $08, $2F
	.byte $0B, $06
	.byte $1C, $26
	.byte $5F, $04
	.byte $8C, $26
	.byte $B7, $24
	.byte $CE, $43
	.byte $D6, $00
	.byte $FD
	.byte $02, $A1				; Door
	.byte $11, $86, $A9			; Enemy
	.byte $01, $0B, $EB			; Enemy
	.byte $FF

;Room #$21
Bank02_LAA3D:
	.byte $FE
	.word Bank02_Room_21_Left
	.word Bank02_Room_21_Right
	.word FFLabel
	.byte $FF

Bank02_Room_21_Left:
	.byte $00, $2F
	.byte $10, $26
	.byte $50, $03
	.byte $80, $26
	.byte $B3, $24
	.byte $D0, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $41, $0C, $77			; Enemy
	.byte $FF

Bank02_Room_21_Right:
	.byte $08, $2F
	.byte $19, $06
	.byte $AA, $25
	.byte $CE, $5A
	.byte $D8, $00
	.byte $FD
	.byte $21, $0C, $38			; Enemy
	.byte $31, $06, $BE			; Enemy
	.byte $51, $86, $9A			; Enemy
	.byte $FF

;Room #$22
Bank02_LAA6F:
	.byte $FE
	.word Bank02_Room_22_Left
	.word Bank02_Room_22_Right
	.word FFLabel
	.byte $FF

Bank02_Room_22_Left:
	.byte $00, $2F
	.byte $14, $06
	.byte $17, $24
	.byte $23, $25
	.byte $C2, $24
	.byte $C7, $24
	.byte $D0, $00
	.byte $D6, $00
	.byte $FD
	.byte $01, $86, $B4			; Enemy
	.byte $31, $0C, $55			; Enemy
	.byte $FF

Bank02_Room_22_Right:
	.byte $08, $2F
	.byte $17, $24
	.byte $2E, $43
	.byte $5F, $03
	.byte $8D, $45
	.byte $C7, $24
	.byte $CC, $24
	.byte $CE, $43
	.byte $D6, $00
	.byte $FD
	.byte $02, $A1				; Door
	.byte $11, $86, $B8			; Enemy
	.byte $21, $0C, $59			; Enemy
	.byte $FF

;Room #$23
Bank02_LAAA7:
	.byte $FE
	.word Bank02_Room_23_Left
	.word Bank02_Room_23_Right
	.word FFLabel
	.byte $FF

Bank02_Room_23_Left:
	.byte $00, $2F
	.byte $14, $06
	.byte $97, $24
	.byte $B1, $24
	.byte $B2, $05
	.byte $D0, $00
	.byte $FD
	.byte $17, $87, $B3			; Zeb Hole
	.byte $FF

Bank02_Room_23_Right:
	.byte $08, $2F
	.byte $8D, $4F
	.byte $8F, $29
	.byte $97, $24
	.byte $D8, $00
	.byte $FD
	.byte $31, $86, $88			; Enemy
	.byte $41, $06, $7C			; Enemy
	.byte $51, $00, $29			; Enemy
	.byte $FF

;Room #$24
Bank02_LAAD4:
	.byte $FE
	.word Bank02_Room_24_Left
	.word Bank02_Room_24_Right
	.word FFLabel
	.byte $FF

Bank02_Room_24_Left:
	.byte $00, $2F
	.byte $50, $2A
	.byte $56, $2A
	.byte $63, $2A
	.byte $A1, $2A
	.byte $A5, $2A
	.byte $C7, $2A
	.byte $D0, $00
	.byte $FF

Bank02_Room_24_Right:
	.byte $08, $2F
	.byte $6E, $2A
	.byte $78, $2A
	.byte $8C, $2A
	.byte $9F, $2A
	.byte $BA, $2A
	.byte $D8, $00
	.byte $FD
	.byte $01, $0D, $E8			; Enemy
	.byte $21, $8B, $ED			; Enemy
	.byte $31, $0B, $E9			; Enemy
	.byte $FF

;Room #$25
Bank02_LAB0D:
	.byte $FE
	.word Bank02_Room_25_Left
	.word Bank02_Room_25_Right
	.word FFLabel
	.byte $FF

Bank02_Room_25_Left:
	.byte $00, $2F
	.byte $90, $2F
	.byte $A7, $06
	.byte $D0, $00
	.byte $FD
	.byte $01, $0C, $27			; Enemy
	.byte $FF

Bank02_Room_25_Right:
	.byte $08, $2F
	.byte $0A, $25
	.byte $99, $05
	.byte $9B, $24
	.byte $9F, $06
	.byte $A7, $06
	.byte $D8, $00
	.byte $FD
	.byte $37, $07, $9A			; Zeb Hole
	.byte $FF

;Room #$26
Bank02_LAB34:
	.byte $02
	.word Bank02_Room_26_Left
	.word Bank02_Room_26_Right
	.word FFLabel
	.byte $FF

Bank02_Room_26_Left:
	.byte $00, $0E
	.byte $04, $0D
	.byte $20, $0C
	.byte $52, $1F
	.byte $60, $28
	.byte $64, $1F
	.byte $97, $1F
	.byte $D0, $00
	.byte $FD
	.byte $31, $86, $54			; Enemy
	.byte $41, $86, $87			; Enemy
	.byte $01, $8B, $E5			; Enemy
	.byte $FF

Bank02_Room_26_Right:
	.byte $0C, $0E
	.byte $04, $0D
	.byte $2F, $0C
	.byte $6F, $25
	.byte $7F, $29
	.byte $8E, $1F
	.byte $CB, $46
	.byte $D8, $00
	.byte $FD
	.byte $51, $0D, $E9			; Enemy
	.byte $FF

;Room #$27
Bank02_LAB70:
	.byte $56
	.word Bank02_Room_27_Left
	.word Bank02_Room_27_Right
	.word FFLabel
	.byte $FF

Bank02_Room_27_Left:
	.byte $00, $30
	.byte $10, $2C
	.byte $50, $04
	.byte $80, $2C
	.byte $81, $15
	.byte $87, $27
	.byte $B0, $2C
	.byte $D2, $00
	.byte $FD
	.byte $02, $B1				; Door
	.byte $FF

Bank02_Room_27_Right:
	.byte $08, $30
	.byte $8A, $27
	.byte $8C, $27
	.byte $8E, $27
	.byte $D8, $00
	.byte $FD
	.byte $51, $0D, $E9			; Enemy
	.byte $FF

;Room #$28
Bank02_LABA5:
	.byte $42
	.word Bank02_Room_28_Left
	.word Bank02_Room_28_Right
	.word FFLabel
	.byte $FF

Bank02_Room_28_Left:
	.byte $00, $30
	.byte $10, $2C
	.byte $17, $15
	.byte $50, $03
	.byte $80, $20
	.byte $86, $2B
	.byte $A0, $2C
	.byte $D2, $00
	.byte $B0, $2C
	.byte $FD
	.byte $02, $B1				; Door
	.byte $01, $06, $77			; Enemy
	.byte $FF

Bank02_Room_28_Right:
	.byte $08, $30
	.byte $17, $15
	.byte $88, $33
	.byte $8A, $2B
	.byte $BC, $2B
	.byte $D8, $00
	.byte $FD
	.byte $11, $86, $7C			; Enemy
	.byte $21, $00, $2A			; Enemy
	.byte $FF

;Room #$29
Bank02_LABDA:
	.byte $42
	.word Bank02_Room_29_Left
	.word Bank02_Room_29_Right
	.word FFLabel
	.byte $FF

Bank02_Room_29_Left:
	.byte $00, $30
	.byte $05, $15
	.byte $50, $2B
	.byte $55, $2B
	.byte $91, $2B
	.byte $B3, $2B
	.byte $D0, $00
	.byte $FD
	.byte $31, $06, $84			; Enemy
	.byte $41, $06, $43			; Enemy
	.byte $51, $86, $47			; Enemy
	.byte $FF

Bank02_Room_29_Right:
	.byte $08, $30
	.byte $57, $33
	.byte $6B, $2B
	.byte $A8, $2B
	.byte $CC, $2B
	.byte $D8, $00
	.byte $FD
	.byte $21, $86, $99			; Enemy
	.byte $FF

;Room #$2A
Bank02_LAC0D:
	.byte $56
	.word Bank02_Room_2A_Left
	.word Bank02_Room_2A_Right
	.word FFLabel
	.byte $FF

; JUMANJI - BUG
Bank02_Room_2A_Left:
	.byte $00, $30
	.byte $15, $15
	.byte $97, $2B
	.byte $C2, $2B
	.byte $D0, $00
	.byte $FD
	.byte $31, $86, $B3			; Enemy
	.byte $41, $0B, $E0			; Enemy
	.byte $FF

Bank02_Room_2A_Right:
	.byte $08, $30
	.byte $15, $15
	.byte $1E, $2C
	.byte $5F, $03
	.byte $8C, $20
	.byte $97, $2B
	.byte $AE, $2C
	.byte $D6, $00
	.byte $BE, $2C
	.byte $FD
	.byte $02, $A1				; Door
	.byte $21, $86, $88			; Enemy
	.byte $51, $8B, $EB			; Enemy
	.byte $FF

;Room #$2B
Bank02_LAC42:
	.byte $56
	.word Bank02_Room_2B_Left
	.word Bank02_Room_2B_Right
	.word FFLabel
	.byte $FF

Bank02_Room_2B_Left:
	.byte $00, $30
	.byte $55, $18
	.byte $95, $18
	.byte $A0, $2C
	.byte $D0, $00
	.byte $FD
	.byte $01, $0B, $E3			; Enemy
	.byte $31, $86, $45			; Enemy
	.byte $FF

Bank02_Room_2B_Right:
	.byte $08, $30
	.byte $2B, $18
	.byte $6B, $18
	.byte $AE, $2C
	.byte $B8, $2C
	.byte $D8, $00
	.byte $FD
	.byte $21, $06, $A9			; Enemy
	.byte $11, $86, $9E			; Enemy
	.byte $FF

; JUMANJI
;Room #$2C
Bank02_LAC72:
	.byte $56
	.word Bank02_Room_2C_Left
	.word Bank02_Room_2C_Right
	.word FFLabel
	.byte $FF

Bank02_Room_2C_Left:
	.byte $00, $30
	.byte $46, $2C
	.byte $86, $2C
	.byte $94, $20
	.byte $C0, $30
	.byte $D0, $00
	.byte $D5, $20
	.byte $FF

Bank02_Room_2C_Right:
	.byte $08, $30
	.byte $AF, $42
	.byte $CB, $20
	.byte $D8, $00
	.byte $D5, $20
	.byte $FD
	.byte $01, $0C, $59			; Enemy
	.byte $FF

;Room #$2D
Bank02_LAC99:
	.byte $FF
	.word Bank02_Room_2D_Top_Left
	.word Bank02_Room_2D_Top_Right
	.word Bank02_Room_2D_Bottom_Left

Bank02_Room_2D_Bottom_Right:
	.byte $5E, $07
	.byte $AE, $07
	.byte $FF

Bank02_Room_2D_Top_Left:
	.byte $00, $07
	.byte $44, $06
	.byte $50, $07
	.byte $FF

Bank02_Room_2D_Top_Right:
	.byte $0E, $07
	.byte $19, $06
	.byte $5E, $07
	.byte $FF

Bank02_Room_2D_Bottom_Left:
	.byte $50, $07
	.byte $93, $06
	.byte $A0, $07
	.byte $C7, $06
	.byte $FF

;---------------------------------------[ Structure definitions ]------------------------------------

;The first byte of the structure definition states how many macros are in the first row of the
;structure. The the number of bytes after the macro number byte is equal to the value of the macro
;number byte and those bytes define what each macro in the row are. For example, if the macro number
;byte is #$08, the next 8 bytes represent 8 macros. The macro description bytes are the macro numbers
;and are multiplied by 4 to find the index to the desired macro in MacroDefs.  Any further bytes in
;the structure definition represent the next rows.  #$FF marks the end of the structure definition.

;Structure #$00
;Moved to "Common_Struct_00" in Bank_07

;Structure #$01
Bank02_LACCC: 
	.byte $48, $02
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $48, $02
	.byte $FF

;Structure #$02
Bank02_LACE5:  
	.byte $02, $04, $05
	.byte $02, $04, $05
	.byte $02, $04, $05
	.byte $02, $04, $05
	;.byte $02, $04, $05
	;.byte $02, $04, $05
	;.byte $02, $04, $05
	;.byte $02, $04, $05		; TODO: Check all the elevators on Bank 02 to make sure this is ok
	.byte $FF

;Structure #$52 - Room $12, ceiling and upper wall. Continue into the door column.
Bank02_Struct_52:
	.byte $08, $30, $31, $30, $31, $30, $30, $31, $30
	.byte $08, $31, $30, $31, $30, $12, $13, $11, $13
	.byte $05, $30, $30, $30, $30, $13
	.byte $04, $31, $30, $31, $31
	.byte $04, $30, $31, $30, $30
;Structure #$03
Bank02_LACFE:
	.byte $01, $06
	.byte $01, $06
	.byte $01, $06
	.byte $FF

;Structure #$3A - Room $09, two exposed rows above $38.
Bank02_Struct_3A:
	.byte $02, $0F, $0C
	.byte $02, $0B, $0F
;Structure #$38
Bank02_Struct_38:
	.byte $02, $0B, $0F
	.byte $02, $0C, $0B
	.byte $02, $0F, $0C
	.byte $FF

;Structure #$04
Bank02_LAD05: 
	.byte $01, $07
	.byte $01, $07
	.byte $01, $07
	.byte $FF

;Structure #$05
Bank02_LAD0C: 
	.byte $02, $08, $09 
	.byte $FF

;Structure #$06
Bank02_LAD10: 
	.byte $44, $0B
	.byte $FF

;Structure #$08
Bank02_LAD26: 
	.byte $01, $0D
	.byte $01, $0E
	.byte $FF

;Structure #$09
Bank02_LAD2B: 
	.byte $44, $10
	.byte $FF

;Structure #$0B
Bank02_LAD39: 
	.byte $04, $0F, $0C, $0C, $0B
	.byte $04, $0B, $0F, $0B, $0C
	.byte $04, $0C, $0F, $0C, $0B
	.byte $04, $0F, $0B, $0F, $0C
	.byte $FF

;Structure #$0C
Bank02_LAD4E: 
	.byte $01, $1F
	.byte $01, $1F
	.byte $01, $1F
	.byte $01, $1F
	.byte $FF

;Structure #$0D
Bank02_LAD57: 
	.byte $48, $20
	.byte $FF

;Structure #$0E
Bank02_LAD61: 
	.byte $44, $21
	.byte $44, $21
	.byte $FF

;Structure #$0F
Bank02_LAD6C: 
	.byte $02, $15, $18
	.byte $03, $16, $19, $1E
	.byte $03, $17, $1A, $1B
	.byte $FF

;Structure #$10
Bank02_LAD78: 
	.byte $01, $1E
	.byte $FF

;Structure #$11
Bank02_LAD7B: 
	.byte $48, $22
	.byte $FF

;Structure #$12
Bank02_LAD85: 
	.byte $01, $23
	.byte $FF

;Structure #$13
Bank02_LAD88:  
	.byte $04, $24, $26, $26, $26
	.byte $04, $25, $26, $26, $26
	.byte $04, $0A, $27, $26, $26
	.byte $04, $28, $29, $26, $2A
	.byte $FF

;Structure #$14
Bank02_LAD9C: 
	.byte $44, $26
	.byte $44, $26
	.byte $44, $26
	.byte $44, $26
	.byte $FF

;Structure #$15
Bank02_LADB1:  
	.byte $44, $0F
	.byte $FF

;Structure #$16 - Room $06, shared by all four quadrants at Y=$3 or Y=$8.
Bank02_LADB7:
	.byte $08, $2D, $3D, $2C, $3D, $2D, $3D, $2C, $3D
	.byte $08, $0F, $0C, $0C, $0B, $0F, $0C, $0C, $0B
	.byte $08, $0B, $0F, $0B, $0C, $0B, $0F, $0B, $0C
	.byte $08, $0C, $0F, $0C, $0B, $0C, $0F, $0C, $0B
	.byte $08, $0F, $0B, $0F, $0C, $0F, $0B, $0F, $0C
	.byte $FF

;Structure #$17
Bank02_LADBD:  
	.byte $01, $2D
	.byte $01, $3D
	.byte $01, $2C 
	.byte $01, $3D
	.byte $FF

;Structure #$18
Bank02_LADC6:  
	.byte $01, $1D
	.byte $01, $1D
	.byte $01, $1D
	.byte $01, $1D
	.byte $FF

;Structure #$19
Bank02_LADCF:
	.byte $48, $2E
	.byte $48, $2F
	.byte $FF

;Structure #$1A
Bank02_LADE2:  
	.byte $46, $1D
	.byte $46, $1D
	.byte $46, $1D
	.byte $46, $1D
	.byte $46, $1D
	.byte $46, $1D
	.byte $FF

;Structure #$4E - Room $15, right floor with the final macro at $DE.
Bank02_Struct_4E:
	.byte $08, $01, $01, $31, $30, $31, $01, $31, $30
	.byte $08, $00, $00, $30, $30, $30, $00, $30, $30
	.byte $FF

;Structure #$1B - Room $12, lower wall including $C4. Continue into $1D.
Bank02_LADF7:
	.byte $04, $31, $30, $31, $30
	.byte $44, $30
	.byte $04, $31, $30, $31, $31
	.byte $04, $31, $30, $31, $30
	.byte $45, $30
	.byte $04, $31, $30, $31, $31
;Structure #$1D - Bottom row of $1B and standalone platform.
Bank02_LAE1D:
	.byte $04, $30, $31, $30, $30
	.byte $FF

;Structure #$1C
Bank02_LAE0C:
	.byte $01, $30
	.byte $01, $31
	.byte $01, $30
	.byte $01, $30
	.byte $01, $31
	.byte $01, $31
	.byte $01, $30
	.byte $01, $30
	.byte $FF

;Structure #$1F
Bank02_LAE26:
	.byte $01, $21
	.byte $01, $1F
	.byte $01, $1F
;Structure #$46
Bank02_Struct_46:
	.byte $01, $21
	.byte $FF

; Struct #$20 moved

;Structure #$21
Bank02_LAE3A:
	.byte $44, $35
	.byte $FF

;Structure #$22
Bank02_LAE40:  
	.byte $44, $37
	.byte $04, $37, $36, $37, $36
	.byte $04, $36, $37, $36, $37
	.byte $04, $37, $37, $36, $37
	.byte $FF

;Structure #$23
Bank02_LAE55:
	.byte $02, $32, $33
	.byte $FF

;Structure #$25
Bank02_LAE64:
;Structure #$28
Bank02_LAE85:
	.byte $01, $2B
	.byte $01, $2B
	.byte $01, $2B
	.byte $01, $2B
	.byte $FF

; Placing this four-byte platform here aligns $26 at $AB00.
;Structure #$33
Bank02_Struct_33:
	.byte $02, $3B, $3C
	.byte $FF

;Structure #$26
Bank02_LAE6D:
	.byte $44, $2B
	.byte $44, $2B
;Structure #$24
Bank02_LAE59:
	.byte $44, $2B
	.byte $44, $2B
	.byte $FF

;Structure #$27
Bank02_LAE82:
	.byte $01, $14
	.byte $FF

;Structure #$29
Bank02_LAE8E:
	.byte $01, $39
	.byte $FF

;Structure #$2A
Bank02_LAE91:
	.byte $01, $38
	.byte $FF

;Structure #$2B
Bank02_LAE94:
	.byte $04, $3A, $3B, $3B, $3C
	.byte $FF

;Structure #$2C
Bank02_LAE9A:  
	.byte $42, $34 
	.byte $42, $34
	.byte $42, $34
	.byte $42, $34
	.byte $FF

;Structure #$2D
Bank02_LAEA7:
	.byte $08, $30, $31, $30, $31, $30, $30, $31, $30
	.byte $FF

;Structure #$2E
Bank02_LAEB1:
	.byte $44, $34
	.byte $44, $34
;Structure #$20
Bank02_LAE2F:
	.byte $44, $34
	.byte $44, $34
	.byte $FF

;Structure #$2F
Bank02_LAEC6:
	.byte $48, $2B
	.byte $48, $2B
	.byte $FF

;Structure #$30
Bank02_LAED9:  
	.byte $48, $34 
	.byte $48, $34
	.byte $FF

; Added Extra structures

;Structure #$31
Bank02_Struct_31: 
    .byte $08, $0F, $0C, $0C, $0B, $0F, $0C, $0C, $0B
    .byte $08, $0B, $0F, $0B, $0C, $0B, $0F, $0B, $0C
    .byte $FF

;Structure #$41
Bank02_Struct_41:
    .byte $01, $2D
    .byte $FF

;Structure #$34
Bank02_Struct_34:
	.byte $44, $37
	.byte $FF

;Structure #$35
Bank02_Struct_35:
	.byte $08, $0C, $0F, $0C, $0B, $0C, $0F, $0C, $0B
	.byte $FF

;Structure #$36
Bank02_Struct_36:
	.byte $02, $0F, $0C
	.byte $02, $0B, $0F
	.byte $02, $0C, $0F
	.byte $02, $0F, $0B
	.byte $FF

;Structure #$37
Bank02_Struct_37: 
	.byte $02, $0B, $0F
	.byte $02, $0C, $0B
	.byte $02, $0F, $0C
	.byte $42, $0B
	.byte $FF 

;Structure #$39
Bank02_Struct_39: 
	.byte $01, $10
	.byte $FF

;Structure #$3B
Bank02_Struct_3B: 
	.byte $04, $0F, $0C, $0C, $0B
	.byte $04, $0B, $0F, $0B, $0C
	.byte $04, $0C, $0F, $0C, $0B
	.byte $FF

;Structure #$3C
Bank02_Struct_3C:
	.byte $03, $0F, $0C, $0C
	.byte $03, $0B, $0F, $0B
	.byte $03, $0C, $0F, $0C
	.byte $FF

;Structure #$3F - Room $0A, only the two rows above $3E.
Bank02_Struct_3F:
	.byte $04, $0F, $0C, $0C, $0B
	.byte $04, $0B, $0F, $0B, $0C
	.byte $FF

;Structure #$40
Bank02_Struct_40:
	.byte $03, $0F, $0B, $0F
	.byte $FF

;Structure #$42
Bank02_Struct_42:
	.byte $01, $34
	.byte $01, $34
	.byte $FF

;Structure #$43		(2x3)
Bank02_Struct_43:
	.byte $42, $2B
	.byte $42, $2B
	.byte $42, $2B
	.byte $FF

;Structure #$44 - Room $03. Original $17 at $8D and $CD, clipped at row $E.
Bank02_Struct_44:
	.byte $01, $2D
	.byte $01, $3D
	.byte $01, $2C 
	.byte $01, $3D
	.byte $01, $2D
	.byte $01, $3D
	.byte $01, $2C		; $ED must remain passable below the second breakable block.
	.byte $FF

;Structure #$45		(3x4)
Bank02_Struct_45:
	.byte $43, $2B
	.byte $43, $2B
Bank02_Struct_4F:
	.byte $43, $2B
	.byte $43, $2B
	.byte $FF

;Structure #$47		(Based on Structure #$1C)
Bank02_Struct_47:
	.byte $01, $30
	.byte $01, $31
	.byte $FF

;Structure #$48		(4 x 2) - Based on Structure #$1B
Bank02_Struct_48:
	.byte $02, $31, $30
	.byte $42, $30
	.byte $02, $31, $30
	.byte $02, $30, $31
	.byte $FF

;Structure #$49		(4 x 3) - Based on Structure #$1B
Bank02_Struct_49:
	.byte $03, $31, $30, $31
	.byte $43, $30
	.byte $03, $31, $30, $31
	.byte $03, $30, $31, $30
	.byte $FF

;Structure #$4A		(3 x 2) - Based on Structure #$1B
Bank02_Struct_4A:
	.byte $02, $31, $30
	.byte $42, $30
	.byte $02, $31, $30
	.byte $FF

;Structure #$4C
Bank02_Struct_4C:
	.byte $01, $30
	.byte $01, $31
	.byte $01, $30
	.byte $01, $30
	.byte $01, $31
	.byte $FF

;Structure #$51 - Room $09, shared lower ledge and support.
Bank02_Struct_51:
	.byte $44, $0B
	.byte $04, $12, $13, $11, $13
	.byte $01, $13
	.byte $FF

;Structure #$53 - Room $12, stop before the floor at $DA.
Bank02_Struct_53:
	.byte $01, $30
	.byte $01, $31
	.byte $01, $30
	.byte $01, $30
	.byte $FF

;Structure #$54 - Room $13, left support and floor.
Bank02_Struct_54:
	.byte $01, $30
	.byte $01, $31
	.byte $48, $01
	.byte $48, $00
	.byte $FF

;Structure #$55 - Room $0B. Only the first three rows of $36 belong above the seam.
Bank02_Struct_55:
	.byte $02, $0F, $0C
	.byte $02, $0B, $0F
	.byte $02, $0C, $0F
	.byte $FF

; Goes through in reverse order
Bank2GFX:
	.byte [$1E * 7 + 6]
	.byte [$1D * 7 + 6]
	.byte [$09 * 7 + 6]
	.byte [$08 * 7 + 6]
	.byte [$07 * 7 + 6]
	.byte [$05 * 7 + 6]
	.byte [$04 * 7 + 6]

InitBank2:
	lda #$00                ;GameMode = play.
	sta GameMode            ;
	jsr ScreenNmiOff        ;($C45D)Disable screen and Vblank.

	lda #$06
InitBank2_Loop:
	pha
		tax
		ldy Bank2GFX, x
		jsr LoadGFX
	pla
	sec
	sbc #$01
	bpl InitBank2_Loop

	jsr LoadEntry_19_and_16_GFX

	jmp NmiOn               ;($C487)Turn on VBlank interrupts.

Norfair_Room_04_Attrs:
	.byte $03, $88
		.byte $CA, $F0, $F8
	.byte $CB, $AA
	.byte $D2, $08
	.byte $D3, $0A
	.byte $D7, $A0
	.byte $DF, $AA
	.byte $F7, $22
	.byte $FF, $22
	.byte $00

Norfair_Room_08_Attrs:
	.byte $09, $55
		.byte $C6, $CE, $D6, $E3, $E6, $EC, $EE, $F6, $FE
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Norfair_Room_0F_Attrs:
	.byte $02, $00, $F0, $F8
	.byte $02, $88, $F1, $F9
	.byte $D0, $A0
	.byte $D8, $AA
	.byte $00

Norfair_Room_10_Attrs:
	.byte $02, $00, $F7, $FF
	.byte $02, $22, $F6, $FE
	.byte $D7, $A0
	.byte $DF, $AA
	.byte $00

Norfair_Room_12_Attrs:
	.byte $04, $FF, $F0, $F1, $F8, $F9
Norfair_Room_LeftDoor_Attrs:
	.byte $D0, $AF
	.byte $D8, $AA
	.byte $00

Norfair_Room_13_Attrs:
	.byte $02, $FF, $F7, $FF
Norfair_Room_RightDoor_Attrs:
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Norfair_Room_27_Attrs:
	.byte $D8, $AA
	.byte $E1, $AF
	.byte $04, $AB
		.byte $E2, $E5, $E6, $E7
	.byte $E3, $AE
	.byte $02, $55
		.byte $F0, $F8
	.byte $D0, $A5
	.byte $E0, $5D
	.byte $00

Norfair_Room_2C_Attrs:
	.byte $F2, $65
	.byte $FA, $56
	.byte $F4, $99
	.byte $FC, $99
	.byte $F3, $55
	.byte $FB, $55
	.byte $00

;-----------------------------------[ Enemy animation data tables ]----------------------------------

.advance RoomAttrTbl_Hi
    .byte >Norfair_DefaultAttrs         ;Room #$00
    .byte >Norfair_DefaultAttrs         ;Room #$01
    .byte >Norfair_Room_02_Attrs        ;Room #$02
    .byte >Norfair_Room_BothDoor_Attrs  ;Room #$03
    .byte >Norfair_Room_04_Attrs        ;Room #$04
    .byte >Norfair_To_Ridley_Attrs      ;Room #$05
    .byte >Norfair_DefaultAttrs         ;Room #$06
    .byte >Norfair_DefaultAttrs         ;Room #$07
    .byte >Norfair_Room_08_Attrs        ;Room #$08
    .byte >Norfair_DefaultAttrs         ;Room #$09
    .byte >Norfair_Room_0A_Attrs        ;Room #$0A
    .byte >Norfair_Room_LeftDoor_Attrs  ;Room #$0B
    .byte >Norfair_Room_0C_Attrs        ;Room #$0C
    .byte >Norfair_Room_0D_Attrs        ;Room #$0D
    .byte >Norfair_Room_LeftDoor_Attrs  ;Room #$0E
    .byte >Norfair_Room_0F_Attrs        ;Room #$0F
    .byte >Norfair_Room_10_Attrs        ;Room #$10
    .byte >Norfair_Room_11_Attrs        ;Room #$11
    .byte >Norfair_Room_12_Attrs        ;Room #$12
    .byte >Norfair_Room_13_Attrs        ;Room #$13
    .byte >Norfair_Room_14_Attrs        ;Room #$14
    .byte >Norfair_Room_15_Attrs        ;Room #$15
    .byte >Norfair_DefaultAttrs         ;Room #$16
    .byte >Norfair_DefaultAttrs         ;Room #$17
    .byte >Norfair_Room_18_Attrs        ;Room #$18
    .byte >Norfair_DefaultAttrs         ;Room #$19
    .byte >Norfair_Room_1A_Attrs        ;Room #$1A
    .byte >Norfair_Room_1B_Attrs        ;Room #$1B
    .byte >Norfair_Room_1C_Attrs        ;Room #$1C
    .byte >Norfair_Room_1D_Attrs        ;Room #$1D
    .byte >Norfair_Room_1E_Attrs        ;Room #$1E
    .byte >Norfair_Room_1F_Attrs        ;Room #$1F
    .byte >Norfair_Room_20_Attrs        ;Room #$20
    .byte >Norfair_Room_LeftDoor_Attrs  ;Room #$21
    .byte >Norfair_Room_22_Attrs        ;Room #$22
    .byte >Norfair_Room_23_Attrs        ;Room #$23
    .byte >Norfair_DefaultAttrs         ;Room #$24
    .byte >Norfair_Room_25_Attrs        ;Room #$25
    .byte >Norfair_Room_26_Attrs        ;Room #$26
    .byte >Norfair_Room_27_Attrs        ;Room #$27
    .byte >Norfair_Room_28_Attrs        ;Room #$28
    .byte >Norfair_Room_29_Attrs        ;Room #$29
    .byte >Norfair_Room_2A_Attrs        ;Room #$2A
    .byte >Norfair_DefaultAttrs         ;Room #$2B
    .byte >Norfair_Room_2C_Attrs        ;Room #$2C
    .byte >Norfair_DefaultAttrs         ;Room #$2D
    .byte >Norfair_DefaultAttrs         ;Room #$2E
    .byte >Norfair_DefaultAttrs         ;Room #$2F

.advance RoomAttrTbl_Lo
    .byte <Norfair_DefaultAttrs         ;Room #$00
    .byte <Norfair_DefaultAttrs         ;Room #$01
    .byte <Norfair_Room_02_Attrs        ;Room #$02
    .byte <Norfair_Room_BothDoor_Attrs  ;Room #$03
    .byte <Norfair_Room_04_Attrs        ;Room #$04
    .byte <Norfair_To_Ridley_Attrs      ;Room #$05
    .byte <Norfair_DefaultAttrs         ;Room #$06
    .byte <Norfair_DefaultAttrs         ;Room #$07
    .byte <Norfair_Room_08_Attrs        ;Room #$08
    .byte <Norfair_DefaultAttrs         ;Room #$09
    .byte <Norfair_Room_0A_Attrs        ;Room #$0A
    .byte <Norfair_Room_LeftDoor_Attrs  ;Room #$0B
    .byte <Norfair_Room_0C_Attrs        ;Room #$0C
    .byte <Norfair_Room_0D_Attrs        ;Room #$0D
    .byte <Norfair_Room_LeftDoor_Attrs  ;Room #$0E
    .byte <Norfair_Room_0F_Attrs        ;Room #$0F
    .byte <Norfair_Room_10_Attrs        ;Room #$10
    .byte <Norfair_Room_11_Attrs        ;Room #$11
    .byte <Norfair_Room_12_Attrs        ;Room #$12
    .byte <Norfair_Room_13_Attrs        ;Room #$13
    .byte <Norfair_Room_14_Attrs        ;Room #$14
    .byte <Norfair_Room_15_Attrs        ;Room #$15
    .byte <Norfair_DefaultAttrs         ;Room #$16
    .byte <Norfair_DefaultAttrs         ;Room #$17
    .byte <Norfair_Room_18_Attrs        ;Room #$18
    .byte <Norfair_DefaultAttrs         ;Room #$19
    .byte <Norfair_Room_1A_Attrs        ;Room #$1A
    .byte <Norfair_Room_1B_Attrs        ;Room #$1B
    .byte <Norfair_Room_1C_Attrs        ;Room #$1C
    .byte <Norfair_Room_1D_Attrs        ;Room #$1D
    .byte <Norfair_Room_1E_Attrs        ;Room #$1E
    .byte <Norfair_Room_1F_Attrs        ;Room #$1F
    .byte <Norfair_Room_20_Attrs        ;Room #$20
    .byte <Norfair_Room_LeftDoor_Attrs  ;Room #$21
    .byte <Norfair_Room_22_Attrs        ;Room #$22
    .byte <Norfair_Room_23_Attrs        ;Room #$23
    .byte <Norfair_DefaultAttrs         ;Room #$24
    .byte <Norfair_Room_25_Attrs        ;Room #$25
    .byte <Norfair_Room_26_Attrs        ;Room #$26
    .byte <Norfair_Room_27_Attrs        ;Room #$27
    .byte <Norfair_Room_28_Attrs        ;Room #$28
    .byte <Norfair_Room_29_Attrs        ;Room #$29
    .byte <Norfair_Room_2A_Attrs        ;Room #$2A
    .byte <Norfair_DefaultAttrs         ;Room #$2B
    .byte <Norfair_Room_2C_Attrs        ;Room #$2C
    .byte <Norfair_DefaultAttrs         ;Room #$2D
    .byte <Norfair_DefaultAttrs         ;Room #$2E
    .byte <Norfair_DefaultAttrs         ;Room #$2F

Norfair_DefaultAttrs:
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
    .byte $15, $14, $FF
    .byte $16, $FF
    .byte $17, $18, $FF
    .byte $19, $1A, $FF
    .byte $1B, $FF
    .byte $1C, $1D, $FF
    .byte $1E, $1F, $FF
    .byte $20, $FF
    .byte $21, $22, $FF
    .byte $23, $FF
    .byte $27, $28, $29, $2A, $FF
    .byte $2B, $2C, $2D, $2E, $FF
    .byte $2F, $FF
    .byte $30, $FF
    .byte $31, $FF
    .byte $32, $FF
    .byte $33, $FF
    .byte $34, $FF
    .byte $42, $FF
    .byte $43, $44, $F7, $FF
    .byte $3B, $FF
    .byte $3C, $FF
    .byte $3D, $FF, $3E, $FF
    .byte $3F, $3F, $3F, $3F, $3F, $41, $41, $41, $41, $40, $40, $40, $F7, $FF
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

    .byte >Bank02_L9E0A, >Bank02_L9E0F, >Bank02_L9E14, >Bank02_L9E19, >Bank02_L9E2C, >Bank02_L9E40, >Bank02_L9E56, >Bank02_L9E6C
    .byte >Bank02_L9E7F, >Bank02_L9E93, >Bank02_L9EA9, >Bank02_L9EBF, >Bank02_L9EC9, >Bank02_L9ECE, >Bank02_L9ED3, >Bank02_L9ED8
    .byte >Bank02_L9EDD, >Bank02_L9EE2, >Bank02_L9EE7, >Bank02_L9EEC, >Bank02_L9EF1, >Bank02_L9EFF, >Bank02_L9F0D, >Bank02_L9F1B
    .byte >Bank02_L9F2A, >Bank02_L9F39, >Bank02_L9F4A, >Bank02_L9F5B, >Bank02_L9F63, >Bank02_L9F69, >Bank02_L9F6F, >Bank02_L9F75
    .byte >Bank02_L9F7B, >Bank02_L9F81, >Bank02_L9F89, >Bank02_L9F91, >Bank02_L9F99, >Bank02_L9F99, >Bank02_L9F99, >Bank02_L9F99
    .byte >Bank02_L9FA5, >Bank02_L9FB3, >Bank02_L9FC1, >Bank02_L9FCF, >Bank02_L9FDB, >Bank02_L9FE9, >Bank02_L9FF7, >Bank02_LA005
    .byte >Bank02_LA010, >Bank02_LA01F, >Bank02_LA02E, >Bank02_LA03D, >Bank02_LA04C, >Bank02_LA059, >Bank02_LA059, >Bank02_LA059
    .byte >Bank02_LA059, >Bank02_LA059, >Bank02_LA059, >Bank02_LA059, >Bank02_LA061, >Bank02_LA069, >Bank02_LA071, >Bank02_LA079
    .byte >Bank02_LA081, >Bank02_LA089, >Bank02_LA093, >Bank02_LA098, >Bank02_LA0A0, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8
    .byte >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8
    .byte >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8, >Bank02_LA0A8
    .byte >Bank02_LA0A8, >Bank02_LA0B4, >Bank02_LA0C0, >Bank02_LA0CC, >Bank02_LA0D8, >Bank02_LA0E4, >Bank02_LA0F0, >Bank02_LA0FC
    .byte >Bank02_LA108, >Bank02_LA110, >Bank02_LA11E, >Bank02_LA138, >Bank02_LA138, >Bank02_LA138, >Bank02_LA138, >Bank02_LA140
    .byte >Bank02_LA148, >Bank02_LA150, >Bank02_LA158, >Bank02_LA160, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168
    .byte >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168
    .byte >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168, >Bank02_LA168
    .byte >Bank02_LA168, >Bank02_LA16E, >Bank02_LA173, >Bank02_LA173, >Bank02_LA173, >Bank02_LA173, >Bank02_LA173, >Bank02_LA173
    .byte >Bank02_LA173, >Bank02_LA173

.advance EnemyFramePtrTbl_Lo

    .byte <Bank02_L9E0A, <Bank02_L9E0F, <Bank02_L9E14, <Bank02_L9E19, <Bank02_L9E2C, <Bank02_L9E40, <Bank02_L9E56, <Bank02_L9E6C
    .byte <Bank02_L9E7F, <Bank02_L9E93, <Bank02_L9EA9, <Bank02_L9EBF, <Bank02_L9EC9, <Bank02_L9ECE, <Bank02_L9ED3, <Bank02_L9ED8
    .byte <Bank02_L9EDD, <Bank02_L9EE2, <Bank02_L9EE7, <Bank02_L9EEC, <Bank02_L9EF1, <Bank02_L9EFF, <Bank02_L9F0D, <Bank02_L9F1B
    .byte <Bank02_L9F2A, <Bank02_L9F39, <Bank02_L9F4A, <Bank02_L9F5B, <Bank02_L9F63, <Bank02_L9F69, <Bank02_L9F6F, <Bank02_L9F75
    .byte <Bank02_L9F7B, <Bank02_L9F81, <Bank02_L9F89, <Bank02_L9F91, <Bank02_L9F99, <Bank02_L9F99, <Bank02_L9F99, <Bank02_L9F99
    .byte <Bank02_L9FA5, <Bank02_L9FB3, <Bank02_L9FC1, <Bank02_L9FCF, <Bank02_L9FDB, <Bank02_L9FE9, <Bank02_L9FF7, <Bank02_LA005
    .byte <Bank02_LA010, <Bank02_LA01F, <Bank02_LA02E, <Bank02_LA03D, <Bank02_LA04C, <Bank02_LA059, <Bank02_LA059, <Bank02_LA059
    .byte <Bank02_LA059, <Bank02_LA059, <Bank02_LA059, <Bank02_LA059, <Bank02_LA061, <Bank02_LA069, <Bank02_LA071, <Bank02_LA079
    .byte <Bank02_LA081, <Bank02_LA089, <Bank02_LA093, <Bank02_LA098, <Bank02_LA0A0, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8
    .byte <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8
    .byte <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8, <Bank02_LA0A8
    .byte <Bank02_LA0A8, <Bank02_LA0B4, <Bank02_LA0C0, <Bank02_LA0CC, <Bank02_LA0D8, <Bank02_LA0E4, <Bank02_LA0F0, <Bank02_LA0FC
    .byte <Bank02_LA108, <Bank02_LA110, <Bank02_LA11E, <Bank02_LA138, <Bank02_LA138, <Bank02_LA138, <Bank02_LA138, <Bank02_LA140
    .byte <Bank02_LA148, <Bank02_LA150, <Bank02_LA158, <Bank02_LA160, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168
    .byte <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168
    .byte <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168, <Bank02_LA168
    .byte <Bank02_LA168, <Bank02_LA16E, <Bank02_LA173, <Bank02_LA173, <Bank02_LA173, <Bank02_LA173, <Bank02_LA173, <Bank02_LA173
    .byte <Bank02_LA173, <Bank02_LA173

.advance EnemyPlacePtrTbl_Hi

    .byte >Bank02_L9D94, >Bank02_L9D96, >Bank02_L9DAE, >Bank02_L9DAE, >Bank02_L9DC0, >Bank02_L9DB2, >Bank02_L9DBC, >Bank02_L9DC4
    .byte >Bank02_L9DD0, >Bank02_L9DD8, >Bank02_L9DD8, >Bank02_L9DF8, >Bank02_L9E06, >Bank02_L9E0A

.advance EnemyPlacePtrTbl_Lo

    .byte <Bank02_L9D94, <Bank02_L9D96, <Bank02_L9DAE, <Bank02_L9DAE, <Bank02_L9DC0, <Bank02_L9DB2, <Bank02_L9DBC, <Bank02_L9DC4
    .byte <Bank02_L9DD0, <Bank02_L9DD8, <Bank02_L9DD8, <Bank02_L9DF8, <Bank02_L9E06, <Bank02_L9E0A

;-------------------------------------[ Room Pointer Table ]-----------------------------------------

.advance RoomPointerTable_Hi

    .byte >Bank02_LA3AB, >Bank02_LA3BE, >Bank02_LA3C6, >Bank02_LA3F8, >Bank02_LA42F, >Bank02_LA473, >Bank02_LA4AB, >Bank02_LA4F5
    .byte >Bank02_LA527, >Bank02_LA55F, >Bank02_LA598, >Bank02_LA5D9, >Bank02_LA617, >Bank02_LA63E, >Bank02_LA678, >Bank02_LA6AA
    .byte >Bank02_LA6DF, >Bank02_LA70E, >Bank02_LA749, >Bank02_LA77E, >Bank02_LA7B3, >Bank02_LA7E6, >Bank02_LA82B, >Bank02_LA852
    .byte >Bank02_LA87F, >Bank02_LA8B2, >Bank02_LA8DC, >Bank02_LA909, >Bank02_LA947, >Bank02_LA979, >Bank02_LA9AB, >Bank02_LA9D5
    .byte >Bank02_LA9FF, >Bank02_LAA3D, >Bank02_LAA6F, >Bank02_LAAA7, >Bank02_LAAD4, >Bank02_LAB0D, >Bank02_LAB34, >Bank02_LAB70
    .byte >Bank02_LABA5, >Bank02_LABDA, >Bank02_LAC0D, >Bank02_LAC42, >Bank02_LAC72, >Bank02_LAC99

.advance RoomPointerTable_Lo

    .byte <Bank02_LA3AB, <Bank02_LA3BE, <Bank02_LA3C6, <Bank02_LA3F8, <Bank02_LA42F, <Bank02_LA473, <Bank02_LA4AB, <Bank02_LA4F5
    .byte <Bank02_LA527, <Bank02_LA55F, <Bank02_LA598, <Bank02_LA5D9, <Bank02_LA617, <Bank02_LA63E, <Bank02_LA678, <Bank02_LA6AA
    .byte <Bank02_LA6DF, <Bank02_LA70E, <Bank02_LA749, <Bank02_LA77E, <Bank02_LA7B3, <Bank02_LA7E6, <Bank02_LA82B, <Bank02_LA852
    .byte <Bank02_LA87F, <Bank02_LA8B2, <Bank02_LA8DC, <Bank02_LA909, <Bank02_LA947, <Bank02_LA979, <Bank02_LA9AB, <Bank02_LA9D5
    .byte <Bank02_LA9FF, <Bank02_LAA3D, <Bank02_LAA6F, <Bank02_LAAA7, <Bank02_LAAD4, <Bank02_LAB0D, <Bank02_LAB34, <Bank02_LAB70
    .byte <Bank02_LABA5, <Bank02_LABDA, <Bank02_LAC0D, <Bank02_LAC42, <Bank02_LAC72, <Bank02_LAC99

;----------------------------------------[ Macro definitions ]---------------------------------------

;The macro definitions are simply index numbers into the pattern tables that represent the 4 quadrants
;of the macro definition. The bytes correspond to the following position in order: lower right tile,
;lower left tile, upper right tile, upper left tile.

.advance MacroUpperRight
    .byte $F1, $FF, $64, $FF, $A4, $FF, $A0, $A1, $FF, $FF, $FF, $10, $23, $1B, $17, $1F
    .byte $60, $0E, $0C, $10, $10, $FF, $FF, $FF, $FF, $34, $3A, $3C, $84, $80, $88, $45
    .byte $47, $5C, $B8, $74, $C1, $36, $BF, $C0, $FF, $C2, $30, $13, $D7, $76, $FF, $BB
    .byte $00, $04, $FF, $FF, $55, $90, $4B, $51, $70, $8C, $11, $11, $11, $C3, $30, $CD
    .byte $D1, $90, $20, $C0, $C0

.advance MacroUpperLeft
    .byte $F1, $FF, $64, $FF, $FF, $A5, $A0, $A1, $FF, $FF, $FF, $10, $24, $1C, $18, $20
    .byte $61, $0F, $0D, $0D, $FF, $FF, $33, $39, $FF, $35, $3B, $41, $85, $81, $89, $46
    .byte $48, $5D, $B8, $75, $13, $BE, $14, $14, $C1, $14, $13, $14, $D7, $76, $FF, $BB
    .byte $01, $05, $FF, $FF, $56, $91, $4C, $52, $71, $8D, $12, $12, $12, $C4, $00, $CE
    .byte $D2, $91, $20, $C0, $C0

.advance MacroLowerRight
    .byte $F1, $F0, $64, $64, $A4, $FF, $A0, $A1, $59, $5A, $FF, $10, $25, $1D, $19, $21
    .byte $62, $FF, $0D, $FF, $FF, $FF, $FF, $FF, $31, $37, $3E, $40, $86, $82, $8A, $45
    .byte $48, $5E, $B9, $75, $13, $BC, $15, $C0, $FF, $FF, $BC, $15, $D7, $76, $BA, $BB
    .byte $02, $06, $08, $09, $57, $92, $4D, $53, $72, $8E, $FF, $12, $12, $C5, $BC, $CF
    .byte $D3, $92, $20, $C0, $C0
         
.advance MacroLowerLeft
    .byte $F1, $F0, $64, $64, $FF, $A5, $A0, $A1, $5A, $5B, $FF, $10, $0B, $1E, $1A, $22
    .byte $63, $FF, $0D, $10, $FF, $30, $36, $3D, $32, $38, $3F, $42, $87, $83, $8B, $46
    .byte $47, $5F, $B9, $74, $13, $BD, $14, $16, $FF, $FF, $BD, $16, $D7, $76, $BA, $BB
    .byte $03, $07, $09, $0A, $58, $93, $50, $54, $73, $8F, $11, $11, $FF, $C6, $BD, $D0
    .byte $D4, $93, $20, $C0, $C0

;------------------------------------------[ Area music data ]---------------------------------------

;There are 3 control bytes associated with the music data and the rest are musical note indexes.
;If the byte has the binary format 1011xxxx ($Bx), then the byte is an index into the corresponding
;musical notes table and is used to set the note length until it is set by another note length
;byte. The lower 4 bits are the index into the note length table. Another control byte is the loop
;and counter btye. The loop and counter byte has the format 11xxxxxx. Bits 0 thru 6 contain the
;number of times to loop.  The third control byte is #$FF. This control byte marks the end of a loop
;and decrements the loop counter. If #$00 is found in the music data, the music has reached the end.
;A #$00 in any of the different music channel data segments will mark the end of the music. The
;remaining bytes are indexes into the MusicNotesTbl_B2 and should only be even numbers as there are 2
;bytes of data per musical note.

NorfairSQ1IndexData_B2:
Bank02_LB000:  .byte $C3               ;
Bank02_LB001:  .byte $B6               ;1 3/16 seconds +
Bank02_LB002:  .byte $26               ;G3     |
Bank02_LB003:  .byte $B3               ;3/4 seconds    |
Bank02_LB004:  .byte $22               ;F3     |
Bank02_LB005:  .byte $B2               ;3/8 seconds    | Repeat 3 times
Bank02_LB006:  .byte $2C               ;A#3        |
Bank02_LB007:  .byte $B6               ;1 3/16 seconds |
Bank02_LB008:  .byte $26               ;G3     |
Bank02_LB009:  .byte $B4               ;1 1/2 seconds  |
Bank02_LB00A:  .byte $22               ;F3     +
Bank02_LB00B:  .byte $FF               ;
Bank02_LB00C:  .byte $C2               ;
Bank02_LB00D:  .byte $B6               ;1 3/16 seconds +
Bank02_LB00E:  .byte $30               ;C4     |
Bank02_LB00F:  .byte $34               ;D4     |
Bank02_LB010:  .byte $B3               ;3/4 seconds    |
Bank02_LB011:  .byte $3A               ;F4     | Repeat 2 times
Bank02_LB012:  .byte $B1               ;3/16 seconds   |
Bank02_LB013:  .byte $38               ;E4     |
Bank02_LB014:  .byte $34               ;D4     |
Bank02_LB015:  .byte $B4               ;1 1/2 seconds  |
Bank02_LB016:  .byte $2A               ;A3     +
Bank02_LB017:  .byte $FF               ;
Bank02_LB018:  .byte $C2               ;
Bank02_LB019:  .byte $B3               ;3/4 seconds    +
Bank02_LB01A:  .byte $2A               ;A3     |
Bank02_LB01B:  .byte $B2               ;3/8 seconds    |
Bank02_LB01C:  .byte $2E               ;B3     |
Bank02_LB01D:  .byte $B3               ;3/4 seconds    |
Bank02_LB01E:  .byte $26               ;G3     | Repeat 2 times
Bank02_LB01F:  .byte $B2               ;3/8 seconds    |
Bank02_LB020:  .byte $2A               ;A3     |
Bank02_LB021:  .byte $B6               ;1 3/16 seconds |
Bank02_LB022:  .byte $22               ;F3     |
Bank02_LB023:  .byte $02               ;No sound   +
Bank02_LB024:  .byte $FF               ;
Bank02_LB025:  .byte $00               ;End Norfair music

NorfairSQ2IndexData_B2:
Bank02_LB026:  .byte $C3               ;
Bank02_LB027:  .byte $B6               ;1 3/16 seconds +
Bank02_LB028:  .byte $1E               ;D#3        |
Bank02_LB029:  .byte $B3               ;3/4 seconds    |
Bank02_LB02A:  .byte $1A               ;C#3        |
Bank02_LB02B:  .byte $B2               ;3/8 seconds    | Repeat 3 times
Bank02_LB02C:  .byte $24               ;F#3        |
Bank02_LB02D:  .byte $B6               ;1 3/16 seconds |
Bank02_LB02E:  .byte $1E               ;D#3        |
Bank02_LB02F:  .byte $B4               ;1 1/2 seconds  |
Bank02_LB030:  .byte $1A               ;C#3        +
Bank02_LB031:  .byte $FF               ;
Bank02_LB032:  .byte $C2               ;
Bank02_LB033:  .byte $B6               ;1 3/16 seconds +
Bank02_LB034:  .byte $26               ;G3     |
Bank02_LB035:  .byte $2A               ;A3     |
Bank02_LB036:  .byte $30               ;C4     |
Bank02_LB037:  .byte $B1               ;3/16 seconds   |
Bank02_LB038:  .byte $20               ;E3     |
Bank02_LB039:  .byte $1C               ;D3     |
Bank02_LB03A:  .byte $B6               ;1 3/16 seconds |
Bank02_LB03B:  .byte $20               ;E3     +
Bank02_LB03C:  .byte $FF               ;
Bank02_LB03D:  .byte $C2               ;
Bank02_LB03E:  .byte $B1               ;3/16 seconds   +
Bank02_LB03F:  .byte $20               ;E3     |
Bank02_LB040:  .byte $12               ;A2     |
Bank02_LB041:  .byte $16               ;B2     |
Bank02_LB042:  .byte $20               ;E3     |
Bank02_LB043:  .byte $B2               ;3/8 seconds    |
Bank02_LB044:  .byte $24               ;F#3        |
Bank02_LB045:  .byte $B1               ;3/16 seconds   |
Bank02_LB046:  .byte $1C               ;D3     |
Bank02_LB047:  .byte $0E               ;G2     |
Bank02_LB048:  .byte $12               ;A2     | Repeat 2 times
Bank02_LB049:  .byte $1C               ;D3     |
Bank02_LB04A:  .byte $B2               ;3/8 seconds    |
Bank02_LB04B:  .byte $20               ;E3     |
Bank02_LB04c:  .byte $B1               ;3/16 seconds   |
Bank02_LB04D:  .byte $18               ;C3     |
Bank02_LB04E:  .byte $12               ;A2     |
Bank02_LB04F:  .byte $14               ;A#2        |
Bank02_LB050:  .byte $18               ;C3     |
Bank02_LB051:  .byte $14               ;A#2        |
Bank02_LB052:  .byte $B6               ;1 3/16 seconds |
Bank02_LB053:  .byte $12               ;A2     |
Bank02_LB054:  .byte $B1               ;3/16 seconds   |
Bank02_LB055:  .byte $02               ;No sound   +
Bank02_LB056:  .byte $FF               ;

NorfairTriangleIndexData_B2:
Bank02_LB057:  .byte $C3               ;
Bank02_LB058:  .byte $B1               ;3/16 seconds   +
Bank02_LB059:  .byte $34               ;D4     |
Bank02_LB05A:  .byte $02               ;No sound   |
Bank02_LB05B:  .byte $3E               ;G4     |
Bank02_LB05C:  .byte $02               ;No sound   |
Bank02_LB05D:  .byte $42               ;A4     |
Bank02_LB05E:  .byte $02               ;No sound   |
Bank02_LB05F:  .byte $B3               ;3/4 seconds    |
Bank02_LB060:  .byte $30               ;C4     | Repeat 3 times
Bank02_LB061:  .byte $B1               ;3/16 seconds   |
Bank02_LB062:  .byte $3A               ;F4     |
Bank02_LB063:  .byte $02               ;No sound   |
Bank02_LB064:  .byte $B2               ;3/8 seconds    |
Bank02_LB065:  .byte $34               ;D4     |
Bank02_LB066:  .byte $B3               ;3/4 seconds    |
Bank02_LB067:  .byte $02               ;No sound   |
Bank02_LB068:  .byte $30               ;C4     |
Bank02_LB069:  .byte $02               ;No sound   +
Bank02_LB06A:  .byte $FF               ;
Bank02_LB06B:  .byte $C2               ;
Bank02_LB06C:  .byte $B2               ;3/8 seconds    +
Bank02_LB06D:  .byte $22               ;F3     |
Bank02_LB06E:  .byte $30               ;C4     |
Bank02_LB06F:  .byte $34               ;D4     |
Bank02_LB070:  .byte $26               ;G3     |
Bank02_LB071:  .byte $34               ;D4     |
Bank02_LB072:  .byte $38               ;E4     |
Bank02_LB073:  .byte $2C               ;A#3        | Repeat 2 times
Bank02_LB074:  .byte $34               ;D4     |
Bank02_LB075:  .byte $3A               ;F4     |
Bank02_LB076:  .byte $B3               ;3/4 seconds    |
Bank02_LB077:  .byte $18               ;C3     |
Bank02_LB078:  .byte $B2               ;3/8 seconds    |
Bank02_LB079:  .byte $2A               ;A3     |
Bank02_LB07A:  .byte $02               ;No sound   +
Bank02_LB07B:  .byte $FF               ;
Bank02_LB07C:  .byte $C2               ;
Bank02_LB07D:  .byte $B3               ;3/4 seconds    +
Bank02_LB07E:  .byte $1C               ;D3     |
Bank02_LB07F:  .byte $B2               ;3/8 seconds    |
Bank02_LB080:  .byte $20               ;E3     |
Bank02_LB081:  .byte $B3               ;3/4 seconds    |
Bank02_LB082:  .byte $18               ;C3     | Repeat 2 times
Bank02_LB083:  .byte $B2               ;3/8 seconds    |
Bank02_LB084:  .byte $1C               ;D3     |
Bank02_LB085:  .byte $14               ;A#2        |
Bank02_LB086:  .byte $14               ;A#2        |
Bank02_LB087:  .byte $02               ;No sound   |
Bank02_LB088:  .byte $B6               ;1 3/16 seconds |
Bank02_LB089:  .byte $02               ;No sound   +
Bank02_LB08A:  .byte $FF               ;

NorfairNoiseIndexData_B2:
Bank02_LB08B:  .byte $E0               ;
Bank02_LB08C:  .byte $B2               ;3/8 seconds    +
Bank02_LB08D:  .byte $01               ;Drumbeat 00    |
Bank02_LB08E:  .byte $04               ;Drumbeat 01    |
Bank02_LB08F:  .byte $04               ;Drumbeat 01    |
Bank02_LB090:  .byte $01               ;Drumbeat 00    |
Bank02_LB091:  .byte $04               ;Drumbeat 01    | Repeat 32 times
Bank02_LB092:  .byte $04               ;Drumbeat 01    |
Bank02_LB093:  .byte $B6               ;1 3/16 seconds |
Bank02_LB094:  .byte $04               ;Drumbeat 01    |
Bank02_LB095:  .byte $04               ;Drumbeat 01    |
Bank02_LB096:  .byte $B2               ;3/8 seconds    |
Bank02_LB097:  .byte $01               ;Drumbeat 00    +
Bank02_LB098:  .byte $FF               ;

.scend

; ==== CODE CAVE ~256 bytes ====
; Should be enough for everything else 

Norfair_To_Ridley_Attrs:
	.byte $06, $FF
		.byte $C0, $C1, $C2, $C7, $C8, $CF
	.byte $04, $AA
		.byte $EB, $EC, $F3, $F4
	.byte $C9, $03
	.byte $D0, $AF
	.byte $E3, $88
	.byte $E4, $22
	.byte $00

Norfair_Room_02_Attrs:
	.byte $DB, $55
	.byte $DC, $55
	.byte $E3, $05
	.byte $E4, $05
	.byte $00

Norfair_Room_0A_Attrs:
	.byte $04, $AA
		.byte $E2, $E3, $E4, $E5
	.byte $C6, $55
	.byte $CE, $55
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Norfair_Room_0C_Attrs:
	.byte $08, $55
		.byte $C6, $CE, $D6, $DE, $E6, $EE, $F6, $FE
	.byte $00

Norfair_Room_0D_Attrs:
	.byte $08, $AA
		.byte $F2, $F3, $F4, $F5, $FA, $FB, $FC, $FD
Norfair_Room_BothDoor_Attrs:
	; Left
	.byte $D0, $AF
	.byte $D8, $AA
	; Right
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Norfair_Room_11_Attrs:
	.byte $04, $AA
		.byte $EA, $EB, $EC, $ED
	.byte $04, $FA
		.byte $F2, $F3, $F4, $F5
	.byte $D0, $AF
	.byte $D8, $AA
	.byte $00

Norfair_Room_14_Attrs:
	.byte $0C, $55
		.byte $C8, $C9, $CA, $CD, $CE, $CF, $E0, $E1, $E2, $E5, $E6, $E7
	.byte $00

Norfair_Room_15_Attrs:
	.byte $06, $BB
		.byte $F1, $F3, $F6, $F9, $FB, $FE
	.byte $F4, $AB
	.byte $FC, $AA
	.byte $00

Norfair_Room_18_Attrs:
	.byte $05, $55
		.byte $DA, $CF, $D7, $DF, $E7
	.byte $D2, $5F
	.byte $E2, $F5
	.byte $EF, $F5
	.byte $00

Norfair_Room_1A_Attrs:
	.byte $04, $00 
		.byte $E0, $E1, $E4, $E5
	.byte $02, $5A 
		.byte $E2, $E3
	.byte $00

Norfair_Room_1B_Attrs:
	.byte $D0, $A5
	.byte $D8, $AA
	.byte $F0, $55
	.byte $F8, $55
	.byte $00

Norfair_Room_1E_Attrs:
	.byte $EB, $6A
	.byte $EC, $9A
Norfair_Room_1C_Attrs:
	.byte $E8, $6A	
	.byte $E9, $9A
	.byte $00

Norfair_Room_1D_Attrs:
	.byte $EE, $6A
	.byte $EF, $9A
	.byte $00

Norfair_Room_1F_Attrs:
	.byte $EB, $A5
	.byte $EC, $A5
	.byte $00

Norfair_Room_20_Attrs:
	.byte $EA, $55
Norfair_Room_22_Attrs:
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $F7, $FF
	.byte $FF, $FF
Norfair_Room_23_Attrs:
	.byte $E9, $55
	.byte $00

Norfair_Room_25_Attrs:
	.byte $E4, $55
	.byte $E5, $DA
	.byte $00

Norfair_Room_26_Attrs:
	.byte $D8, $FF
	.byte $DF, $CC
	.byte $E0, $FF
	.byte $E7, $CC
	.byte $00

Norfair_Room_28_Attrs:
	.byte $C3, $D5
	.byte $C4, $F5
	.byte $C5, $75
	.byte $05, $55
		.byte $E0, $E1, $E8, $F0, $F8
	.byte $D0, $A5
	.byte $D8, $AA
	.byte $00

Norfair_Room_29_Attrs:
	.byte $C2, $5D
	.byte $C3, $5F
	.byte $00

Norfair_Room_2A_Attrs:
	.byte $C2, $D5
	.byte $C3, $F5
	.byte $C4, $75
	.byte $D7, $A5
	.byte $DF, $AA
	.byte $03, $00
		.byte $E3, $E4, $E5
	.byte $02, $A0
		.byte $F1, $F2
	.byte $02, $55
		.byte $F7, $FF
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

    ;Norfair music.
    _LBD4B:  .byte $0B, $FF, $F0, $04, $04
    _LBD50:  .word NorfairSQ1IndexData_B2, NorfairSQ2IndexData_B2, NorfairTriangleIndexData_B2, NorfairNoiseIndexData_B2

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

    ;Brinstar music(not used this memory page).
    _LBDB3:  .byte $0B, $FF, $00, $02, $03
    _LBDB8:  .word $0100, $0300, $0500, $0700

    ;Tourian music
    _LBDC0:  .byte $0B, $FF, $03, $00, $00
    _LBDC5:  .word _TourianSQ1Data, _TourianSQ2Data, _TourianTriData, $0000

    .include "Sound_Engine_Common_2.asm"
.scend

; Extra Norfair structures in the gap before the pointer tables.
; $50 shares its last five rows with $07, and $32 ends with $0A.
;Structure #$50 - Room $08, two stacked walls. Continue into $07.
Bank02_Struct_50:
	.byte $02, $0B, $0F
	.byte $02, $0C, $0B
	.byte $02, $0F, $0C
	.byte $42, $0B
	.byte $02, $0C, $0F
;Structure #$07
Bank02_LAD16:
	.byte $02, $0B, $0F
	.byte $02, $0C, $0B
	.byte $02, $0F, $0C
	.byte $42, $0B
	.byte $02, $0C, $0F
	.byte $FF

;Structure #$1E - Room $08, right wall and column with the seam drawn once.
Bank02_LAE23:
	.byte $03, $1D, $0B, $0F
	.byte $03, $1D, $0C, $0B
	.byte $03, $1D, $0F, $0C
	.byte $03, $1D, $0F, $0C
	.byte $03, $1D, $0B, $0F
	.byte $03, $1D, $0C, $0F
	.byte $03, $1D, $0F, $0B
	.byte $FF

;Structure #$32 - Room $09, six-wide ledge. Continue into $0A.
Bank02_Struct_32:
	.byte $46, $0B
;Structure #$0A
Bank02_LAD31:
	.byte $04, $12, $13, $11, $13
	.byte $01, $13
	.byte $FF

;Structure #$3D - Room $0A, lower left. The last row is one macro shorter.
Bank02_Struct_3D:
	.byte $05, $2D, $0F, $0C, $0C, $0B
	.byte $05, $3D, $0B, $0F, $0B, $0C
	.byte $05, $2C, $0C, $0F, $0C, $0B
	.byte $05, $2D, $0F, $0B, $0F, $0C
	.byte $04, $3D, $0F, $0C, $0C
	.byte $FF

;Structure #$3E - Room $0A, lower right. Includes the column at X=$8.
Bank02_Struct_3E:
	.byte $08, $0B, $0F, $0C, $0C, $0B, $0F, $0C, $0B
	.byte $08, $0C, $0B, $0F, $0B, $0C, $0B, $0F, $0C
	.byte $08, $0B, $0F, $0C, $0C, $0B, $0F, $0C, $0C
	.byte $08, $0C, $0B, $0F, $0B, $0C, $0B, $0F, $0B
	.byte $08, $0B, $0C, $0F, $0C, $0B, $0C, $0F, $0C
	.byte $FF

;Structure #$4B - Room $15, short column and complete left floor.
Bank02_Struct_4B:
	.byte $01, $30
	.byte $01, $31
	.byte $01, $30
	.byte $08, $31, $30, $31, $01, $31, $30, $31, $01
	.byte $08, $30, $30, $30, $00, $30, $30, $30, $00
	.byte $FF

;Structure #$4D - Rooms $13 and $15, seven rows ending above the floor.
Bank02_Struct_4D:
	.byte $01, $30
	.byte $01, $31
	.byte $01, $30
	.byte $01, $30
	.byte $01, $31
	.byte $01, $31
	.byte $01, $30
	.byte $FF

;----------------------------------- Struct Pointer Table ----------------------------------------

; Structure #$56
Bank02_ElevatorShortWall:
    .byte $01, $1F
    .byte $01, $1F
    .byte $01, $26
    .byte $01, $26
    .byte $FF

; Structure #$57
Bank02_LowerRightRock:
    .byte $03, $0F, $0C, $0C
    .byte $03, $0B, $0F, $0B
    .byte $03, $0C, $0F, $0C
    .byte $FF

; Structure #$58
Bank02_MissileRightStep:
    .byte $42, $20
    .byte $FF

; Structure #$59
Bank02_PitSupport:
    .byte $04, $37, $32, $33, $37
    .byte $04, $37, $36, $37, $36
    .byte $FF

; Structure #$5A
Bank02_ShortRightEdge:
    .byte $42, $2B
    .byte $FF

.advance StructPointerTable_Hi

    .byte >Common_Struct_00,    >Bank02_LACCC,      >Bank02_LACE5, 		>Bank02_LACFE, 		>Bank02_LAD05, 		>Bank02_LAD0C, 		>Bank02_LAD10, 		>Bank02_LAD16
    .byte >Bank02_LAD26,        >Bank02_LAD2B,      >Bank02_LAD31, 		>Bank02_LAD39, 		>Bank02_LAD4E, 		>Bank02_LAD57, 		>Bank02_LAD61, 		>Bank02_LAD6C
    .byte >Bank02_LAD78,        >Bank02_LAD7B,      >Bank02_LAD85, 		>Bank02_LAD88, 		>Bank02_LAD9C, 		>Bank02_LADB1, 		>Bank02_LADB7, 		>Bank02_LADBD
    .byte >Bank02_LADC6,        >Bank02_LADCF,      >Bank02_LADE2, 		>Bank02_LADF7, 		>Bank02_LAE0C, 		>Bank02_LAE1D, 		>Bank02_LAE23, 		>Bank02_LAE26
    .byte >Bank02_LAE2F,        >Bank02_LAE3A,      >Bank02_LAE40, 		>Bank02_LAE55, 		>Bank02_LAE59, 		>Bank02_LAE64, 		>Bank02_LAE6D, 		>Bank02_LAE82
    .byte >Bank02_LAE85,        >Bank02_LAE8E,      >Bank02_LAE91, 		>Bank02_LAE94, 		>Bank02_LAE9A, 		>Bank02_LAEA7, 		>Bank02_LAEB1, 		>Bank02_LAEC6
    .byte >Bank02_LAED9,        >Bank02_Struct_31,  >Bank02_Struct_32, 	>Bank02_Struct_33, 	>Bank02_Struct_34,	>Bank02_Struct_35,	>Bank02_Struct_36,	>Bank02_Struct_37
	.byte >Bank02_Struct_38,	>Bank02_Struct_39,	>Bank02_Struct_3A,	>Bank02_Struct_3B,	>Bank02_Struct_3C,	>Bank02_Struct_3D,	>Bank02_Struct_3E,  >Bank02_Struct_3F
	.byte >Bank02_Struct_40,	>Bank02_Struct_41,	>Bank02_Struct_42,	>Bank02_Struct_43,	>Bank02_Struct_44,	>Bank02_Struct_45,  >Bank02_Struct_46,  >Bank02_Struct_47
	.byte >Bank02_Struct_48, 	>Bank02_Struct_49, 	>Bank02_Struct_4A, 	>Bank02_Struct_4B,	>Bank02_Struct_4C,	>Bank02_Struct_4D,	>Bank02_Struct_4E,	>Bank02_Struct_4F
	.byte >Bank02_Struct_50, 	>Bank02_Struct_51, 	>Bank02_Struct_52, 	>Bank02_Struct_53, 	>Bank02_Struct_54,	>Bank02_Struct_55
    .byte >Bank02_ElevatorShortWall, >Bank02_LowerRightRock, >Bank02_MissileRightStep, >Bank02_PitSupport, >Bank02_ShortRightEdge
    .byte >Bank02_ColumnBase, 	>Bank02_ElevatorLeftEdge, >Bank02_StatueBase, >Bank02_RockCeiling, >Bank02_ShortPlatform 
 
.advance StructPointerTable_Lo

    .byte <Common_Struct_00,    <Bank02_LACCC,      <Bank02_LACE5, 		<Bank02_LACFE, 		<Bank02_LAD05, 		<Bank02_LAD0C, 		<Bank02_LAD10, 		<Bank02_LAD16
    .byte <Bank02_LAD26,        <Bank02_LAD2B,      <Bank02_LAD31, 		<Bank02_LAD39, 		<Bank02_LAD4E, 		<Bank02_LAD57, 		<Bank02_LAD61, 		<Bank02_LAD6C
    .byte <Bank02_LAD78,        <Bank02_LAD7B,      <Bank02_LAD85, 		<Bank02_LAD88, 		<Bank02_LAD9C, 		<Bank02_LADB1, 		<Bank02_LADB7, 		<Bank02_LADBD
    .byte <Bank02_LADC6,        <Bank02_LADCF,      <Bank02_LADE2, 		<Bank02_LADF7, 		<Bank02_LAE0C, 		<Bank02_LAE1D, 		<Bank02_LAE23, 		<Bank02_LAE26
    .byte <Bank02_LAE2F,        <Bank02_LAE3A,      <Bank02_LAE40, 		<Bank02_LAE55, 		<Bank02_LAE59, 		<Bank02_LAE64, 		<Bank02_LAE6D, 		<Bank02_LAE82
    .byte <Bank02_LAE85,        <Bank02_LAE8E,      <Bank02_LAE91, 		<Bank02_LAE94, 		<Bank02_LAE9A, 		<Bank02_LAEA7, 		<Bank02_LAEB1, 		<Bank02_LAEC6
    .byte <Bank02_LAED9,        <Bank02_Struct_31,  <Bank02_Struct_32, 	<Bank02_Struct_33, 	<Bank02_Struct_34,	<Bank02_Struct_35,	<Bank02_Struct_36,	<Bank02_Struct_37
	.byte <Bank02_Struct_38,	<Bank02_Struct_39,	<Bank02_Struct_3A,	<Bank02_Struct_3B,	<Bank02_Struct_3C,	<Bank02_Struct_3D,	<Bank02_Struct_3E,  <Bank02_Struct_3F
	.byte <Bank02_Struct_40,	<Bank02_Struct_41,	<Bank02_Struct_42,	<Bank02_Struct_43,	<Bank02_Struct_44,	<Bank02_Struct_45,  <Bank02_Struct_46,  <Bank02_Struct_47
	.byte <Bank02_Struct_48, 	<Bank02_Struct_49, 	<Bank02_Struct_4A, 	<Bank02_Struct_4B,	<Bank02_Struct_4C,	<Bank02_Struct_4D,	<Bank02_Struct_4E,	<Bank02_Struct_4F
	.byte <Bank02_Struct_50, 	<Bank02_Struct_51, 	<Bank02_Struct_52, 	<Bank02_Struct_53, 	<Bank02_Struct_54,  <Bank02_Struct_55
    .byte <Bank02_ElevatorShortWall, <Bank02_LowerRightRock, <Bank02_MissileRightStep, <Bank02_PitSupport, <Bank02_ShortRightEdge
    .byte <Bank02_ColumnBase, <Bank02_ElevatorLeftEdge, <Bank02_StatueBase, <Bank02_RockCeiling, <Bank02_ShortPlatform
 
;----------------------------------------------------------------------------------------------------

RESET_Bank02:
Bank02_LBFB0:  SEI                     ;Disables interrupt.
Bank02_LBFB1:  CLD                     ;Sets processor to binary mode.
Bank02_LBFB2:  LDX #$00                ;
Bank02_LBFB4:  STX PPUControl0         ;Clear PPU control registers.
Bank02_LBFB7:  STX PPUControl1         ;
Bank02_LBFBA:* LDA PPUStatus           ;
Bank02_LBFBD:  BPL -                   ;Wait for VBlank.
Bank02_LBFBF:* LDA PPUStatus           ;
Bank02_LBFC2:  BPL -                   ;
Bank02_LBFC4:  ORA #$FF                ;
Bank02_LBFC6:  STA MMC1Reg0            ;Reset MMC1 chip.
Bank02_LBFC9:  STA MMC1Reg1            ;(MSB is set).
Bank02_LBFCC:  STA MMC1Reg2            ;
Bank02_LBFCF:  STA MMC1Reg3            ;
Bank02_LBFD2:  JMP Startup             ;($C01A)Does preliminry housekeeping.

;----------------------------------------------------------------------------------------------------

.advance InterruptVectors

;Interrupt vectors.
.word NMI               ;($C0D9)NMI vector.
.word RESET_Bank02      ;($FFB0)Reset vector.
.word RESET_Bank02      ;($FFB0)IRQ vector.
