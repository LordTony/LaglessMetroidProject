;Tourian bank.

.include "Game_Start_Common.asm"

;------------------------------------------[ Graphics data ]-----------------------------------------

;Kraid hideout enemy tile patterns.
GFXKraidEnemies:
Bank03_L8D60:  .byte $03, $0F, $05, $32, $D1, $48, $12, $24, $01, $02, $02, $11, $48, $20, $00, $00
Bank03_L8D70:  .byte $E0, $F0, $EC, $DE, $92, $8D, $A0, $3C, $C0, $00, $0C, $02, $01, $0C, $02, $00
Bank03_L8D80:  .byte $00, $80, $58, $38, $70, $23, $83, $CD, $00, $00, $18, $3C, $7C, $38, $30, $00
Bank03_L8D90:  .byte $0E, $59, $B0, $60, $C0, $00, $00, $80, $0E, $59, $B7, $6C, $DE, $2F, $56, $28
Bank03_L8DA0:  .byte $00, $00, $00, $00, $00, $38, $48, $90, $00, $00, $00, $00, $00, $38, $7C, $FA
Bank03_L8DB0:  .byte $00, $01, $00, $03, $0C, $08, $10, $03, $00, $00, $00, $03, $0F, $0C, $58, $3F
Bank03_L8DC0:  .byte $48, $28, $AF, $3D, $78, $CD, $B6, $6F, $00, $07, $1C, $70, $4A, $01, $32, $00
Bank03_L8DD0:  .byte $00, $00, $B0, $E8, $74, $BC, $18, $18, $00, $50, $B0, $20, $00, $88, $88, $20
Bank03_L8DE0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L8DF0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L8E00:  .byte $00, $07, $0F, $0A, $00, $02, $00, $38, $00, $07, $0F, $1A, $18, $1F, $0F, $3B
Bank03_L8E10:  .byte $24, $18, $95, $95, $39, $31, $29, $24, $24, $1C, $9C, $D8, $F4, $EC, $B4, $38
Bank03_L8E20:  .byte $38, $7C, $D4, $C4, $78, $00, $00, $00, $38, $7C, $D6, $C6, $FE, $7C, $38, $00
Bank03_L8E30:  .byte $00, $00, $38, $7C, $D6, $44, $38, $00, $00, $00, $38, $7C, $D6, $C6, $FE, $7C
Bank03_L8E40:  .byte $81, $A5, $E7, $24, $00, $24, $18, $24, $81, $A5, $E7, $66, $66, $C3, $66, $18
Bank03_L8E50:  .byte $00, $24, $1B, $1F, $3B, $44, $5B, $3F, $BD, $9B, $E4, $C0, $C4, $98, $83, $C7
Bank03_L8E60:  .byte $00, $20, $60, $D1, $D4, $60, $20, $00, $02, $17, $1F, $1F, $1F, $1F, $17, $02
Bank03_L8E70:  .byte $00, $00, $00, $00, $60, $00, $00, $00, $80, $D0, $F4, $FE, $FE, $F4, $D0, $80
Bank03_L8E80:  .byte $76, $02, $02, $04, $38, $00, $00, $00, $00, $50, $00, $28, $00, $01, $02, $00
Bank03_L8E90:  .byte $C4, $CE, $7F, $7B, $79, $02, $02, $00, $10, $00, $80, $00, $00, $50, $A4, $00
Bank03_L8EA0:  .byte $60, $A0, $C2, $E7, $71, $46, $98, $20, $6E, $3C, $18, $08, $00, $50, $D0, $04
Bank03_L8EB0:  .byte $04, $30, $48, $00, $80, $11, $30, $21, $07, $32, $78, $7E, $F0, $C1, $5C, $3C
Bank03_L8EC0:  .byte $61, $32, $1E, $81, $F8, $FF, $FF, $F9, $00, $02, $00, $00, $D0, $00, $00, $08
Bank03_L8ED0:  .byte $FC, $FC, $7E, $36, $BE, $0C, $E0, $F8, $44, $2C, $12, $00, $20, $00, $20, $10
Bank03_L8EE0:  .byte $00, $80, $C2, $E7, $7F, $7F, $3E, $0C, $00, $00, $80, $C1, $43, $77, $3E, $0C
Bank03_L8EF0:  .byte $0E, $3C, $78, $70, $F0, $F8, $7C, $38, $0C, $38, $60, $60, $C0, $E0, $70, $38
Bank03_L8F00:  .byte $7C, $7C, $38, $10, $00, $00, $00, $00, $7C, $FE, $FE, $D6, $46, $3C, $00, $00
Bank03_L8F10:  .byte $28, $30, $E8, $E4, $14, $30, $28, $44, $34, $2C, $F4, $38, $1C, $3C, $2C, $44
Bank03_L8F20:  .byte $8C, $6C, $2F, $35, $4A, $91, $00, $3E, $88, $68, $2F, $7B, $75, $CE, $00, $00
Bank03_L8F30:  .byte $00, $17, $FC, $5E, $A2, $53, $00, $00, $38, $07, $E4, $BE, $5E, $E7, $00, $00
Bank03_L8F40:  .byte $00, $02, $0D, $17, $2D, $62, $6D, $2E, $83, $C5, $F2, $E0, $C2, $81, $8C, $CE
Bank03_L8F50:  .byte $00, $40, $B0, $E8, $B4, $46, $B6, $74, $C1, $A3, $4F, $07, $43, $81, $31, $73
Bank03_L8F60:  .byte $00, $00, $00, $00, $00, $20, $73, $DF, $00, $00, $02, $17, $1F, $14, $11, $18
Bank03_L8F70:  .byte $00, $00, $00, $00, $00, $00, $12, $C0, $00, $00, $80, $D0, $F4, $FE, $70, $00
Bank03_L8F80:  .byte $00, $00, $00, $00, $18, $3C, $3A, $17, $00, $00, $00, $00, $00, $10, $02, $07
Bank03_L8F90:  .byte $00, $00, $08, $00, $00, $81, $81, $DB, $00, $00, $24, $76, $6E, $76, $24, $00
Bank03_L8FA0:  .byte $00, $00, $00, $18, $3D, $3B, $10, $00, $00, $00, $00, $00, $11, $03, $00, $00
Bank03_L8FB0:  .byte $40, $82, $05, $23, $40, $03, $1E, $10, $78, $F0, $C0, $50, $30, $68, $3C, $5E
Bank03_L8FC0:  .byte $E3, $F0, $7E, $09, $05, $E8, $31, $9E, $20, $10, $02, $00, $06, $0C, $01, $00
Bank03_L8FD0:  .byte $F0, $E8, $1C, $9E, $42, $9A, $3C, $7E, $00, $00, $00, $02, $42, $C2, $80, $00
Bank03_L8FE0:  .byte $01, $03, $0D, $09, $13, $07, $03, $00, $38, $10, $10, $36, $24, $40, $00, $00
Bank03_L8FF0:  .byte $F8, $EE, $9F, $7F, $9F, $E0, $80, $00, $00, $0E, $00, $70, $10, $00, $00, $00
Bank03_L9000:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9010:  .byte $00, $00, $80, $80, $0C, $0E, $13, $10, $C0, $20, $90, $90, $3C, $E2, $D1, $90
Bank03_L9020:  .byte $F0, $38, $11, $01, $00, $00, $08, $08, $F3, $0C, $09, $09, $0C, $07, $0B, $09
Bank03_L9030:  .byte $00, $00, $01, $01, $30, $70, $C8, $08, $03, $04, $09, $09, $3C, $47, $8B, $09
Bank03_L9040:  .byte $26, $31, $10, $1C, $18, $0C, $00, $00, $C6, $C0, $60, $60, $20, $30, $18, $08
Bank03_L9050:  .byte $5E, $2C, $20, $3C, $24, $18, $00, $00, $87, $C3, $42, $42, $42, $66, $24, $24
Bank03_L9060:  .byte $00, $00, $00, $00, $0B, $27, $73, $DF, $02, $17, $1F, $34, $0B, $07, $11, $18
Bank03_L9070:  .byte $00, $00, $00, $00, $00, $8C, $F2, $E0, $80, $D0, $F4, $FE, $60, $80, $30, $00
Bank03_L9080:  .byte $18, $18, $98, $98, $64, $18, $7E, $E6, $18, $18, $18, $00, $00, $00, $00, $E6
Bank03_L9090:  .byte $BD, $DB, $18, $24, $3C, $66, $66, $24, $00, $00, $00, $42, $00, $00, $42, $24
Bank03_L90A0:  .byte $03, $1A, $3C, $38, $10, $08, $18, $18, $03, $02, $10, $00, $00, $08, $18, $18
Bank03_L90B0:  .byte $20, $01, $03, $07, $01, $03, $07, $02, $38, $10, $B0, $60, $7C, $28, $00, $00
Bank03_L90C0:  .byte $EF, $F7, $C5, $90, $FC, $FF, $3E, $E3, $00, $00, $00, $20, $0C, $03, $00, $E0
Bank03_L90D0:  .byte $FC, $F8, $F2, $C0, $01, $60, $90, $D0, $00, $00, $02, $0E, $01, $60, $F0, $10
Bank03_L90E0:  .byte $00, $00, $00, $F8, $00, $F8, $00, $00, $00, $00, $00, $F8, $07, $00, $00, $00
Bank03_L90F0:  .byte $7C, $F8, $10, $84, $3E, $7F, $19, $00, $60, $F0, $10, $00, $02, $07, $01, $00
Bank03_L9100:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9110:  .byte $0F, $1C, $88, $80, $00, $00, $10, $10, $CF, $30, $90, $90, $30, $E0, $D0, $90

; STRANGE GRAPHICS BYTES
;Bank03_L9120:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank03_L9130:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank03_L9140:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $00, $00, $00, $00, $00, $00, $00, $00    ; interleave with the next table
;Bank03_L9150:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

;Ridley hideout enemy tile patterns.
GFXRidleyEnemies:
Bank03_L9160:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9170:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9180:  .byte $00, $00, $08, $31, $7A, $DA, $19, $FD, $00, $00, $00, $21, $5A, $DA, $99, $FD
Bank03_L9190:  .byte $8C, $9C, $BC, $78, $E0, $D8, $A2, $48, $8C, $98, $B0, $60, $C0, $9E, $3D, $77
Bank03_L91A0:  .byte $00, $00, $00, $40, $E0, $E0, $F0, $78, $00, $00, $00, $40, $E0, $C0, $40, $60
Bank03_L91B0:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L91C0:  .byte $18, $0C, $04, $02, $01, $0E, $18, $2C, $06, $02, $03, $01, $00, $00, $07, $13
Bank03_L91D0:  .byte $19, $00, $40, $18, $0C, $96, $56, $00, $DE, $6E, $DE, $C6, $E3, $61, $25, $B9
Bank03_L91E0:  .byte $00, $00, $00, $03, $2E, $2E, $12, $33, $3C, $7F, $FF, $FC, $D1, $50, $69, $0E
Bank03_L91F0:  .byte $00, $00, $00, $80, $40, $70, $7C, $35, $00, $00, $C0, $60, $B0, $68, $73, $B2
Bank03_L9200:  .byte $00, $05, $0C, $5F, $34, $19, $33, $BE, $00, $05, $0C, $5F, $34, $19, $31, $B6
Bank03_L9210:  .byte $40, $20, $B4, $48, $DA, $66, $63, $03, $40, $20, $B4, $48, $9A, $66, $4B, $11
Bank03_L9220:  .byte $00, $09, $02, $1A, $3D, $6F, $55, $2A, $00, $09, $02, $1A, $3D, $6F, $55, $2E
Bank03_L9230:  .byte $40, $40, $20, $E8, $A4, $9C, $D6, $CA, $40, $40, $20, $E8, $A4, $1C, $96, $CA
Bank03_L9240:  .byte $80, $C1, $63, $78, $3E, $3E, $1E, $0E, $80, $40, $20, $18, $04, $00, $00, $00
Bank03_L9250:  .byte $5A, $DB, $DB, $FF, $7E, $18, $81, $81, $50, $00, $00, $00, $00, $00, $00, $24
Bank03_L9260:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9270:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9280:  .byte $F2, $64, $0F, $DA, $8D, $5B, $10, $10, $FB, $70, $01, $C0, $8D, $58, $10, $10
Bank03_L9290:  .byte $90, $40, $20, $80, $B0, $70, $5C, $60, $EF, $3E, $18, $80, $00, $10, $5C, $60
Bank03_L92A0:  .byte $B8, $38, $30, $80, $80, $60, $20, $18, $A0, $A4, $66, $C6, $3E, $0C, $20, $18
Bank03_L92B0:  .byte $30, $27, $2D, $38, $2A, $5E, $70, $40, $10, $00, $01, $00, $12, $20, $00, $00
Bank03_L92C0:  .byte $0A, $40, $40, $51, $78, $C4, $C2, $90, $31, $3D, $3B, $2C, $06, $3B, $3D, $6F
Bank03_L92D0:  .byte $00, $08, $10, $80, $42, $00, $2E, $5A, $F9, $B1, $40, $60, $3E, $0E, $82, $92
Bank03_L92E0:  .byte $00, $00, $00, $00, $00, $0C, $0E, $0C, $00, $00, $00, $0C, $1E, $13, $15, $16
Bank03_L92F0:  .byte $00, $01, $01, $00, $00, $08, $04, $12, $00, $00, $00, $06, $0F, $07, $03, $09
Bank03_L9300:  .byte $5D, $23, $54, $2B, $24, $1E, $0F, $04, $5D, $23, $55, $2B, $20, $1C, $0F, $04
Bank03_L9310:  .byte $01, $A7, $06, $0B, $4A, $D6, $2C, $F0, $59, $F1, $52, $FB, $6A, $D6, $2C, $F0
Bank03_L9320:  .byte $EC, $F5, $7C, $99, $42, $60, $38, $0F, $CE, $D5, $70, $9D, $47, $68, $38, $0F
Bank03_L9330:  .byte $AF, $73, $36, $26, $0C, $1C, $78, $C0, $AF, $73, $76, $A6, $4C, $1C, $78, $C0
Bank03_L9340:  .byte $69, $2C, $0E, $77, $D4, $B4, $E2, $00, $03, $01, $00, $70, $F0, $F0, $E0, $00
Bank03_L9350:  .byte $69, $2C, $0E, $37, $14, $04, $02, $00, $03, $01, $00, $30, $10, $00, $00, $00
Bank03_L9360:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9370:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9380:  .byte $00, $00, $00, $00, $10, $20, $00, $00, $00, $00, $18, $3C, $3C, $FE, $7D, $FF
Bank03_L9390:  .byte $81, $42, $24, $24, $3C, $7E, $C3, $A5, $00, $00, $00, $00, $00, $00, $00, $24
Bank03_L93A0:  .byte $00, $00, $00, $00, $10, $20, $00, $00, $00, $00, $18, $3C, $3F, $FF, $7C, $FE
Bank03_L93B0:  .byte $00, $00, $80, $00, $00, $08, $04, $82, $00, $00, $00, $86, $8F, $87, $83, $41
Bank03_L93C0:  .byte $D1, $E4, $88, $00, $00, $30, $88, $70, $2E, $18, $73, $FF, $7F, $8F, $47, $8F
Bank03_L93D0:  .byte $80, $00, $00, $20, $00, $10, $30, $70, $00, $00, $C0, $C0, $F0, $E0, $C0, $80
Bank03_L93E0:  .byte $0C, $0C, $0C, $18, $18, $10, $10, $00, $30, $34, $3C, $28, $38, $30, $30, $20
Bank03_L93F0:  .byte $01, $05, $1D, $20, $01, $00, $00, $00, $3C, $38, $20, $40, $40, $40, $40, $80
Bank03_L9400:  .byte $00, $03, $1C, $90, $80, $80, $40, $20, $FF, $FC, $E0, $60, $78, $7C, $3C, $1E
Bank03_L9410:  .byte $20, $C0, $00, $00, $00, $00, $00, $00, $C0, $00, $00, $00, $00, $00, $00, $00
Bank03_L9420:  .byte $38, $4C, $86, $36, $7E, $7E, $6C, $38, $00, $08, $04, $14, $3C, $38, $00, $00
Bank03_L9430:  .byte $9E, $7F, $3F, $07, $4E, $3D, $03, $0A, $F0, $68, $30, $3C, $5A, $3F, $07, $0B
Bank03_L9440:  .byte $12, $04, $2F, $2F, $3F, $3F, $5F, $2F, $13, $0F, $3D, $3E, $34, $78, $70, $68
Bank03_L9450:  .byte $00, $80, $60, $F0, $E8, $F8, $F0, $FC, $C0, $70, $98, $0C, $14, $06, $0E, $02
Bank03_L9460:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9470:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9480:  .byte $00, $18, $20, $00, $00, $00, $00, $00, $64, $C0, $1C, $78, $3C, $12, $22, $20
Bank03_L9490:  .byte $E7, $5A, $3C, $5A, $81, $81, $42, $00, $66, $42, $00, $00, $00, $00, $00, $00
Bank03_L94A0:  .byte $00, $00, $00, $00, $10, $20, $00, $00, $01, $03, $1B, $3E, $3C, $FE, $7C, $FE
Bank03_L94B0:  .byte $41, $21, $10, $04, $00, $00, $00, $00, $20, $1C, $0E, $03, $00, $00, $00, $00
Bank03_L94C0:  .byte $00, $00, $00, $00, $00, $01, $3E, $00, $FF, $FC, $F8, $73, $7F, $7E, $00, $00
Bank03_L94D0:  .byte $00, $00, $00, $00, $08, $97, $59, $08, $E0, $00, $00, $EC, $F6, $73, $39, $08
Bank03_L94E0:  .byte $00, $00, $01, $07, $0F, $0D, $1B, $10, $00, $01, $06, $09, $15, $1F, $2B, $30
Bank03_L94F0:  .byte $00, $40, $E0, $D8, $D8, $BC, $3E, $0C, $60, $B0, $D8, $E4, $F6, $FB, $39, $0A
Bank03_L9500:  .byte $30, $26, $08, $18, $33, $06, $00, $00, $0E, $19, $13, $1B, $32, $06, $00, $00
Bank03_L9510:  .byte $04, $02, $31, $5B, $7B, $7E, $3E, $18, $00, $00, $00, $1A, $3A, $1C, $00, $00

; STRANGE GRAPHICS BYTES
;Bank03_L9520:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank03_L9530:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
;Bank03_L9540:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $00, $00, $00, $00, $00, $00, $00, $00
;Bank03_L9550:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

;----------------------------------------------------------------------------------------------------
.scope

;Structure #$2B
Bank03_Struct_2B:  
	.byte $02, $09, $36
	.byte $02, $09, $36
	.byte $02, $09, $36
	.byte $FF

; Ceiling shared by the Tourian hallway half-room definitions.

Bank03_HallCeiling:
    .byte $08, $22, $22, $0D, $22, $22, $1E, $1C, $1D
    .byte $FF

; Code Cave 7 x 16 bytes

.advance PalPntrTbl_Hi

    .byte >_Palette00         ;($A718)
    .byte >_Palette01         ;($A73C)
    .byte >_Palette02         ;($A748)
    .byte >_Palette03         ;($A742)
    .byte >_Palette04         ;($A74E)
    .byte >_Palette05         ;($A754)
    .byte >_Palette05         ;($A754)
    .byte >_Palette06         ;($A759)
    .byte >_Palette07         ;($A75E)
    .byte >_Palette08         ;($A773)
    .byte >_Palette09         ;($A788)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0A         ;($A78D)
    .byte >_Palette0B         ;($A794)
    .byte >_Palette0C         ;($A79B)
    .byte >_Palette0D         ;($A7A2)
    .byte >_Palette0E         ;($A7A9)
    .byte >_Palette0F         ;($A7B1)
    .byte >_Palette10         ;($A7B9)
    .byte >_Palette11         ;($A7C1)
    .byte >_Palette12         ;($A7C9)

.advance PalPntrTbl_Lo

    .byte <_Palette00         ;($A718)
    .byte <_Palette01         ;($A73C)
    .byte <_Palette02         ;($A748)
    .byte <_Palette03         ;($A742)
    .byte <_Palette04         ;($A74E)
    .byte <_Palette05         ;($A754)
    .byte <_Palette05         ;($A754)
    .byte <_Palette06         ;($A759)
    .byte <_Palette07         ;($A75E)
    .byte <_Palette08         ;($A773)
    .byte <_Palette09         ;($A788)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0A         ;($A78D)
    .byte <_Palette0B         ;($A794)
    .byte <_Palette0C         ;($A79B)
    .byte <_Palette0D         ;($A7A2)
    .byte <_Palette0E         ;($A7A9)
    .byte <_Palette0F         ;($A7B1)
    .byte <_Palette10         ;($A7B9)
    .byte <_Palette11         ;($A7C1)
    .byte <_Palette12         ;($A7C9)

.advance SpecItmsTblPtr

Bank03_L9598:  .word _SpecItmsTbl       ;($A83B)Beginning of special items table.

.advance AreaMusicFlag
Bank03_L95CD:  .byte $40           ;Tourian music init flag.

.advance AreaEnemyDmg_LowByte
Bank03_L95CE:  .byte $00           ;Base damage caused by area enemies to lower health byte.

.advance AreaEnemyDmg_HiByte
Bank03_L95CF:  .byte $03           ;Base damage caused by area enemies to upper health byte.

.advance MusicTriggerRoomTbl
;Special room numbers(used to start item room music).
Bank03_L95D0:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF

.advance StartingMapX
Bank03_L95D7:  .byte $03           	;Samus start x coord on world map.
.advance StartingMapY
Bank03_L95D8:  .byte $04           	;Samus start y coord on world map.

.advance StartingPalette
Bank03_L95DA:  .byte $06
Bank03_L95DB:  .byte $00, $03    	; unused ?


; Normal Tourian cannon frames $06..$0D each emit one hardware sprite.
; The caller has already tested the cannon centre against the scrolling nametable.
TourianDrawCannon:
    lda ObjectCntrl
    bne TourianDrawCannonFallback
    	lda ScrollDir
    	and #$02
    	beq TourianDrawCannonFallback
    		ldy EnAnimFrame + $E0
    		cpy #$06
    		bcc TourianDrawCannonFallback
    			cpy #$0E
    			bcs TourianDrawCannonFallback
    				lda EnXRoomPos + $E0
    				sec
    				sbc ScrollX
					cmp #$08
    				bcc TourianDrawCannonFallback
    					cmp #$F9
    					bcs TourianDrawCannonFallback
    						jmp TourianDrawCannonInterior
TourianDrawCannonFallback:
    jmp SomethingAboutMovement

.advance $95DD
Bank03_L95DD:  .byte $21
Bank03_L95DE:  .byte $00, $00		; unused ?

.advance $95E0						; used in Bank07
Bank03_L95E0:  .byte $00, $00, $00, $10

.advance MemuByte
    .byte $00   ; Only set to 0 in bank 3 when there is a memu

.advance HandleBankEnemies
Bank03_L95E5:
    lda EnDataIndex,X

    cmp #$02
    bcc Bank03_LessThan2_Jump	; A == 0 or 1
    beq Bank03_Is2_Jump			; A == 2

    cmp #$04
    beq Bank03_Is4_Jump			; A == 4

	lda #$00					; A == Anything else
	sta $6AF4,X
	rts

Bank03_LessThan2_Jump:
    jmp Bank03_L97F9

Bank03_Is2_Jump:
	lda #$01
	jmp StartUpdateEnemyAnimation_2

Bank03_Is4_Jump:
    jmp Bank03_L9A2C

.advance $960B

Bank03_L960B:  .byte $08, $08, $08, $08, $16, $16, $18, $18, $1F, $1F, $00, $00, $00, $00, $00, $00

Bank03_L961B:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

.advance EnemyHitPointTbl
Bank03_L962B:  .byte $FF, $FF, $01, $FF, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L963B:  .byte $05, $05, $05, $05, $16, $16, $18, $18, $1B, $1B, $00, $00, $00, $00, $00, $00

Bank03_L964B:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

.advance $965B
Bank03_L965B:  .byte $05, $05, $05, $05, $16, $16, $18, $18, $1D, $1D, $00, $00, $00, $00, $00, $00

Bank03_L966B:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

.advance $967B
Bank03_L967B:  .byte $00, $00, $00, $00, $02, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

.advance $968B
Bank03_L968B:  .byte $FE, $FE, $00, $00, $C0, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L969B:  .byte $01, $01, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L96AB:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L96BB:  .byte $01, $01, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L96CB:  .byte $00, $02, $00, $00, $04, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

.advance $96DB
Bank03_L96DB:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5
Bank03_L96EB:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5
Bank03_L96FB:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5
Bank03_L970B:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5
Bank03_L971B:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D5, Bank03_L97D5

Bank03_L9723:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $18, $30, $00, $C0, $D0, $00, $00, $7F
Bank03_L9733:  .byte $80, $58, $54, $70, $00, $00, $00, $00, $00, $00, $00, $00, $18, $30, $00, $00
Bank03_L9743:  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L9753:  .byte $00, $00, $00, $04, $02, $00, $00, $00, $0C, $FC, $FC, $00, $00, $00, $00, $00
Bank03_L9763:  .byte $00, $00, $00, $00, $00, $00, $00, $02, $02, $00, $00, $00, $02, $02, $02, $02
Bank03_L9773:  .byte $00, $00, $00, $00, $00, $00, $00, $00

.advance $977B
Bank03_L977B:  .byte $50, $50, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Bank03_L978B:  .byte $00, $00, $26, $26, $26, $26, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Bank03_L979B:  .byte $0C, $F4, $00, $00, $00, $00, $00, $00, $F4, $00, $00, $00

.advance $97A7
Bank03_L97A7:  .word Bank03_L97D5, Bank03_L97D5, Bank03_L97D8, Bank03_L97DB

.advance TileFramePtrTbl_Hi
Bank03_L97AF:  .byte >Bank03_LA32B, >Bank03_LA330, 	>Bank03_LA337,	>Bank03_LA348,	>Bank03_LA359, >Bank03_LA36A, >Bank03_LA37B, >Bank03_LA388
Bank03_L97B7:  .byte >Bank03_LA391, >Bank03_LA3A2, 	>Bank03_LA3B3, 	>Bank03_LA3C4, 	>Bank03_LA3D5, >Bank03_LA3DE, >Bank03_LA3E7, >Bank03_LA3F0
Bank03_L97BF:  .byte >Bank03_LA3F9

.advance TileFramePtrTbl_Lo
Bank03_L97C0:  .byte <Bank03_LA32B, <Bank03_LA330, 	<Bank03_LA337,	<Bank03_LA348,	<Bank03_LA359, <Bank03_LA36A, <Bank03_LA37B, <Bank03_LA388
Bank03_L97C8:  .byte <Bank03_LA391, <Bank03_LA3A2, 	<Bank03_LA3B3, 	<Bank03_LA3C4, 	<Bank03_LA3D5, <Bank03_LA3DE, <Bank03_LA3E7, <Bank03_LA3F0
Bank03_L97D0:  .byte <Bank03_LA3F9

Bank03_L97D1:  .byte $00, $00, $00, $01

Bank03_L97D5:  .byte $50, $22, $FF

Bank03_L97D8:  .byte $50, $30, $FF

Bank03_L97DB:  .byte $FF

; Indexed by enemy frame minus $06. Y offsets include the OAM Y minus one.
TourianCannonTile:
    .byte $EA, $EB, $EC, $EB, $EA, $EB, $EC, $EB
TourianCannonAttribute:
    .byte $22, $22, $22, $A2, $A2, $E2, $62, $62
TourianCannonOffsetY:
    .byte $F0, $F2, $FB, $04, $06, $04, $FB, $F2
TourianCannonOffsetX:
    .byte $FC, $F3, $F1, $F3, $FC, $05, $07, $05


Bank03_L97E2:  LDA $81
Bank03_L97E4:  CMP #$01
Bank03_L97E6:  BEQ Bank03_L97F1
Bank03_L97E8:  CMP #$03
Bank03_L97EA:  BEQ Bank03_L97F6
Bank03_L97EC:  LDA $00
Bank03_L97EE:  JMP StartUpdateEnemyAnimation
Bank03_L97F1:  LDA $01
Bank03_L97F3:  JSR UpdateEnemyAnim
Bank03_L97F6:  JMP Start_Special_Attrs

Bank03_L97F9:  LDY EndTimerHi
Bank03_L97FC:  INY 
Bank03_L97FD:  BEQ Bank03_L9804
Bank03_L97FF:  LDA #$00
Bank03_L9801:  STA $6AF4,X
Bank03_L9804:  LDA #$0F
Bank03_L9806:  STA $00
Bank03_L9808:  STA $01
Bank03_L980A:  LDA $0405,X
Bank03_L980D:  ASL 
Bank03_L980E:  BMI Bank03_L97E2
Bank03_L9810:  LDA $6AF4,X
Bank03_L9813:  CMP #$03
Bank03_L9815:  BEQ Bank03_L97E2
Bank03_L9817: 
	lda Div16Table, X
	tay 
Bank03_L981A:  LDA MetroidDataRam + $08,Y
Bank03_L981D:  BEQ Bank03_L9822
Bank03_L981F:  JMP Bank03_L9899
Bank03_L9822:  LDY $0408,X
Bank03_L9825:  LDA MetroidDataRam + $06,Y
Bank03_L9828:  PHA 
Bank03_L9829:  LDA $0402,X
Bank03_L982C:  BPL Bank03_L983B
Bank03_L982E:  PLA 
Bank03_L982F:  JSR TwosCompliment
Bank03_L9832:  PHA 
Bank03_L9833:  LDA #$00
Bank03_L9835:  CMP $0406,X
Bank03_L9838:  SBC $0402,X
Bank03_L983B:  CMP MetroidDataRam + $06,Y
Bank03_L983E:  PLA 
Bank03_L983F:  BCC Bank03_L9849
Bank03_L9841:  STA $0402,X
Bank03_L9844:  LDA #$00
Bank03_L9846:  STA $0406,X
Bank03_L9849:  LDA MetroidDataRam + $06,Y
Bank03_L984C:  PHA 
Bank03_L984D:  LDA $0403,X
Bank03_L9850:  BPL Bank03_L985F
Bank03_L9852:  PLA 
Bank03_L9853:  JSR TwosCompliment
Bank03_L9856:  PHA 
Bank03_L9857:  LDA #$00
Bank03_L9859:  CMP $0407,X
Bank03_L985C:  SBC $0403,X
Bank03_L985F:  CMP MetroidDataRam + $06,Y
Bank03_L9862:  PLA 
Bank03_L9863:  BCC Bank03_L986D
Bank03_L9865:  STA $0403,X
Bank03_L9868:  LDA #$00
Bank03_L986A:  STA $0407,X
Bank03_L986D:  LDA $0405,X
Bank03_L9870:  PHA 
Bank03_L9871:  JSR Bank03_L9A06
Bank03_L9874:  STA $6AFF,X
Bank03_L9877:  PLA 
Bank03_L9878:  LSR 
Bank03_L9879:  LSR 
Bank03_L987A:  JSR Bank03_L9A06
Bank03_L987D:  STA $6AFE,X
Bank03_L9880:  LDA $6AF4,X
Bank03_L9883:  CMP #$04
Bank03_L9885:  BNE Bank03_L9894
Bank03_L9887:  LDY $040B,X
Bank03_L988A:  INY 
Bank03_L988B:  BNE Bank03_L9899
Bank03_L988D:  LDA #$05
Bank03_L988F:  STA $040B,X
Bank03_L9892:  BNE Bank03_L9899
Bank03_L9894:  LDA #$FF
Bank03_L9896:  STA $040B,X
Bank03_L9899:  LDA $81
Bank03_L989B:  CMP #$06
Bank03_L989D:  BNE Bank03_L98A9
Bank03_L989F:  CMP $6AF4,X
Bank03_L98A2:  BEQ Bank03_L98A9
Bank03_L98A4:  LDA #$04
Bank03_L98A6:  STA $6AF4,X
Bank03_L98A9:  LDA EnHasBeenHit,X
Bank03_L98AC:  AND #$20
Bank03_L98AE:  BEQ Bank03_L990F
Bank03_L98B0:
	lda Div16Table, X
	tay 
Bank03_L98B3:  LDA MetroidDataRam + $08,Y
Bank03_L98B6:  BEQ Bank03_L98EF
Bank03_L98B8:  LDA $040E,X
Bank03_L98BB:  CMP #$07
Bank03_L98BD:  BEQ Bank03_L98C3
Bank03_L98BF:  CMP #$0A
Bank03_L98C1:  BNE Bank03_L9932
Bank03_L98C3:  LDA FrameCount
Bank03_L98C5:  AND #$02
Bank03_L98C7:  BNE Bank03_L9932
Bank03_L98C9:  LDA MetroidDataRam + $08,Y
Bank03_L98CC:  CLC 
Bank03_L98CD:  ADC #$10
Bank03_L98CF:  STA MetroidDataRam + $08,Y
Bank03_L98D2:  AND #$70
Bank03_L98D4:  CMP #$50
Bank03_L98D6:  BNE Bank03_L9932
Bank03_L98D8:  LDA #$02
Bank03_L98DA:  ORA $040F,X
Bank03_L98DD:  STA $040C,X
Bank03_L98E0:  LDA #$06
Bank03_L98E2:  STA $6AF4,X
Bank03_L98E5:  LDA #$20
Bank03_L98E7:  STA $040F,X
Bank03_L98EA:  LDA #$01
Bank03_L98EC:  STA $040D,X
Bank03_L98EF:  LDA #$00
Bank03_L98F1:  STA EnHasBeenHit,X
Bank03_L98F4:  STA MetroidDataRam + $08,Y
Bank03_L98F7:  STA $0406,X
Bank03_L98FA:  STA $0407,X
Bank03_L98FD:  LDA $6AFE,X
Bank03_L9900:  JSR Bank03_L9A10
Bank03_L9903:  STA $0402,X
Bank03_L9906:  LDA $6AFF,X
Bank03_L9909:  JSR Bank03_L9A10
Bank03_L990C:  STA $0403,X
Bank03_L990F:  
	lda Div16Table, X
	tay 
Bank03_L9912:  LDA MetroidDataRam + $08,Y
Bank03_L9915:  BNE Bank03_L9932
Bank03_L9917:  LDA EnHasBeenHit,X
Bank03_L991A:  AND #$04
Bank03_L991C:  BEQ Bank03_L9964
Bank03_L991E:  LDA $0403,X
Bank03_L9921:  AND #$80
Bank03_L9923:  ORA #$01
Bank03_L9925:  TAY 
Bank03_L9926:  JSR Bank03_L99C3

	lda Div16Table, X
	TAX 

Bank03_L992C:  TYA 
Bank03_L992D:  STA MetroidDataRam + $08,X
Bank03_L9930:  TXA 
Bank03_L9931:  TAY 

Bank03_L9932:  TYA 
Bank03_L9933:  TAX 
Bank03_L9934:  LDA MetroidDataRam + $08,X
Bank03_L9937:  PHP 
Bank03_L9938:  AND #$0F
Bank03_L993A:  CMP #$0C
Bank03_L993C:  BEQ Bank03_L9941
Bank03_L993E:  INC MetroidDataRam + $08,X
Bank03_L9941:  TAY 
Bank03_L9942:  LDA Bank03_L99D7,Y
Bank03_L9945:  STA $04
Bank03_L9947:  STY $05
Bank03_L9949:  LDA #$0C
Bank03_L994B:  SEC 
Bank03_L994C:  SBC $05
Bank03_L994E:  LDX PageIndex
Bank03_L9950:  PLP 
Bank03_L9951:  BMI Bank03_L9956
Bank03_L9953:  JSR TwosCompliment

Bank03_L9956:  
	STA $05

	LDA SamusObjectX
	STA $09

	LDA SamusObjectY
	STA $08

	LDA SamusObjectHi
	STA $0B

Bank03_L995B:  JSR UpdateObjectLocation
Bank03_L995E:  JSR Bank03_L99F4
Bank03_L9961:  JMP Bank03_L9967

Bank03_L9964:
	lda Div16Table, X
	tay
	lda #$00
	sta MetroidDataRam + $08,Y
Bank03_L9967:  LDA $6AF4,X
Bank03_L996A:  CMP #$03
Bank03_L996C:  BNE Bank03_L9971
Bank03_L996E: 
	lda Div16Table, X
	tay
	lda #$00
	sta MetroidDataRam + $08,Y
Bank03_L9971:  LDY #$00
Bank03_L9973:  LDA MetroidDataRam + $08
Bank03_L9976:  ORA MetroidDataRam + $09
Bank03_L9979:  ORA MetroidDataRam + $0A
Bank03_L997C:  ORA MetroidDataRam + $0B
Bank03_L997F:  ORA MetroidDataRam + $0C
Bank03_L9982:  ORA MetroidDataRam + $0D
Bank03_L9985:  AND #$0C
Bank03_L9987:  CMP #$0C
Bank03_L9989:  BNE Bank03_L999E
Bank03_L998B:  LDA HealthLo
Bank03_L998E:  ORA HealthHi
Bank03_L9991:  BEQ Bank03_L999E
Bank03_L9993:  STY HealthHiChange
Bank03_L9995:  LDY #$04
Bank03_L9997:  STY HealthLoChange
Bank03_L9999:  JSR SubtractHealth
Bank03_L999C:  LDY #$01

Bank03_L999E:  STY MetroidOnSamus
Bank03_L99A0:  LDA ObjectCntrl
Bank03_L99A2:  BMI Bank03_L99AB
Bank03_L99A4:  LDA EnDataIndex,X
Bank03_L99A7:  ORA #$A2
Bank03_L99A9:  STA ObjectCntrl
Bank03_L99AB:  JMP Bank03_L97E2

Bank03_L99C3:  LDA #$00
Bank03_L99C5:  STA $0402,X
Bank03_L99C8:  STA $0403,X
Bank03_L99CB:  STA $0407,X
Bank03_L99CE:  STA $0406,X

Bank03_L99D1:  STA $6AFF,X
Bank03_L99D4:  STA $6AFE,X
Bank03_L99D7:  RTS

Bank03_L99D8:  .byte $00, $FC, $F9, $F7, $F6, $F6, $F5, $F5, $F5, $F6, $F6, $F8
 
Bank03_L99F4:  LDA $09
Bank03_L99F6:  STA $0401,X
Bank03_L99F9:  LDA $08
Bank03_L99FB:  STA $0400,X
Bank03_L99FE:  LDA $0B
Bank03_L9A00:  AND #$01
Bank03_L9A02:  STA EnNameTable,X
Bank03_L9A05:  RTS

Bank03_L9A06:  LSR 
Bank03_L9A07:  LDA $0408,X
Bank03_L9A0A:  ROL 
Bank03_L9A0B:  TAY 
Bank03_L9A0C:  LDA MetroidDataRam + $02,Y
Bank03_L9A0F:  RTS

Bank03_L9A10:  ASL 
Bank03_L9A11:  ROL 
Bank03_L9A12:  AND #$01
Bank03_L9A14:  TAY 
Bank03_L9A15:  LDA MetroidDataRam, Y
Bank03_L9A18:  RTS

;TODO: This data is sus. Looks unused. Stick a breakpoint on it for reads or something

;Bank03_L9A19:  .byte $F8, $08, $30, $D0, $60, $A0, $02, $04, $00, $00, $00, $00, $00, $00

;Bank03_L9A27:  LDA #$01
;Bank03_L9A29:  JMP StartUpdateEnemyAnimation_2

Bank03_L9A2C:  LDY $6AF4,X
Bank03_L9A2F:  CPY #$02
Bank03_L9A31:  BNE Bank03_L9AB0
Bank03_L9A33:  DEY 
Bank03_L9A34:  CPY $81
Bank03_L9A36:  BNE Bank03_L9AB0
Bank03_L9A38:  LDA #$00
Bank03_L9A3A:  JSR Bank03_L99D1
Bank03_L9A3D:  STA $6AFC,X
Bank03_L9A40:  STA $6AFD,X
Bank03_L9A43:  LDA SamusObjectX
Bank03_L9A46:  SEC 
Bank03_L9A47:  SBC $0401,X
Bank03_L9A4A:  STA $01
Bank03_L9A4C:  LDA $0405,X
Bank03_L9A4F:  PHA 
Bank03_L9A50:  LSR 
Bank03_L9A51:  PHA 
Bank03_L9A52:  BCC Bank03_L9A5A
Bank03_L9A54:  LDA #$00
Bank03_L9A56:  SBC $01
Bank03_L9A58:  STA $01

Bank03_L9A5A:  LDA SamusObjectY
Bank03_L9A5D:  SEC 
Bank03_L9A5E:  SBC $0400,X
Bank03_L9A61:  STA $00
Bank03_L9A63:  PLA 
Bank03_L9A64:  LSR 
Bank03_L9A65:  LSR 
Bank03_L9A66:  BCC Bank03_L9A6E
Bank03_L9A68:  LDA #$00
Bank03_L9A6A:  SBC $00
Bank03_L9A6C:  STA $00
Bank03_L9A6E:  LDA $00
Bank03_L9A70:  ORA $01
Bank03_L9A72:  LDY #$03
Bank03_L9A74:  ASL 
Bank03_L9A75:  BCS Bank03_L9A7A
Bank03_L9A77:  DEY 
Bank03_L9A78:  BNE Bank03_L9A74
Bank03_L9A7A:  DEY 
Bank03_L9A7B:  BMI Bank03_L9A83
Bank03_L9A7D:  LSR $00
Bank03_L9A7F:  LSR $01
Bank03_L9A81:  BPL Bank03_L9A7A
Bank03_L9A83:  JSR Bank03_L9AF9
Bank03_L9A86:  PLA 
Bank03_L9A87:  LSR 
Bank03_L9A88:  PHA 
Bank03_L9A89:  BCC Bank03_L9A9B
Bank03_L9A8B:  LDA #$00
Bank03_L9A8D:  SBC $0407,X
Bank03_L9A90:  STA $0407,X
Bank03_L9A93:  LDA #$00
Bank03_L9A95:  SBC $0403,X
Bank03_L9A98:  STA $0403,X
Bank03_L9A9B:  PLA 
Bank03_L9A9C:  LSR 
Bank03_L9A9D:  LSR 
Bank03_L9A9E:  BCC Bank03_L9AB0
Bank03_L9AA0:  LDA #$00
Bank03_L9AA2:  SBC $0406,X
Bank03_L9AA5:  STA $0406,X
Bank03_L9AA8:  LDA #$00
Bank03_L9AAA:  SBC $0402,X
Bank03_L9AAD:  STA $0402,X
Bank03_L9AB0:  LDA $0405,X
Bank03_L9AB3:  ASL 
Bank03_L9AB4:  BMI Bank03_L9AF4
Bank03_L9AB6:  LDA $0406,X
Bank03_L9AB9:  CLC 
Bank03_L9ABA:  ADC $6AFC,X
Bank03_L9ABD:  STA $6AFC,X
Bank03_L9AC0:  LDA $0402,X
Bank03_L9AC3:  ADC #$00
Bank03_L9AC5:  STA $04
Bank03_L9AC7:  LDA $0407,X
Bank03_L9ACA:  CLC 
Bank03_L9ACB:  ADC $6AFD,X
Bank03_L9ACE:  STA $6AFD,X
Bank03_L9AD1:  LDA $0403,X
Bank03_L9AD4:  ADC #$00
Bank03_L9AD6:  STA $05
Bank03_L9AD8:  LDA $0400,X
Bank03_L9ADB:  STA $08
Bank03_L9ADD:  LDA $0401,X
Bank03_L9AE0:  STA $09
Bank03_L9AE2:  LDA EnNameTable,X
Bank03_L9AE5:  STA $0B
Bank03_L9AE7:  JSR UpdateObjectLocation
Bank03_L9AEA:  BCS Bank03_L9AF1
Bank03_L9AEC:  LDA #$00
Bank03_L9AEE:  STA $6AF4,X
Bank03_L9AF1:  JSR Bank03_L99F4
Bank03_L9AF4:  LDA #$08
Bank03_L9AF6:  JMP StartUpdateEnemyAnimation_2
Bank03_L9AF9:  LDA $00
Bank03_L9AFB:  PHA 
Bank03_L9AFC:  
	lsr 
	lsr 
	lsr 
	lsr 
Bank03_L9AFF:  STA $0402,X
Bank03_L9B02:  PLA 
	asl 
	asl 
	asl 
	asl 
Bank03_L9B06:  STA $0406,X
Bank03_L9B09:  LDA $01
Bank03_L9B0B:  PHA 
Bank03_L9B0C:
	lsr 
	lsr 
	lsr 
	lsr 
Bank03_L9B0F:  STA $0403,X
Bank03_L9B12:  PLA 
Bank03_L9B13:  
	asl 
	asl 
	asl 
	asl 
Bank03_L9B16:  STA $0407,X
Bank03_L9B19:  RTS

Bank03_Area_Routine:
Bank03_L9B25:  JSR Bank03_L9B37
Bank03_L9B28:  JSR Bank03_L9DD4
Bank03_L9B2B:  JSR Bank03_LA1E7
Bank03_L9B2E:  JSR Bank03_LA238
Bank03_L9B31:  JSR ZeebititeAreaRoutineHandler 
Bank03_L9B34:  JMP RinkaAreaRoutineHandler 

Bank03_L9B37:  LDX #$78
Bank03_L9B39:  JSR Bank03_L9B44
	LAX $97
	SBX #$08
Bank03_L9B42:  BNE Bank03_L9B39
Bank03_L9B44:  STX $97
Bank03_L9B46:  LDY $6BF4,X
Bank03_L9B49:  BNE Bank03_L9B4C
Bank03_L9B4B:  RTS

Bank03_L9B4C:  JMP Bank03_L9C4D

Bank03_L9B52:  LDY EndTimerHi
Bank03_L9B55:  INY 
Bank03_L9B56:  BNE Bank03_L9B65
Bank03_L9B58:  LDA $6BF8,X
Bank03_L9B5B:  CMP #$05
Bank03_L9B5D:  BEQ Bank03_L9B4B
Bank03_L9B5F:  JSR Bank03_L9B70
Bank03_L9B62:  JMP Bank03_L9C2B
Bank03_L9B65:  LDA FrameCount
Bank03_L9B67:  AND #$02
Bank03_L9B69:  BNE Bank03_L9B4B
Bank03_L9B6B:  LDA #$19
Bank03_L9B6D:  JMP Bank03_L9C31

Bank03_L9B70:  LDY $6BF8,X
Bank03_L9B73:  LDA $6BFA,X
Bank03_L9B76:  BNE Bank03_L9B81
Bank03_L9B78:  LDA Bank03_L9D8F,Y
Bank03_L9B7B:  STA $6BFA,X
Bank03_L9B7E:  INC $6BFB,X
Bank03_L9B81:  DEC $6BFA,X

Bank03_L9B84:  LDA Bank03_L9D94,Y
Bank03_L9B87:  CLC 
Bank03_L9B88:  ADC $6BFB,X
Bank03_L9B8B:  TAY 
Bank03_L9B8C:  LDA Bank03_L9D99,Y
Bank03_L9B8F:  BPL Bank03_L9BAB
Bank03_L9B91:  CMP #$FF
Bank03_L9B93:  BNE Bank03_L9B9F
Bank03_L9B95:  LDY $6BF8,X
Bank03_L9B98:  LDA #$00
Bank03_L9B9A:  STA $6BFB,X
Bank03_L9B9D:  BEQ Bank03_L9B84
Bank03_L9B9F:  INC $6BFB,X
Bank03_L9BA2:  JSR Bank03_L9BAF
Bank03_L9BA5:  LDY $6BF8,X
Bank03_L9BA8:  JMP Bank03_L9B84
Bank03_L9BAB:  STA $6BF9,X
Bank03_L9BAE:  RTS

Bank03_L9BAF:  PHA 
Bank03_L9BB0:  LDA MthrBrainStatus
Bank03_L9BB2:  CMP #$04
Bank03_L9BB4:  BCS Bank03_L9BC6		; PLA + END
Bank03_L9BB6:  LDY #$60
Bank03_L9BB8:  LDA $6AF4,Y			; Loop 1
Bank03_L9BBB:  BEQ Bank03_L9BC8
Bank03_L9BBD:  TYA 
Bank03_L9BBE:  CLC 
Bank03_L9BBF:  ADC #$10
Bank03_L9BC1:  TAY 
Bank03_L9BC2:  CMP #$A0
Bank03_L9BC4:  BNE Bank03_L9BB8		; To Loop 1
Bank03_L9BC6:  PLA 
Bank03_L9BC7:  RTS

Bank03_L9BC8:  STY PageIndex
Bank03_L9BCA:  LDA $6BF5,X
Bank03_L9BCD:  STA $0400,Y
Bank03_L9BD0:  LDA $6BF6,X
Bank03_L9BD3:  STA $0401,Y
Bank03_L9BD6:  LDA $6BF7,X
Bank03_L9BD9:  STA EnNameTable,Y
Bank03_L9BDC:  LDA #$02
Bank03_L9BDE:  STA $6AF4,Y
Bank03_L9BE1:  LDA #$00
Bank03_L9BE3:  STA $0409,Y
Bank03_L9BE6:  STA $6AF8,Y
Bank03_L9BE9:  STA $0408,Y
Bank03_L9BEC:  PLA 
Bank03_L9BED:  JSR TwosCompliment
Bank03_L9BF0:  TAX 
Bank03_L9BF1:  STA $040A,Y
Bank03_L9BF4:  ORA #$02
Bank03_L9BF6:  STA $0405,Y
Bank03_L9BF9:  LDA Bank03_L9C27 - 1,X			; TODO: This looks wrong to me
Bank03_L9BFC:  STA $6AF9,Y
Bank03_L9BFF:  STA $6AFA,Y
Bank03_L9C02:  LDA Bank03_L9DCC,X
Bank03_L9C05:  STA $05
Bank03_L9C07:  LDA Bank03_L9DCF,X
Bank03_L9C0A:  STA $04
Bank03_L9C0C:  LDX $97
Bank03_L9C0E:  LDA $6BF5,X
Bank03_L9C11:  STA $08
Bank03_L9C13:  LDA $6BF6,X
Bank03_L9C16:  STA $09
Bank03_L9C18:  LDA $6BF7,X
Bank03_L9C1B:  STA $0B
Bank03_L9C1D:  TYA 
Bank03_L9C1E:  TAX 
Bank03_L9C1F:  JSR UpdateObjectLocation
Bank03_L9C22:  JSR Bank03_L99F4
Bank03_L9C25:  LDX $97
Bank03_L9C27:  RTS

Bank03_L9C28:  .byte $0C, $0A, $0E

Bank03_L9C2B:  LDY $6BF9,X
Bank03_L9C2E:  LDA Bank03_L9DC6,Y
; 2 entry pts
Bank03_L9C31:  STA $6BD7

Bank03_L9C34:  LDA $6BF5,X
Bank03_L9C37:  STA $04E0

Bank03_L9C3A:  LDA $6BF6,X
Bank03_L9C3D:  STA $04E1

Bank03_L9C40:  LDA $6BF7,X
Bank03_L9C43:  STA $6BDB

Bank03_L9C46:  LDA #$E0
Bank03_L9C48:  STA PageIndex

Bank03_L9C4A:  JMP TourianDrawCannon

Bank03_L9C4D:
    lda $6BF6,x
    cmp ScrollX
    lda ScrollDir
    and #$02
    bne TourianCannonCheckParity
    lda $6BF5,x
    cmp ScrollY
TourianCannonCheckParity:
    lda $6BF7,x
    eor PPUCNT0ZP
    adc #$00                    ; Bit 0 = nametable parity XOR coordinate carry.
    lsr
    bcc TourianCannonOffscreen
    	jmp Bank03_L9B52
TourianCannonOffscreen:
    rts

TourianRoomCleanup:
CannonCleanupLoop:
    tya
    eor $6BF7,x
    asr #$01                ; C = parity difference, A = $00
    bcs _NextCannon
    	sta $6BF4,x             ; matching slot gets zero

_NextCannon:
    txa
    sbx #$F8                ; X += 8, sets N when X reaches $80
    bpl CannonCleanupLoop
	
TourianCleanup_Zeeb:
	ldx #$00
	lda TourianCleanup_ZeebPages,y
    cmp $075A + $00
    bne TourianCleanup_Zeeb08
    	stx $0758 + $00
TourianCleanup_Zeeb08:
    cmp $075A + $08
    bne TourianCleanup_Zeeb10
    	stx $0758 + $08
TourianCleanup_Zeeb10:
    cmp $075A + $10
    bne TourianCleanup_Zeeb18
    	stx $0758 + $10
TourianCleanup_Zeeb18:
    cmp $075A + $18
    bne TourianCleanup_Zeeb20
    	stx $0758 + $18
TourianCleanup_Zeeb20:
    cmp $075A + $20
    bne TourianCleanup_Rinka1
    	stx $0758 + $20
	
TourianCleanup_Rinka1:
    lda RinkaSpawnerType
    bmi TourianCleanup_Rinka2
		tya
		eor RinkaSpawnerNameTable
		lsr
		bcs TourianCleanup_Rinka2
			lda #$FF
			sta RinkaSpawnerType

TourianCleanup_Rinka2:
    lda RinkaSpawnerType_2
    bmi TourianCleanup_Brain
		tya
		eor RinkaSpawnerNameTable_2
		lsr
		bcs TourianCleanup_Brain
			lda #$FF
			sta RinkaSpawnerType_2

TourianCleanup_Brain:
    lda MthrBrainStatus
    beq TourianCleanup_Timer
		cmp #$07
		beq TourianCleanup_Timer
			cmp #$0A
			beq TourianCleanup_Timer
				tya
				eor $9D
				lsr
				bcs TourianCleanup_Timer
					stx MthrBrainStatus

TourianCleanup_Timer:
    lda EscapeTimerVisible
    beq TourianCleanup_Done
		tya
		eor EscapeTimerNameTable
		lsr
		bcs TourianCleanup_Done
			stx EscapeTimerVisible

TourianCleanup_Done:
    rts

TourianCleanup_ZeebPages:
    .byte $61, $65

Bank03_Cannon_Handler:
	ldx #$00
Bank03_L9CE8:
	lda $6BF4,X
	beq Bank03_L9CF6
		txa 
		sbx #$F8 		; Add 8 to X
		bpl Bank03_L9CE8
		bmi Bank03_L9D20

Bank03_L9CF6:
	lda ($00),Y
	lsr 
	lsr 
	lsr 
	lsr 
	sta $6BF8,X

	lda #$01
	sta $6BF4,X
	sta $6BFB,X

	iny 
	lda ($00),Y

	tay 
		and #$F0
		ora #$07
		sta $6BF5,X
	tya  
	asl 
	asl 
	asl 
	asl 
	ora #$07
	sta $6BF6,X

	lda PPUCNT0ZP 
	eor ScrollDir 
	and #$01 
	sta $6BF7,X
Bank03_L9D20:
	rts 

; Ends with A == 0
Bank03_ZeebititeHandler:
Bank03_L9D3D:  
	LDA ($00),Y
	asr #$F0

Bank03_L9D42:  TAX 
Bank03_L9D43:  ASL 
Bank03_L9D44:  AND #$10
Bank03_L9D46:  EOR #$10
Bank03_L9D48:  ORA #$84
Bank03_L9D4A:  STA $0759,X
JSR GetNameTable
ASL 
ASL 
ORA #$61
Bank03_L9D50:  STA $075A,X
Bank03_L9D53:  LDA #$01
Bank03_L9D55:  STA $0758,X
Bank03_L9D58:  LDA #$00
Bank03_L9D5A:  STA $075B,X
Bank03_L9D5D:  STA $075C,X
Bank03_L9D60:  STA $075D,X
Bank03_L9D63:  RTS

Bank03_Rinka_Handler:
Bank03_L9D6C:  LDX #$03
Bank03_L9D6E:  JSR Bank03_L9D75
Bank03_L9D71:  BMI Bank03_L9D87
Bank03_L9D73:  LDX #$00
Bank03_L9D75:  LDA RinkaSpawnerType,X
Bank03_L9D77:  BPL Bank03_L9D87
Bank03_L9D79:  LDA ($00),Y
Bank03_L9D7B:  
	lsr 
	lsr 
	lsr 
	lsr 
Bank03_L9D7E:  STA RinkaSpawnerType,X
Bank03_L9D80:  JSR GetNameTable
Bank03_L9D83:  STA RinkaSpawnerNameTable,X
Bank03_L9D85:  LDA #$FF
Bank03_L9D87:  RTS

Bank03_L9D8F:  .byte $28, $28, $28, $28, $28
Bank03_L9D94:  .byte $00, $0B, $16, $21, $27
Bank03_L9D99:  .byte $00, $01, $02, $FD, $03, $04
Bank03_L9D9F:  .byte $FD, $03, $02, $01, $FF, $00, $07, $06, $FE, $05, $04, $FE, $05, $06, $07, $FF
Bank03_L9DAF:  .byte $02, $03, $FC, $04, $05, $06, $05, $FC, $04, $03, $FF, $02, $03, $FC, $04, $03
Bank03_L9DBF:  .byte $FF, $06, $05, $FC, $04, $05, $FF
Bank03_L9DC6:  .byte $06, $07, $08, $09, $0A, $0B
Bank03_L9DCC:  .byte $0C, $0D, $09

Bank03_L9DCF:  .byte $F7, $00, $09, $09, $0B
Bank03_L9DD4:
	lda MthrBrainStatus
    beq Bank03_Exit
    jsr ChooseRoutine

; Mother Brain Handler Jump Table
Bank03_L9DDB:
    .word Bank03_Exit
    .word Bank03_L9E22
    .word Bank03_L9E36
    .word Bank03_L9E52
    .word Bank03_L9E86
    .word Bank03_L9F02
    .word Bank03_L9F49
    .word Bank03_L9FC0
    .word Bank03_L9F02
    .word Bank03_L9FDA
    .word Bank03_Exit

Bank03_L9DF2:  LDA SamusObjectHi
;Bank03_L9DF5:  EOR $9D
Bank03_L9DF7:  BNE Bank03_Exit
Bank03_L9DF9:  LDA SamusObjectX
Bank03_L9DFC:  SEC 
Bank03_L9DFD:  SBC #$48
Bank03_L9DFF:  CMP #$2F
Bank03_L9E01:  BCS Bank03_Exit
Bank03_L9E03:  LDA SamusObjectY
Bank03_L9E06:  SEC 
Bank03_L9E07:  SBC #$80
Bank03_L9E09:  BPL Bank03_L9E0E
Bank03_L9E0B:  JSR TwosCompliment
Bank03_L9E0E:  CMP #$20
Bank03_L9E10:  BCS Bank03_L9E35
Bank03_L9E12:  LDA #$00
Bank03_L9E14:  STA HealthLoChange
Bank03_L9E16:  LDA #$02
Bank03_L9E18:  STA HealthHiChange
Bank03_L9E1A:  LDA #$38
Bank03_L9E1C:  STA SamusHit
Bank03_L9E1F:  JMP SubtractHealth

Bank03_L9E22:  JSR Bank03_L9DF2
Bank03_L9E25:  JSR Bank03_L9FED
Bank03_L9E28:  JSR Bank03_LA01B
Bank03_L9E2B:  JSR Bank03_LA02E
Bank03_L9E2E:  JSR Bank03_LA041
Bank03_L9E31:  LDA #$00
Bank03_L9E33:  STA $9E
Bank03_Exit:
Bank03_L9E35:  RTS

Bank03_L9E36:  JSR Bank03_L9E43
Bank03_L9E39:  LDA Bank03_L9E41,Y
Bank03_L9E3C:  STA PalDataPending
Bank03_L9E3E:  JMP Bank03_L9E31		; TODO: I believe this would work with BNE

Bank03_L9E41:  .byte $08, $07

Bank03_L9E43:  DEC $9F
Bank03_L9E45:  BNE Bank03_L9E4B
Bank03_L9E47:  LDA #$01
Bank03_L9E49:  STA MthrBrainStatus
Bank03_L9E4B:  LDA $9F

	asr #$02

Bank03_L9E50:  TAY 
Bank03_L9E51:  RTS

Bank03_L9E52:  JSR Bank03_L9E43
Bank03_L9E55:  LDA Bank03_L9E41,Y
Bank03_L9E58:  STA PalDataPending
Bank03_L9E5A:  TYA 
Bank03_L9E5B:  ASL 
Bank03_L9E5C:  ASL 
Bank03_L9E5D:  STA $FC
Bank03_L9E5F:  LDY MthrBrainStatus
Bank03_L9E61:  DEY 
Bank03_L9E62:  BNE Bank03_L9E83
Bank03_L9E64:  STY MotherBrainHits
Bank03_L9E66:  TYA 
Bank03_L9E67:  TAX 
Bank03_L9E68:  TYA 
Bank03_L9E69:  STA $6AF4,X
Bank03_L9E6C:  JSR Bank03_L9EF9
Bank03_L9E6F:  CPX #$C0
Bank03_L9E71:  BNE Bank03_L9E68
Bank03_L9E73:  LDA #$04
Bank03_L9E75:  STA MthrBrainStatus
Bank03_L9E77:  LDA #$28
Bank03_L9E79:  STA $9F
Bank03_L9E7B:  LDA NoiseSFXFlag

Bank03_L9E7E:  ORA #$01
Bank03_L9E80:  STA NoiseSFXFlag
Bank03_L9E83:  JMP Bank03_L9E2E
Bank03_L9E86:  LDA #$10
Bank03_L9E88:  ORA NoiseSFXFlag
Bank03_L9E8B:  STA NoiseSFXFlag
Bank03_L9E8E:  JSR Bank03_LA072
Bank03_L9E91:  INC $9A
Bank03_L9E93:  JSR Bank03_L9E43
Bank03_L9E96:  LDX #$00
Bank03_L9E98:  LDA $6AF4,X
Bank03_L9E9B:  CMP #$05
Bank03_L9E9D:  BNE Bank03_L9EA4
Bank03_L9E9F:  LDA #$00
Bank03_L9EA1:  STA $6AF4,X
Bank03_L9EA4:  JSR Bank03_L9EF9
Bank03_L9EA7:  CMP #$40
Bank03_L9EA9:  BNE Bank03_L9E98
Bank03_L9EAB:  LDA PPUStrIndex
Bank03_L9EAE:  BNE Bank03_L9EB5
Bank03_L9EB0:  LDA Bank03_L9F00,Y		; TODO: This doesn't make sense. Not a table? Maybe?
Bank03_L9EB3:  STA PalDataPending
Bank03_L9EB5:  LDY MthrBrainStatus
Bank03_L9EB7:  DEY 
Bank03_L9EB8:  BNE Bank03_L9ED5
Bank03_L9EBA:  STY $9A
Bank03_L9EBC:  LDA #$04
Bank03_L9EBE:  STA MthrBrainStatus
Bank03_L9EC0:  LDA #$1C
Bank03_L9EC2:  STA $9F
Bank03_L9EC4:  LDY MotherBrainHits
Bank03_L9EC6:  INC MotherBrainHits
Bank03_L9EC8:  CPY #$04
Bank03_L9ECA:  BEQ Bank03_L9ED3
Bank03_L9ECC:  LDX #$00
Bank03_L9ECE:  BCC Bank03_L9ED5
Bank03_L9ED0:  JMP Bank03_L9ED6
Bank03_L9ED3:  LSR $9F
Bank03_L9ED5:  RTS

Bank03_L9ED6:  LDA MusicInitFlag
Bank03_L9ED9:  ORA #$04
Bank03_L9EDB:  STA MusicInitFlag
Bank03_L9EDE:  LDA #$05
Bank03_L9EE0:  STA MthrBrainStatus
Bank03_L9EE2:  LDA #$80
Bank03_L9EE4:  STA MotherBrainHits
Bank03_L9EE6:  RTS

Bank03_L9EE7:  PHA 
Bank03_L9EE8:  AND #$F0
Bank03_L9EEA:  ORA #$07
Bank03_L9EEC:  STA $0400,X
Bank03_L9EEF:  PLA 
Bank03_L9EF0:
	asl 
	asl 
	asl 
	asl 
Bank03_L9EF3:  ORA #$07
Bank03_L9EF5:  STA $0401,X
Bank03_L9EF8:  RTS

Bank03_L9EF9:  TXA 
Bank03_L9EFA:  CLC 
Bank03_L9EFB:  ADC #$10
Bank03_L9EFD:  TAX 
Bank03_L9EFE:  RTS

; TODO: I think this is actually supposed to be a table.
; lda Bank03_L9F00, y is called above
Bank03_L9EFF:  .byte $60
Bank03_L9F00:  ORA #$0A

Bank03_L9F02:  LDA MotherBrainHits
Bank03_L9F04:  BMI Bank03_L9F33
Bank03_L9F06:  CMP #$08
Bank03_L9F08:  BEQ Bank03_L9F36
Bank03_L9F0A:  TAY 
Bank03_L9F0B:  LDA Bank03_L9F41,Y
Bank03_L9F0E:  STA $0503
Bank03_L9F11:  LDA Bank03_L9F39,Y
Bank03_L9F14:  CLC 
Bank03_L9F15:  ADC #$42
Bank03_L9F17:  STA $0508

    lda #$61
    adc #$00
    sta $0509

Bank03_L9F25:  LDA #$00
Bank03_L9F27:  STA PageIndex
Bank03_L9F29:  LDA PPUStrIndex
Bank03_L9F2C:  BNE Bank03_L9F38
Bank03_L9F2E:  JSR DrawTileBlast
Bank03_L9F31:  BCS Bank03_L9F38
Bank03_L9F33:  INC MotherBrainHits
Bank03_L9F35:  RTS

Bank03_L9F36:  INC MthrBrainStatus
Bank03_L9F38:  RTS

Bank03_L9F39:  .byte $00, $40, $08, $48, $80, $C0, $88, $C8
Bank03_L9F41:  .byte $08, $02, $09, $03, $0A, $04, $0B, $05

Bank03_L9F49:  JSR Bank03_L9F69
Bank03_L9F4C:  BCS Bank03_L9F64
Bank03_L9F4E:  LDA #$00
Bank03_L9F50:  STA MthrBrainStatus
Bank03_L9F52:  LDA #$99
Bank03_L9F54:  STA EndTimerLo
Bank03_L9F57:  STA EndTimerHi
Bank03_L9F5A:  LDA #$01
Bank03_L9F5C:  STA EscapeTimerVisible
Bank03_L9F5F:  LDA $9D
Bank03_L9F61:  STA EscapeTimerNameTable
Bank03_L9F64:  RTS 

; Maybe Mother Brain Taking Damage?
Bank03_L9F69: 

	LDA #$00
	STA PageIndex 
	STA AnimDelay + $90

	LDA #$01
	STA $030F + $90
	STA $0307 + $90

	LDA #$03
	STA ObjAction + $90

	; TODO: This is probably always 0 or 1 and should be hard coded when I can prove it
	LDA $9D
	STA ObjectHi + $90	

	LDA #$10
	STA ObjectX + $90
	STA TileAnimFrame + $00	

	LDA #$68
	STA ObjectY + $90

	LDA #$55
	STA AnimResetIndex + $90
	STA AnimIndex + $90

	LDA #$F7
	STA AnimFrame + $90

	LDA #$40
	STA TileWRAMLo + $00

    LDA #$61
    STA TileWRAMHi + $00

	JMP DrawTileBlast

Bank03_L9FC0:  LDA #$10
Bank03_L9FC2:  ORA NoiseSFXFlag
Bank03_L9FC5:  STA NoiseSFXFlag
Bank03_L9FC8:  LDA Timer2
Bank03_L9FCA:  BNE Bank03_L9FD9
Bank03_L9FCC:  LDA #sa_Dead2
Bank03_L9FCE:  STA SamusObjAction
Bank03_L9FD1:  LDA #$0A
Bank03_L9FD3:  STA MthrBrainStatus
Bank03_L9FD5:  LDA #$01
Bank03_L9FD7:  STA PalDataPending
Bank03_L9FD9:  RTS

Bank03_L9FDA:  JSR Bank03_L9F69
Bank03_L9FDD:  BCS Bank03_L9FEC
Bank03_L9FDF:  LDA $9D
Bank03_L9FE1:  STA EscapeTimerNameTable
Bank03_L9FE4:  LDY #$01
Bank03_L9FE6:  STY EscapeTimerVisible
Bank03_L9FE9:  DEY 
Bank03_L9FEA:  STY MthrBrainStatus
Bank03_L9FEC:  RTS

Bank03_L9FED:  LDA $9E
Bank03_L9FEF:  BEQ Bank03_LA01A
Bank03_L9FF1:  LDA MultiSFXFlag
Bank03_L9FF4:  ORA #$02
Bank03_L9FF6:  STA MultiSFXFlag

    lda #$1F
    sec
    isb MotherBrainHits
    ldy #$02
    lda #$10
    bcs Bank03_LA016

Bank03_LA005:  LDX #$00
Bank03_LA007:  LDA #$00
Bank03_LA009:  STA $0500,X
Bank03_LA00C:  JSR Bank03_L9EF9
Bank03_LA00F:  CMP #$D0
Bank03_LA011:  BNE Bank03_LA007
Bank03_LA013:  INY 
Bank03_LA014:  LDA #$80

Bank03_LA016:  STY MthrBrainStatus
Bank03_LA018:  STA $9F
Bank03_LA01A:  RTS

Bank03_LA01B:  DEC $9A
Bank03_LA01D:  BNE Bank03_LA02D
Bank03_LA01F:  LDA RandomNumber1
Bank03_LA021:  AND #$03
Bank03_LA023:  STA $9C
Bank03_LA025:  LDA #$20
Bank03_LA027:  SEC 
Bank03_LA028:  SBC MotherBrainHits
Bank03_LA02A:  LSR 
Bank03_LA02B:  STA $9A
Bank03_LA02D:  RTS

Bank03_LA02E:  DEC $9B
Bank03_LA030:  LDA $9B
Bank03_LA032:  ASL 
Bank03_LA033:  BNE Bank03_LA040
Bank03_LA035:  LDA #$20
Bank03_LA037:  SEC 
Bank03_LA038:  SBC MotherBrainHits
Bank03_LA03A:  ORA #$80
Bank03_LA03C:  EOR $9B
Bank03_LA03E:  STA $9B
Bank03_LA040:  RTS

Bank03_LA041:  LDA #$E0
Bank03_LA043:  STA PageIndex
Bank03_LA045:  LDA $9D
Bank03_LA047:  STA $6BDB
Bank03_LA04A:  LDA #$70
Bank03_LA04C:  STA $04E0
Bank03_LA04F:  LDA #$48
Bank03_LA051:  STA $04E1
Bank03_LA054:  LDY $9C
Bank03_LA056:  LDA Bank03_LA06D,Y
Bank03_LA059:  STA $6BD7
Bank03_LA05C:  JSR SomethingAboutMovement
Bank03_LA05F:  LDA $9B
Bank03_LA061:  BMI Bank03_LA06C
Bank03_LA063:  LDA Bank03_LA06D + $04		; strange
Bank03_LA066:  STA $6BD7
Bank03_LA069:  JSR SomethingAboutMovement
Bank03_LA06C:  RTS

Bank03_LA06D:  .byte $13, $14, $15, $16, $17

; TODO - tables look mangled
Bank03_LA072:  LDY MotherBrainHits
Bank03_LA074:  BEQ Bank03_LA086
Bank03_LA076:  LDA Bank03_LA0C0,Y		; Strange
Bank03_LA079:  CLC 
Bank03_LA07A:  ADC $9A
Bank03_LA07C:  TAY 
Bank03_LA07D:  LDA Bank03_LA0A3,Y
Bank03_LA080:  CMP #$FF
Bank03_LA082:  BNE Bank03_LA087
Bank03_LA084:  DEC $9A
Bank03_LA086:  RTS

Bank03_LA087:  ADC #$44
Bank03_LA089:  STA $0508

    lda #$61
    adc #$00
    sta $0509
	
Bank03_LA099:  LDA #$00
Bank03_LA09B:  STA $0503
Bank03_LA09E:  STA PageIndex
Bank03_LA0A0:  JMP DrawTileBlast

Bank03_LA0A3:  .byte $00, $02, $04, $06, $08, $40, $80, $C0, $48, $88, $C8, $FF, $42, $81, $C1, $27
Bank03_LA0B3:  .byte $FF, $82, $43, $25, $47, $FF, $C2, $C4, $C6, $FF, $84, $45, $86
Bank03_LA0C0:  .byte $FF, $00, $0C, $11, $16, $1A

Bank03_LA0C6:  LDA $71
Bank03_LA0C8:  BEQ Bank03_LA13E

Bank03_LA0CA:  LDX PageIndex
Bank03_LA0CC:  LDA $0300,X
Bank03_LA0CF:  CMP #$0B
Bank03_LA0D1:  BNE Bank03_LA13E
Bank03_LA0D3:  CPY #$98
Bank03_LA0D5:  BNE Bank03_LA103
Bank03_LA0D7:  LDX #$00
Bank03_LA0D9:  LDA $0500,X
Bank03_LA0DC:  BEQ Bank03_LA0E7
Bank03_LA0DE:  JSR Bank03_L9EF9
Bank03_LA0E1:  CMP #$D0
Bank03_LA0E3:  BNE Bank03_LA0D9
Bank03_LA0E5:  BEQ Bank03_LA13E

Bank03_LA0E7:  LDA #$8C
Bank03_LA0E9:  STA $0508,X
Bank03_LA0EC:  LDA $05
Bank03_LA0EE:  STA $0509,X
Bank03_LA0F1:  LDA #$01
Bank03_LA0F3:  STA $0503,X
Bank03_LA0F6:  LDA PageIndex
Bank03_LA0F8:  PHA 
Bank03_LA0F9:  STX PageIndex
Bank03_LA0FB:  JSR DrawTileBlast
Bank03_LA0FE:  PLA 
Bank03_LA0FF:  STA PageIndex
Bank03_LA101:  BNE Bank03_LA13E
Bank03_LA103:  LDA $04
Bank03_LA105:  LSR 
Bank03_LA106:  BCC Bank03_LA10A
Bank03_LA108:  DEC $04
Bank03_LA10A:  LDY #$00
Bank03_LA10C:  LDA ($04),Y
Bank03_LA10E:  LSR 
Bank03_LA10F:  BCS Bank03_LA13E
Bank03_LA111:  CMP #$48
Bank03_LA113:  BCC Bank03_LA13E
Bank03_LA115:  CMP #$4C
Bank03_LA117:  BCS Bank03_LA13E
Bank03_LA119:  LDA $0758,Y
Bank03_LA11C:  BEQ Bank03_LA12E
Bank03_LA11E:  LDA $04
Bank03_LA120:  AND #$9E
Bank03_LA122:  CMP $0759,Y
Bank03_LA125:  BNE Bank03_LA12E
Bank03_LA127:  LDA $05
Bank03_LA129:  CMP $075A,Y
Bank03_LA12C:  BEQ Bank03_LA139

Bank03_LA12E:  TYA 
Bank03_LA12F:  CLC 
Bank03_LA130:  ADC #$08
Bank03_LA132:  TAY 
Bank03_LA133:  CMP #$28
Bank03_LA135:  BNE Bank03_LA119
Bank03_LA137:  BEQ Bank03_LA13E
Bank03_LA139:  LDA #$01
Bank03_LA13B:  STA $075D,Y

Bank03_LA13E:  PLA 
Bank03_LA13F:  PLA 
Bank03_LA140:  CLC 
Bank03_LA141:  RTS

; Jumped from Bank03_L95C0, and that is called from Bank 07
TourianBulletCheckSub:
Bank03_LA142:  TAY 
Bank03_LA143:  LDA UpdtngPrjctl
Bank03_LA145:  BEQ Bank03_LA15C

Bank03_LA147:  LDX PageIndex
Bank03_LA149:  LDA $0300,X
Bank03_LA14C:  CMP #$0B
Bank03_LA14E:  BNE Bank03_LA15C
Bank03_LA150:  CPY #$5E
Bank03_LA152:  BCC Bank03_LA15C
Bank03_LA154:  CPY #$72
Bank03_LA156:  BCS Bank03_LA15C
Bank03_LA158:  LDA #$01
Bank03_LA15A:  STA $9E
Bank03_LA15C:  TYA 

Bank03_LA15D:  RTS

RinkaAreaRoutineHandler:
Bank03_LA15E:  LDY EndTimerHi
Bank03_LA161:  INY 
Bank03_LA162:  BNE Bank03_LA1DA
Bank03_LA164:  LDY #$03
Bank03_LA166:  JSR Bank03_LA16B
Bank03_LA169:  LDY #$00

Bank03_LA16B:  STY PageIndex
Bank03_LA16D:  LDA RinkaSpawnerType,Y
Bank03_LA170:  BMI Bank03_LA15D
Bank03_LA172:  LDA RinkaSpawnerNameTable,Y
Bank03_LA175:  EOR FrameCount
Bank03_LA177:  LSR 
Bank03_LA178:  BCC Bank03_LA15D
Bank03_LA17A:  LDA MthrBrainStatus
Bank03_LA17C:  CMP #$04
Bank03_LA17E:  BCS Bank03_LA15D
Bank03_LA180:  LDA FrameCount
Bank03_LA182:  AND #$06
Bank03_LA184:  BNE Bank03_LA15D
Bank03_LA186:  LDX #$20
Bank03_LA188:  LDA $6AF4,X
Bank03_LA18B:  BEQ Bank03_LA19C
Bank03_LA18D:  LDA $0405,X
Bank03_LA190:  AND #$02
Bank03_LA192:  BEQ Bank03_LA19C
Bank03_LA194:  TXA 
Bank03_LA195:  SEC 
Bank03_LA196:  SBC #$10
Bank03_LA198:  TAX 
Bank03_LA199:  BPL Bank03_LA188
Bank03_LA19B:  RTS

Bank03_LA19C:  LDA #$01
Bank03_LA19E:  STA $6AF4,X
Bank03_LA1A1:  LDA #$04
Bank03_LA1A3:  STA EnDataIndex,X
Bank03_LA1A6:  LDA #$00
Bank03_LA1A8:  STA $040F,X
Bank03_LA1AB:  STA EnHasBeenHit,X
Bank03_LA1AE:  JSR SetEnemyInitialHitpoints
Bank03_LA1B1:  LDA #$F7
Bank03_LA1B3:  STA $6AF7,X

Bank03_LA1B6:  LDY PageIndex
Bank03_LA1B8:  LDA RinkaSpawnerNameTable,Y			; Problems?
Bank03_LA1BB:  STA EnNameTable,X
Bank03_LA1BE:  LDA RinkaSpawnerSequence,Y
Bank03_LA1C1:  ASL 
Bank03_LA1C2:  ORA RinkaSpawnerType,Y
Bank03_LA1C5:  TAY 
Bank03_LA1C6:  LDA Bank03_LA1DB,Y
Bank03_LA1C9:  JSR Bank03_L9EE7
Bank03_LA1CC:  LDX PageIndex
; TOOD: Replace with ISC
Bank03_LA1CE:  INC RinkaSpawnerSequence,X
Bank03_LA1D0:  LDA RinkaSpawnerSequence,X
Bank03_LA1D2:  CMP #$06
Bank03_LA1D4:  BNE Bank03_LA1DA
Bank03_LA1D6:  LDA #$00
Bank03_LA1D8:  STA RinkaSpawnerSequence,X
Bank03_LA1DA:  RTS

Bank03_LA1DB:  .byte $22, $2A, $2A, $BA, $B2, $2A, $C4, $2A, $C8, $BA, $BA, $BA

Bank03_LA1E7:  LDY EndTimerHi
Bank03_LA1EA:  INY 
Bank03_LA1EB:  BEQ Bank03_LA237
Bank03_LA1ED:  LDA EndTimerLo
Bank03_LA1F0:  STA $03
Bank03_LA1F2:  LDA #$01
Bank03_LA1F4:  SEC 
Bank03_LA1F5:  JSR Base10Subtract
Bank03_LA1F8:  STA EndTimerLo
Bank03_LA1FB:  LDA EndTimerHi
Bank03_LA1FE:  STA $03
Bank03_LA200:  LDA #$00
Bank03_LA202:  JSR Base10Subtract
Bank03_LA205:  STA EndTimerHi
Bank03_LA208:  LDA FrameCount
Bank03_LA20A:  AND #$1F
Bank03_LA20C:  BNE Bank03_LA216
Bank03_LA20E:  LDA SQ1SFXFlag
Bank03_LA211:  ORA #$08
Bank03_LA213:  STA SQ1SFXFlag

Bank03_LA216:  LDA EndTimerLo
Bank03_LA219:  ORA EndTimerHi
Bank03_LA21C:  BNE Bank03_LA237
Bank03_LA21E:  DEC EndTimerHi
Bank03_LA221:  STA MotherBrainHits
Bank03_LA223:  LDA #$07
Bank03_LA225:  STA MthrBrainStatus
Bank03_LA227:  LDA NoiseSFXFlag
Bank03_LA22A:  ORA #$01
Bank03_LA22C:  STA NoiseSFXFlag
Bank03_LA22F:  LDA #$0C
Bank03_LA231:  STA Timer2
Bank03_LA233:  LDA #$0B
Bank03_LA235:  STA PalDataPending

Bank03_LA237:  RTS

Bank03_LA238:  LDA EscapeTimerVisible
Bank03_LA23B:  BEQ Bank03_LA28A
Bank03_LA23D:  LDA EscapeTimerNameTable
Bank03_LA240:  STA $6BDB
Bank03_LA243:  LDA #$84
Bank03_LA245:  STA $04E0
Bank03_LA248:  LDA #$64
Bank03_LA24A:  STA $04E1
Bank03_LA24D:  LDA #$1A
Bank03_LA24F:  STA $6BD7
Bank03_LA252:  LDA #$E0
Bank03_LA254:  STA PageIndex
Bank03_LA256:  LDA SpritePagePos
Bank03_LA258:  PHA 
Bank03_LA259:  JSR SomethingAboutMovement
Bank03_LA25C:  PLA 
Bank03_LA25D:  CMP SpritePagePos
Bank03_LA25F:  BEQ Bank03_LA28A
Bank03_LA261:  TAX 
Bank03_LA262:  LDA EndTimerHi
Bank03_LA265:  LSR 
Bank03_LA266:  LSR 
Bank03_LA267:  LSR 
Bank03_LA268:  SEC 
Bank03_LA269:  ROR 
Bank03_LA26A:  AND #$0F
Bank03_LA26C:  ORA #$A0
Bank03_LA26E:  STA $0201,X
Bank03_LA271:  LDA EndTimerHi
Bank03_LA274:  AND #$0F
Bank03_LA276:  ORA #$A0
Bank03_LA278:  STA $0205,X
Bank03_LA27B:  LDA EndTimerLo
Bank03_LA27E:  LSR 
Bank03_LA27F:  LSR 
Bank03_LA280:  LSR 
Bank03_LA281:  SEC 
Bank03_LA282:  ROR 
Bank03_LA283:  AND #$0F
Bank03_LA285:  ORA #$A0
Bank03_LA287:  STA $0209,X
Bank03_LA28A:  RTS

ZeebititeAreaRoutineHandler:
Bank03_LA28B:  LDA #$10
Bank03_LA28D:  STA PageIndex
Bank03_LA28F:  LDX #$20
Bank03_LA291:  JSR Bank03_LA29B
Bank03_LA294:  TXA 
Bank03_LA295:  SEC 
Bank03_LA296:  SBC #$08
Bank03_LA298:  TAX 
Bank03_LA299:  BNE Bank03_LA291

Bank03_LA29B:  LDA $0758,X
Bank03_LA29E:  AND #$0F
Bank03_LA2A0:  CMP #$01
Bank03_LA2A2:  BNE Bank03_LA28A
Bank03_LA2A4:  LDA $075D,X
Bank03_LA2A7:  BEQ Bank03_LA2F2
Bank03_LA2A9:  INC $075B,X
Bank03_LA2AC:  LDA $075B,X
Bank03_LA2AF:  LSR 
Bank03_LA2B0:  BCS Bank03_LA2F2
Bank03_LA2B2:  TAY 
Bank03_LA2B3:  SBC #$03
Bank03_LA2B5:  BNE Bank03_LA2BA
Bank03_LA2B7:  INC $0758,X
Bank03_LA2BA:  LDA Bank03_LA310,Y
Bank03_LA2BD:  STA $0513
Bank03_LA2C0:  LDA $0759,X
Bank03_LA2C3:  STA $0518
Bank03_LA2C6:  LDA $075A,X
Bank03_LA2C9:  STA $0519
Bank03_LA2CC:  LDA PPUStrIndex
Bank03_LA2CF:  BNE Bank03_LA2DA
Bank03_LA2D1:  TXA 
Bank03_LA2D2:  PHA 
Bank03_LA2D3:  JSR DrawTileBlast
Bank03_LA2D6:  PLA 
Bank03_LA2D7:  TAX 
Bank03_LA2D8:  BCC Bank03_LA2EB
Bank03_LA2DA:  LDA $0758,X
Bank03_LA2DD:  AND #$80
Bank03_LA2DF:  ORA #$01
Bank03_LA2E1:  STA $0758,X
Bank03_LA2E4:  STA $075D,X
Bank03_LA2E7:  DEC $075B,X
Bank03_LA2EA:  RTS

Bank03_LA2EB:  LDA #$40
Bank03_LA2ED:  STA $075C,X
Bank03_LA2F0:  BNE Bank03_LA30A
Bank03_LA2F2:  LDY $075B,X
	BEQ Bank03_LA30F
Bank03_LA2F7:  DEC $075C,X
Bank03_LA2FA:  BNE Bank03_LA30A
Bank03_LA2FC:  LDA #$40
Bank03_LA2FE:  STA $075C,X
Bank03_LA301:  DEY 
Bank03_LA302:  TYA 
Bank03_LA303:  STA $075B,X
Bank03_LA306:  LSR 
Bank03_LA307:  TAY 
Bank03_LA308:  BCC Bank03_LA2BA
Bank03_LA30A:  LDA #$00
Bank03_LA30C:  STA $075D,X
Bank03_LA30F:  RTS

Bank03_LA310:  .byte $0C, $0D, $0E, $0F, $07

;Bank03_LA315:  LDY #$05
;Bank03_LA317:
;	LDA #$00
;	STA MetroidDataRam + $08,Y
;Bank03_LA31A:  DEY 
;Bank03_LA31B:  BPL Bank03_LA317
;Bank03_LA31D:  STA MetroidOnSamus
;Bank03_LA31F:  RTS

;Bank03_LA320:  lda Div16Table, X
;Bank03_LA324:  TAY 
;Bank03_LA325:  
;	LDA #$00
;	STA MetroidDataRam + $08,Y
;Bank03_LA328:  STA MetroidOnSamus
;Bank03_LA32A:  RTS

Bank03_LA32B:  .byte $22, $FF, $FF, $FF, $FF

Bank03_LA330:  .byte $32, $FF, $FF, $FF, $FF, $FF, $FF

Bank03_LA337:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $E0, $DE, $ED, $FF, $E8
Bank03_LA347:  .byte $EE 

Bank03_LA348:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $ED, $FF, $DF, $DA, $EC, $ED, $F4
Bank03_LA358:  .byte $FF

Bank03_LA359:  .byte $28, $FF, $FF, $FF, $FF, $ED, $E2, $E6, $DE, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank03_LA369:  .byte $FF

Bank03_LA36A:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank03_LA37A:  .byte $FF

Bank03_LA37B:  .byte $62, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

Bank03_LA388:  .byte $42, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF

Bank03_LA391:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $ED, $E2, $E6, $DE, $FF
Bank03_LA3A1:  .byte $DB

Bank03_LA3A2:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $E8, $E6, $DB, $FF, $EC, $DE, $ED
Bank03_LA3B2:  .byte $FF

Bank03_LA3B3:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank03_LA3C3:  .byte $FF

Bank03_LA3C4:  .byte $28, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
Bank03_LA3D4:  .byte $FF

Bank03_LA3D5:  .byte $42, $90, $91, $90, $91, $90, $91, $90, $91

Bank03_LA3DE:  .byte $42, $92, $93, $92, $93, $92, $93, $92, $93

Bank03_LA3E7:  .byte $42, $94, $95, $94, $95, $94, $95, $94, $95

Bank03_LA3F0:  .byte $42, $96, $97, $96, $97, $96, $97, $96, $97

Bank03_LA3F9:  .byte $62, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0

;------------------------------[ Enemy sprite placement data tables ]--------------------------------

Bank03_LA560:  .byte $FC, $FC

Bank03_LA562:  .byte $80, $80, $81, $81, $82, $82, $83, $83, $84, $84, $85, $85, $F4, $F8, $F4, $00
Bank03_LA572:  .byte $FC, $F8, $FC, $00, $04, $F8, $04, $00

Bank03_LA57A:  .byte $F4, $F4, $F4, $FC, $F4, $04, $FC, $F4, $FC, $FC, $FC, $04, $04, $F4, $04, $FC
Bank03_LA58A:  .byte $04, $04

Bank03_LA58C:  .byte $F1, $FC, $F3, $F3, $FC, $F1

Bank03_LA592:  .byte $F4, $F8, $F4, $00, $FC, $F8, $FC, $00, $04, $F8, $04, $00

Bank03_LA59E:  .byte $FC, $F4, $FC, $FC, $FC, $04

Bank03_LA5A4:  .byte $F8, $F8, $F8, $00, $00, $F8, $00, $00, $F0, $00, $F0, $08, $F8, $08, $F0, $F0
Bank03_LA5B4:  .byte $F0, $F8, $F8, $F0, $00, $F0, $08, $F0, $08, $F8, $00, $08, $08, $00, $08, $08

Bank03_LA5C4:  .byte $F8, $FC, $00, $FC

;Enemy frame drawing data.

Bank03_LA5C8:  .byte $00, $02, $02, $14, $FF

Bank03_LA5CD:  .byte $00, $02, $02, $24, $FF

Bank03_LA5D2:  .byte $00, $00, $00, $04, $FF

Bank03_LA5D7:  .byte $32, $0C, $0C, $C0, $C1, $C2, $D0, $D1, $D2, $E0, $E1, $E2, $FF

Bank03_LA5E4:  .byte $32, $0C, $0C, $C3, $C4, $C5, $D3, $D4, $D5, $E3, $E4, $E5, $FF

Bank03_LA5F1:  .byte $31, $00, $00, $C0, $C2, $D0, $D2, $E0, $E2, $FF

Bank03_LA5FB:  .byte $23, $07, $07, $EA, $FF

Bank03_LA600:  .byte $23, $07, $07, $FE, $EB, $FF

Bank03_LA606:  .byte $23, $07, $07, $FE, $FE, $EC, $FF

Bank03_LA60D:  .byte $A3, $07, $07, $FE, $EB, $FF

Bank03_LA613:  .byte $A3, $07, $07, $EA, $FF

Bank03_LA618:  .byte $E3, $07, $07, $FE, $EB, $FF

Bank03_LA61E:  .byte $63, $07, $07, $FE, $FE, $EC, $FF

Bank03_LA625:  .byte $63, $07, $07, $FE, $EB, $FF

Bank03_LA62B:  .byte $30, $04, $04, $F1, $FF

Bank03_LA630:  .byte $70, $04, $04, $F1, $FF

Bank03_LA635:  .byte $30, $04, $04, $F2, $FF

Bank03_LA63A:  .byte $30, $00, $00, $FD, $03, $F3, $FF

Bank03_LA641:  .byte $0A, $00, $00, $FD, $00, $F4, $FD, $40, $F4, $FD, $80, $F4, $FD, $C0, $F4, $FF

Bank03_LA651:  .byte $24, $08, $14, $FD, $02, $FC, $04, $F0, $D8, $D9, $E8, $E9, $F8, $FF

Bank03_LA65F:  .byte $24, $14, $0C, $FD, $02, $FC, $F4, $F8, $DA, $FE, $C9, $FF

Bank03_LA66B:  .byte $24, $20, $04, $FD, $02, $FC, $EC, $00, $CB, $CC, $DB, $DC, $FF

Bank03_LA678:  .byte $24, $18, $14, $FD, $02, $FC, $F4, $10, $DD, $CE, $FE, $DE, $FE, $DD, $FF

Bank03_LA687:  .byte $24, $08, $0C, $FD, $02, $FC, $0C, $10, $CD, $FF

Bank03_LA691:  .byte $21, $00, $00, $FE, $F5, $F5, $F5, $F5, $F5, $F5, $FF

Bank03_LA69C:  .byte $30, $00, $00, $FD, $03, $ED, $FF

Bank03_LA6A3:  .byte $05, $04, $08, $FD, $00, $00, $00, $00, $FF

Bank03_LA6AC:  .byte $3A, $08, $08, $FD, $03, $EF, $FD, $43, $EF, $FD, $83, $EF, $FD, $C3, $EF, $FF

Bank03_LA6BC:  .byte $3A, $08, $08, $FD, $03, $DF, $FD, $43, $DF, $FD, $83, $DF, $FD, $C3, $DF, $FF

Bank03_LA6CC:  .byte $2A, $08, $08, $FD, $03, $CF, $FD, $43, $CF, $FD, $83, $CF, $FD, $C3, $CF, $FF

Bank03_LA6DC:  .byte $01, $00, $00, $FF

Bank03_LA6E0:  .byte $0A, $00, $00, $75, $FD, $60, $75, $FD, $A0, $75, $FD, $E0, $75, $FF

Bank03_LA6EE:  .byte $0A, $00, $00, $FE, $FE, $FE, $FE, $3D, $3E, $4E, $FD, $60, $3E, $3D, $4E, $FD
Bank03_LA6FE:  .byte $E0, $4E, $3E, $3D, $FD, $A0, $4E, $3D, $3E, $FF

Bank03_LA708:  .byte $0C, $08, $04, $14, $24, $FF

Bank03_LA70E:  .byte $00, $04, $04, $8A, $FF

Bank03_LA713:  .byte $00, $04, $04, $8A, $FF

;-----------------------------------------[ Palette data ]-------------------------------------------

_Palette00:
Bank03_LA718:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA719:  .byte $00           ;Lower byte of PPU palette adress.
Bank03_LA71A:  .byte $20           ;Palette data length.
;The following values are written to the background palette:
Bank03_LA71B:  .byte $0F, $20, $16, $00, $0F, $20, $11, $00, $0F, $16, $20, $00, $0F, $20, $10, $00
;The following values are written to the sprite palette:
Bank03_LA72B:  .byte $0F, $16, $19, $27, $0F, $12, $30, $21, $0F, $27, $16, $30, $0F, $16, $2A, $37

Bank03_LA73B:  .byte $00           ;End Palette00 info.

_Palette01:
Bank03_LA73C:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA73D:  .byte $12           ;Lower byte of PPU palette adress.
Bank03_LA73E:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank03_LA73F:  .byte $19, $27

Bank03_LA741:  .byte $00           ;End Palette01 info.

_Palette03:
Bank03_LA742:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA743:  .byte $12           ;Lower byte of PPU palette adress.
Bank03_LA744:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank03_LA745:  .byte $2C, $27

Bank03_LA747:  .byte $00           ;End Palette03 info.

_Palette02:
Bank03_LA748:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA749:  .byte $12           ;Lower byte of PPU palette adress.
Bank03_LA74A:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank03_LA74B:  .byte $19, $35

Bank03_LA74D:  .byte $00           ;End Palette02 info.

_Palette04:
Bank03_LA74E:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA74F:  .byte $12           ;Lower byte of PPU palette adress.
Bank03_LA750:  .byte $02           ;Palette data length.
;The following values are written to the sprite palette:
Bank03_LA751:  .byte $2C, $24

Bank03_LA753:  .byte $00           ;End Palette04 info.

_Palette05:
Bank03_LA754:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA755:  .byte $0A           ;Lower byte of PPU palette adress.
Bank03_LA756:  .byte $01           ;Palette data length.
;The following values are written to the background palette:
Bank03_LA757:  .byte $27

Bank03_LA758:  .byte $00           ;End Palette05 info.

_Palette06:
Bank03_LA759:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA75A:  .byte $0A           ;Lower byte of PPU palette adress.
Bank03_LA75B:  .byte $01           ;Palette data length.
;The following values are written to the background palette:
Bank03_LA75C:  .byte $20

Bank03_LA75D:  .byte $00           ;End Palette06 info.

_Palette07:
Bank03_LA75E:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA75F:  .byte $00           ;Lower byte of PPU palette adress.
Bank03_LA760:  .byte $11           ;Palette data length.
;The following values are written to the background palette:
Bank03_LA761:  .byte $0F, $20, $16, $00, $0F, $20, $11, $00, $0F, $20, $16, $00, $0F, $20, $10, $00
Bank03_LA771:  .byte $0F

Bank03_LA772:  .byte $00           ;End Palette07 info.

_Palette08:
Bank03_LA773:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA774:  .byte $00           ;Lower byte of PPU palette adress.
Bank03_LA775:  .byte $11           ;Palette data length.
;The following values are written to the background palette:
Bank03_LA776:  .byte $20, $02, $16, $00, $20, $02, $11, $00, $20, $02, $16, $00, $20, $02, $10, $00
Bank03_LA786:  .byte $20

Bank03_LA787:  .byte $00           ;End Palette08 info.

_Palette09:
Bank03_LA788:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA789:  .byte $00           ;Lower byte of PPU palette adress.
Bank03_LA78A:  .byte $60           ;Lower byte of PPU palette adress.
Bank03_LA78B:  .byte $20           ;Repeat bit set. Fill sprite and background palette with #$20.

Bank03_LA78C:  .byte $00           ;End Palette09 info.

_Palette0A:
Bank03_LA78D:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA78E:  .byte $11           ;Lower byte of PPU palette adress.
Bank03_LA78F:  .byte $03
;The following values are written to the sprite palette:
Bank03_LA790:  .byte $04, $09, $07

Bank03_LA793:  .byte $00           ;End Palette0A info.

_Palette0B:
Bank03_LA794:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA795:  .byte $11           ;Lower byte of PPU palette adress.
Bank03_LA796:  .byte $03           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA797:  .byte $05, $09, $17

Bank03_LA79A:  .byte $00           ;End Palette0B info.

_Palette0C:
Bank03_LA79B:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA79C:  .byte $11           ;Lower byte of PPU palette adress.
Bank03_LA79D:  .byte $03           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA79E:  .byte $06, $0A, $26

Bank03_LA7A1:  .byte $00           ;End Palette0C info.

_Palette0D:
Bank03_LA7A2:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7A3:  .byte $11           ;Lower byte of PPU palette adress.
Bank03_LA7A4:  .byte $03           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA7A5:  .byte $16, $19, $27

Bank03_LA7A8:  .byte $00           ;End Palette0D info.

_Palette0E:
Bank03_LA7A9:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7AA:  .byte $00           ;Lower byte of PPU palette adress.
Bank03_LA7AB:  .byte $04           ;Lower byte of PPU palette adress.
;The following values are written to the background palette:
Bank03_LA7AC:  .byte $0F, $30, $30, $21

Bank03_LA7B0:  .byte $00           ;End Palette0E info.

_Palette0F:
Bank03_LA7B1:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7B2:  .byte $10           ;Lower byte of PPU palette adress.
Bank03_LA7B3:  .byte $04           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA7B4:  .byte $0F, $15, $34, $17

Bank03_LA7B8:  .byte $00           ;End Palette0F info.

_Palette10:
Bank03_LA7B9:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7BA:  .byte $10           ;Lower byte of PPU palette adress.
Bank03_LA7BB:  .byte $04           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA7BC:  .byte $0F, $15, $34, $19

Bank03_LA7C0:  .byte $00           ;End Palette10 info.

_Palette11:
Bank03_LA7C1:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7C2:  .byte $10           ;Lower byte of PPU palette adress.
Bank03_LA7C3:  .byte $04           ;Lower byte of PPU palette adress.
;The following values are written to the sprite palette:
Bank03_LA7C4:  .byte $0F, $15, $34, $28

Bank03_LA7C8:  .byte $00           ;End Palette11 info.

_Palette12:
Bank03_LA7C9:  .byte $3F           ;Upper byte of PPU palette adress.
Bank03_LA7CA:  .byte $10           ;Lower byte of PPU palette adress.
Bank03_LA7CB:  .byte $04           ;Palette data length.
;The following values are written to the sprite palette:
Bank03_LA7CC:  .byte $0F, $15, $34, $29

Bank03_LA7D0:  .byte $00           ;End Palette12 info.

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

Bank03_LA83B:  .byte $03
Bank03_LA83C:  .word Bank03_LA843
Bank03_LA83E:  .byte $01, $FF

	.byte $04, $8F	;Elevator to end.
	.byte $00 

Bank03_LA843:  .byte $04
Bank03_LA844:  .word Bank03_LA84B
Bank03_LA846:  .byte $03, $FF

	.byte $04, $83	;Elevator to Brinstar.
	.byte $00

Bank03_LA84B:  .byte $07
Bank03_LA84C:  .word Bank03_LA85B
Bank03_LA84E:  .byte $04, $04

	.byte $08	;Rinkas 0 
	.byte $00

Bank03_LA851:  .byte $09, $FF

	.byte $08	;Rinkas 0 
	.byte $00

Bank03_LA85B:  .byte $08
Bank03_LA85C:  .word Bank03_LA862
Bank03_LA85E:  .byte $0A, $FF

	.byte $18	;Rinkas 1
	.byte $00

Bank03_LA862:  .byte $09
Bank03_LA863:  .word Bank03_LA869
Bank03_LA865:  .byte $0A, $FF

	.byte $08	;Rinkas 0
	.byte $00

Bank03_LA869:  .byte $0A
Bank03_LA86A:  .word Bank03_LA870
Bank03_LA86C:  .byte $0A, $FF

	.byte $18	;Rinkas 1
	.byte $00

Bank03_LA870:  .byte $0B
Bank03_LA871:  .word $FFFF
Bank03_LA873:  .byte $02, $0B

	.byte $06 			; Mother Brain
	.byte $18 			; Rinkas 1
	.byte $05, $49 		; Cannon 0
	.byte $15, $4B 		; Cannon 1
	.byte $25, $3E		; Cannon 2
	.byte $00

Bank03_LA87F:  .byte $03, $10

	.byte $08			; Rinkas 0 
	.byte $05, $41 		; Cannon 0
	.byte $15, $43 		; Cannon 1
	.byte $25, $36 		; Cannon 2
	.byte $05, $49 		; Cannon 0	(Again?)
	.byte $15, $4B 		; Cannon 1  (Again?)
	.byte $35, $3E 		; Cannon 3
	.byte $00

Bank03_LA891:  .byte $04, $FF

	.byte $08			; Rinkas 0 
	.byte $05, $41 		; Cannon 0
	.byte $15, $43		; Cannon 1 
	.byte $25, $36		; Cannon 2 
	.byte $05, $49		; Cannon 0 (Again?)
	.byte $15, $4B		; Cannon 1 (Again?)
	.byte $35, $3E		; Cannon 3 
	.byte $00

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

;Room #$00 (Unused)
Bank03_LA8AF:

;Room #$01
Bank03_LA8BD:
	.byte $AA
	.word Bank03_Room_01_Top
	.word FFLabel
	.word Bank03_Room_01_Bottom
	.byte $FF

Bank03_Room_01_Top:
	.byte $07, $02
	.byte $47, $02
	.byte $FF

Bank03_Room_01_Bottom:
	.byte $87, $02
	.byte $C7, $02
	.byte $FF

;Room #$02
Bank03_LA8C5:
	.byte $FF
	.word Bank03_Room_02_Left
	.word Bank03_Room_02_Right
	.word FFLabel
	.byte $FF

Bank03_Room_02_Left:
	.byte $00, $0C		; HallCeiling
	.byte $12, $2C		; HallwayColumn
	.byte $C2, $13		; Room02LeftBase
	.byte $15, $0E		; HallCeilingBracket
	.byte $41, $08		; HallFixture
	.byte $E0, $0A		; Floor
	.byte $FD
	.byte $14			; Zeebitite
	.byte $FF

Bank03_Room_02_Right:
	.byte $08, $09		; Room02RightCeiling
	.byte $1A, $0B		; Room02RightColumn
	.byte $1D, $0F		; Room02RightBracket
	.byte $49, $08		; HallFixture
	.byte $4F, $04		; Room02RightWall
	.byte $C8, $2D		; HallRightFloor
	.byte $FD
	.byte $02, $A3		; Door
	.byte $04			; Zeebitite
	.byte $FF

;Room #$03
Bank03_LA8FA:
	.byte $C3
	.word Bank03_Room_03_Left
	.word Bank03_Room_03_Right
	.word FFLabel
	.byte $FF

Bank03_Room_03_Left:
	.byte $00, $0C		; HallCeiling
	.byte $12, $2C		; HallwayColumn
	.byte $C2, $10		; Room03LeftBase
	.byte $15, $0E		; HallCeilingBracket
	.byte $41, $08		; HallFixture
	.byte $D0, $0D		; Room03LeftFloor
	.byte $FD
	.byte $34
	.byte $FF

Bank03_Room_03_Right:
	.byte $08, $0C		; HallCeiling
	.byte $1A, $2C		; HallwayColumn
	.byte $1D, $0E		; HallCeilingBracket
	.byte $49, $08		; HallFixture
	.byte $C8, $2D		; HallRightFloor
	.byte $FD
	.byte $24
	.byte $FF

;Room #$04
Bank03_LA929:
	.byte $FF
	.word Bank03_Room_04_Left
	.word Bank03_Room_04_Right
	.word FFLabel
	.byte $FF

Bank03_Room_04_Left:
	.byte $00, $07		; MotherBrainLeft
	.byte $FF

Bank03_Room_04_Right:
	.byte $08, $2E		; MotherBrainCeiling
	.byte $2A, $11		; MotherBrainColumn
	.byte $49, $08		; HallFixture
	.byte $C8, $2F		; MotherBrainFloor
	.byte $FD
	.byte $44
	.byte $FF

;Room #$05
Bank03_LA95E:
	.byte $FF
	.word Bank03_Room_05_Left
	.word Bank03_Room_05_Right
	.word FFLabel
	.byte $FF

Bank03_Room_05_Left:
	.byte $00, $14
	.byte $50, $2B
	.byte $80, $14
	.byte $D0, $2A
	.byte $FD
	.byte $02, $B3
	.byte $FF

Bank03_Room_05_Right:
	.byte $08, $14
	.byte $88, $14
	.byte $D8, $2A
	.byte $FF

;Room #$06
Bank03_LA975:
	.byte $FF
	.word Bank03_Room_06_Left
	.word Bank03_Room_06_Right
	.word FFLabel
	.byte $FF

Bank03_Room_06_Left:
	.byte $00, $14
	.byte $95, $14
	.byte $D0, $2A
	.byte $FD
	.byte $01, $01, $45			; Enemy
	.byte $21, $01, $B3			; Enemy
	.byte $FF

Bank03_Room_06_Right:
	.byte $08, $14
	.byte $95, $14
	.byte $D8, $2A
	.byte $FD
	.byte $11, $00, $89			; Enemy
	.byte $FF

;Room #$07
Bank03_LA990:
	.byte $FF
	.word Bank03_Room_07_Left
	.word Bank03_Room_07_Right
	.word FFLabel
	.byte $FF

Bank03_Room_07_Left:
	.byte $00, $16
	.byte $30, $15
	.byte $D0, $15
	.byte $FD
	.byte $41, $00, $B5			; Enemy
	.byte $FF

Bank03_Room_07_Right:
	.byte $08, $16
	.byte $38, $15
	.byte $D8, $15
	.byte $FD
	.byte $31, $01, $69			; Enemy
	.byte $FF

;Room #$08
Bank03_LA9AB:
	.byte $FF
	.word Bank03_Room_08_Left
	.word Bank03_Room_08_Right
	.word FFLabel
	.byte $FF

Bank03_Room_08_Left:
	.byte $00, $16
	.byte $30, $15
	.byte $D0, $27
	.byte $D4, $29
	.byte $D7, $27
	.byte $FD
	.byte $01, $01, $45			; Enemy
	.byte $21, $01, $D4			; Enemy
	.byte $FF

Bank03_Room_08_Right:
	.byte $08, $16
	.byte $38, $15
	.byte $D7, $27
	.byte $DB, $29
	.byte $DC, $27
	.byte $FD
	.byte $11, $00, $89			; Enemy
	.byte $FF

;Room #$09
Bank03_LA9CF:
	.byte $FF
	.word Bank03_Room_09_Left
	.word Bank03_Room_09_Right
	.word FFLabel
	.byte $FF

Bank03_Room_09_Left:
	.byte $00, $16
	.byte $30, $15
	.byte $D0, $00
	.byte $D2, $27
	.byte $FF

Bank03_Room_09_Right:
	.byte $08, $16
	.byte $38, $15
	.byte $5F, $03
	.byte $8C, $17
	.byte $B8, $17
	.byte $CC, $27
	.byte $EC, $28
	.byte $FD
	.byte $02, $A0				; Door
	.byte $FF

;Room #$0A
Bank03_LA9F2:
	.byte $FF
	.word Bank03_Room_0A_Top_Left
	.word Bank03_Room_0A_Top_Right
	.word Bank03_Room_0A_Bottom_Left

Bank03_Room_0A_Bottom_Right:
	.byte $88, $18
	.byte $8F, $20
	.byte $B8, $18
	.byte $FF

Bank03_Room_0A_Top_Left:
	.byte $00, $20
	.byte $01, $1A
	.byte $04, $1B
	.byte $34, $12
	.byte $50, $03
	.byte $FD
	.byte $02, $B0				; Door
	.byte $FF

Bank03_Room_0A_Top_Right:
	.byte $09, $12
	.byte $0E, $1A
	.byte $0F, $19
	.byte $4B, $1B
	.byte $5E, $1A
	.byte $FD
	.byte $41, $00, $48			; Enemy
	.byte $51, $01, $6A			; Enemy
	.byte $FF

Bank03_Room_0A_Bottom_Left:
	.byte $80, $20
	.byte $81, $1A
	.byte $82, $1B
	.byte $B1, $18
	.byte $FD
	.byte $31, $01, $A5			; Enemy
	.byte $FF

;Room #$0B
Bank03_LAA33:
	.byte $FF
	.word Bank03_Room_0B_Top
	.word FFLabel
	.word Bank03_Room_0B_Bottom
	.byte $FF

Bank03_Room_0B_Top:
	.byte $00, $19
	.byte $01, $1A
	.byte $09, $12
	.byte $0E, $1A
	.byte $0F, $19
	.byte $23, $12
	.byte $4B, $12
	.byte $51, $1A
	.byte $5E, $1A
	.byte $66, $1B
	.byte $FD
	.byte $01, $01, $45			; Enemy
	.byte $FF

Bank03_Room_0B_Bottom:
	.byte $51, $1A
	.byte $5E, $1A
	.byte $80, $20
	.byte $8F, $20
	.byte $82, $12
	.byte $98, $12
	.byte $A1, $1A
	.byte $AE, $1A
	.byte $CB, $1B
	.byte $D5, $12
	.byte $FD
	.byte $11, $00, $89         ; Enemy
	.byte $21, $01, $D4			; Enemy
	.byte $FF

;Room #$0C
Bank03_LAA75:
	.byte $FF
	.word Bank03_Room_0C_Top
	.word FFLabel
	.word Bank03_Room_0C_Bottom
	.byte $FF

Bank03_Room_0C_Top:
	.byte $00, $19
	.byte $01, $1A
	.byte $02, $1E
	.byte $0E, $1A
	.byte $0F, $19
	.byte $36, $1E
	.byte $3E, $1C
	.byte $51, $1A
	.byte $5E, $1A
	.byte $71, $1C
	.byte $72, $1E
	.byte $FD
	.byte $01, $01, $45			; Enemy
	.byte $FF

Bank03_Room_0C_Bottom:
	.byte $71, $1A
	.byte $80, $20
	.byte $8F, $20
	.byte $A1, $1A
	.byte $AE, $1A
	.byte $A6, $1E
	.byte $FD
	.byte $51, $00, $CB			; Enemy
	.byte $FF

;Room #$0D
Bank03_LAAAE:
	.byte $FF
	.word Bank03_Room_0D_Top_Left
	.word Bank03_Room_0D_Top_Right
	.word Bank03_Room_0D_Bottom_Left

Bank03_Room_0D_Bottom_Right:
	.byte $82, $1E
	.byte $8F, $20
	.byte $B6, $1E
	.byte $AE, $1A
	.byte $BE, $1C
	.byte $FF

Bank03_Room_0D_Top_Left:
	.byte $00, $20
	.byte $01, $18
	.byte $11, $18
	.byte $50, $03
	.byte $FD
	.byte $02, $B0				; Door
	.byte $FF

Bank03_Room_0D_Top_Right:
	.byte $08, $18
	.byte $0F, $19
	.byte $18, $18
	.byte $5E, $1A
	.byte $FF

Bank03_Room_0D_Bottom_Left:
	.byte $80, $20
	.byte $81, $1A
	.byte $82, $1E
	.byte $B6, $1E
	.byte $D1, $26
	.byte $FF

;Room #$0E
Bank03_LAAE3:
	.byte $FF
	.word Bank03_Room_0E_Top
	.word FFLabel
	.word Bank03_Room_0E_Bottom
	.byte $FF

Bank03_Room_0E_Top:
	.byte $00, $19
	.byte $08, $18
	.byte $01, $18
	.byte $0F, $19
	.byte $41, $1A
	.byte $4E, $1A
	.byte $FF

Bank03_Room_0E_Bottom:
	.byte $80, $20
	.byte $86, $1D
	.byte $8F, $20
	.byte $91, $1A
	.byte $9E, $1A
	.byte $BB, $1B
	.byte $C3, $1B
	.byte $E1, $1C
	.byte $EE, $1C
	.byte $FF

;Room #$0F
Bank03_LAB12:
	.byte $FF
	.word Bank03_Room_0F_Top_Left
	.word Bank03_Room_0F_Top_Right
	.word Bank03_Room_0F_Bottom_Left

Bank03_Room_0F_Bottom_Right:
	.byte $8B, $12
	.byte $8E, $1A
	.byte $8F, $20
	.byte $B8, $18
	.byte $FF

Bank03_Room_0F_Top_Left:
	.byte $00, $19
	.byte $01, $1A
	.byte $12, $12
    .byte $51, $1C 
    .byte $61, $30 
	.byte $55, $1B
	.byte $FF

Bank03_Room_0F_Top_Right:
	.byte $0E, $1A
	.byte $0F, $19
	.byte $28, $12
	.byte $4C, $1B
	.byte $5F, $03
	.byte $FD
	.byte $02, $A2				; 10 missile door
	.byte $FF

Bank03_Room_0F_Bottom_Left:
	.byte $80, $20
	.byte $81, $30 
	.byte $83, $1B
	.byte $A1, $1A
	.byte $B1, $18
	.byte $FF

;Room #$10
Bank03_LAB4A:
	.byte $FF
	.word Bank03_Room_10_Top_Left
	.word Bank03_Room_10_Top_Right
	.word Bank03_Room_10_Bottom_Left

Bank03_Room_10_Bottom_Right:
	.byte $5E, $1A
	.byte $8A, $05
	.byte $8F, $20
	.byte $AE, $1A
	.byte $CA, $05
	.byte $FF

Bank03_Room_10_Top_Left:
	.byte $00, $19
	.byte $01, $1A
	.byte $51, $1A
	.byte $FF

Bank03_Room_10_Top_Right:
	.byte $0E, $1A
	.byte $0F, $19
	.byte $1A, $05
	.byte $4D, $05
	.byte $5E, $1A
	.byte $FF

Bank03_Room_10_Bottom_Left:
	.byte $51, $1A
	.byte $80, $20
	.byte $95, $05
	.byte $A1, $1A
	.byte $E7, $05
	.byte $FF

; TODO
; Might be able to clean up the default and override attributes
; Only do this if speed or size is an issue here.
; This is likely not important

;Room #$11
Bank03_LAB7C:
	.byte $55
	.word Bank03_Room_11_Left
	.word Bank03_Room_11_Right
	.word FFLabel
	.byte $FF

Bank03_Room_11_Left:
	.byte $00, $20
	.byte $01, $25
	.byte $11, $1E
	.byte $50, $03
	.byte $80, $20
	.byte $81, $22
	.byte $A1, $1E
	.byte $D1, $22
	.byte $FD
	.byte $02, $B2				; Door
	.byte $FF

Bank03_Room_11_Right:
	.byte $08, $32
	.byte $88, $23
	.byte $D9, $22
	.byte $FF

;Room #$12
Bank03_LABA5:
	.byte $F5
	.word Bank03_Room_12_Left
	.word Bank03_Room_12_Right
	.word FFLabel
	.byte $FF

Bank03_Room_12_Left:
	.byte $00, $25
	.byte $17, $1E
	.byte $87, $1F
	.byte $A7, $21
	.byte $C5, $1F
	.byte $D0, $1F
	.byte $D7, $1F
	.byte $FF

Bank03_Room_12_Right:
	.byte $08, $1F
	.byte $0F, $20
	.byte $17, $1E
	.byte $5F, $03
	.byte $87, $1F
	.byte $8F, $20
	.byte $C5, $1F
	.byte $D7, $1F
	.byte $FD
	.byte $02, $A0				; Door
	.byte $FF

;Room #$13
Bank03_LABCE:
	.byte $55
	.word Bank03_Room_13_Left
	.word Bank03_Room_13_Right
	.word FFLabel
	.byte $FF

Bank03_Room_13_Left:
	.byte $00, $25
	.byte $D0, $00
	.byte $D3, $31
	.byte $FD
	.byte $01, $01, $45			; Enemy
	.byte $FF

Bank03_Room_13_Right:
	.byte $08, $25
	.byte $D8, $00
	.byte $DC, $24
	.byte $FD
	.byte $11, $00, $89			; Enemy
	.byte $FF

;Room #$14
Bank03_LABEF:
	.byte $7E
	.word Bank03_Room_14_Left
	.word Bank03_Room_14_Right
	.word FFLabel
	.byte $FF

Bank03_Room_14_Left:
	.byte $00, $25
	.byte $94, $06
	.byte $D0, $1F
	.byte $D3, $00
	.byte $FD
	.byte $21, $00, $47			; Enemy
	.byte $FF

Bank03_Room_14_Right:
	.byte $08, $25
	.byte $98, $06
	.byte $9C, $06
	.byte $D8, $00
	.byte $FD
	.byte $31, $01, $6A			; Enemy
	.byte $FF

;Room #$15
Bank03_Room_15:		; Clone of Room $0F except the door
	.byte $FF
	.word Bank03_Room_0F_Top_Left		; Ptr to Room $0F Quad
	.word Bank03_Room_15_Top_Right 
	.word Bank03_Room_0F_Bottom_Left	; Ptr to Room $0F Quad

Bank03_Room_15_Bottom_Right:
	.byte $8B, $12
	.byte $8E, $1A
	.byte $8F, $20
	.byte $B8, $18
	.byte $FF

Bank03_Room_15_Top_Right:
	.byte $0E, $1A
	.byte $0F, $19
	.byte $28, $12
	.byte $4C, $1B
	.byte $5F, $03
	.byte $FD
	.byte $02, $A3			; Unbreakable Door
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
Bank03_LAC29:  
	.byte $48, $0A
	.byte $48, $02
	.byte $01, $1C
	.byte $48, $03
	.byte $48, $0A
	.byte $FF

;Structure #$02
Bank03_LAC50:  
	.byte $02, $04, $05
	.byte $02, $04, $05
	.byte $02, $04, $05
	.byte $02, $04, $05
	.byte $FF

;Structure #$03
Bank03_LAC69:  
	.byte $01, $08
	.byte $01, $08
	.byte $01, $08
	.byte $FF

;Structure #$05
Bank03_LAC77:  
	.byte $01, $13 
	.byte $FF

;Structure #$06
Bank03_LAC7A:  
	.byte $03, $1D, $17, $1E
	.byte $03, $21, $1C, $21
	.byte $03, $21, $1C, $21
	.byte $03, $1F, $17, $20
	.byte $FF

;Structure #$0A
Bank03_LACC6:  
	.byte $48, $0B
	.byte $FF

;Structure #$0D
Bank03_LAD26:
	.byte $42, $01 
	.byte $42, $00
	.byte $FF

;Structure #$12
Bank03_LAD61:
	.byte $03, $19, $1B, $1A
	.byte $FF

;Structure #$14
Bank03_LAD6B:  
	.byte $08, $1D, $22, $17, $0D, $1E, $0D, $17, $0D
	.byte $08, $0D, $22, $17, $20, $21, $14, $0D, $11
	.byte $08, $21, $1D, $22, $17, $20, $10, $10, $21
	.byte $08, $21, $1F, $17, $0D, $22, $0D, $1E, $11
	.byte $08, $0D, $14, $10, $1F, $22, $22, $20, $11
	.byte $FF


;Structure #$15
Bank03_LAD99: 
	.byte $08, $17, $17, $0D, $17, $17, $0D, $17, $17
	.byte $08, $0D, $17, $17, $17, $17, $17, $17, $0D
	.byte $FF

;Structure #$16
Bank03_LADAC: 
	.byte $08, $18, $1D, $17, $1E, $1D, $17, $17, $1E
	.byte $08, $18, $21, $1C, $21, $21, $1C, $1C, $21
	.byte $08, $0D, $20, $1C, $1F, $20, $1C, $1C, $1F
	.byte $FF

;Structure #$17
Bank03_LADC8: 
	.byte $44, $0D
	.byte $44, $18
	.byte $44, $18
	.byte $44, $18
	.byte $FF

;Structure #$18
Bank03_LADDD:
	.byte $47, $0A
	.byte $07, $0D, $17, $17, $17, $17, $17, $0D
	.byte $07, $18, $0A, $10, $0A, $0A, $10, $18
	.byte $07, $0D, $17, $17, $17, $17, $17, $0D
	.byte $FF

;Structure #$19
Bank03_LADFE:  
	.byte $01, $0A
Bank03_Struct_20:
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $01, $0A
	.byte $FF

;Structure #$1A
Bank03_LAE0F:
	.byte $01, $0D
	.byte $01, $18
	.byte $01, $18
Bank03_Struct_30:
    .byte $01, $18
    .byte $01, $18
    .byte $FF

;Structure #$1B
Bank03_LAE1A:
	.byte $02, $19, $1A
	.byte $FF

;Structure #$1C
Bank03_LAE1E:
	.byte $01, $0D
	.byte $FF

;Structure #$1D
Bank03_LAE21:
	.byte $04, $14, $1C, $1C, $14
	.byte $44, $0A
	.byte $FF

;Structure #$25		($1F + $1E combo is super common)
Bank03_Struct_25:
	.byte $48, $0E

;Structure #$1E
Bank03_LAE2C:
	.byte $08, $0D, $22, $22, $22, $22, $22, $22, $0D
	.byte $FF

;Structure #$1F
Bank03_LAE36:
	.byte $48, $0E
	.byte $08, $0E, $10, $0E, $0E, $10, $10, $0E, $10
	.byte $FF

Bank03_HallwayColumn:
    .byte $01, $21
    .byte $01, $0C
    .byte $01, $21
    .byte $02, $0D, $14
    .byte $01, $15
    .byte $01, $34
    .byte $01, $34
    .byte $06, $16, $1C, $1C, $19, $1B, $1A
    .byte $01, $21
    .byte $01, $21
    .byte $01, $0C
    .byte $FF

Bank03_Room02RightColumn:
    .byte $01, $21
    .byte $01, $0C
    .byte $01, $21
    .byte $02, $0D, $14
    .byte $01, $15
    .byte $01, $34
    .byte $01, $34
    .byte $05, $16, $1C, $1C, $19, $1B
    .byte $01, $21
    .byte $01, $21
    .byte $01, $0C
    .byte $FF

Bank03_MotherBrainColumn:
    .byte $06, $0C, $1C, $1C, $1F, $0D, $20
    .byte $05, $21, $1C, $1C, $1C, $14
    .byte $02, $0D, $14
    .byte $01, $15
    .byte $01, $34
    .byte $01, $34
    .byte $06, $16, $1C, $1C, $19, $1B, $1A
    .byte $01, $21
    .byte $01, $21
    .byte $01, $0C
    .byte $03, $21, $0D, $0D
    .byte $FF

Bank03_MotherBrainCeiling:
    .byte $08, $22, $22, $0D, $22, $22, $1E, $0D, $1D
    .byte $08, $1C, $1C, $21, $1C, $1C, $21, $1C, $21
    .byte $FF

Bank03_Room02LeftBase:
    .byte $03, $21, $1C, $0C
    .byte $06, $0D, $22, $22, $22, $22, $22
    .byte $FF

Bank03_HallCeilingBracket:
    .byte $03, $21, $1C, $21
    .byte $03, $1F, $0D, $20
    .byte $02, $1C, $14
    .byte $FF

Bank03_HallFixture:
    .byte $01, $14
    .byte $FF

Bank03_Room02RightCeiling:
    .byte $08, $22, $22, $0D, $22, $22, $1E, $1C, $0B
    .byte $FF

Bank03_Room02RightBracket:
    .byte $03, $21, $1C, $0B
    .byte $03, $1F, $0D, $0B
    .byte $03, $1C, $14, $0B
    .byte $FF

Bank03_Room02RightWall:
    .byte $01, $0B
    .byte $01, $09
    .byte $01, $09
    .byte $01, $09
    .byte $01, $0B
    .byte $01, $0B
    .byte $01, $0B
    .byte $01, $0B
    .byte $01, $0B
    .byte $FF

Bank03_HallRightFloor:
    .byte $03, $0C, $1C, $21
    .byte $08, $22, $22, $0D, $0B, $0B, $0B, $0B, $0B
    .byte $48, $0B
    .byte $FF

Bank03_Room03LeftBase:
    .byte $03, $21, $1C, $0C
    .byte $FF

Bank03_Room03LeftFloor:
    .byte $08, $01, $01, $0D, $22, $22, $22, $22, $22
    .byte $08, $00, $00, $0B, $0B, $0B, $0B, $0B, $0B
    .byte $FF

; EXTRA Structures

;Structure #$21		(Based on Structure #$1A)	4 tall, down from 5
Bank03_Struct_21:
	.byte $01, $0D
	.byte $01, $18
	.byte $01, $18
	.byte $01, $18
	.byte $FF

;Structure #$22 	(Based on Structure #$1F)	7 wide, down from 8
Bank03_Struct_22:
	.byte $47, $0E
	.byte $07, $0E, $10, $0E, $0E, $10, $10, $0E
	.byte $FF

;Structure #$23		; Room $11 column, including its two floor tiles.
Bank03_Struct_23:
	.byte $01, $0E
	.byte $01, $10
	.byte $01, $0D
	.byte $01, $0D
	.byte $01, $18
	.byte $01, $0E
	.byte $01, $10
	.byte $FF

;Structure #$24			(Based on Structure #$1F)	4 wide, down from 8
Bank03_Struct_24:
	.byte $44, $0E
	.byte $04, $0E, $10, $0E, $0E
	.byte $FF

;Structure #$25			(Defined above, combo between 1F + 1E since it's so common)

;Tourian memory page.

Bank03_Init:
    LDA #$00                ;GameMode = play.
    STA GameMode            ;
    JSR ScreenNmiOff        ;($C45D)Disable screen and Vblank.
    LDY #$0D                ;
*   LDA MetroidData,y       ;Load info from table below into ram
    	STA MetroidDataRam,y 
    	DEY                     ;
    BPL -                   ;
    lda #$06
	sta InTourianBank 		; As long as it's not zero. we are in tourian
    sta GenByte33
TourianGFX_Loop:
    ldx GenByte33
    ldy TourianGFXTable, x
    JSR LoadGFX
    dec GenByte33
    bpl TourianGFX_Loop
	jsr LoadEntry_19_and_16_GFX
LC5A5:  
	JMP NmiOn               ;($C487)Turn on VBlank interrupts.

Tourian_Room_0B_Attrs:
	.byte $0F, $55
		.byte $C4, $C5, $C9, $CA, $D5, $D6, $DB, $E1, $E2, $E4, $E5, $F2, $F3, $F5, $F6
	.byte $00

Tourian_Room_0E_Attrs:
	.byte $04, $55, $ED, $EE, $F1, $F2
	.byte $00

Tourian_Room_0F_Attrs:
	.byte $0B, $55
		.byte $C1, $C2, $CC, $CD, $D2, $D3, $D6, $E1, $E2, $E5, $E6
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Tourian_Room_11_Attrs:
	.byte $06, $FF
		.byte $C8, $E8, $E9, $EA, $EB, $EC
	.byte $04, $77
		.byte $C0, $E0, $F0, $F8
	.byte $F4, $5F
	.byte $FC, $F5
; Fall through
Tourian_Room_Left_Door_Attrs:
	.byte $D0, $AF
	.byte $D8, $AA
	.byte $00

Tourian_Room_12_Attrs:
	.byte $08, $F5
		.byte $C0, $C1, $C2, $C3, $C4, $C5, $C6, $F8
	.byte $08, $DD
		.byte $CF, $E7, $EB, $EF, $F3, $F7, $FB, $FF
	.byte $C7, $FD
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Tourian_Room_13_Attrs:
	.byte $08, $F5
		.byte $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7
	.byte $06, $AA
		.byte $F0, $F4, $F5, $F8, $FC, $FD
	.byte $F1, $66
	.byte $F9, $66
	.byte $00

Tourian_Room_14_Attrs:
	.byte $09, $F5
		.byte $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $F8
	.byte $F0, $55
	.byte $F1, $99
	.byte $F9, $99
	.byte $00

Tourian_Room_15_Attrs:
    .byte $C1, $5F
    .byte $C2, $DF
    .byte $D3, $DF
    .byte $03, $F5
        .byte $CC, $D6, $E6
    .byte $CD, $FD
    .byte $E2, $FD
    .byte $D2, $7F
    .byte $D7, $BF
    .byte $DF, $BB
    .byte $E1, $F7
    .byte $E5, $F7
    .byte $00

Tourian_Room_03_Attrs:
    .byte $04, $3F
        .byte $CB, $CF, $D1, $D5
    .byte $D0, $FF
    .byte $D4, $FF
    .byte $06, $22
        .byte $D9, $DD, $E1, $E5, $E9, $ED
    .byte $E2, $04
    .byte $E6, $04
    .byte $E3, $05
    .byte $E7, $05
    .byte $F0, $A0
    .byte $F1, $E2
    .byte $F5, $E2
    .byte $F2, $F3
    .byte $F4, $F3
    .byte $F8, $0A
    .byte $07, $0F
        .byte $F9, $FA, $FB, $FC, $FD, $FE, $FF
    .byte $00

Tourian_Room_04_Attrs:
    .byte $D1, $9F
    .byte $04, $AF
        .byte $D2, $F4, $F6, $F7
    .byte $D3, $DF
    .byte $D9, $99
    .byte $DA, $AA
    .byte $DB, $DD
    .byte $03, $EE
        .byte $DD, $E5, $ED
    .byte $E1, $F9
    .byte $05, $FA
        .byte $E2, $FC, $FD, $FE, $FF
    .byte $E3, $FD
    .byte $E6, $F7
    .byte $E7, $F5
    .byte $F5, $AE
    .byte $00

Tourian_Room_10_Attrs:
    .byte $C5, $DF
    .byte $D6, $F7
    .byte $FB, $F7
    .byte $E2, $7F
    .byte $E5, $FD
    .byte $F5, $FD
    .byte $00

; OUT OF ROOM
;-----------------------------------[ Enemy animation data tables ]----------------------------------

.advance RoomAttrTbl_Hi
    .byte >Tourian_DefaultAttrs         ;Room #$00
    .byte >Tourian_DefaultAttrs         ;Room #$01
    .byte >Tourian_Room_02_Attrs        ;Room #$02
    .byte >Tourian_Room_03_Attrs        ;Room #$03
    .byte >Tourian_Room_04_Attrs        ;Room #$04
    .byte >Tourian_Room_Left_Door_Attrs ;Room #$05
    .byte >Tourian_DefaultAttrs         ;Room #$06
    .byte >Tourian_DefaultAttrs         ;Room #$07
    .byte >Tourian_Room_08_Attrs        ;Room #$08
    .byte >Tourian_Room_09_Attrs        ;Room #$09
    .byte >Tourian_Room_0A_Attrs        ;Room #$0A
    .byte >Tourian_Room_0B_Attrs        ;Room #$0B
    .byte >Tourian_DefaultAttrs         ;Room #$0C
    .byte >Tourian_Room_Left_Door_Attrs ;Room #$0D
    .byte >Tourian_Room_0E_Attrs        ;Room #$0E
    .byte >Tourian_Room_0F_Attrs        ;Room #$0F
    .byte >Tourian_Room_10_Attrs        ;Room #$10
    .byte >Tourian_Room_11_Attrs        ;Room #$11
    .byte >Tourian_Room_12_Attrs        ;Room #$12
    .byte >Tourian_Room_13_Attrs        ;Room #$13
    .byte >Tourian_Room_14_Attrs        ;Room #$14
	.byte >Tourian_Room_15_Attrs		;Room #$15

.advance RoomAttrTbl_Lo
    .byte <Tourian_DefaultAttrs         ;Room #$00
    .byte <Tourian_DefaultAttrs         ;Room #$01
    .byte <Tourian_Room_02_Attrs        ;Room #$02
    .byte <Tourian_Room_03_Attrs        ;Room #$03
    .byte <Tourian_Room_04_Attrs        ;Room #$04
    .byte <Tourian_Room_Left_Door_Attrs ;Room #$05
    .byte <Tourian_DefaultAttrs         ;Room #$06
    .byte <Tourian_DefaultAttrs         ;Room #$07
    .byte <Tourian_Room_08_Attrs        ;Room #$08
    .byte <Tourian_Room_09_Attrs        ;Room #$09
    .byte <Tourian_Room_0A_Attrs        ;Room #$0A
    .byte <Tourian_Room_0B_Attrs        ;Room #$0B
    .byte <Tourian_DefaultAttrs         ;Room #$0C
    .byte <Tourian_Room_Left_Door_Attrs ;Room #$0D
    .byte <Tourian_Room_0E_Attrs        ;Room #$0E
    .byte <Tourian_Room_0F_Attrs        ;Room #$0F
    .byte <Tourian_Room_10_Attrs        ;Room #$10
    .byte <Tourian_Room_11_Attrs        ;Room #$11
    .byte <Tourian_Room_12_Attrs        ;Room #$12
    .byte <Tourian_Room_13_Attrs        ;Room #$13
    .byte <Tourian_Room_14_Attrs        ;Room #$14
	.byte <Tourian_Room_15_Attrs		;Room #$15

Tourian_DefaultAttrs:
    ; Will read a $00 and not change anything

.advance EnemyAnimIndexTbl
    .byte $00, $01, $FF 
    .byte $02, $FF  
    .byte $03, $04, $FF 
    .byte $05, $FF  
    .byte $0E, $FF  
    .byte $0F, $FF  
    .byte $10, $FF  
    .byte $11, $11, $12, $12, $F7, $FF  
    .byte $18, $FF  
    .byte $19, $F7, $FF 
    .byte $1B, $1C, $1D, $FF    
    .byte $1E, $FF  
    .byte $61, $F7, $62, $F7, $FF


; CODE CAVE ~ 6 x 16 bytes

;Structure #$26		(Based on Structure #$1A)	2 tall, down from 5
Bank03_Struct_26:
	.byte $01, $0D
	.byte $01, $18
	.byte $FF

;Structure #$27		(Based on Structure #$17)	2 tall, down from 4.
Bank03_Struct_27:
	.byte $44, $0D
Bank03_Struct_28:
	.byte $44, $18
	.byte $FF

;Structure #$29 
Bank03_Struct_29:
    .byte $43, $01
    .byte $43, $00
    .byte $FF

;Structure #$2A 		(Based on structure 14)
Bank03_Struct_2A:  
	.byte $08, $1D, $22, $17, $0D, $1E, $0D, $17, $0D
	.byte $08, $0D, $22, $17, $20, $21, $14, $0D, $11
	.byte $FF


; ========= OVERRIDE ATTRS =============

Tourian_Room_02_Attrs:
	.byte $0A, $EE
		.byte $D9, $DD, $E1, $E5, $E9, $ED, $F1, $F5, $F9, $FD
	.byte $03, $55
		.byte $E2, $E3, $E6
		.byte $D7, $AF
	.byte $DF, $AA
	.byte $E7, $F5
	.byte $00

Tourian_Room_08_Attrs:
	.byte $F2, $AA
	.byte $F3, $EE
	.byte $F5, $BB
	.byte $FA, $AA
	.byte $FB, $EE
	.byte $FD, $BB
	.byte $00

Tourian_Room_09_Attrs:
	.byte $05, $AA
		.byte $DF, $F0, $F3, $F8, $FB
	.byte $D7, $AF
	.byte $DF, $AA
	.byte $00

Tourian_Room_0A_Attrs:
	.byte $08, $55
		.byte $C2, $C4, $C5, $CA, $CB, $D5, $D6, $E1
	.byte $D0, $AF
	.byte $D8, $AA
	.byte $00

;----------------------------[ Enemy sprite drawing pointer tables ]---------------------------------

.advance EnemyFramePtrTbl_Hi

    .byte >Bank03_LA5C8, >Bank03_LA5CD, >Bank03_LA5D2, >Bank03_LA5D7, >Bank03_LA5E4, >Bank03_LA5F1, >Bank03_LA5FB, >Bank03_LA600
    .byte >Bank03_LA606, >Bank03_LA60D, >Bank03_LA613, >Bank03_LA618, >Bank03_LA61E, >Bank03_LA625, >Bank03_LA62B, >Bank03_LA630
    .byte >Bank03_LA635, >Bank03_LA63A, >Bank03_LA641, >Bank03_LA651, >Bank03_LA65F, >Bank03_LA66B, >Bank03_LA678, >Bank03_LA687
    .byte >Bank03_LA691, >Bank03_LA69C, >Bank03_LA6A3, >Bank03_LA6AC, >Bank03_LA6BC, >Bank03_LA6CC, >Bank03_LA6DC, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6E0
    .byte >Bank03_LA6E0, >Bank03_LA6E0, >Bank03_LA6EE, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708
    .byte >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708
    .byte >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708
    .byte >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708, >Bank03_LA708
    .byte >Bank03_LA708, >Bank03_LA70E, >Bank03_LA713, >Bank03_LA713, >Bank03_LA713, >Bank03_LA713, >Bank03_LA713, >Bank03_LA713
    .byte >Bank03_LA713, >Bank03_LA713

.advance EnemyFramePtrTbl_Lo

    .byte <Bank03_LA5C8, <Bank03_LA5CD, <Bank03_LA5D2, <Bank03_LA5D7, <Bank03_LA5E4, <Bank03_LA5F1, <Bank03_LA5FB, <Bank03_LA600
    .byte <Bank03_LA606, <Bank03_LA60D, <Bank03_LA613, <Bank03_LA618, <Bank03_LA61E, <Bank03_LA625, <Bank03_LA62B, <Bank03_LA630
    .byte <Bank03_LA635, <Bank03_LA63A, <Bank03_LA641, <Bank03_LA651, <Bank03_LA65F, <Bank03_LA66B, <Bank03_LA678, <Bank03_LA687
    .byte <Bank03_LA691, <Bank03_LA69C, <Bank03_LA6A3, <Bank03_LA6AC, <Bank03_LA6BC, <Bank03_LA6CC, <Bank03_LA6DC, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6E0
    .byte <Bank03_LA6E0, <Bank03_LA6E0, <Bank03_LA6EE, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708
    .byte <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708
    .byte <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708
    .byte <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708, <Bank03_LA708
    .byte <Bank03_LA708, <Bank03_LA70E, <Bank03_LA713, <Bank03_LA713, <Bank03_LA713, <Bank03_LA713, <Bank03_LA713, <Bank03_LA713
    .byte <Bank03_LA713, <Bank03_LA713


.advance EnemyPlacePtrTbl_Hi

    .byte >Bank03_LA560, >Bank03_LA562, >Bank03_LA57A, >Bank03_LA58C, >Bank03_LA592, >Bank03_LA59E, >Bank03_LA5A4, >Bank03_LA5A4
    .byte >Bank03_LA5A4, >Bank03_LA5A4, >Bank03_LA5A4, >Bank03_LA5C4, >Bank03_LA5C4, >Bank03_LA5C8, >Bank03_LA5C8, >Bank03_LA5C8

.advance EnemyPlacePtrTbl_Lo

    .byte <Bank03_LA560, <Bank03_LA562, <Bank03_LA57A, <Bank03_LA58C, <Bank03_LA592, <Bank03_LA59E, <Bank03_LA5A4, <Bank03_LA5A4
    .byte <Bank03_LA5A4, <Bank03_LA5A4, <Bank03_LA5A4, <Bank03_LA5C4, <Bank03_LA5C4, <Bank03_LA5C8, <Bank03_LA5C8, <Bank03_LA5C8

;-------------------------------------[ Room Pointer Table ]-----------------------------------------

.advance RoomPointerTable_Hi

    .byte >Bank03_LA8AF, >Bank03_LA8BD, >Bank03_LA8C5, >Bank03_LA8FA, >Bank03_LA929, >Bank03_LA95E, >Bank03_LA975, >Bank03_LA990
    .byte >Bank03_LA9AB, >Bank03_LA9CF, >Bank03_LA9F2, >Bank03_LAA33, >Bank03_LAA75, >Bank03_LAAAE, >Bank03_LAAE3, >Bank03_LAB12
    .byte >Bank03_LAB4A, >Bank03_LAB7C, >Bank03_LABA5, >Bank03_LABCE, >Bank03_LABEF, >Bank03_Room_15 


.advance RoomPointerTable_Lo

    .byte <Bank03_LA8AF, <Bank03_LA8BD, <Bank03_LA8C5, <Bank03_LA8FA, <Bank03_LA929, <Bank03_LA95E, <Bank03_LA975, <Bank03_LA990
    .byte <Bank03_LA9AB, <Bank03_LA9CF, <Bank03_LA9F2, <Bank03_LAA33, <Bank03_LAA75, <Bank03_LAAAE, <Bank03_LAAE3, <Bank03_LAB12
    .byte <Bank03_LAB4A, <Bank03_LAB7C, <Bank03_LABA5, <Bank03_LABCE, <Bank03_LABEF, <Bank03_Room_15 

;----------------------------------------[ Macro definitions ]---------------------------------------

;The macro definitions are simply index numbers into the pattern tables that represent the 4 quadrants
;of the macro definition. The bytes correspond to the following position in order: lower right tile,
;lower left tile, upper right tile, upper left tile. 

.advance MacroUpperRight
    .byte $A7, $FF, $A2, $FF, $A4, $FF, $FF, $4F, $A0, $A1, $04, $10, $00, $08, $18, $1C
    .byte $0C, $09, $7A, $2A, $14, $20, $24, $28, $26, $2A, $2B, $2B, $FF, $31, $35, $3D
    .byte $41, $39, $3B, $0B, $2F, $50, $54, $56, $FF, $5B, $FF, $5D, $63, $65, $6D, $6F
    .byte $71, $45, $FF, $49, $90, $7C, $4E

.advance MacroUpperLeft
    .byte $A7, $FF, $A2, $FF, $FF, $A5, $79, $4F, $A0, $A1, $05, $11, $01, $08, $19, $1D
    .byte $0D, $09, $7B, $2C, $15, $21, $25, $28, $27, $2B, $2C, $2B, $FF, $32, $36, $3E
    .byte $42, $3A, $3B, $0B, $30, $51, $55, $57, $FF, $5C, $FF, $62, $64, $66, $6E, $70
    .byte $72, $46, $98, $4A, $91, $7D, $FF

.advance MacroLowerRight
    .byte $A7, $A6, $FF, $A3, $A4, $FF, $FF, $4F, $A0, $A1, $06, $12, $02, $08, $1A, $1E
    .byte $0E, $09, $7F, $FF, $16, $22, $20, $29, $26, $FF, $FF, $FF, $FF, $33, $37, $3F
    .byte $43, $39, $3C, $2D, $0B, $52, $54, $58, $FF, $5F, $61, $67, $69, $6B, $73, $75
    .byte $77, $47, $FF, $4B, $90, $4D, $4E

.advance MacroLowerLeft
    .byte $A7, $A6, $FF, $A3, $FF, $A5, $7E, $4F, $A0, $A1, $07, $13, $03, $08, $1B, $1F
    .byte $0F, $09, $5A, $FF, $17, $23, $21, $29, $27, $FF, $FF, $FF, $FF, $34, $38, $40
    .byte $44, $3A, $3C, $2E, $0B, $53, $55, $59, $5E, $60, $FF, $68, $6A, $6C, $74, $76
    .byte $78, $48, $98, $4C, $91, $FF, $FF
    
.scend

;------------------------------------------[ Area music data ]---------------------------------------

;There are 3 control bytes associated with the music data and the rest are musical note indexes.
;If the byte has the binary format 1011xxxx ($Bx), then the byte is an index into the corresponding
;musical notes table and is used to set the note length until it is set by another note length
;byte. The lower 4 bits are the index into the note length table. Another control byte is the loop
;and counter btye. The loop and counter byte has the format 11xxxxxx. Bits 0 thru 6 contain the
;number of times to loop.  The third control byte is #$FF. This control byte marks the end of a loop
;and decrements the loop counter. If #$00 is found in the music data, the music has reached the end.
;A #$00 in any of the different music channel data segments will mark the end of the music. The
;remaining bytes are indexes into the MusicNotesTbl_B3 and should only be even numbers as there are 2
;bytes of data per musical note.

EscapeSQ2Data:
Bank03_LB000:  .byte $C4               ;
Bank03_LB001:  .byte $B3               ;3/4 seconds    +
Bank03_LB002:  .byte $3E               ;G4     |
Bank03_LB003:  .byte $44               ;A#4        | Repeat 4 times
Bank03_LB004:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB005:  .byte $42               ;A4     +
Bank03_LB006:  .byte $FF               ;
Bank03_LB007:  .byte $C2               ;
Bank03_LB008:  .byte $B6               ;1 3/16 seconds +
Bank03_LB009:  .byte $30               ;C4     |
Bank03_LB00A:  .byte $B9               ;1/8 seconds    |
Bank03_LB00B:  .byte $26               ;G3     |
Bank03_LB00C:  .byte $30               ;C4     |
Bank03_LB00D:  .byte $36               ;D#4        |
Bank03_LB00E:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB00F:  .byte $34               ;D4     |
Bank03_LB010:  .byte $B6               ;1 3/16 seconds |
Bank03_LB011:  .byte $30               ;C4     |
Bank03_LB012:  .byte $B9               ;1/8 seconds    |
Bank03_LB013:  .byte $26               ;G3     |
Bank03_LB014:  .byte $30               ;C4     |
Bank03_LB015:  .byte $36               ;D#4        |
Bank03_LB016:  .byte $B4               ;1 1/2 seconds  | Repeat 2 times
Bank03_LB017:  .byte $34               ;D4     |
Bank03_LB018:  .byte $B6               ;1 3/16 seconds |
Bank03_LB019:  .byte $30               ;C4     |
Bank03_LB01A:  .byte $B9               ;1/8 seconds    |
Bank03_LB01B:  .byte $26               ;G3     |
Bank03_LB01C:  .byte $30               ;C4     |
Bank03_LB01D:  .byte $38               ;E4     |
Bank03_LB01E:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB01F:  .byte $34               ;D4     |
Bank03_LB020:  .byte $B6               ;1 3/16 seconds |
Bank03_LB021:  .byte $30               ;C4     |
Bank03_LB022:  .byte $B9               ;1/8 seconds    |
Bank03_LB023:  .byte $26               ;G3     |
Bank03_LB024:  .byte $30               ;C4     |
Bank03_LB025:  .byte $38               ;E4     |
Bank03_LB026:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB027:  .byte $34               ;D4     +
Bank03_LB028:  .byte $FF               ;
Bank03_LB029:  .byte $C2               ;
Bank03_LB02A:  .byte $B6               ;1 3/16 seconds +
Bank03_LB02B:  .byte $48               ;C5     |
Bank03_LB02C:  .byte $B9               ;1/8 seconds    |
Bank03_LB02D:  .byte $46               ;B4     |
Bank03_LB02E:  .byte $02               ;No sound   |
Bank03_LB02F:  .byte $48               ;C5     |
Bank03_LB030:  .byte $B6               ;1 3/16 seconds |
Bank03_LB031:  .byte $4C               ;D5     |
Bank03_LB032:  .byte $B2               ;3/8 seconds    |
Bank03_LB033:  .byte $48               ;C5     |
Bank03_LB034:  .byte $B6               ;1 3/16 seconds |
Bank03_LB035:  .byte $46               ;B4     |
Bank03_LB036:  .byte $B9               ;1/8 second |
Bank03_LB037:  .byte $42               ;A4     |
Bank03_LB038:  .byte $02               ;No sound   |
Bank03_LB039:  .byte $46               ;B4     | Repeat 2 times
Bank03_LB03A:  .byte $B3               ;3/4 seconds    |
Bank03_LB03B:  .byte $48               ;C5     |
Bank03_LB03C:  .byte $3E               ;G4     |
Bank03_LB03D:  .byte $B6               ;1 3/16 seconds |
Bank03_LB03E:  .byte $3A               ;F4     |
Bank03_LB03F:  .byte $B9               ;1/8 seconds    |
Bank03_LB040:  .byte $3E               ;G4     |
Bank03_LB041:  .byte $02               ;No sound   |
Bank03_LB042:  .byte $3A               ;F4     |
Bank03_LB043:  .byte $B3               ;3/4 seconds    |
Bank03_LB044:  .byte $38               ;E4     |
Bank03_LB045:  .byte $30               ;C4     |
Bank03_LB046:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB047:  .byte $36               ;D#4        |
Bank03_LB048:  .byte $B3               ;3/4 seconds    |
Bank03_LB049:  .byte $30               ;C4     |
Bank03_LB04A:  .byte $2E               ;B3     +
Bank03_LB04B:  .byte $FF               ;
Bank03_LB04C:  .byte $00               ;End escape music.

EscapeSQ1Data:
Bank03_LB04D:  .byte $C4               ;
Bank03_LB04E:  .byte $B3               ;3/4 seconds    +
Bank03_LB04F:  .byte $34               ;D4     |
Bank03_LB050:  .byte $3A               ;F4     | Repeat 4 times
Bank03_LB051:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB052:  .byte $32               ;C#4        +
Bank03_LB053:  .byte $FF               ;
Bank03_LB054:  .byte $C2               ;
Bank03_LB055:  .byte $B4               ;1 1/2 seconds  +
Bank03_LB056:  .byte $2A               ;A3     |
Bank03_LB057:  .byte $28               ;Ab3        |
Bank03_LB058:  .byte $2A               ;A3     |
Bank03_LB059:  .byte $B6               ;1 3/16 seconds |
Bank03_LB05A:  .byte $28               ;Ab3        |
Bank03_LB05B:  .byte $B9               ;1/8 seconds    |
Bank03_LB05C:  .byte $26               ;G3     |
Bank03_LB05D:  .byte $24               ;F#3        |
Bank03_LB05E:  .byte $22               ;F3     |
Bank03_LB05F:  .byte $B6               ;1 3/16 seconds |
Bank03_LB060:  .byte $20               ;E3     |
Bank03_LB061:  .byte $B2               ;3/8 seconds    |
Bank03_LB062:  .byte $22               ;F3     |
Bank03_LB063:  .byte $B6               ;1 3/16 seconds | Repeat 2 times
Bank03_LB064:  .byte $28               ;Ab3        |
Bank03_LB065:  .byte $B9               ;1/8 seconds    |
Bank03_LB066:  .byte $26               ;G3     |
Bank03_LB067:  .byte $24               ;F#3        |
Bank03_LB068:  .byte $22               ;F3     |
Bank03_LB069:  .byte $B4               ;1 1/2 seconds  |
Bank03_LB06A:  .byte $26               ;G3     |
Bank03_LB06B:  .byte $B9               ;1/8 seconds    |
Bank03_LB06C:  .byte $22               ;F3     |
Bank03_LB06D:  .byte $20               ;E3     |
Bank03_LB06E:  .byte $22               ;F3     |
Bank03_LB06F:  .byte $26               ;G3     |
Bank03_LB070:  .byte $22               ;F3     |
Bank03_LB071:  .byte $26               ;G3     |
Bank03_LB072:  .byte $2A               ;A3     |
Bank03_LB073:  .byte $26               ;G3     |
Bank03_LB074:  .byte $2A               ;A3     |
Bank03_LB075:  .byte $2E               ;B3     |
Bank03_LB076:  .byte $2A               ;A3     |
Bank03_LB077:  .byte $2E               ;B3     +
Bank03_LB078:  .byte $FF               ;
Bank03_LB079:  .byte $C2               ;
Bank03_LB07A:  .byte $B9               ;1/8 seconds    +
Bank03_LB07B:  .byte $20               ;E3     |
Bank03_LB07C:  .byte $1E               ;D#3        |
Bank03_LB07D:  .byte $20               ;E3     |
Bank03_LB07E:  .byte $26               ;G3     |
Bank03_LB07F:  .byte $30               ;C4     |
Bank03_LB080:  .byte $38               ;E4     |
Bank03_LB081:  .byte $B2               ;3/8 seconds    |
Bank03_LB082:  .byte $3E               ;G4     |
Bank03_LB083:  .byte $38               ;E4     |
Bank03_LB084:  .byte $B0               ;3/32 seconds   |
Bank03_LB085:  .byte $24               ;F#3        |
Bank03_LB086:  .byte $20               ;E3     |
Bank03_LB087:  .byte $24               ;F#3        |
Bank03_LB088:  .byte $2A               ;A3     |
Bank03_LB089:  .byte $B9               ;1/8 seconds    |
Bank03_LB08A:  .byte $34               ;D4     |
Bank03_LB08B:  .byte $3A               ;F4     |
Bank03_LB08C:  .byte $3C               ;F#4        |
Bank03_LB08D:  .byte $B2               ;3/8 seconds    |
Bank03_LB08E:  .byte $42               ;A4     |
Bank03_LB08F:  .byte $3C               ;F#4        |
Bank03_LB090:  .byte $B2               ;3/8 seconds    |
Bank03_LB091:  .byte $3E               ;G4     |
Bank03_LB092:  .byte $B9               ;1/8 seconds    |
Bank03_LB093:  .byte $34               ;D4     |
Bank03_LB094:  .byte $02               ;No sound   |
Bank03_LB095:  .byte $2E               ;B3     |
Bank03_LB096:  .byte $B3               ;3/4 seconds    |
Bank03_LB097:  .byte $34               ;D4     |
Bank03_LB098:  .byte $B2               ;3/8 seconds    |
Bank03_LB099:  .byte $3E               ;G4     |
Bank03_LB09A:  .byte $3A               ;F4     |
Bank03_LB09B:  .byte $38               ;E4     |
Bank03_LB09C:  .byte $34               ;D4     |
Bank03_LB09D:  .byte $B9               ;1/8 seconds    |
Bank03_LB09E:  .byte $30               ;C4     |
Bank03_LB09F:  .byte $26               ;G3     |
Bank03_LB0A0:  .byte $30               ;C4     |
Bank03_LB0A1:  .byte $B9               ;1/8 seconds    |
Bank03_LB0A2:  .byte $34               ;D4     |
Bank03_LB0A3:  .byte $02               ;No sound   |
Bank03_LB0A4:  .byte $26               ;G3     |
Bank03_LB0A5:  .byte $B3               ;3/4 seconds    | Repeat 2 times
Bank03_LB0A6:  .byte $30               ;C4     |
Bank03_LB0A7:  .byte $B9               ;1/8 seconds    |
Bank03_LB0A8:  .byte $30               ;C4     |
Bank03_LB0A9:  .byte $20               ;E3     |
Bank03_LB0AA:  .byte $3E               ;G4     |
Bank03_LB0AB:  .byte $B9               ;1/8 seconds    |
Bank03_LB0AC:  .byte $34               ;D4     |
Bank03_LB0AD:  .byte $02               ;No sound   |
Bank03_LB0AE:  .byte $26               ;G3     |
Bank03_LB0AF:  .byte $3A               ;F4     |
Bank03_LB0B0:  .byte $38               ;E4     |
Bank03_LB0B1:  .byte $34               ;D4     |
Bank03_LB0B2:  .byte $30               ;C4     |
Bank03_LB0B3:  .byte $26               ;G3     |
Bank03_LB0B4:  .byte $24               ;F#3        |
Bank03_LB0B5:  .byte $22               ;F3     |
Bank03_LB0B6:  .byte $20               ;E3     |
Bank03_LB0B7:  .byte $22               ;F3     |
Bank03_LB0B8:  .byte $26               ;G3     |
Bank03_LB0B9:  .byte $22               ;F3     |
Bank03_LB0BA:  .byte $26               ;G3     |
Bank03_LB0BB:  .byte $28               ;Ab3        |
Bank03_LB0BC:  .byte $26               ;G3     |
Bank03_LB0BD:  .byte $28               ;Ab3        |
Bank03_LB0BE:  .byte $2C               ;A#3        |
Bank03_LB0BF:  .byte $28               ;Ab3        |
Bank03_LB0C0:  .byte $2C               ;A#3        |
Bank03_LB0C1:  .byte $B9               ;1/8 seconds    |
Bank03_LB0C2:  .byte $22               ;F3     |
Bank03_LB0C3:  .byte $20               ;E3     |
Bank03_LB0C4:  .byte $22               ;F3     |
Bank03_LB0C5:  .byte $20               ;E3     |
Bank03_LB0C6:  .byte $22               ;F3     |
Bank03_LB0C7:  .byte $20               ;E3     |
Bank03_LB0C8:  .byte $22               ;F3     |
Bank03_LB0C9:  .byte $1C               ;D3     |
Bank03_LB0CA:  .byte $22               ;F3     |
Bank03_LB0CB:  .byte $1C               ;D3     |
Bank03_LB0CC:  .byte $22               ;F3     |
Bank03_LB0CD:  .byte $1C               ;D3     +
Bank03_LB0CE:  .byte $FF               ;

EscapeTriData:
Bank03_LB0CF:  .byte $D0               ;
Bank03_LB0D0:  .byte $B2               ;3/8 seconds    +
Bank03_LB0D1:  .byte $3E               ;G4     |
Bank03_LB0D2:  .byte $B9               ;1/8 seconds    | Repeat 16 times
Bank03_LB0D3:  .byte $3E               ;G4     |
Bank03_LB0D4:  .byte $3E               ;G4     |
Bank03_LB0D5:  .byte $3E               ;G4     +
Bank03_LB0D6:  .byte $FF               ;
Bank03_LB0D7:  .byte $C2               ;
Bank03_LB0D8:  .byte $B2               ;3/8 seconds    +
Bank03_LB0D9:  .byte $2A               ;A3     |
Bank03_LB0DA:  .byte $B9               ;1/8 seconds    |
Bank03_LB0DB:  .byte $2A               ;A3     |
Bank03_LB0DC:  .byte $12               ;A2     |
Bank03_LB0DD:  .byte $2A               ;A3     |
Bank03_LB0DE:  .byte $B2               ;3/8 seconds    |
Bank03_LB0DF:  .byte $2A               ;A3     |
Bank03_LB0E0:  .byte $2A               ;A3     |
Bank03_LB0E1:  .byte $2A               ;A3     |
Bank03_LB0E2:  .byte $B9               ;1/8 seconds    |
Bank03_LB0E3:  .byte $2A               ;A3     |
Bank03_LB0E4:  .byte $2A               ;A3     |
Bank03_LB0E5:  .byte $2A               ;A3     |
Bank03_LB0E6:  .byte $B2               ;3/8 seconds    |
Bank03_LB0E7:  .byte $2A               ;A3     |
Bank03_LB0E8:  .byte $2A               ;A3     |
Bank03_LB0E9:  .byte $2A               ;A3     |
Bank03_LB0EA:  .byte $B9               ;1/8 seconds    |
Bank03_LB0EB:  .byte $2A               ;A3     |
Bank03_LB0EC:  .byte $2A               ;A3     |
Bank03_LB0ED:  .byte $2A               ;A3     |
Bank03_LB0EE:  .byte $B2               ;3/8 seconds    |
Bank03_LB0EF:  .byte $2A               ;A3     |
Bank03_LB0F0:  .byte $2A               ;A3     |
Bank03_LB0F1:  .byte $2A               ;A3     |
Bank03_LB0F2:  .byte $2A               ;A3     |
Bank03_LB0F3:  .byte $2A               ;A3     |
Bank03_LB0F4:  .byte $B9               ;1/8 seconds    |
Bank03_LB0F5:  .byte $2A               ;A3     |
Bank03_LB0F6:  .byte $12               ;A2     |
Bank03_LB0F7:  .byte $2A               ;A3     |
Bank03_LB0F8:  .byte $B2               ;3/8 seconds    |
Bank03_LB0F9:  .byte $26               ;G3     |
Bank03_LB0FA:  .byte $B9               ;1/8 seconds    | Repeat 2 times
Bank03_LB0FB:  .byte $0E               ;G2     |
Bank03_LB0FC:  .byte $26               ;G3     |
Bank03_LB0FD:  .byte $26               ;G3     |
Bank03_LB0FE:  .byte $B2               ;3/8 seconds    |
Bank03_LB0FF:  .byte $26               ;G3     |
Bank03_LB100:  .byte $B9               ;1/8 seconds    |
Bank03_LB101:  .byte $0E               ;G2     |
Bank03_LB102:  .byte $26               ;G3     |
Bank03_LB103:  .byte $26               ;G3     |
Bank03_LB104:  .byte $B2               ;3/8 seconds    |
Bank03_LB105:  .byte $22               ;F3     |
Bank03_LB106:  .byte $B9               ;1/8 seconds    |
Bank03_LB107:  .byte $0A               ;F2     |
Bank03_LB108:  .byte $22               ;F3     |
Bank03_LB109:  .byte $22               ;F3     |
Bank03_LB10A:  .byte $B2               ;3/8 seconds    |
Bank03_LB10B:  .byte $22               ;F3     |
Bank03_LB10C:  .byte $B9               ;1/8 seconds    |
Bank03_LB10D:  .byte $0A               ;F2     |
Bank03_LB10E:  .byte $22               ;F3     |
Bank03_LB10F:  .byte $22               ;F3     |
Bank03_LB110:  .byte $B2               ;3/8 seconds    |
Bank03_LB111:  .byte $20               ;E3     |
Bank03_LB112:  .byte $20               ;E3     |
Bank03_LB113:  .byte $B9               ;1/8 seconds    |
Bank03_LB114:  .byte $20               ;E3     |
Bank03_LB115:  .byte $20               ;E3     |
Bank03_LB116:  .byte $20               ;E3     |
Bank03_LB117:  .byte $B2               ;3/8 seconds    |
Bank03_LB118:  .byte $20               ;E3     |
Bank03_LB119:  .byte $B9               ;1/8 seconds    |
Bank03_LB11A:  .byte $34               ;D4     |
Bank03_LB11B:  .byte $30               ;C4     |
Bank03_LB11C:  .byte $34               ;D4     |
Bank03_LB11D:  .byte $38               ;E4     |
Bank03_LB11E:  .byte $34               ;D4     |
Bank03_LB11F:  .byte $38               ;E4     |
Bank03_LB120:  .byte $3A               ;F4     |
Bank03_LB121:  .byte $38               ;E4     |
Bank03_LB122:  .byte $3A               ;F4     |
Bank03_LB123:  .byte $3E               ;G4     |
Bank03_LB124:  .byte $3A               ;F4     |
Bank03_LB125:  .byte $3E               ;G4     +
Bank03_LB126:  .byte $FF               ;
Bank03_LB127:  .byte $C2               ;
Bank03_LB128:  .byte $B2               ;3/8 seconds    +
Bank03_LB129:  .byte $18               ;C3     |
Bank03_LB12A:  .byte $30               ;C4     |
Bank03_LB12B:  .byte $18               ;C3     |
Bank03_LB12C:  .byte $30               ;C4     |
Bank03_LB12D:  .byte $18               ;C3     |
Bank03_LB12E:  .byte $30               ;C4     |
Bank03_LB12F:  .byte $18               ;C3     |
Bank03_LB130:  .byte $30               ;C4     |
Bank03_LB131:  .byte $22               ;F3     |
Bank03_LB132:  .byte $22               ;F3     |
Bank03_LB133:  .byte $B1               ;3/16 seconds   |
Bank03_LB134:  .byte $22               ;F3     |
Bank03_LB135:  .byte $22               ;F3     |
Bank03_LB136:  .byte $B2               ;3/8 seconds    |
Bank03_LB137:  .byte $22               ;F3     |
Bank03_LB138:  .byte $20               ;E3     |
Bank03_LB139:  .byte $1C               ;D3     |
Bank03_LB13A:  .byte $18               ;C3     |
Bank03_LB13B:  .byte $16               ;B2     |
Bank03_LB13C:  .byte $14               ;A#2        |
Bank03_LB13D:  .byte $14               ;A#2        |
Bank03_LB13E:  .byte $14               ;A#2        |
Bank03_LB13F:  .byte $2C               ;A#3        | Repeat 2 times
Bank03_LB140:  .byte $2A               ;A3     |
Bank03_LB141:  .byte $2A               ;A3     |
Bank03_LB142:  .byte $B9               ;1/8 seconds    |
Bank03_LB143:  .byte $2A               ;A3     |
Bank03_LB144:  .byte $2A               ;A3     |
Bank03_LB145:  .byte $2A               ;A3     |
Bank03_LB146:  .byte $B2               ;3/8 seconds    |
Bank03_LB147:  .byte $2A               ;A3     |
Bank03_LB148:  .byte $28               ;Ab3        |
Bank03_LB149:  .byte $28               ;Ab3        |
Bank03_LB14A:  .byte $B9               ;1/8 seconds    |
Bank03_LB14B:  .byte $28               ;Ab3        |
Bank03_LB14C:  .byte $28               ;Ab3        |
Bank03_LB14D:  .byte $28               ;Ab3        |
Bank03_LB14E:  .byte $B2               ;3/8 seconds    |
Bank03_LB14F:  .byte $28               ;Ab3        |
Bank03_LB150:  .byte $26               ;G3     |
Bank03_LB151:  .byte $26               ;G3     |
Bank03_LB152:  .byte $B9               ;1/8 seconds    |
Bank03_LB153:  .byte $26               ;G3     |
Bank03_LB154:  .byte $26               ;G3     |
Bank03_LB155:  .byte $3E               ;G4     |
Bank03_LB156:  .byte $26               ;G3     |
Bank03_LB157:  .byte $26               ;G3     |
Bank03_LB158:  .byte $3E               ;G4     +
Bank03_LB159:  .byte $FF               ;

EscapeNoiseData:
Bank03_LB15A:  .byte $F0               ;
Bank03_LB15B:  .byte $B2               ;3/8 seconds    +
Bank03_LB15C:  .byte $01               ;Drumbeat 00    |
Bank03_LB15D:  .byte $04               ;Drumbeat 01    | Repeat 48 times
Bank03_LB15E:  .byte $01               ;Drumbeat 00    |
Bank03_LB15F:  .byte $04               ;Drumbeat 01    +
Bank03_LB160:  .byte $FF               ;

MthrBrnRoomTriData:
Bank03_LB161:  .byte $E0               ;
Bank03_LB162:  .byte $BA               ;3/64 seconds   +
Bank03_LB163:  .byte $2A               ;A3     |
Bank03_LB164:  .byte $1A               ;C#3        |
Bank03_LB165:  .byte $02               ;No sound   |
Bank03_LB166:  .byte $3A               ;F4     |
Bank03_LB167:  .byte $40               ;Ab4        |
Bank03_LB168:  .byte $02               ;No sound   |
Bank03_LB169:  .byte $1C               ;D3     |
Bank03_LB16A:  .byte $2E               ;B3     |
Bank03_LB16B:  .byte $38               ;E4     |
Bank03_LB16C:  .byte $2C               ;A#3        |
Bank03_LB16D:  .byte $3C               ;F#4        |
Bank03_LB16E:  .byte $38               ;E4     |
Bank03_LB16F:  .byte $02               ;No sound   |
Bank03_LB170:  .byte $40               ;Ab4        |
Bank03_LB171:  .byte $44               ;A#4        |
Bank03_LB172:  .byte $46               ;B4     |
Bank03_LB173:  .byte $02               ;No sound   |
Bank03_LB174:  .byte $1E               ;D#3        |
Bank03_LB175:  .byte $02               ;No sound   | Repeat 32 times
Bank03_LB176:  .byte $2C               ;A#3        |
Bank03_LB177:  .byte $38               ;E4     |
Bank03_LB178:  .byte $46               ;B4     |
Bank03_LB179:  .byte $26               ;G3     |
Bank03_LB17A:  .byte $02               ;No sound   |
Bank03_LB17B:  .byte $3A               ;F4     |
Bank03_LB17C:  .byte $20               ;E3     |
Bank03_LB17D:  .byte $02               ;No sound   |
Bank03_LB17E:  .byte $28               ;Ab3        |
Bank03_LB17F:  .byte $2E               ;B3     |
Bank03_LB180:  .byte $02               ;No sound   |
Bank03_LB181:  .byte $18               ;C3     |
Bank03_LB182:  .byte $44               ;A#4        |
Bank03_LB183:  .byte $02               ;No sound   |
Bank03_LB184:  .byte $46               ;B4     |
Bank03_LB185:  .byte $48               ;C5     |
Bank03_LB186:  .byte $4A               ;C#5        |
Bank03_LB187:  .byte $4C               ;D5     |
Bank03_LB188:  .byte $02               ;No sound   |
Bank03_LB189:  .byte $18               ;C3     |
Bank03_LB18A:  .byte $1E               ;D#3        +
Bank03_LB18B:  .byte $FF               ;

MthrBrnRoomSQ1Data:
Bank03_LB18C:  .byte $B8               ;1/4 seconds
Bank03_LB18D:  .byte $02               ;No sound

;SQ1 music data runs down into the SQ2 music data.
MthrBrnRoomSQ2Data:
Bank03_LB18E:  .byte $C8               ;
Bank03_LB18F:  .byte $B0               ;3/32 seconds   +
Bank03_LB190:  .byte $0A               ;F2     | Repeat 8 times
Bank03_LB191:  .byte $0C               ;F#2        +
Bank03_LB192:  .byte $FF               ;
Bank03_LB193:  .byte $C8               ;
Bank03_LB194:  .byte $0E               ;G2     + Repeat 8 times
Bank03_LB195:  .byte $0C               ;F#2        +
Bank03_LB196:  .byte $FF               ;
Bank03_LB197:  .byte $C8               ;
Bank03_LB198:  .byte $10               ;Ab2        + Repeat 8 times
Bank03_LB199:  .byte $0E               ;G2     +
Bank03_LB19A:  .byte $FF               ;
Bank03_LB19B:  .byte $C8               ;
Bank03_LB19C:  .byte $0E               ;G2     + Repeat 8 times
Bank03_LB19D:  .byte $0C               ;F#2        +
Bank03_LB19E:  .byte $FF               ;
Bank03_LB19F:  .byte $00               ;End mother brain room music.


;Table used by above subroutine and loads the initial data used to describe
;metroid's behavior in the Tourian section of the game.

MetroidData:
    .byte $F8, $08, $30, $D0, $60, $A0, $02, $04, $00, $00, $00, $00, $00, $00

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

    ;Mother brain music.
    _LBD31:  .byte $0B, $FF, $F5, $00, $00
    _LBD36:  .word MthrBrnRoomSQ1Data, MthrBrnRoomSQ2Data, MthrBrnRoomTriData, $0000

    ;Escape music.
    _LBD3E:  .byte $0B, $FF, $00, $02, $02
    _LBD43:  .word EscapeSQ1Data, EscapeSQ2Data, EscapeTriData, EscapeNoiseData

    ;Norfair music.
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

    ;Brinstar music(not used this memory page).
    _LBDB3:  .byte $0B, $FF, $00, $02, $03
    _LBDB8:  .word $0100, $0300, $0500, $0700

    ;Tourian music
    _LBDC0:  .byte $0B, $FF, $03, $00, $00
    _LBDC5:  .word _TourianSQ1Data, _TourianSQ2Data, _TourianTriData, $0000

    .include "Sound_Engine_Common_2.asm"
.scend

; Mother Brain room graphics

Bank03_MotherBrainLeft:
    .byte $08, $0B, $0B, $0B, $0B, $1D, $22, $0D, $22
    .byte $08, $0B, $1C, $1C, $11, $21, $11, $21, $1C
    .byte $08, $0B, $1C, $1C, $11, $21, $11, $0D, $1C
    .byte $07, $0B, $1C, $1C, $11, $21, $11, $1C
    .byte $06, $0B, $1C, $1C, $23, $23, $23
    .byte $07, $0B, $1C, $25, $28, $29, $2A, $31
    .byte $07, $0B, $1C, $26, $2B, $2C, $2D, $32
    .byte $07, $0B, $1C, $26, $2E, $2F, $30, $32
    .byte $08, $0B, $1C, $27, $06, $12, $35, $33, $1C
    .byte $08, $0B, $1D, $0D, $16, $16, $16, $0D, $1E
    .byte $08, $0B, $21, $1D, $0D, $0D, $0D, $1E, $21
    .byte $08, $0B, $21, $21, $15, $14, $15, $21, $21
    .byte $08, $0B, $0D, $21, $16, $10, $16, $21, $0D
    .byte $08, $0B, $1F, $0D, $20, $10, $1F, $0D, $20
    .byte $48, $0B
    .byte $FF

Bank03_MotherBrainFloor:
	.byte $01, $1C
    .byte $08, $01, $01, $0D, $01, $01, $01, $01, $01
    .byte $08, $00, $00, $21, $00, $00, $00, $00, $00
    .byte $FF

; Structure #$31
Bank03_CorridorLeftFloor:
    .byte $45, $0E
    .byte $05, $0E, $10, $0E, $0E, $10
    .byte $FF

; Structure #$32
Bank03_ShortCeiling:
    .byte $48, $0E
    .byte $08, $0D, $0D, $22, $22, $22, $22, $22, $22
    .byte $FF

TourianGFXTable:
    .byte [$1C * 7 + 6] 
    .byte [$1A * 7 + 6] 
    .byte [$0E * 7 + 6]
    ;.byte [$0D * 7 + 6], Getting rid of the Japanese font
    .byte [$0C * 7 + 6]
    .byte [$0B * 7 + 6]
    .byte [$0A * 7 + 6]
    .byte [$05 * 7 + 6]

;----------------------------------- Struct Pointer Table -----------------------------------------------

.advance StructPointerTable_Hi

    .byte >Common_Struct_00, 		>Bank03_LAC29, 				>Bank03_LAC50, 		>Bank03_LAC69, 				>Bank03_Room02RightWall, 	>Bank03_LAC77, 				>Bank03_LAC7A, 				>Bank03_MotherBrainLeft
    .byte >Bank03_HallFixture, 		>Bank03_Room02RightCeiling, >Bank03_LACC6, 		>Bank03_Room02RightColumn, 	>Bank03_HallCeiling, 		>Bank03_Room03LeftFloor, 	>Bank03_HallCeilingBracket, >Bank03_Room02RightBracket
    .byte >Bank03_Room03LeftBase, 	>Bank03_MotherBrainColumn, 	>Bank03_LAD61, 		>Bank03_Room02LeftBase, 	>Bank03_LAD6B, 				>Bank03_LAD99, 				>Bank03_LADAC, 				>Bank03_LADC8
    .byte >Bank03_LADDD,        	>Bank03_LADFE, 				>Bank03_LAE0F, 		>Bank03_LAE1A, 				>Bank03_LAE1E, 				>Bank03_LAE21, 				>Bank03_LAE2C, 				>Bank03_LAE36
	.byte >Bank03_Struct_20,		>Bank03_Struct_21,			>Bank03_Struct_22,	>Bank03_Struct_23,			>Bank03_Struct_24,			>Bank03_Struct_25,			>Bank03_Struct_26,			>Bank03_Struct_27
    .byte >Bank03_Struct_28, 		>Bank03_Struct_29, 			>Bank03_Struct_2A, 	>Bank03_Struct_2B, 			>Bank03_HallwayColumn, 		>Bank03_HallRightFloor, 	>Bank03_MotherBrainCeiling, >Bank03_MotherBrainFloor
	.byte >Bank03_Struct_30,		>Bank03_CorridorLeftFloor,  >Bank03_ShortCeiling 
	
.advance StructPointerTable_Lo

    .byte <Common_Struct_00, 		<Bank03_LAC29, 				<Bank03_LAC50, 		<Bank03_LAC69, 				<Bank03_Room02RightWall, 	<Bank03_LAC77, 				<Bank03_LAC7A, 				<Bank03_MotherBrainLeft
    .byte <Bank03_HallFixture, 		<Bank03_Room02RightCeiling, <Bank03_LACC6, 		<Bank03_Room02RightColumn, 	<Bank03_HallCeiling, 		<Bank03_Room03LeftFloor, 	<Bank03_HallCeilingBracket, <Bank03_Room02RightBracket
    .byte <Bank03_Room03LeftBase, 	<Bank03_MotherBrainColumn, 	<Bank03_LAD61, 		<Bank03_Room02LeftBase,		<Bank03_LAD6B, 				<Bank03_LAD99, 				<Bank03_LADAC, 				<Bank03_LADC8
    .byte <Bank03_LADDD,    		<Bank03_LADFE, 				<Bank03_LAE0F, 		<Bank03_LAE1A, 				<Bank03_LAE1E, 				<Bank03_LAE21, 				<Bank03_LAE2C, 				<Bank03_LAE36
	.byte <Bank03_Struct_20,		<Bank03_Struct_21,			<Bank03_Struct_22,	<Bank03_Struct_23,			<Bank03_Struct_24,			<Bank03_Struct_25,			<Bank03_Struct_26,			<Bank03_Struct_27
    .byte <Bank03_Struct_28, 		<Bank03_Struct_29,			<Bank03_Struct_2A, 	<Bank03_Struct_2B, 			<Bank03_HallwayColumn, 		<Bank03_HallRightFloor, 	<Bank03_MotherBrainCeiling, <Bank03_MotherBrainFloor
	.byte <Bank03_Struct_30,		<Bank03_CorridorLeftFloor,  <Bank03_ShortCeiling  

;------------------------------------------------------------------------------------------------------

RESET_Bank03:
Bank03_LBFB0:  SEI                     ;Disables interrupt.
Bank03_LBFB1:  CLD                     ;Sets processor to binary mode.
Bank03_LBFB2:  LDX #$00                ;
Bank03_LBFB4:  STX PPUControl0         ;Clear PPU control registers.
Bank03_LBFB7:  STX PPUControl1         ;
Bank03_LBFBA:* LDA PPUStatus           ;
Bank03_LBFBD:  BPL -                   ;Wait for VBlank.
Bank03_LBFBF:* LDA PPUStatus           ;
Bank03_LBFC2:  BPL -                   ;
Bank03_LBFC4:  ORA #$FF                ;
Bank03_LBFC6:  STA MMC1Reg0            ;Reset MMC1 chip.
Bank03_LBFC9:  STA MMC1Reg1            ;(MSB is set).
Bank03_LBFCC:  STA MMC1Reg2            ;
Bank03_LBFCF:  STA MMC1Reg3            ;
Bank03_LBFD2:  JMP Startup             ;($C01A)Does preliminry housekeeping.

;----------------------------------------------------------------------------------------------------

.advance InterruptVectors

;Interrupt vectors.
.word NMI               ;($C0D9)NMI vector.
.word RESET_Bank03      ;($FFB0)Reset vector.
.word RESET_Bank03      ;($FFB0)IRQ vector.