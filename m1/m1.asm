; Magician Lord, sound program (005-m1.m1), Z80. Written by tools/gen_m1.py: do not edit, change m1/names.csv.
; "not referenced": code that nothing in the program reaches.
	org 0
; Reset [C]
Reset:
	di	; 0000
	jp Driver_Start	; 0001
	defb 0ffh,0ffh,0ffh,0ffh	; 0004
; Rst08_AddA [C] hl = hl + a
Rst08_AddA:
	add a,l	; 0008
	ld l,a	; 0009
	ret nc	; 000A
	inc h	; 000B
	ret	; 000C
	defb 0ffh,0ffh,0ffh	; 000D
; Rst10_ReadTable [I] hl = word at hl + a
Rst10_ReadTable:
	rst 008h	; 0010
	ld a,(hl)	; 0011
	inc hl	; 0012
	ld h,(hl)	; 0013
	ld l,a	; 0014
	ret	; 0015
	defb 0ffh,0ffh	; 0016
	ret	; 0018
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0019
	ret	; 0020
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0021
	ret	; 0028
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0029
; Irq_Entry [C] YM2610 timer interrupt: jumps to Irq_Timers
Irq_Entry:
	jp Irq_Timers	; 0038
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 003B
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 004B
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 005B
; Nmi_Entry [C] jumps to Nmi_Command
Nmi_Entry:
	jp Nmi_Command	; 0066
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0069
; DriverVersion [C] text: Operation System Program for Music & Effective Sound Ver. 1.2 (Alpha Denshi, M.Chiba, 18 February 1990)
DriverVersion:
	defb 020h,04fh,070h,065h,072h,061h,074h,069h,06fh,06eh,020h,053h,079h,073h,074h,065h	; 0070
	defb 06dh,020h,050h,072h,06fh,067h,072h,061h,06dh,020h,066h,06fh,072h,020h,04dh,075h	; 0080
	defb 073h,069h,063h,020h,026h,020h,045h,066h,066h,065h,063h,074h,069h,076h,065h,020h	; 0090
	defb 053h,06fh,075h,06eh,064h,020h,020h,056h,065h,072h,02eh,020h,031h,02eh,032h,020h	; 00A0
	defb 020h,028h,063h,029h,020h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,041h	; 00B0
	defb 04ch,050h,048h,041h,020h,044h,045h,04eh,053h,048h,049h,020h,043h,06fh,02eh,02ch	; 00C0
	defb 020h,04ch,074h,064h,02eh,020h,020h,031h,039h,039h,030h,020h,02fh,020h,046h,065h	; 00D0
	defb 062h,072h,075h,061h,072h,079h,020h,02fh,020h,031h,038h,020h,062h,079h,020h,04dh	; 00E0
	defb 02eh,043h,068h,069h,062h,061h,020h,020h,020h,020h,03ch,05eh,05fh,05eh,03eh,020h	; 00F0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0100
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0110
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0120
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0130
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0140
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0150
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0160
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0170
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0180
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0190
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01A0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01B0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01C0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01D0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01E0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01F0
; MusicData [C] seven addresses, then the tunes as text and the tables of instruments, samples and effects
; the bytes come from the dump (build/m1_music.bin)
	incbin "build/m1_music.bin"
; Driver_Start [C] stack, clears the RAM, then the main loop
Driver_Start:
	ld sp,0fffdh	; D000
	jp Ram_Clear	; D003
loc_D006:
	call loc_D06B	; D006
	call loc_D09D	; D009
	call loc_D0C6	; D00C
	call loc_D0F4	; D00F
	call Driver_InitChip	; D012
	call loc_F490	; D015
	xor a	; D018
	out (008h),a	; D019
	ld a,0ffh	; D01B
	ld (0f805h),a	; D01D
	im 1	; D020
	ei	; D022
; Main_Loop [C] command, SSG effects, music, end of samples
Main_Loop:
	call Command_Read	; D023
	call Ssg_Tick	; D026
	call Music_Tick	; D029
	call loc_D429	; D02C
	call AdpcmB_CheckEnd	; D02F
	jr Main_Loop	; D032
; Driver_InitChip [I] calls the start values of each part
Driver_InitChip:
	call loc_D10C	; D034
	call loc_D11C	; D037
	call loc_D144	; D03A
	call loc_D16D	; D03D
	call loc_D106	; D040
	call loc_D18F	; D043
	call loc_D1C7	; D046
	call loc_D1D4	; D049
	ret	; D04C
; Ram_Clear [C] $F800 to $FFFB
Ram_Clear:
	xor a	; D04D
	ld hl,0f800h	; D04E
	ld (hl),a	; D051
	ld de,0f801h	; D052
	ld bc,007fbh	; D055
	ldir	; D058
	jp loc_D006	; D05A
	defb 0afh,021h,000h,0f8h,077h,011h,001h,0f8h,001h,0f0h,007h,0edh,0b0h,0c9h	; D05D
loc_D06B:
	ld hl,dat_D072	; D06B
	call Ym_WriteListA	; D06E
	ret	; D071
dat_D072:
	defb 000h,000h,001h,010h,002h,000h,003h,020h,004h,000h,005h,030h,008h,000h,009h,000h	; D072
	defb 00ah,000h,00bh,000h,00ch,030h,006h,001h,00dh,009h,000h,040h,001h,000h,002h,080h	; D082
	defb 003h,000h,004h,000h,005h,001h,007h,0ffh,00dh,008h,0ffh	; D092
loc_D09D:
	ld hl,0ff10h	; D09D
	ld de,dat_D0BA	; D0A0
	ld c,003h	; D0A3
loc_D0A5:
	ld b,004h	; D0A5
	push hl	; D0A7
loc_D0A8:
	ld a,(de)	; D0A8
	ld (hl),a	; D0A9
	inc hl	; D0AA
	inc de	; D0AB
	djnz loc_D0A8	; D0AC
	pop hl	; D0AE
	ld a,l	; D0AF
	add a,040h	; D0B0
	jr nc,loc_D0B5	; D0B2
	inc h	; D0B4
loc_D0B5:
	ld l,a	; D0B5
	dec c	; D0B6
	jr nz,loc_D0A5	; D0B7
	ret	; D0B9
dat_D0BA:
	defb 000h,008h,001h,008h,002h,009h,002h,010h,004h,00ah,004h,020h	; D0BA
loc_D0C6:
	ld ix,0ff00h	; D0C6
	ld hl,dat_D0E8	; D0CA
	ld d,000h	; D0CD
	ld e,040h	; D0CF
	ld b,003h	; D0D1
loc_D0D3:
	ld a,(hl)	; D0D3
	ld (ix+31),a	; D0D4
	inc hl	; D0D7
	inc hl	; D0D8
	ld a,(hl)	; D0D9
	ld (ix+46),a	; D0DA
	inc hl	; D0DD
	ld a,(hl)	; D0DE
	ld (ix+47),a	; D0DF
	inc hl	; D0E2
	add ix,de	; D0E3
	djnz loc_D0D3	; D0E5
	ret	; D0E7
dat_D0E8:
	defb 001h,000h,048h,004h,002h,000h,048h,004h,003h,000h,048h,004h	; D0E8
loc_D0F4:
	ld hl,dat_D0FB	; D0F4
	call Ym_WriteListA	; D0F7
	ret	; D0FA
dat_D0FB:
	defb 021h,000h,024h,09fh,025h,002h,026h,0c8h,027h,00fh,0ffh	; D0FB
loc_D106:
	ld a,078h	; D106
	ld (0f833h),a	; D108
	ret	; D10B
loc_D10C:
	ld hl,dat_D113	; D10C
	call Ym_WriteListA	; D10F
	ret	; D112
dat_D113:
	defb 010h,001h,01ch,0bfh,01ch,000h,01bh,000h,0ffh	; D113
loc_D11C:
	ld hl,dat_D129	; D11C
	call Ym_WriteListB	; D11F
	ld a,(dat_D12A)	; D122
	ld (0f80ch),a	; D125
	ret	; D128
dat_D129:
	defb 001h	; D129
dat_D12A:
	defb 000h,008h,000h,009h,000h,00ah,000h,00bh,000h,00ch,000h,00dh,000h,014h,000h,01ch	; D12A
	defb 000h,024h,001h,02ch,000h,000h,010h,000h,0bfh,0ffh	; D13A
loc_D144:
	ld hl,dat_D405	; D144
	ld ix,0fa00h	; D147
	ld c,006h	; D14B
	ld de,00040h	; D14D
loc_D150:
	push ix	; D150
	ld b,006h	; D152
loc_D154:
	ld a,(hl)	; D154
	ld (ix+26),a	; D155
	inc hl	; D158
	inc ix	; D159
	djnz loc_D154	; D15B
	pop ix	; D15D
	ld (ix+17),006h	; D15F
	ld (ix+20),006h	; D163
	add ix,de	; D167
	dec c	; D169
	jr nz,loc_D150	; D16A
	ret	; D16C
loc_D16D:
	ld hl,dat_D18B	; D16D
	ld ix,0fb80h	; D170
	ld a,(hl)	; D174
	ld (ix+17),a	; D175
	ld (ix+20),a	; D178
	inc hl	; D17B
	ld a,(hl)	; D17C
	ld (ix+31),a	; D17D
	inc hl	; D180
	ld a,(hl)	; D181
	ld (ix+46),a	; D182
	inc hl	; D185
	ld a,(hl)	; D186
	ld (ix+47),a	; D187
	ret	; D18A
dat_D18B:
	defb 004h,001h,048h,004h	; D18B
loc_D18F:
	ld a,(0f805h)	; D18F
	and a	; D192
	jr z,loc_D1AC	; D193
	ld a,028h	; D195
	di	; D197
	out (004h),a	; D198
	ld b,004h	; D19A
	ld ix,dat_D1C3	; D19C
loc_D1A0:
	ld a,(ix+0)	; D1A0
	out (005h),a	; D1A3
	inc ix	; D1A5
	nop	; D1A7
	djnz loc_D1A0	; D1A8
	ei	; D1AA
	ret	; D1AB
loc_D1AC:
	ld a,028h	; D1AC
	nop	; D1AE
	out (004h),a	; D1AF
	ld b,004h	; D1B1
	ld ix,dat_D1C3	; D1B3
loc_D1B7:
	ld a,(ix+0)	; D1B7
	out (005h),a	; D1BA
	inc ix	; D1BC
	nop	; D1BE
	djnz loc_D1B7	; D1BF
	nop	; D1C1
	ret	; D1C2
dat_D1C3:
	defb 001h,002h,005h,006h	; D1C3
loc_D1C7:
	ld ix,0f900h	; D1C7
	ld hl,dat_D201	; D1CB
	ld b,004h	; D1CE
	call loc_D1E1	; D1D0
	ret	; D1D3
loc_D1D4:
	ld ix,0f880h	; D1D4
	ld hl,dat_D209	; D1D8
	ld b,002h	; D1DB
	call loc_D1E1	; D1DD
	ret	; D1E0
loc_D1E1:
	ld d,000h	; D1E1
	ld e,040h	; D1E3
loc_D1E5:
	ld a,(hl)	; D1E5
	ld (ix+16),a	; D1E6
	inc hl	; D1E9
	ld a,(hl)	; D1EA
	ld (ix+17),a	; D1EB
	ld (ix+20),a	; D1EE
	inc hl	; D1F1
	ld a,(hl)	; D1F2
	ld (ix+18),a	; D1F3
	inc hl	; D1F6
	ld a,(hl)	; D1F7
	ld (ix+31),a	; D1F8
	inc hl	; D1FB
	add ix,de	; D1FC
	djnz loc_D1E5	; D1FE
	ret	; D200
dat_D201:
	defb 001h,006h,005h,001h,002h,006h,006h,002h	; D201
dat_D209:
	defb 001h,004h,001h,003h,002h,004h,002h,026h	; D209
loc_D211:
	ld ix,0f900h	; D211
	ld e,040h	; D215
	ld d,000h	; D217
	ld b,004h	; D219
loc_D21B:
	push bc	; D21B
	ld a,(ix+31)	; D21C
	call loc_EB73	; D21F
	pop bc	; D222
	add ix,de	; D223
	djnz loc_D21B	; D225
	ret	; D227
; Command_Read [C] takes the byte left by the 68000 at $F800
Command_Read:
	ld hl,00110h	; D228
	ld a,(hl)	; D22B
	and a	; D22C
	jr nz,loc_D23C	; D22D
	ld hl,0f802h	; D22F
	ld a,(hl)	; D232
	and a	; D233
	jr nz,loc_D23C	; D234
	ld hl,0f800h	; D236
	ld a,(hl)	; D239
	and a	; D23A
	ret z	; D23B
loc_D23C:
	ld (hl),000h	; D23C
	cp 004h	; D23E
	jr c,loc_D24F	; D240
	cp 020h	; D242
	jp c,Command_Tune	; D244
	cp 0f0h	; D247
	jp c,Command_Effect	; D249
	jp Command_Special	; D24C
loc_D24F:
	cp 001h	; D24F
	jr z,loc_D25C	; D251
	cp 002h	; D253
	jr z,Cmd02_LogoTune	; D255
	cp 003h	; D257
	jr z,loc_D27A	; D259
	ret	; D25B
loc_D25C:
	xor a	; D25C
	ld (0f805h),a	; D25D
	call Tune_Stop	; D260
	di	; D263
	ld hl,0fffdh	; D264
	ld (hl),0c3h	; D267
	ld (0fffeh),hl	; D269
	ld sp,hl	; D26C
	xor a	; D26D
	out (008h),a	; D26E
	ld a,001h	; D270
	out (00ch),a	; D272
	jp 0fffdh	; D274
; Cmd02_LogoTune [C] command $02, sent by the system ROM for its logo: plays tune $02, the NEO-GEO jingle
Cmd02_LogoTune:
	jp Command_Tune	; D277
loc_D27A:
	xor a	; D27A
	ld (0f805h),a	; D27B
	call Tune_Stop	; D27E
	ret	; D281
; Command_Effect [C] codes $20 to $EF: record of 3 bytes in the effect table ($020C)
Command_Effect:
	sub 020h	; D282
	ld l,a	; D284
	ld h,000h	; D285
	ld e,l	; D287
	ld d,h	; D288
	add hl,de	; D289
	add hl,de	; D28A
	ex de,hl	; D28B
	ld hl,(0020ch)	; D28C
	add hl,de	; D28F
	ld a,(hl)	; D290
	and a	; D291
	jp nz,loc_D351	; D292
	inc hl	; D295
	ld a,(hl)	; D296
	ld c,a	; D297
	and 00fh	; D298
	jp nz,Effect_Fm	; D29A
	ld a,c	; D29D
	and 070h	; D29E
	jp nz,Effect_Ssg	; D2A0
	ret	; D2A3
; Command_Tune [C] codes $04 to $1F: 11 addresses in the tune table ($0200)
Command_Tune:
	ld (0f830h),a	; D2A4
	call Tune_Stop	; D2A7
	ld a,(0f830h)	; D2AA
	ld hl,(00200h)	; D2AD
	call Tune_GetAddress	; D2B0
	ld de,0f900h	; D2B3
	ld ix,0f900h	; D2B6
	call Tune_SetChannels	; D2BA
	call loc_D2CE	; D2BD
	ld a,03fh	; D2C0
	ld (0f80ch),a	; D2C2
	push hl	; D2C5
	ld hl,dat_D39C	; D2C6
	call Ym_WriteListB	; D2C9
	pop hl	; D2CC
	ret	; D2CD
loc_D2CE:
	xor a	; D2CE
	ld hl,0f808h	; D2CF
	ld (hl),a	; D2D2
	inc hl	; D2D3
	ld (hl),a	; D2D4
	inc hl	; D2D5
	ld (hl),a	; D2D6
	ret	; D2D7
; Tune_SetChannels [C] copies the 11 addresses to the channels
Tune_SetChannels:
	ld b,00bh	; D2D8
loc_D2DA:
	ld a,(hl)	; D2DA
	ld (de),a	; D2DB
	inc hl	; D2DC
	inc de	; D2DD
	ld a,(hl)	; D2DE
	ld (de),a	; D2DF
	ld a,(ix+0)	; D2E0
	ld (ix+2),a	; D2E3
	ld a,(ix+1)	; D2E6
	ld (ix+3),a	; D2E9
	call loc_D305	; D2EC
	call loc_D334	; D2EF
	ld (ix+32),001h	; D2F2
	inc hl	; D2F6
	dec de	; D2F7
	ld a,e	; D2F8
	add a,040h	; D2F9
	ld e,a	; D2FB
	jr nc,loc_D2FF	; D2FC
	inc d	; D2FE
loc_D2FF:
	push de	; D2FF
	pop ix	; D300
	djnz loc_D2DA	; D302
	ret	; D304
loc_D305:
	xor a	; D305
	ld (ix+4),a	; D306
	ld (ix+5),a	; D309
	ld (ix+6),a	; D30C
	ld (ix+7),a	; D30F
	ld (ix+8),a	; D312
	ld (ix+9),a	; D315
	ld (ix+10),a	; D318
	ld (ix+11),a	; D31B
	ld (ix+12),a	; D31E
	ld (ix+13),a	; D321
	ld (ix+14),a	; D324
	ld (ix+15),a	; D327
	ld (ix+21),a	; D32A
	ld (ix+22),a	; D32D
	ld (ix+23),a	; D330
	ret	; D333
loc_D334:
	xor a	; D334
	ld (ix+32),a	; D335
	ld (ix+33),a	; D338
	ld (ix+34),a	; D33B
	ld (ix+35),a	; D33E
	ld (ix+56),a	; D341
	ld (ix+60),a	; D344
	ld (ix+61),a	; D347
	ld (ix+62),a	; D34A
	ld (ix+63),a	; D34D
	ret	; D350
loc_D351:
	ld c,a	; D351
	bit 7,a	; D352
	jp nz,loc_D46E	; D354
	and 001h	; D357
	jr z,loc_D361	; D359
	ld ix,0fa00h	; D35B
	jr loc_D398	; D35F
loc_D361:
	ld a,c	; D361
	and 002h	; D362
	jr z,loc_D36C	; D364
	ld ix,0fa40h	; D366
	jr loc_D398	; D36A
loc_D36C:
	ld a,c	; D36C
	and 004h	; D36D
	jr z,loc_D377	; D36F
	ld ix,0fa80h	; D371
	jr loc_D398	; D375
loc_D377:
	ld a,c	; D377
	and 008h	; D378
	jr z,loc_D382	; D37A
	ld ix,0fac0h	; D37C
	jr loc_D398	; D380
loc_D382:
	ld a,c	; D382
	and 010h	; D383
	jr z,loc_D38D	; D385
	ld ix,0fb00h	; D387
	jr loc_D398	; D38B
loc_D38D:
	ld a,c	; D38D
	and 020h	; D38E
	ret z	; D390
	ld ix,0fb40h	; D391
	jr loc_D398	; D395
	defb 0c9h	; D397
loc_D398:
	call Effect_AdpcmA	; D398
	ret	; D39B
dat_D39C:
	defb 001h,03fh,0ffh	; D39C
; Effect_AdpcmA [I] effect on an ADPCM-A channel
Effect_AdpcmA:
	ld d,a	; D39F
	ld a,(0f80ch)	; D3A0
	cp 010h	; D3A3
	jr nc,loc_D3B4	; D3A5
	ld a,03fh	; D3A7
	ld (0f80ch),a	; D3A9
	push hl	; D3AC
	ld hl,dat_D39C	; D3AD
	call Ym_WriteListB	; D3B0
	pop hl	; D3B3
loc_D3B4:
	inc hl	; D3B4
	inc hl	; D3B5
	ld a,(hl)	; D3B6
	ld (0f810h),a	; D3B7
	ld b,a	; D3BA
	ld a,d	; D3BB
	cp 008h	; D3BC
	jr nc,loc_D3D4	; D3BE
	ld a,(ix+32)	; D3C0
	and a	; D3C3
	ret nz	; D3C4
	call AdpcmA_KeyOff	; D3C5
	ld a,b	; D3C8
	call Sample_GetOffset	; D3C9
	ld hl,(00204h)	; D3CC
	add hl,de	; D3CF
	call loc_D3ED	; D3D0
	ret	; D3D3
loc_D3D4:
	ld a,(ix+20)	; D3D4
	ld (ix+17),a	; D3D7
	call AdpcmA_KeyOff	; D3DA
	ld a,b	; D3DD
	call Sample_GetOffset	; D3DE
	ld hl,(00204h)	; D3E1
	add hl,de	; D3E4
	call loc_D3ED	; D3E5
	ld (ix+17),008h	; D3E8
	ret	; D3EC
loc_D3ED:
	call AdpcmA_SetAddresses	; D3ED
	call loc_D3F7	; D3F0
	call loc_EECC	; D3F3
	ret	; D3F6
loc_D3F7:
	ld a,(ix+30)	; D3F7
	di	; D3FA
	out (c),a	; D3FB
	ld a,(hl)	; D3FD
	inc c	; D3FE
	out (c),a	; D3FF
	ei	; D401
	dec c	; D402
	inc hl	; D403
	ret	; D404
dat_D405:
	defb 010h,018h,020h,028h,008h,001h,011h,019h,021h,029h,009h,002h,012h,01ah,022h,02ah	; D405
	defb 00ah,004h,013h,01bh,023h,02bh,00bh,008h,014h,01ch,024h,02ch,00ch,010h,015h,01dh	; D415
	defb 025h,02dh,00dh,020h	; D425
loc_D429:
	ld ix,0fac0h	; D429
	ld de,00040h	; D42D
	ld b,003h	; D430
	ld c,008h	; D432
loc_D434:
	ld a,(ix+17)	; D434
	cp 008h	; D437
	jr nz,loc_D449	; D439
	in a,(006h)	; D43B
	and c	; D43D
	jr z,loc_D449	; D43E
	call loc_D450	; D440
	ld a,(ix+20)	; D443
	ld (ix+17),a	; D446
loc_D449:
	sla c	; D449
	add ix,de	; D44B
	djnz loc_D434	; D44D
	ret	; D44F
loc_D450:
	push bc	; D450
	ld b,a	; D451
	ld a,01ch	; D452
	di	; D454
	out (004h),a	; D455
	ld a,b	; D457
	nop	; D458
	nop	; D459
	out (005h),a	; D45A
	ei	; D45C
	push af	; D45D
	pop af	; D45E
	nop	; D45F
	nop	; D460
	ld a,01ch	; D461
	di	; D463
	out (004h),a	; D464
	xor a	; D466
	nop	; D467
	nop	; D468
	out (005h),a	; D469
	ei	; D46B
	pop bc	; D46C
	ret	; D46D
loc_D46E:
	ld ix,0fb80h	; D46E
	inc hl	; D472
	inc hl	; D473
	ld a,(hl)	; D474
	ld (0f812h),a	; D475
	call loc_F256	; D478
	ld (ix+17),008h	; D47B
	ret	; D47F
; AdpcmB_CheckEnd [I] end of an ADPCM-B sample (port 6, bit 7)
AdpcmB_CheckEnd:
	ld ix,0fb80h	; D480
	ld a,(ix+17)	; D484
	cp 008h	; D487
	ret nz	; D489
	in a,(006h)	; D48A
	and 080h	; D48C
	ret z	; D48E
	call loc_D450	; D48F
	ld a,(ix+20)	; D492
	ld (ix+17),a	; D495
	ld b,(ix+56)	; D498
	call loc_F0A8	; D49B
	ret	; D49E
; Effect_Fm [I] effect on FM channels (table at $0202)
Effect_Fm:
	ld a,c	; D49F
	cp 004h	; D4A0
	jr z,loc_D4AD	; D4A2
	cp 008h	; D4A4
	jr z,loc_D4B7	; D4A6
	cp 00ch	; D4A8
	jr z,loc_D4C8	; D4AA
	ret	; D4AC
loc_D4AD:
	ld ix,0f880h	; D4AD
	ld iy,0f980h	; D4B1
	jr loc_D4BF	; D4B5
loc_D4B7:
	ld ix,0f8c0h	; D4B7
	ld iy,0f9c0h	; D4BB
loc_D4BF:
	ld bc,00000h	; D4BF
	inc hl	; D4C2
	ld a,(hl)	; D4C3
	call loc_D4DA	; D4C4
	ret	; D4C7
loc_D4C8:
	call loc_D4AD	; D4C8
	ld bc,00020h	; D4CB
	ld ix,0f8c0h	; D4CE
	ld iy,0f9c0h	; D4D2
	call loc_D4DA	; D4D6
	ret	; D4D9
loc_D4DA:
	push af	; D4DA
	ld hl,(00202h)	; D4DB
	add hl,bc	; D4DE
	add a,a	; D4DF
	rst 010h	; D4E0
	ld (ix+0),l	; D4E1
	ld (ix+1),h	; D4E4
	ld (ix+32),001h	; D4E7
	ld (ix+34),000h	; D4EB
	ld (ix+35),000h	; D4EF
	ld (iy+17),008h	; D4F3
	pop af	; D4F7
	ret	; D4F8
; Effect_Ssg [C] effect on one, two or three SSG channels
Effect_Ssg:
	ld a,c	; D4F9
	cp 010h	; D4FA
	jr z,loc_D517	; D4FC
	cp 020h	; D4FE
	jr z,loc_D51D	; D500
	cp 040h	; D502
	jr z,loc_D523	; D504
	cp 030h	; D506
	jr z,loc_D530	; D508
	cp 050h	; D50A
	jr z,loc_D549	; D50C
	cp 060h	; D50E
	jr z,loc_D562	; D510
	cp 070h	; D512
	jr z,loc_D57B	; D514
	ret	; D516
loc_D517:
	ld ix,0ff00h	; D517
	jr loc_D527	; D51B
loc_D51D:
	ld ix,0ff40h	; D51D
	jr loc_D527	; D521
loc_D523:
	ld ix,0ff80h	; D523
loc_D527:
	ld de,00000h	; D527
	inc hl	; D52A
	ld a,(hl)	; D52B
	call loc_D59E	; D52C
	ret	; D52F
loc_D530:
	inc hl	; D530
	ld a,(hl)	; D531
	and 00fh	; D532
	ld ix,0ff00h	; D534
	ld de,00000h	; D538
	call loc_D59E	; D53B
	ld ix,0ff40h	; D53E
	ld de,00020h	; D542
	call loc_D59E	; D545
	ret	; D548
loc_D549:
	inc hl	; D549
	ld a,(hl)	; D54A
	and 00fh	; D54B
	ld ix,0ff00h	; D54D
	ld de,00000h	; D551
	call loc_D59E	; D554
	ld ix,0ff80h	; D557
	ld de,00040h	; D55B
	call loc_D59E	; D55E
	ret	; D561
loc_D562:
	inc hl	; D562
	ld a,(hl)	; D563
	and 00fh	; D564
	ld ix,0ff40h	; D566
	ld de,00020h	; D56A
	call loc_D59E	; D56D
	ld ix,0ff80h	; D570
	ld de,00040h	; D574
	call loc_D59E	; D577
	ret	; D57A
loc_D57B:
	inc hl	; D57B
	ld a,(hl)	; D57C
	and 00fh	; D57D
	ld ix,0ff00h	; D57F
	ld de,00000h	; D583
	call loc_D59E	; D586
	ld ix,0ff40h	; D589
	ld de,00020h	; D58D
	call loc_D59E	; D590
	ld ix,0ff80h	; D593
	ld de,00040h	; D597
	call loc_D59E	; D59A
	ret	; D59D
loc_D59E:
	push af	; D59E
	call SsgText_End	; D59F
	pop af	; D5A2
	push af	; D5A3
	ld hl,(00208h)	; D5A4
	add hl,de	; D5A7
	add a,a	; D5A8
	rst 010h	; D5A9
	ld (ix+0),l	; D5AA
	ld (ix+1),h	; D5AD
	ld (ix+32),001h	; D5B0
	pop af	; D5B4
	ret	; D5B5
; Command_Special [C] codes $F0 to $FF
Command_Special:
	cp 0f2h	; D5B6
	jr c,loc_D5CB	; D5B8
	cp 0f2h	; D5BA
	jr z,loc_D5D6	; D5BC
	cp 0f3h	; D5BE
	jr z,loc_D5E3	; D5C0
	cp 0f4h	; D5C2
	jr z,loc_D5CB	; D5C4
	cp 0ffh	; D5C6
	jr z,loc_D5F3	; D5C8
	ret	; D5CA
loc_D5CB:
	ld b,a	; D5CB
	ld a,(0f808h)	; D5CC
	and a	; D5CF
	ret nz	; D5D0
	ld a,b	; D5D1
	ld (0f808h),a	; D5D2
	ret	; D5D5
loc_D5D6:
	ld a,(0f833h)	; D5D6
	ld (0f83dh),a	; D5D9
	call Tune_Save	; D5DC
	call Tune_Stop	; D5DF
	ret	; D5E2
loc_D5E3:
	call Tune_Restore	; D5E3
	ld a,(0f83dh)	; D5E6
	ld (0f833h),a	; D5E9
	call loc_DA8C	; D5EC
	call loc_DAAB	; D5EF
	ret	; D5F2
loc_D5F3:
	call Tune_Stop	; D5F3
	ret	; D5F6
; Tune_Save [C] copies the state of the channels to $FC00: command $F2
Tune_Save:
	ld hl,0f900h	; D5F7
	ld de,0fc00h	; D5FA
	ld bc,002c0h	; D5FD
	ldir	; D600
	ret	; D602
; Tune_Restore [C] puts the saved tune back: command $F3
Tune_Restore:
	call loc_D634	; D603
	ld hl,0fc00h	; D606
	ld de,0f900h	; D609
	ld bc,002c0h	; D60C
	ldir	; D60F
	call loc_D64A	; D611
	call loc_D211	; D614
	call loc_D660	; D617
	call loc_D68A	; D61A
	ld ix,0fb80h	; D61D
	ld a,(ix+31)	; D621
	call loc_F085	; D624
	ld b,(ix+56)	; D627
	call AdpcmB_SetVolume	; D62A
	call loc_F193	; D62D
	call loc_D69F	; D630
	ret	; D633
loc_D634:
	ld ix,0f911h	; D634
	ld de,00040h	; D638
	ld hl,0f870h	; D63B
	ld b,00bh	; D63E
loc_D640:
	ld a,(ix+0)	; D640
	ld (hl),a	; D643
	inc hl	; D644
	add ix,de	; D645
	djnz loc_D640	; D647
	ret	; D649
loc_D64A:
	ld ix,0f911h	; D64A
	ld de,00040h	; D64E
	ld hl,0f870h	; D651
	ld b,00bh	; D654
loc_D656:
	ld a,(hl)	; D656
	ld (ix+0),a	; D657
	inc hl	; D65A
	add ix,de	; D65B
	djnz loc_D656	; D65D
	ret	; D65F
loc_D660:
	ld iy,0f900h	; D660
	ld ix,0fc00h	; D664
	ld de,00040h	; D668
	ld b,004h	; D66B
loc_D66D:
	ld c,(ix+20)	; D66D
	ld a,0b4h	; D670
	add a,(ix+16)	; D672
	di	; D675
	out (c),a	; D676
	ld a,(ix+30)	; D678
	ld (iy+30),a	; D67B
	inc c	; D67E
	out (c),a	; D67F
	ei	; D681
	dec c	; D682
	add ix,de	; D683
	add iy,de	; D685
	djnz loc_D66D	; D687
	ret	; D689
loc_D68A:
	ld ix,0f900h	; D68A
	ld de,00040h	; D68E
	ld b,004h	; D691
loc_D693:
	push bc	; D693
	ld h,000h	; D694
	call loc_DE1A	; D696
	pop bc	; D699
	add ix,de	; D69A
	djnz loc_D693	; D69C
	ret	; D69E
loc_D69F:
	ld ix,0fa00h	; D69F
	ld b,004h	; D6A3
loc_D6A5:
	push bc	; D6A5
	ld a,(ix+36)	; D6A6
	call Sample_GetOffset	; D6A9
	ld hl,(00204h)	; D6AC
	add hl,de	; D6AF
	call AdpcmA_SetAddresses	; D6B0
	pop bc	; D6B3
	ld de,00040h	; D6B4
	add ix,de	; D6B7
	djnz loc_D6A5	; D6B9
	ret	; D6BB
; Tune_Stop [I] stops the music before another tune
Tune_Stop:
	call loc_D6CF	; D6BC
	call loc_D6F1	; D6BF
	call loc_D722	; D6C2
	call loc_D714	; D6C5
	call Driver_InitChip	; D6C8
	call loc_D2CE	; D6CB
	ret	; D6CE
loc_D6CF:
	call loc_D6D6	; D6CF
	call loc_D6E4	; D6D2
	ret	; D6D5
loc_D6D6:
	ld c,006h	; D6D6
	xor a	; D6D8
	di	; D6D9
	out (c),a	; D6DA
	inc c	; D6DC
	ld a,0bfh	; D6DD
	out (c),a	; D6DF
	ei	; D6E1
	dec c	; D6E2
	ret	; D6E3
loc_D6E4:
	ld a,001h	; D6E4
	di	; D6E6
	out (c),a	; D6E7
	inc c	; D6E9
	xor a	; D6EA
	nop	; D6EB
	out (c),a	; D6EC
	ei	; D6EE
	dec c	; D6EF
	ret	; D6F0
loc_D6F1:
	call loc_D6F8	; D6F1
	call loc_D707	; D6F4
	ret	; D6F7
loc_D6F8:
	ld c,004h	; D6F8
	ld a,010h	; D6FA
	di	; D6FC
	out (c),a	; D6FD
	inc c	; D6FF
	ld a,001h	; D700
	out (c),a	; D702
	ei	; D704
	dec c	; D705
	ret	; D706
loc_D707:
	ld a,01bh	; D707
	di	; D709
	out (c),a	; D70A
	inc c	; D70C
	xor a	; D70D
	nop	; D70E
	out (c),a	; D70F
	ei	; D711
	dec c	; D712
	ret	; D713
loc_D714:
	ld hl,0f880h	; D714
	ld de,0f881h	; D717
	ld (hl),000h	; D71A
	ld bc,0037fh	; D71C
	ldir	; D71F
	ret	; D721
loc_D722:
	ld hl,dat_D72F	; D722
	call Ym_WriteListA	; D725
	ld hl,dat_D72F	; D728
	call Ym_WriteListB	; D72B
	ret	; D72E
dat_D72F:
	defb 041h,07fh,045h,07fh,049h,07fh,04dh,07fh,042h,07fh,046h,07fh,04ah,07fh,04eh,07fh	; D72F
	defb 0ffh	; D73F
; Nmi_Command [C] byte from the 68000: $01 and $03 act at once, the others are left at $F800
Nmi_Command:
	push af	; D740
	xor a	; D741
	out (018h),a	; D742
	in a,(000h)	; D744
	cp 001h	; D746
	jp z,loc_D75C	; D748
	cp 003h	; D74B
	jp z,loc_D785	; D74D
	ld (0f800h),a	; D750
	out (000h),a	; D753
	out (008h),a	; D755
	out (00ch),a	; D757
	pop af	; D759
	retn	; D75A
loc_D75C:
	di	; D75C
	ld (0f800h),a	; D75D
	out (000h),a	; D760
	xor a	; D762
	ld (0f805h),a	; D763
	call loc_D6CF	; D766
	call loc_D6F1	; D769
	call loc_D18F	; D76C
	call loc_D722	; D76F
	di	; D772
	ld hl,0fffdh	; D773
	ld (hl),0c3h	; D776
	ld (0fffeh),hl	; D778
	ld sp,hl	; D77B
	ld a,001h	; D77C
	out (008h),a	; D77E
	out (00ch),a	; D780
	jp 0fffdh	; D782
loc_D785:
	xor a	; D785
	ld (0f805h),a	; D786
	di	; D789
	call loc_D18F	; D78A
	call loc_D722	; D78D
	call loc_D6CF	; D790
	call loc_D6F1	; D793
	di	; D796
	ld a,003h	; D797
	ld (0f800h),a	; D799
	out (000h),a	; D79C
	out (00ch),a	; D79E
	pop af	; D7A0
	ld hl,0fffah	; D7A1
	ld sp,hl	; D7A4
	ld (hl),0fdh	; D7A5
	inc hl	; D7A7
	ld (hl),0ffh	; D7A8
	ld hl,0fffdh	; D7AA
	ld (hl),0c3h	; D7AD
	inc hl	; D7AF
	ld (hl),000h	; D7B0
	inc hl	; D7B2
	ld (hl),000h	; D7B3
	retn	; D7B5
; Irq_Timers [C] counts the two timers of the YM2610
Irq_Timers:
	push af	; D7B7
	push bc	; D7B8
	push de	; D7B9
	push hl	; D7BA
	in a,(004h)	; D7BB
	ld e,a	; D7BD
	bit 0,a	; D7BE
	jr z,loc_D7C9	; D7C0
	ld hl,0f832h	; D7C2
	inc (hl)	; D7C5
	call loc_D7DF	; D7C6
loc_D7C9:
	bit 1,e	; D7C9
	jr z,loc_D7D8	; D7CB
	call loc_D7E3	; D7CD
	ld hl,0f806h	; D7D0
	inc (hl)	; D7D3
	ld hl,0f811h	; D7D4
	inc (hl)	; D7D7
loc_D7D8:
	pop hl	; D7D8
	pop de	; D7D9
	pop bc	; D7DA
	pop af	; D7DB
	ei	; D7DC
	reti	; D7DD
loc_D7DF:
	ld b,01fh	; D7DF
	jr loc_D7E5	; D7E1
loc_D7E3:
	ld b,02fh	; D7E3
loc_D7E5:
	ld a,027h	; D7E5
	ld c,004h	; D7E7
	out (c),a	; D7E9
	inc c	; D7EB
	ld a,(0f836h)	; D7EC
	or b	; D7EF
	out (c),a	; D7F0
	ret	; D7F2
; Music_Tick [C] every second timer A: the 11 channels
Music_Tick:
	ld hl,0f832h	; D7F3
	ld a,(hl)	; D7F6
	cp 002h	; D7F7
	jp c,loc_E07E	; D7F9
	xor a	; D7FC
	ld (hl),a	; D7FD
	ld a,(0f838h)	; D7FE
	and a	; D801
	jp z,loc_D806	; D802
	ret	; D805
loc_D806:
	call Fm_Tick	; D806
	call AdpcmA_Tick	; D809
	call AdpcmB_Tick	; D80C
	call loc_E0D0	; D80F
	ret	; D812
; Fm_Tick [C] 4 channels, states at $F900
Fm_Tick:
	ld a,001h	; D813
	ld ix,0f900h	; D815
	ld de,00040h	; D819
	ld b,004h	; D81C
loc_D81E:
	push af	; D81E
	push bc	; D81F
	push de	; D820
	ld (0f837h),a	; D821
	ld e,(ix+0)	; D824
	ld d,(ix+1)	; D827
	call Fm_Channel	; D82A
	call loc_E139	; D82D
	call loc_E155	; D830
	pop de	; D833
	pop bc	; D834
	pop af	; D835
	add ix,de	; D836
	inc a	; D838
	djnz loc_D81E	; D839
	ret	; D83B
; Fm_Channel [C] one FM channel: counts the note, then reads the text
Fm_Channel:
	ld a,(ix+32)	; D83C
	and a	; D83F
	ret z	; D840
	ld c,(ix+34)	; D841
	ld b,(ix+35)	; D844
	ld a,b	; D847
	or c	; D848
	jr z,loc_D86C	; D849
	dec bc	; D84B
	ld (ix+34),c	; D84C
	ld (ix+35),b	; D84F
	call loc_D87D	; D852
	ld l,(ix+44)	; D855
	ld h,(ix+45)	; D858
	ld a,h	; D85B
	or l	; D85C
	ret z	; D85D
	dec hl	; D85E
	ld (ix+44),l	; D85F
	ld (ix+45),h	; D862
	ld a,h	; D865
	or l	; D866
	ret nz	; D867
	call loc_DDDB	; D868
	ret	; D86B
loc_D86C:
	call loc_D8C3	; D86C
	ld c,(ix+34)	; D86F
	ld b,(ix+35)	; D872
	dec bc	; D875
	ld (ix+34),c	; D876
	ld (ix+35),b	; D879
	ret	; D87C
loc_D87D:
	ld b,000h	; D87D
	ld c,002h	; D87F
	call loc_D892	; D881
	ld a,b	; D884
	and a	; D885
	ret z	; D886
	ld h,000h	; D887
	ld a,(0f808h)	; D889
	and a	; D88C
	ret nz	; D88D
	call loc_DE1A	; D88E
	ret	; D891
loc_D892:
	ld b,000h	; D892
	ld a,(ix+26)	; D894
	and a	; D897
	ret z	; D898
	ld a,(ix+27)	; D899
	dec a	; D89C
	ld (ix+27),a	; D89D
	and a	; D8A0
	ret nz	; D8A1
	ld a,(ix+12)	; D8A2
	ld (ix+27),a	; D8A5
	ld b,(ix+26)	; D8A8
	ld a,(ix+56)	; D8AB
	add a,c	; D8AE
	cp b	; D8AF
	jr nc,loc_D8B6	; D8B0
	ld (ix+56),a	; D8B2
	ret	; D8B5
loc_D8B6:
	xor a	; D8B6
	ld (ix+26),a	; D8B7
	ld (ix+27),a	; D8BA
	ld (ix+12),a	; D8BD
	ld b,000h	; D8C0
	ret	; D8C2
loc_D8C3:
	ld a,(de)	; D8C3
	cp 03fh	; D8C4
	jp z,FmText_Question	; D8C6
	cp 054h	; D8C9
	jp z,FmText_T	; D8CB
	cp 066h	; D8CE
	jp z,FmText_LowF	; D8D0
	cp 076h	; D8D3
	jp z,FmText_LowV	; D8D5
	cp 061h	; D8D8
	jp z,FmText_LowA	; D8DA
	cp 06ch	; D8DD
	jp z,FmText_LowL	; D8DF
	cp 073h	; D8E2
	jp z,FmText_LowS	; D8E4
	cp 072h	; D8E7
	jp z,FmText_LowR	; D8E9
	call loc_D975	; D8EC
	jp z,loc_DAE8	; D8EF
	cp 051h	; D8F2
	jp z,FmText_Q	; D8F4
	cp 057h	; D8F7
	jp z,FmText_W	; D8F9
	cp 041h	; D8FC
	jp c,loc_D906	; D8FE
	cp 048h	; D901
	jp c,loc_DBC6	; D903
loc_D906:
	cp 064h	; D906
	jp z,FmText_LowD	; D908
	cp 056h	; D90B
	jp z,FmText_V	; D90D
	cp 065h	; D910
	jp z,FmText_LowE	; D912
	cp 052h	; D915
	jp z,FmText_R	; D917
	cp 04fh	; D91A
	jp z,FmText_O	; D91C
	cp 05ah	; D91F
	jp z,FmText_Z	; D921
	cp 03ch	; D924
	jp z,FmText_Less	; D926
	cp 03eh	; D929
	jp z,FmText_Greater	; D92B
	cp 07bh	; D92E
	jp z,FmText_BraceOpen	; D930
	cp 07dh	; D933
	jp z,FmText_BraceClose	; D935
	cp 05bh	; D938
	jp z,FmText_BracketOpen	; D93A
	cp 05dh	; D93D
	jp z,FmText_BracketClose	; D93F
	cp 028h	; D942
	jp z,FmText_ParenOpen	; D944
	cp 029h	; D947
	jp z,FmText_ParenClose	; D949
	cp 02fh	; D94C
	jp z,FmText_Slash	; D94E
	cp 07ch	; D951
	jp z,FmText_Bar	; D953
	cp 02ah	; D956
	jp z,FmText_Star	; D958
	cp 024h	; D95B
	jp z,FmText_Dollar	; D95D
	cp 025h	; D960
	jp z,FmText_Percent	; D962
	cp 03dh	; D965
	jp z,FmText_Equal	; D967
	cp 0feh	; D96A
	jp z,FmText_CodeFE	; D96C
	cp 0ffh	; D96F
	jp z,FmText_End	; D971
	ret	; D974
loc_D975:
	cp 001h	; D975
	ret z	; D977
	cp 002h	; D978
	ret z	; D97A
	cp 004h	; D97B
	ret z	; D97D
	cp 008h	; D97E
	ret z	; D980
	cp 010h	; D981
	ret z	; D983
	cp 020h	; D984
	ret z	; D986
	cp 040h	; D987
	ret z	; D989
	cp 003h	; D98A
	ret z	; D98C
	cp 006h	; D98D
	ret z	; D98F
	cp 00ch	; D990
	ret z	; D992
	cp 018h	; D993
	ret z	; D995
	cp 030h	; D996
	ret z	; D998
	cp 060h	; D999
	ret z	; D99B
	cp 0c0h	; D99C
	ret z	; D99E
	cp 02eh	; D99F
	ret z	; D9A1
	ret	; D9A2
; FmText_LowF [C] letter f of the text
FmText_LowF:
	inc de	; D9A3
	ld a,022h	; D9A4
	ld c,004h	; D9A6
	di	; D9A8
	out (c),a	; D9A9
	inc c	; D9AB
	ld a,(de)	; D9AC
	and a	; D9AD
	jr z,loc_D9B4	; D9AE
	and 007h	; D9B0
	set 3,a	; D9B2
loc_D9B4:
	out (c),a	; D9B4
	ei	; D9B6
	dec c	; D9B7
	inc de	; D9B8
	jp loc_D8C3	; D9B9
; FmText_LowV [C] letter v of the text
FmText_LowV:
	inc de	; D9BC
	ld c,(ix+17)	; D9BD
	ld a,0b4h	; D9C0
	add a,(ix+16)	; D9C2
	di	; D9C5
	out (c),a	; D9C6
	inc c	; D9C8
	ld a,(ix+30)	; D9C9
	and 0f8h	; D9CC
	ld b,a	; D9CE
	ld a,(de)	; D9CF
	and 007h	; D9D0
	or b	; D9D2
	out (c),a	; D9D3
	ei	; D9D5
	ld (ix+30),a	; D9D6
	inc de	; D9D9
	jp loc_D8C3	; D9DA
; FmText_LowA [C] letter a of the text
FmText_LowA:
	inc de	; D9DD
	ld a,(de)	; D9DE
	ld b,a	; D9DF
	ld (ix+28),a	; D9E0
	and 030h	; D9E3
	ld c,a	; D9E5
	ld a,(ix+30)	; D9E6
	and 0cfh	; D9E9
	or c	; D9EB
	ld (ix+30),a	; D9EC
	call loc_DA5A	; D9EF
	call loc_D9F9	; D9F2
	inc de	; D9F5
	jp loc_D8C3	; D9F6
loc_D9F9:
	push de	; D9F9
	ld c,(ix+17)	; D9FA
	ld l,(ix+58)	; D9FD
	ld h,(ix+59)	; DA00
	push hl	; DA03
	pop iy	; DA04
	ld hl,dat_DA38	; DA06
	ld e,009h	; DA09
	ld d,004h	; DA0B
loc_DA0D:
	call loc_DA15	; DA0D
	dec d	; DA10
	jr nz,loc_DA0D	; DA11
	pop de	; DA13
	ret	; DA14
loc_DA15:
	push de	; DA15
	ld a,(hl)	; DA16
	and b	; DA17
	jr z,loc_DA1E	; DA18
	ld d,080h	; DA1A
	jr loc_DA20	; DA1C
loc_DA1E:
	ld d,000h	; DA1E
loc_DA20:
	inc hl	; DA20
	ld a,(hl)	; DA21
	add a,(ix+16)	; DA22
	di	; DA25
	out (c),a	; DA26
	inc c	; DA28
	ld a,(iy+1)	; DA29
	or d	; DA2C
	out (c),a	; DA2D
	ei	; DA2F
	dec c	; DA30
	ld d,000h	; DA31
	add iy,de	; DA33
	inc hl	; DA35
	pop de	; DA36
	ret	; DA37
dat_DA38:
	defb 001h,060h,002h,068h,004h,064h,008h,06ch	; DA38
; FmText_LowL [I] letter l of the text: left
FmText_LowL:
	ld b,080h	; DA40
	jr loc_DA4A	; DA42
; FmText_LowS [I] letter s of the text: both sides
FmText_LowS:
	ld b,0c0h	; DA44
	jr loc_DA4A	; DA46
; FmText_LowR [I] letter r of the text: right
FmText_LowR:
	ld b,040h	; DA48
loc_DA4A:
	ld a,(ix+30)	; DA4A
	and 03ch	; DA4D
	or b	; DA4F
	ld (ix+30),a	; DA50
	call loc_DA5A	; DA53
	inc de	; DA56
	jp loc_D8C3	; DA57
loc_DA5A:
	ld c,(ix+17)	; DA5A
	ld a,0b4h	; DA5D
	add a,(ix+16)	; DA5F
	di	; DA62
	out (c),a	; DA63
	inc c	; DA65
	ld a,(ix+30)	; DA66
	out (c),a	; DA69
	ei	; DA6B
	dec c	; DA6C
	ret	; DA6D
; FmText_T [C] letter T of the text
FmText_T:
	inc de	; DA6E
	ld a,(de)	; DA6F
	ld (0f833h),a	; DA70
	call loc_DA7D	; DA73
	call loc_DAAB	; DA76
	inc de	; DA79
	jp loc_D8C3	; DA7A
loc_DA7D:
	cp 032h	; DA7D
	jr nc,loc_DA83	; DA7F
	ld a,032h	; DA81
loc_DA83:
	cp 0ffh	; DA83
	jr c,loc_DA89	; DA85
	ld a,0ffh	; DA87
loc_DA89:
	ld (0f833h),a	; DA89
loc_DA8C:
	sub 032h	; DA8C
	ld l,a	; DA8E
	ld h,000h	; DA8F
	add hl,hl	; DA91
	ld c,l	; DA92
	ld b,h	; DA93
	ld hl,dat_F2F4	; DA94
	add hl,bc	; DA97
	ld a,(hl)	; DA98
	inc hl	; DA99
	ld h,(hl)	; DA9A
	ld l,a	; DA9B
	ld (0f834h),hl	; DA9C
	ld b,006h	; DA9F
loc_DAA1:
	sla l	; DAA1
	rl h	; DAA3
	djnz loc_DAA1	; DAA5
	and 003h	; DAA7
	ld l,a	; DAA9
	ret	; DAAA
loc_DAAB:
	ld c,004h	; DAAB
	ld a,024h	; DAAD
	di	; DAAF
	out (c),a	; DAB0
	inc c	; DAB2
	nop	; DAB3
	nop	; DAB4
	out (c),h	; DAB5
	ei	; DAB7
	dec c	; DAB8
	inc a	; DAB9
	push af	; DABA
	pop af	; DABB
	nop	; DABC
	nop	; DABD
	di	; DABE
	out (c),a	; DABF
	inc c	; DAC1
	nop	; DAC2
	nop	; DAC3
	out (c),l	; DAC4
	ei	; DAC6
	dec c	; DAC7
	ret	; DAC8
; FmText_Question [C] letter ? of the text
FmText_Question:
	inc de	; DAC9
	ld a,(de)	; DACA
	ld (ix+31),a	; DACB
	ld b,a	; DACE
	ld a,(0f837h)	; DACF
	cp 005h	; DAD2
	jr z,loc_DAE0	; DAD4
	cp 006h	; DAD6
	jr z,loc_DAE0	; DAD8
	ld a,(0f808h)	; DADA
	and a	; DADD
	jr nz,loc_DAE4	; DADE
loc_DAE0:
	ld a,b	; DAE0
	call loc_EB73	; DAE1
loc_DAE4:
	inc de	; DAE4
	jp loc_D8C3	; DAE5
loc_DAE8:
	call loc_DAEE	; DAE8
	jp loc_D8C3	; DAEB
loc_DAEE:
	cp 02eh	; DAEE
	jr z,loc_DAFA	; DAF0
	ld hl,00000h	; DAF2
	call loc_DB2D	; DAF5
	jr loc_DB09	; DAF8
loc_DAFA:
	ld l,(ix+40)	; DAFA
	ld h,(ix+41)	; DAFD
	ld c,l	; DB00
	ld b,h	; DB01
	srl b	; DB02
	rr c	; DB04
	add hl,bc	; DB06
	inc de	; DB07
	ld a,(de)	; DB08
loc_DB09:
	ld (ix+34),l	; DB09
	ld (ix+35),h	; DB0C
	ld (ix+40),l	; DB0F
	ld (ix+41),h	; DB12
	cp 05fh	; DB15
	ret nz	; DB17
loc_DB18:
	inc de	; DB18
	call loc_DB2D	; DB19
	ld (ix+34),l	; DB1C
	ld (ix+35),h	; DB1F
	ld (ix+40),l	; DB22
	ld (ix+41),h	; DB25
	cp 05fh	; DB28
	jr z,loc_DB18	; DB2A
	ret	; DB2C
loc_DB2D:
	call loc_DB4A	; DB2D
	ld c,a	; DB30
	ld b,000h	; DB31
	add hl,bc	; DB33
	inc de	; DB34
	ld a,(de)	; DB35
loc_DB36:
	cp 02eh	; DB36
	jr nz,loc_DB41	; DB38
	call loc_DB90	; DB3A
	inc de	; DB3D
	ld a,(de)	; DB3E
	jr loc_DB36	; DB3F
loc_DB41:
	cp 074h	; DB41
	ret nz	; DB43
	call loc_DB7B	; DB44
	inc de	; DB47
	ld a,(de)	; DB48
	ret	; DB49
loc_DB4A:
	push hl	; DB4A
	ld a,(de)	; DB4B
	ld hl,dat_DB5B	; DB4C
	ld bc,0000eh	; DB4F
	cpir	; DB52
	ld bc,0000fh	; DB54
	add hl,bc	; DB57
	ld a,(hl)	; DB58
	pop hl	; DB59
	ret	; DB5A
dat_DB5B:
	defb 001h,002h,004h,008h,010h,020h,040h,003h,006h,00ch,018h,030h,060h,0c0h,000h,000h	; DB5B
	defb 0c0h,060h,030h,018h,00ch,006h,003h,040h,020h,010h,008h,004h,002h,001h,000h,000h	; DB6B
loc_DB7B:
	ld a,c	; DB7B
	ld b,001h	; DB7C
	ld c,003h	; DB7E
loc_DB80:
	cp c	; DB80
	jr z,loc_DB8B	; DB81
	jr c,loc_DB8B	; DB83
	srl a	; DB85
	sla b	; DB87
	jr loc_DB80	; DB89
loc_DB8B:
	ld b,000h	; DB8B
	ld c,a	; DB8D
	add hl,bc	; DB8E
	ret	; DB8F
loc_DB90:
	srl b	; DB90
	rr c	; DB92
	add hl,bc	; DB94
	ret	; DB95
; FmText_Q [C] letter Q of the text
FmText_Q:
	inc de	; DB96
	ld a,(de)	; DB97
	ld (ix+43),a	; DB98
	inc de	; DB9B
	jp loc_D8C3	; DB9C
; FmText_W [C] letter W of the text
FmText_W:
	inc de	; DB9F
	ld a,(de)	; DBA0
	ld (ix+42),a	; DBA1
	and a	; DBA4
	jr nz,loc_DBAE	; DBA5
	ld (0f836h),a	; DBA7
	ld a,00fh	; DBAA
	jr loc_DBB5	; DBAC
loc_DBAE:
	or 040h	; DBAE
	ld (0f836h),a	; DBB0
	ld a,04fh	; DBB3
loc_DBB5:
	ld c,004h	; DBB5
	ld b,027h	; DBB7
	di	; DBB9
	out (c),b	; DBBA
	inc c	; DBBC
	nop	; DBBD
	nop	; DBBE
	out (c),a	; DBBF
	ei	; DBC1
	inc de	; DBC2
	jp loc_D8C3	; DBC3
loc_DBC6:
	ld b,a	; DBC6
	ld a,(ix+42)	; DBC7
	and a	; DBCA
	jr nz,loc_DBD9	; DBCB
	ld a,b	; DBCD
	call loc_DC81	; DBCE
	call loc_DBF3	; DBD1
	call loc_DCA1	; DBD4
	jr loc_DBE0	; DBD7
loc_DBD9:
	ld a,b	; DBD9
	call loc_DC81	; DBDA
	call loc_DC17	; DBDD
loc_DBE0:
	call loc_DDDB	; DBE0
	call loc_DDDF	; DBE3
	call loc_DD42	; DBE6
	call loc_DCEF	; DBE9
	ld (ix+0),e	; DBEC
	ld (ix+1),d	; DBEF
	ret	; DBF2
loc_DBF3:
	ld (ix+36),a	; DBF3
	sub 041h	; DBF6
	ld hl,dat_DC99	; DBF8
	rst 008h	; DBFB
	ld a,(hl)	; DBFC
	ld c,a	; DBFD
	call loc_DCC9	; DBFE
	ld a,c	; DC01
	add a,(ix+37)	; DC02
	ld (ix+37),000h	; DC05
	ld hl,dat_E876	; DC09
	rst 008h	; DC0C
	ld a,(hl)	; DC0D
	ld (ix+39),a	; DC0E
	inc hl	; DC11
	ld a,(hl)	; DC12
	ld (ix+38),a	; DC13
	ret	; DC16
loc_DC17:
	ld b,004h	; DC17
loc_DC19:
	push bc	; DC19
	call loc_DBF3	; DC1A
	call loc_DC54	; DC1D
	pop bc	; DC20
	inc de	; DC21
	ld a,(de)	; DC22
	call loc_DC2A	; DC23
	djnz loc_DC19	; DC26
	dec de	; DC28
	ret	; DC29
loc_DC2A:
	ld a,(de)	; DC2A
	cp 03ch	; DC2B
	jr z,loc_DC34	; DC2D
	cp 03eh	; DC2F
	jr z,loc_DC3E	; DC31
	ret	; DC33
loc_DC34:
	ld a,(ix+46)	; DC34
	cp 008h	; DC37
	jr nc,loc_DC46	; DC39
	inc a	; DC3B
	jr loc_DC46	; DC3C
loc_DC3E:
	ld a,(ix+46)	; DC3E
	cp 001h	; DC41
	jr c,loc_DC46	; DC43
	dec a	; DC45
loc_DC46:
	ld (ix+46),a	; DC46
	ld hl,dat_DEBD	; DC49
	rst 008h	; DC4C
	ld a,(hl)	; DC4D
	ld (ix+47),a	; DC4E
	inc de	; DC51
	ld a,(de)	; DC52
	ret	; DC53
loc_DC54:
	ld a,b	; DC54
	ld hl,dat_DC7C	; DC55
	rst 008h	; DC58
	ld b,(hl)	; DC59
	ld a,b	; DC5A
	ld c,(ix+17)	; DC5B
	di	; DC5E
	out (c),a	; DC5F
	inc c	; DC61
	ld a,(ix+38)	; DC62
	or (ix+47)	; DC65
	out (c),a	; DC68
	ei	; DC6A
	push af	; DC6B
	pop af	; DC6C
	dec c	; DC6D
	ld a,b	; DC6E
	sub 004h	; DC6F
	di	; DC71
	out (c),a	; DC72
	inc c	; DC74
	ld a,(ix+39)	; DC75
	out (c),a	; DC78
	ei	; DC7A
	ret	; DC7B
dat_DC7C:
	defb 000h,0a6h,0ach,0adh,0aeh	; DC7C
loc_DC81:
	push af	; DC81
	ld a,(ix+34)	; DC82
	ld c,(ix+35)	; DC85
	or c	; DC88
	jr nz,loc_DC97	; DC89
	ld a,(ix+40)	; DC8B
	ld (ix+34),a	; DC8E
	ld a,(ix+41)	; DC91
	ld (ix+35),a	; DC94
loc_DC97:
	pop af	; DC97
	ret	; DC98
dat_DC99:
	defb 068h,078h,020h,030h,040h,048h,058h,068h	; DC99
loc_DCA1:
	ld c,(ix+17)	; DCA1
	ld a,0a4h	; DCA4
	add a,(ix+16)	; DCA6
	di	; DCA9
	out (c),a	; DCAA
	inc c	; DCAC
	ld a,(ix+38)	; DCAD
	or (ix+47)	; DCB0
	out (c),a	; DCB3
	ei	; DCB5
	nop	; DCB6
	dec c	; DCB7
	ld a,0a0h	; DCB8
	add a,(ix+16)	; DCBA
	di	; DCBD
	out (c),a	; DCBE
	ld a,(ix+39)	; DCC0
	inc c	; DCC3
	out (c),a	; DCC4
	ei	; DCC6
	dec c	; DCC7
	ret	; DCC8
loc_DCC9:
	inc de	; DCC9
	ld a,(de)	; DCCA
	cp 023h	; DCCB
	jr z,loc_DCDD	; DCCD
	cp 02bh	; DCCF
	jr z,loc_DCE1	; DCD1
	cp 062h	; DCD3
	jr z,loc_DCE5	; DCD5
	cp 02dh	; DCD7
	jr z,loc_DCE9	; DCD9
	dec de	; DCDB
	ret	; DCDC
loc_DCDD:
	ld a,008h	; DCDD
	jr loc_DCEB	; DCDF
loc_DCE1:
	ld a,004h	; DCE1
	jr loc_DCEB	; DCE3
loc_DCE5:
	ld a,0f8h	; DCE5
	jr loc_DCEB	; DCE7
loc_DCE9:
	ld a,0fch	; DCE9
loc_DCEB:
	ld (ix+37),a	; DCEB
	ret	; DCEE
loc_DCEF:
	inc de	; DCEF
	ld a,(de)	; DCF0
	cp 070h	; DCF1
	jr nz,loc_DD13	; DCF3
	inc de	; DCF5
	ld a,(de)	; DCF6
	and 00fh	; DCF7
	ld hl,dat_EA4E	; DCF9
	add a,a	; DCFC
	rst 010h	; DCFD
	ld (ix+62),l	; DCFE
	ld (ix+63),h	; DD01
	ld a,(ix+36)	; DD04
	sub 041h	; DD07
	ld hl,dat_EB42	; DD09
	rst 008h	; DD0C
	ld a,(hl)	; DD0D
	ld (ix+60),a	; DD0E
	inc de	; DD11
	ret	; DD12
loc_DD13:
	xor a	; DD13
	ld (ix+60),a	; DD14
	ld (ix+61),a	; DD17
	ld (ix+62),a	; DD1A
	ld (ix+63),a	; DD1D
	ret	; DD20
; FmText_LowD [C] letter d of the text
FmText_LowD:
	call loc_DC81	; DD21
	ld (ix+36),a	; DD24
	inc de	; DD27
	ld a,(de)	; DD28
	ld (ix+38),a	; DD29
	inc de	; DD2C
	ld a,(de)	; DD2D
	ld (ix+39),a	; DD2E
	call loc_DCA1	; DD31
	call loc_DDDF	; DD34
	call loc_DD42	; DD37
	inc de	; DD3A
	ld (ix+0),e	; DD3B
	ld (ix+1),d	; DD3E
	ret	; DD41
loc_DD42:
	push de	; DD42
	ld l,(ix+34)	; DD43
	ld h,(ix+35)	; DD46
	ld a,(ix+43)	; DD49
	and a	; DD4C
	jr z,loc_DD79	; DD4D
	srl h	; DD4F
	rr l	; DD51
	ld d,h	; DD53
	ld e,l	; DD54
	srl d	; DD55
	rr e	; DD57
	ld b,d	; DD59
	ld c,e	; DD5A
	srl b	; DD5B
	rr c	; DD5D
	cp 001h	; DD5F
	jr z,loc_DD7C	; DD61
	cp 002h	; DD63
	jr z,loc_DD80	; DD65
	cp 003h	; DD67
	jr z,loc_DD83	; DD69
	cp 004h	; DD6B
	jr z,loc_DD86	; DD6D
	cp 005h	; DD6F
	jr z,loc_DD89	; DD71
	cp 006h	; DD73
	jr z,loc_DD8E	; DD75
	jr loc_DD90	; DD77
loc_DD79:
	dec hl	; DD79
	jr loc_DD90	; DD7A
loc_DD7C:
	add hl,de	; DD7C
	add hl,bc	; DD7D
	jr loc_DD90	; DD7E
loc_DD80:
	add hl,de	; DD80
	jr loc_DD90	; DD81
loc_DD83:
	add hl,bc	; DD83
	jr loc_DD90	; DD84
loc_DD86:
	nop	; DD86
	jr loc_DD90	; DD87
loc_DD89:
	ld h,d	; DD89
	ld l,e	; DD8A
	add hl,bc	; DD8B
	jr loc_DD90	; DD8C
loc_DD8E:
	ld h,d	; DD8E
	ld l,e	; DD8F
loc_DD90:
	ld (ix+44),l	; DD90
	ld (ix+45),h	; DD93
	pop de	; DD96
	ret	; DD97
; FmText_Z [C] letter Z of the text
FmText_Z:
	push ix	; DD98
	pop iy	; DD9A
	ld c,(ix+17)	; DD9C
	ld a,(ix+29)	; DD9F
	and 00fh	; DDA2
	ld hl,dat_DE55	; DDA4
	rst 008h	; DDA7
	ld b,(hl)	; DDA8
	ld l,08ch	; DDA9
	inc de	; DDAB
	ld a,(de)	; DDAC
	and 00fh	; DDAD
	ld h,a	; DDAF
	call loc_DDB7	; DDB0
	inc de	; DDB3
	jp loc_D8C3	; DDB4
loc_DDB7:
	ld a,l	; DDB7
	add a,(ix+16)	; DDB8
	di	; DDBB
	out (c),a	; DDBC
	ld a,h	; DDBE
	and a	; DDBF
	jr z,loc_DDCA	; DDC0
	ld a,(iy+52)	; DDC2
	and 0f0h	; DDC5
	or h	; DDC7
	jr loc_DDCD	; DDC8
loc_DDCA:
	ld a,(iy+52)	; DDCA
loc_DDCD:
	inc c	; DDCD
	out (c),a	; DDCE
	ei	; DDD0
	inc iy	; DDD1
	dec c	; DDD3
	ld a,l	; DDD4
	sub 004h	; DDD5
	ld l,a	; DDD7
	djnz loc_DDB7	; DDD8
	ret	; DDDA
loc_DDDB:
	ld b,000h	; DDDB
	jr loc_DDE1	; DDDD
loc_DDDF:
	ld b,0f0h	; DDDF
loc_DDE1:
	ld a,(ix+17)	; DDE1
	cp 008h	; DDE4
	ret z	; DDE6
	ld a,028h	; DDE7
	di	; DDE9
	out (004h),a	; DDEA
	ld a,(ix+18)	; DDEC
	or b	; DDEF
	out (005h),a	; DDF0
	ei	; DDF2
	dec c	; DDF3
	ret	; DDF4
; FmText_V [I] letter V of the text: volume
FmText_V:
	inc de	; DDF5
	ld a,(de)	; DDF6
	and 07fh	; DDF7
	ld (ix+56),a	; DDF9
	call loc_DE03	; DDFC
	inc de	; DDFF
	jp loc_D8C3	; DE00
loc_DE03:
	ld h,000h	; DE03
	ld a,(0f837h)	; DE05
	cp 005h	; DE08
	jr z,loc_DE16	; DE0A
	cp 006h	; DE0C
	jr z,loc_DE16	; DE0E
	ld a,(0f808h)	; DE10
	and a	; DE13
	jr nz,loc_DE19	; DE14
loc_DE16:
	call loc_DE1A	; DE16
loc_DE19:
	ret	; DE19
loc_DE1A:
	push ix	; DE1A
	pop iy	; DE1C
	ld c,(ix+17)	; DE1E
	ld a,(ix+29)	; DE21
	push hl	; DE24
	and 007h	; DE25
	ld hl,dat_DE55	; DE27
	rst 008h	; DE2A
	ld a,(hl)	; DE2B
	pop hl	; DE2C
	ld l,04ch	; DE2D
	ld b,a	; DE2F
loc_DE30:
	ld a,l	; DE30
	add a,(ix+16)	; DE31
	di	; DE34
	out (c),a	; DE35
	ld a,(ix+56)	; DE37
	cpl	; DE3A
	and 07fh	; DE3B
	add a,(iy+48)	; DE3D
	add a,h	; DE40
	cp 07fh	; DE41
	jr c,loc_DE47	; DE43
	ld a,07fh	; DE45
loc_DE47:
	inc c	; DE47
	out (c),a	; DE48
	ei	; DE4A
	inc iy	; DE4B
	dec c	; DE4D
	ld a,l	; DE4E
	sub 004h	; DE4F
	ld l,a	; DE51
	djnz loc_DE30	; DE52
	ret	; DE54
dat_DE55:
	defb 001h,001h,001h,001h,002h,003h,003h,004h,004h	; DE55
; FmText_LowE [C] letter e of the text
FmText_LowE:
	call loc_DE64	; DE5E
	jp loc_D8C3	; DE61
loc_DE64:
	inc de	; DE64
	call loc_DB4A	; DE65
	ld (ix+27),a	; DE68
	ld (ix+12),a	; DE6B
	inc de	; DE6E
	ld a,(de)	; DE6F
	ld (ix+26),a	; DE70
	inc de	; DE73
	ret	; DE74
; FmText_R [C] letter R of the text
FmText_R:
	call loc_DC81	; DE75
	call loc_DDDB	; DE78
	inc de	; DE7B
	ld (ix+0),e	; DE7C
	ld (ix+1),d	; DE7F
	ret	; DE82
; FmText_O [C] letter O of the text
FmText_O:
	call loc_DEA9	; DE83
	inc de	; DE86
	jp loc_D8C3	; DE87
; FmText_Less [I] letter < of the text: octave
FmText_Less:
	call loc_DE98	; DE8A
	inc de	; DE8D
	jp loc_D8C3	; DE8E
; FmText_Greater [I] letter > of the text: octave
FmText_Greater:
	call loc_DEA1	; DE91
	inc de	; DE94
	jp loc_D8C3	; DE95
loc_DE98:
	ld a,(ix+46)	; DE98
	inc a	; DE9B
	cp 008h	; DE9C
	jr c,loc_DEB1	; DE9E
	ret	; DEA0
loc_DEA1:
	ld a,(ix+46)	; DEA1
	and a	; DEA4
	ret z	; DEA5
	dec a	; DEA6
	jr loc_DEB1	; DEA7
loc_DEA9:
	inc de	; DEA9
	ld a,(de)	; DEAA
	cp 008h	; DEAB
	jr c,loc_DEB1	; DEAD
	ld a,008h	; DEAF
loc_DEB1:
	ld (ix+46),a	; DEB1
	ld hl,dat_DEBD	; DEB4
	rst 008h	; DEB7
	ld a,(hl)	; DEB8
	ld (ix+47),a	; DEB9
	ret	; DEBC
dat_DEBD:
	defb 000h,008h,010h,018h,020h,028h,030h,038h,038h	; DEBD
; FmText_BraceOpen [C] letter { of the text
FmText_BraceOpen:
	call loc_DED2	; DEC6
	jp loc_D8C3	; DEC9
; FmText_BraceClose [C] letter } of the text
FmText_BraceClose:
	call loc_DEE4	; DECC
	jp loc_D8C3	; DECF
loc_DED2:
	inc de	; DED2
	ld a,(de)	; DED3
	dec a	; DED4
	jp p,loc_DED9	; DED5
	xor a	; DED8
loc_DED9:
	ld (ix+21),a	; DED9
	inc de	; DEDC
	ld (ix+22),e	; DEDD
	ld (ix+23),d	; DEE0
	ret	; DEE3
loc_DEE4:
	ld a,(ix+21)	; DEE4
	and a	; DEE7
	jr z,loc_DEFB	; DEE8
	dec a	; DEEA
	ld (ix+21),a	; DEEB
	ld e,(ix+22)	; DEEE
	ld d,(ix+23)	; DEF1
	ld (ix+0),e	; DEF4
	ld (ix+1),d	; DEF7
	ret	; DEFA
loc_DEFB:
	inc de	; DEFB
	ret	; DEFC
; FmText_BracketOpen [C] letter [ of the text
FmText_BracketOpen:
	call loc_DF09	; DEFD
	jp loc_D8C3	; DF00
; FmText_BracketClose [C] letter ] of the text
FmText_BracketClose:
	call loc_DF1B	; DF03
	jp loc_D8C3	; DF06
loc_DF09:
	inc de	; DF09
	ld a,(de)	; DF0A
	dec a	; DF0B
	jp p,loc_DF10	; DF0C
	xor a	; DF0F
loc_DF10:
	ld (ix+13),a	; DF10
	inc de	; DF13
	ld (ix+14),e	; DF14
	ld (ix+15),d	; DF17
	ret	; DF1A
loc_DF1B:
	ld a,(ix+13)	; DF1B
	and a	; DF1E
	jr z,loc_DF32	; DF1F
	dec a	; DF21
	ld (ix+13),a	; DF22
	ld e,(ix+14)	; DF25
	ld d,(ix+15)	; DF28
	ld (ix+14),e	; DF2B
	ld (ix+15),d	; DF2E
	ret	; DF31
loc_DF32:
	inc de	; DF32
	ret	; DF33
; FmText_Slash [C] letter / of the text
FmText_Slash:
	call loc_DF3A	; DF34
	jp loc_D8C3	; DF37
loc_DF3A:
	ld e,(ix+2)	; DF3A
	ld d,(ix+3)	; DF3D
	ld (ix+0),e	; DF40
	ld (ix+1),d	; DF43
	ret	; DF46
; FmText_Dollar [C] letter $ of the text
FmText_Dollar:
	call loc_DF53	; DF47
	jp loc_D8C3	; DF4A
; FmText_Percent [C] letter % of the text
FmText_Percent:
	call loc_DF5B	; DF4D
	jp loc_D8C3	; DF50
loc_DF53:
	ld (ix+4),e	; DF53
	ld (ix+5),d	; DF56
	inc de	; DF59
	ret	; DF5A
loc_DF5B:
	ld e,(ix+4)	; DF5B
	ld d,(ix+5)	; DF5E
	ret	; DF61
; FmText_Bar [C] letter | of the text
FmText_Bar:
	call loc_DF68	; DF62
	jp loc_D8C3	; DF65
loc_DF68:
	inc de	; DF68
	ld a,(ix+9)	; DF69
	and a	; DF6C
	jr nz,loc_DF7D	; DF6D
	ld a,(de)	; DF6F
	set 7,a	; DF70
	ld (ix+9),a	; DF72
	inc de	; DF75
	ld (ix+10),e	; DF76
	ld (ix+11),d	; DF79
	ret	; DF7C
loc_DF7D:
	dec a	; DF7D
	ld (ix+9),a	; DF7E
	jr nz,loc_DF91	; DF81
	ld e,(ix+10)	; DF83
	ld d,(ix+11)	; DF86
	xor a	; DF89
	ld (ix+10),a	; DF8A
	ld (ix+11),a	; DF8D
	ret	; DF90
loc_DF91:
	inc de	; DF91
	ret	; DF92
; FmText_Star [C] letter * of the text
FmText_Star:
	call loc_DF99	; DF93
	jp loc_D8C3	; DF96
loc_DF99:
	inc de	; DF99
	ld a,(ix+6)	; DF9A
	and a	; DF9D
	jr nz,loc_DFAE	; DF9E
	ld a,(de)	; DFA0
	set 7,a	; DFA1
	ld (ix+6),a	; DFA3
	inc de	; DFA6
	ld (ix+7),e	; DFA7
	ld (ix+8),d	; DFAA
	ret	; DFAD
loc_DFAE:
	dec a	; DFAE
	ld (ix+6),a	; DFAF
	jr nz,loc_DFBF	; DFB2
	set 6,(ix+6)	; DFB4
	ld e,(ix+7)	; DFB8
	ld d,(ix+8)	; DFBB
	ret	; DFBE
loc_DFBF:
	inc de	; DFBF
	ret	; DFC0
; FmText_ParenOpen [C] letter ( of the text
FmText_ParenOpen:
	call loc_DFD0	; DFC1
	jp loc_D8C3	; DFC4
; FmText_ParenClose [C] letter ) of the text
FmText_ParenClose:
	call loc_DDDB	; DFC7
	call loc_DFD8	; DFCA
	jp loc_D8C3	; DFCD
loc_DFD0:
	inc de	; DFD0
	ld (ix+24),e	; DFD1
	ld (ix+25),d	; DFD4
	ret	; DFD7
loc_DFD8:
	call loc_D305	; DFD8
	ld e,(ix+24)	; DFDB
	ld d,(ix+25)	; DFDE
	ld (ix+0),e	; DFE1
	ld (ix+1),d	; DFE4
	ret	; DFE7
; FmText_End [C] letter $FF of the text: end of the text
FmText_End:
	call loc_DDDB	; DFE8
	call loc_D305	; DFEB
	call loc_D334	; DFEE
	ld a,(0f837h)	; DFF1
	cp 005h	; DFF4
	jr z,loc_DFFD	; DFF6
	cp 006h	; DFF8
	jr z,loc_E005	; DFFA
	ret	; DFFC
loc_DFFD:
	push ix	; DFFD
	ld ix,0f980h	; DFFF
	jr loc_E00B	; E003
loc_E005:
	push ix	; E005
	ld ix,0f9c0h	; E007
loc_E00B:
	ld a,(ix+20)	; E00B
	ld (ix+17),a	; E00E
	ld a,(ix+31)	; E011
	call loc_EB73	; E014
	call loc_DCA1	; E017
	call loc_E023	; E01A
	call loc_DDDF	; E01D
	pop ix	; E020
	ret	; E022
loc_E023:
	ld a,(0f808h)	; E023
	and a	; E026
	jr nz,loc_E02F	; E027
	ld h,000h	; E029
	call loc_DE1A	; E02B
	ret	; E02E
loc_E02F:
	call loc_E147	; E02F
	ret	; E032
; FmText_Equal [C] letter = of the text
FmText_Equal:
	inc de	; E033
	ld a,(de)	; E034
	cp 020h	; E035
	jr nc,loc_E03C	; E037
	ld (0f802h),a	; E039
loc_E03C:
	inc de	; E03C
	jp loc_D8C3	; E03D
; FmText_CodeFE [C] letter $FE of the text
FmText_CodeFE:
	ld b,(ix+46)	; E040
	inc de	; E043
	ld a,(de)	; E044
	cp 04fh	; E045
	jr nz,loc_E051	; E047
	call loc_DEA9	; E049
	cp b	; E04C
	jr z,loc_E06F	; E04D
	inc de	; E04F
	ld a,(de)	; E050
loc_E051:
	cp 03ch	; E051
	jr nz,loc_E05E	; E053
	call loc_DE98	; E055
	ld a,(ix+46)	; E058
	cp b	; E05B
	jr z,loc_E06F	; E05C
loc_E05E:
	cp 03eh	; E05E
	jr nz,loc_E06B	; E060
	call loc_DEA1	; E062
	ld a,(ix+46)	; E065
	cp b	; E068
	jr z,loc_E06F	; E069
loc_E06B:
	inc de	; E06B
	ld a,(de)	; E06C
	jr loc_E051	; E06D
loc_E06F:
	ld b,(ix+36)	; E06F
	inc de	; E072
loc_E073:
	ld a,(de)	; E073
	cp b	; E074
	jp z,loc_E07B	; E075
	inc de	; E078
	jr loc_E073	; E079
loc_E07B:
	jp loc_D8C3	; E07B
loc_E07E:
	ld a,(0f805h)	; E07E
	and a	; E081
	ret z	; E082
	ld ix,0f900h	; E083
	ld b,00bh	; E087
	call loc_E08D	; E089
	ret	; E08C
loc_E08D:
	ld de,00040h	; E08D
loc_E090:
	push bc	; E090
	push ix	; E091
	ld bc,00006h	; E093
	add ix,bc	; E096
	ld a,026h	; E098
	call loc_E0B3	; E09A
	pop ix	; E09D
	push ix	; E09F
	ld bc,00009h	; E0A1
	add ix,bc	; E0A4
	ld a,03ah	; E0A6
	call loc_E0B3	; E0A8
	pop ix	; E0AB
	pop bc	; E0AD
	add ix,de	; E0AE
	djnz loc_E090	; E0B0
	ret	; E0B2
loc_E0B3:
	bit 7,(ix+0)	; E0B3
	ret z	; E0B7
	ld l,(ix+1)	; E0B8
	ld h,(ix+2)	; E0BB
	ld bc,00040h	; E0BE
	cpir	; E0C1
	jr nz,loc_E0C9	; E0C3
	res 7,(ix+0)	; E0C5
loc_E0C9:
	ld (ix+1),l	; E0C9
	ld (ix+2),h	; E0CC
	ret	; E0CF
loc_E0D0:
	ld hl,0f808h	; E0D0
	ld a,(hl)	; E0D3
	and a	; E0D4
	ret z	; E0D5
	cp 0f4h	; E0D6
	jr z,loc_E10E	; E0D8
	cp 0f1h	; E0DA
	jr z,loc_E0EF	; E0DC
	ld b,a	; E0DE
	inc hl	; E0DF
	inc (hl)	; E0E0
	ld a,(hl)	; E0E1
	cp 004h	; E0E2
	ret c	; E0E4
	xor a	; E0E5
	ld (hl),a	; E0E6
	inc hl	; E0E7
	inc (hl)	; E0E8
	ld a,(hl)	; E0E9
	cp 040h	; E0EA
	ret c	; E0EC
	jr loc_E0FE	; E0ED
loc_E0EF:
	ld b,a	; E0EF
	inc hl	; E0F0
	inc (hl)	; E0F1
	ld a,(hl)	; E0F2
	cp 001h	; E0F3
	ret c	; E0F5
	xor a	; E0F6
	ld (hl),a	; E0F7
	inc hl	; E0F8
	inc (hl)	; E0F9
	ld a,(hl)	; E0FA
	cp 040h	; E0FB
	ret c	; E0FD
loc_E0FE:
	xor a	; E0FE
	ld (hl),a	; E0FF
	dec hl	; E100
	ld (hl),a	; E101
	dec hl	; E102
	ld (hl),a	; E103
	call loc_D6CF	; E104
	call loc_D722	; E107
	call loc_E11D	; E10A
	ret	; E10D
loc_E10E:
	inc hl	; E10E
	inc (hl)	; E10F
	ld a,(hl)	; E110
	cp 010h	; E111
	ret c	; E113
	xor a	; E114
	ld (hl),a	; E115
	inc hl	; E116
	ld a,(hl)	; E117
	cp 020h	; E118
	ret nc	; E11A
	inc (hl)	; E11B
	ret	; E11C
loc_E11D:
	ld de,0f900h	; E11D
	ld ix,0f900h	; E120
	ld b,00bh	; E124
loc_E126:
	call loc_D334	; E126
	call loc_D305	; E129
	ld a,e	; E12C
	add a,040h	; E12D
	ld e,a	; E12F
	jr nc,loc_E133	; E130
	inc d	; E132
loc_E133:
	push de	; E133
	pop ix	; E134
	djnz loc_E126	; E136
	ret	; E138
loc_E139:
	ld a,(0f808h)	; E139
	and a	; E13C
	ret z	; E13D
	ld a,(0f809h)	; E13E
	and a	; E141
	ret nz	; E142
	call loc_E147	; E143
	ret	; E146
loc_E147:
	ld a,(0f80ah)	; E147
	cp 040h	; E14A
	jr c,loc_E150	; E14C
	ld a,03fh	; E14E
loc_E150:
	ld h,a	; E150
	call loc_DE1A	; E151
	ret	; E154
loc_E155:
	ld a,(ix+60)	; E155
	and a	; E158
	ret z	; E159
	ld b,a	; E15A
	call loc_E17F	; E15B
	and a	; E15E
	ret z	; E15F
	call loc_E19F	; E160
	cp 001h	; E163
	ret z	; E165
	cp 002h	; E166
	jr z,loc_E16F	; E168
	cp 0feh	; E16A
	jr z,loc_E172	; E16C
	ret	; E16E
loc_E16F:
	add hl,bc	; E16F
	jr loc_E175	; E170
loc_E172:
	xor a	; E172
	sbc hl,bc	; E173
loc_E175:
	ld (ix+39),l	; E175
	ld (ix+38),h	; E178
	call loc_DCA1	; E17B
	ret	; E17E
loc_E17F:
	ld l,(ix+62)	; E17F
	ld h,(ix+63)	; E182
	ld a,(hl)	; E185
	and a	; E186
	jr nz,loc_E197	; E187
	xor a	; E189
	ld (ix+60),a	; E18A
	ld (ix+61),a	; E18D
	ld (ix+62),a	; E190
	ld (ix+63),a	; E193
	ret	; E196
loc_E197:
	inc hl	; E197
	ld (ix+62),l	; E198
	ld (ix+63),h	; E19B
	ret	; E19E
loc_E19F:
	push af	; E19F
	ld a,b	; E1A0
	add a,a	; E1A1
	add a,a	; E1A2
	add a,(ix+61)	; E1A3
	ld c,000h	; E1A6
loc_E1A8:
	cp 00ah	; E1A8
	jr c,loc_E1B1	; E1AA
	sub 00ah	; E1AC
	inc c	; E1AE
	jr loc_E1A8	; E1AF
loc_E1B1:
	ld (ix+61),a	; E1B1
	ld b,000h	; E1B4
	ld h,(ix+38)	; E1B6
	ld l,(ix+39)	; E1B9
	pop af	; E1BC
	ret	; E1BD
; Ssg_Tick [C] timer B: the 3 SSG channels, states at $FF00
Ssg_Tick:
	ld hl,0f806h	; E1BE
	ld a,(hl)	; E1C1
	and a	; E1C2
	ret z	; E1C3
	xor a	; E1C4
	ld (hl),a	; E1C5
	call loc_E1F3	; E1C6
	call loc_EB4E	; E1C9
	call loc_F4C0	; E1CC
	call loc_F494	; E1CF
	ret	; E1D2
	defb 03ah,00fh,0f8h,03ch,032h,00fh,0f8h,0feh,078h,028h,005h,0feh,0f0h,028h,007h,0c9h	; E1D3
	defb 03eh,041h,032h,000h,0f8h,0c9h,03eh,042h,032h,000h,0f8h,0afh,032h,00fh,0f8h,0c9h	; E1E3
loc_E1F3:
	ld ix,0ff00h	; E1F3
	ld b,003h	; E1F7
loc_E1F9:
	push bc	; E1F9
	ld e,(ix+0)	; E1FA
	ld d,(ix+1)	; E1FD
	call Ssg_Channel	; E200
	ld bc,00040h	; E203
	add ix,bc	; E206
	pop bc	; E208
	djnz loc_E1F9	; E209
	ret	; E20B
; Ssg_Channel [C] one SSG channel
Ssg_Channel:
	ld a,(ix+32)	; E20C
	and a	; E20F
	ret z	; E210
	ld a,050h	; E211
	cp (ix+20)	; E213
	jp z,loc_E261	; E216
	ld a,070h	; E219
	cp (ix+20)	; E21B
	jp z,loc_E289	; E21E
	ld a,(ix+32)	; E221
	and a	; E224
	ret z	; E225
	ld c,(ix+34)	; E226
	ld b,(ix+35)	; E229
	ld a,b	; E22C
	or c	; E22D
	jr z,loc_E250	; E22E
	dec bc	; E230
	ld (ix+34),c	; E231
	ld (ix+35),b	; E234
	ld l,(ix+44)	; E237
	ld h,(ix+45)	; E23A
	ld a,h	; E23D
	or l	; E23E
	jr z,loc_E24C	; E23F
	dec hl	; E241
	ld (ix+44),l	; E242
	ld (ix+45),h	; E245
	call loc_E316	; E248
	ret	; E24B
loc_E24C:
	call loc_E2D1	; E24C
	ret	; E24F
loc_E250:
	call loc_E33F	; E250
	ld c,(ix+34)	; E253
	ld b,(ix+35)	; E256
	dec bc	; E259
	ld (ix+34),c	; E25A
	ld (ix+35),b	; E25D
	ret	; E260
loc_E261:
	inc (ix+35)	; E261
	ld a,(ix+35)	; E264
	cp (ix+30)	; E267
	ret c	; E26A
	ld (ix+35),000h	; E26B
	call loc_E2BC	; E26F
	dec hl	; E272
	ld (ix+38),l	; E273
	ld (ix+39),h	; E276
	ld c,(ix+52)	; E279
	ld b,(ix+53)	; E27C
	xor a	; E27F
	sbc hl,bc	; E280
	jp c,loc_E2B1	; E282
	call loc_E573	; E285
	ret	; E288
loc_E289:
	inc (ix+35)	; E289
	ld a,(ix+35)	; E28C
	cp (ix+30)	; E28F
	ret c	; E292
	ld (ix+35),000h	; E293
	call loc_E2BC	; E297
	inc hl	; E29A
	ld (ix+38),l	; E29B
	ld (ix+39),h	; E29E
	ld c,(ix+50)	; E2A1
	ld b,(ix+51)	; E2A4
	xor a	; E2A7
	sbc hl,bc	; E2A8
	jp nc,loc_E2B7	; E2AA
	call loc_E573	; E2AD
	ret	; E2B0
loc_E2B1:
	ld a,070h	; E2B1
	ld (ix+20),a	; E2B3
	ret	; E2B6
loc_E2B7:
	ld (ix+20),000h	; E2B7
	ret	; E2BB
loc_E2BC:
	ld a,(ix+16)	; E2BC
	ld c,a	; E2BF
	di	; E2C0
	out (004h),a	; E2C1
	in a,(005h)	; E2C3
	ld l,a	; E2C5
	inc c	; E2C6
	ld a,c	; E2C7
	out (004h),a	; E2C8
	in a,(005h)	; E2CA
	ei	; E2CC
	ld h,a	; E2CD
	and 00fh	; E2CE
	ret	; E2D0
loc_E2D1:
	ld a,(ix+28)	; E2D1
	cp 0ffh	; E2D4
	ret z	; E2D6
	ld b,a	; E2D7
	ld hl,dat_E2F5	; E2D8
	ld a,(ix+29)	; E2DB
	rst 008h	; E2DE
	ld a,(hl)	; E2DF
	cp b	; E2E0
	jr nc,loc_E2F1	; E2E1
	ld (ix+28),000h	; E2E3
	call loc_E305	; E2E7
	and a	; E2EA
	ret nz	; E2EB
	ld (ix+28),0ffh	; E2EC
	ret	; E2F0
loc_E2F1:
	inc (ix+28)	; E2F1
	ret	; E2F4
dat_E2F5:
	defb 008h,007h,006h,005h,004h,003h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; E2F5
loc_E305:
	ld a,(ix+17)	; E305
	di	; E308
	out (004h),a	; E309
	in a,(005h)	; E30B
	and 00fh	; E30D
	jr z,loc_E312	; E30F
	dec a	; E311
loc_E312:
	out (005h),a	; E312
	ei	; E314
	ret	; E315
loc_E316:
	inc (ix+33)	; E316
	ld a,(ix+33)	; E319
	cp (ix+30)	; E31C
	ret c	; E31F
	ld (ix+33),000h	; E320
	ld l,(ix+58)	; E324
	ld h,(ix+59)	; E327
	ld a,(hl)	; E32A
	cp 0ffh	; E32B
	ret z	; E32D
	ld (ix+57),a	; E32E
	inc hl	; E331
	ld (ix+58),l	; E332
	ld (ix+59),h	; E335
	call loc_E5A7	; E338
	call loc_E5BC	; E33B
	ret	; E33E
loc_E33F:
	ld a,(de)	; E33F
	cp 03fh	; E340
	jp z,SsgText_Question	; E342
	cp 056h	; E345
	jp z,SsgText_V	; E347
	cp 051h	; E34A
	jp z,SsgText_Q	; E34C
	cp 053h	; E34F
	jp z,SsgText_S	; E351
	cp 05ah	; E354
	jp z,SsgText_Z	; E356
	cp 064h	; E359
	jp z,SsgText_LowD	; E35B
	cp 041h	; E35E
	jr c,loc_E367	; E360
	cp 048h	; E362
	jp c,loc_E522	; E364
loc_E367:
	cp 04fh	; E367
	jp z,SsgText_O	; E369
	cp 03ch	; E36C
	jp z,SsgText_Less	; E36E
	cp 03eh	; E371
	jp z,SsgText_Greater	; E373
	cp 052h	; E376
	jp z,SsgText_R	; E378
	call loc_D975	; E37B
	jp z,loc_E414	; E37E
	cp 06eh	; E381
	jp z,SsgText_LowN	; E383
	cp 04eh	; E386
	jp z,SsgText_N	; E388
	cp 06dh	; E38B
	jp z,SsgText_LowM	; E38D
	cp 04dh	; E390
	jp z,SsgText_M	; E392
	cp 050h	; E395
	jp z,SsgText_P	; E397
	cp 070h	; E39A
	jp z,SsgText_LowP	; E39C
	cp 07bh	; E39F
	jp z,SsgText_BraceOpen	; E3A1
	cp 07dh	; E3A4
	jp z,SsgText_BraceClose	; E3A6
	cp 05bh	; E3A9
	jp z,SsgText_BracketOpen	; E3AB
	cp 05dh	; E3AE
	jp z,SsgText_BracketClose	; E3B0
	cp 028h	; E3B3
	jp z,SsgText_ParenOpen	; E3B5
	cp 029h	; E3B8
	jp z,SsgText_ParenClose	; E3BA
	cp 02fh	; E3BD
	jp z,SsgText_Slash	; E3BF
	cp 07ch	; E3C2
	jp z,SsgText_Bar	; E3C4
	cp 02ah	; E3C7
	jp z,SsgText_Star	; E3C9
	cp 024h	; E3CC
	jp z,SsgText_Dollar	; E3CE
	cp 025h	; E3D1
	jp z,SsgText_Percent	; E3D3
	cp 03dh	; E3D6
	jp z,SsgText_Equal	; E3D8
	cp 0ffh	; E3DB
	jp z,SsgText_End	; E3DD
	ret	; E3E0
; SsgText_Question [C] letter ? of the text
SsgText_Question:
	inc de	; E3E1
	ld a,(de)	; E3E2
	ld (ix+31),a	; E3E3
	inc de	; E3E6
	jp loc_E33F	; E3E7
; SsgText_V [I] letter V of the text: volume
SsgText_V:
	inc de	; E3EA
	ld a,(de)	; E3EB
	ld (ix+56),a	; E3EC
	inc de	; E3EF
	jp loc_E33F	; E3F0
; SsgText_Q [C] letter Q of the text
SsgText_Q:
	inc de	; E3F3
	ld a,(de)	; E3F4
	and 00fh	; E3F5
	ld (ix+43),a	; E3F7
	inc de	; E3FA
	jp loc_E33F	; E3FB
; SsgText_S [C] letter S of the text
SsgText_S:
	inc de	; E3FE
	ld a,(de)	; E3FF
	and 00fh	; E400
	ld (ix+30),a	; E402
	inc de	; E405
	jp loc_E33F	; E406
; SsgText_Z [C] letter Z of the text
SsgText_Z:
	inc de	; E409
	ld a,(de)	; E40A
	and 00fh	; E40B
	ld (ix+29),a	; E40D
	inc de	; E410
	jp loc_E33F	; E411
loc_E414:
	call loc_DAEE	; E414
	jp loc_E33F	; E417
	defb 0cdh,090h,0dbh,0c9h	; E41A
; SsgText_R [C] letter R of the text
SsgText_R:
	call loc_DC81	; E41E
	call Ssg_SetMixer	; E421
	inc de	; E424
	ld (ix+0),e	; E425
	ld (ix+1),d	; E428
	ret	; E42B
; Ssg_SetMixer [C] register 7
Ssg_SetMixer:
	ld a,(ix+18)	; E42C
	or (ix+19)	; E42F
	ld b,a	; E432
	ld a,007h	; E433
	di	; E435
	out (004h),a	; E436
	in a,(005h)	; E438
	or b	; E43A
	out (005h),a	; E43B
	ei	; E43D
	ret	; E43E
; SsgText_LowN [C] letter n of the text
SsgText_LowN:
	call loc_E44F	; E43F
; SsgText_N [C] letter N of the text
SsgText_N:
	call loc_DC81	; E442
	call loc_E58D	; E445
	call loc_E48A	; E448
	call loc_E55C	; E44B
	ret	; E44E
loc_E44F:
	inc de	; E44F
	ld a,(de)	; E450
	and 01fh	; E451
	ld b,a	; E453
	ld a,006h	; E454
	di	; E456
	out (004h),a	; E457
	ld a,b	; E459
	out (005h),a	; E45A
	ei	; E45C
	ret	; E45D
; SsgText_LowM [C] letter m of the text
SsgText_LowM:
	inc de	; E45E
	call loc_E535	; E45F
	call loc_E573	; E462
	call loc_E44F	; E465
; SsgText_M [C] letter M of the text
SsgText_M:
	call loc_DC81	; E468
	call loc_E58D	; E46B
	call loc_E475	; E46E
	call loc_E55C	; E471
	ret	; E474
loc_E475:
	ld c,(ix+18)	; E475
	ld a,(ix+19)	; E478
	or c	; E47B
	cpl	; E47C
	ld b,a	; E47D
	ld a,007h	; E47E
	di	; E480
	out (004h),a	; E481
	in a,(005h)	; E483
	and b	; E485
	out (005h),a	; E486
	ei	; E488
	ret	; E489
loc_E48A:
	ld c,(ix+18)	; E48A
	ld a,(ix+19)	; E48D
	cpl	; E490
	ld b,a	; E491
	ld a,007h	; E492
	di	; E494
	out (004h),a	; E495
	in a,(005h)	; E497
	and b	; E499
	or c	; E49A
	out (005h),a	; E49B
	ei	; E49D
	ret	; E49E
; SsgText_P [C] letter P of the text
SsgText_P:
	ld (ix+20),a	; E49F
	call loc_E4D7	; E4A2
	ld (ix+36),c	; E4A5
	ld (ix+38),l	; E4A8
	ld (ix+39),h	; E4AB
	ld (ix+48),c	; E4AE
	ld (ix+50),l	; E4B1
	ld (ix+51),h	; E4B4
	call loc_E4D7	; E4B7
	ld (ix+49),c	; E4BA
	ld (ix+52),l	; E4BD
	ld (ix+53),h	; E4C0
	call loc_DC81	; E4C3
	call loc_E573	; E4C6
	call loc_E58D	; E4C9
	call loc_E5C8	; E4CC
	inc de	; E4CF
	ld (ix+0),e	; E4D0
	ld (ix+1),d	; E4D3
	ret	; E4D6
loc_E4D7:
	inc de	; E4D7
	ld a,(de)	; E4D8
	ld c,a	; E4D9
	ld hl,dat_E56B	; E4DA
	sub 041h	; E4DD
	rst 008h	; E4DF
	ld a,(hl)	; E4E0
	ld b,a	; E4E1
	inc de	; E4E2
	ld a,(de)	; E4E3
	ld hl,dat_E601	; E4E4
	rst 008h	; E4E7
	ld a,(hl)	; E4E8
	add a,b	; E4E9
	ld hl,dat_E8FE	; E4EA
	rst 008h	; E4ED
	ld a,(hl)	; E4EE
	inc hl	; E4EF
	ld h,(hl)	; E4F0
	ld l,a	; E4F1
	ret	; E4F2
; SsgText_LowP [C] letter p of the text
SsgText_LowP:
	ld (ix+20),a	; E4F3
	call loc_E5C8	; E4F6
	inc de	; E4F9
	ld (ix+0),e	; E4FA
	ld (ix+1),d	; E4FD
	ret	; E500
; SsgText_LowD [C] letter d of the text
SsgText_LowD:
	call loc_DC81	; E501
	call loc_E514	; E504
	call loc_E573	; E507
	call loc_E58D	; E50A
	call loc_E5C8	; E50D
	call loc_E55C	; E510
	ret	; E513
loc_E514:
	ld (ix+36),a	; E514
	inc de	; E517
	ld a,(de)	; E518
	ld (ix+39),a	; E519
	inc de	; E51C
	ld a,(de)	; E51D
	ld (ix+38),a	; E51E
	ret	; E521
loc_E522:
	call loc_DC81	; E522
	call loc_E535	; E525
	call loc_E573	; E528
	call loc_E58D	; E52B
	call loc_E5C8	; E52E
	call loc_E55C	; E531
	ret	; E534
loc_E535:
	ld (ix+36),a	; E535
	sub 041h	; E538
	ld hl,dat_E56B	; E53A
	rst 008h	; E53D
	ld a,(hl)	; E53E
	ld b,a	; E53F
	call loc_E60B	; E540
	ld a,b	; E543
	add a,(ix+46)	; E544
	add a,(ix+37)	; E547
	ld (ix+37),000h	; E54A
	ld hl,dat_E8FE	; E54E
	rst 008h	; E551
	ld a,(hl)	; E552
	ld (ix+38),a	; E553
	inc hl	; E556
	ld a,(hl)	; E557
	ld (ix+39),a	; E558
	ret	; E55B
loc_E55C:
	call loc_DD42	; E55C
	ld (ix+28),000h	; E55F
	inc de	; E563
	ld (ix+0),e	; E564
	ld (ix+1),d	; E567
	ret	; E56A
dat_E56B:
	defb 012h,016h,000h,004h,008h,00ah,00eh,000h	; E56B
loc_E573:
	ld c,004h	; E573
	ld b,(ix+16)	; E575
	di	; E578
	out (c),b	; E579
	ld a,(ix+38)	; E57B
	inc c	; E57E
	out (c),a	; E57F
	dec c	; E581
	inc b	; E582
	out (c),b	; E583
	inc c	; E585
	ld a,(ix+39)	; E586
	out (c),a	; E589
	ei	; E58B
	ret	; E58C
loc_E58D:
	ld a,(ix+31)	; E58D
	ld hl,dat_E7B0	; E590
	add a,a	; E593
	rst 010h	; E594
	ld a,(hl)	; E595
	ld (ix+57),a	; E596
	inc hl	; E599
	ld (ix+58),l	; E59A
	ld (ix+59),h	; E59D
	call loc_E5A7	; E5A0
	call loc_E5BC	; E5A3
	ret	; E5A6
loc_E5A7:
	ld a,(ix+56)	; E5A7
	ld hl,dat_E6A0	; E5AA
	sla a	; E5AD
	sla a	; E5AF
	sla a	; E5B1
	sla a	; E5B3
	rst 008h	; E5B5
	ld a,(ix+57)	; E5B6
	rst 008h	; E5B9
	ld a,(hl)	; E5BA
	ret	; E5BB
loc_E5BC:
	ld b,a	; E5BC
	ld a,(ix+17)	; E5BD
	di	; E5C0
	out (004h),a	; E5C1
	ld a,b	; E5C3
	out (005h),a	; E5C4
	ei	; E5C6
	ret	; E5C7
loc_E5C8:
	ld c,(ix+19)	; E5C8
	ld a,(ix+18)	; E5CB
	cpl	; E5CE
	ld b,a	; E5CF
	di	; E5D0
	ld a,007h	; E5D1
	out (004h),a	; E5D3
	in a,(005h)	; E5D5
	and b	; E5D7
	or c	; E5D8
	out (005h),a	; E5D9
	ei	; E5DB
	ret	; E5DC
; SsgText_Less [I] letter < of the text: octave
SsgText_Less:
	ld a,(ix+47)	; E5DD
	cp 007h	; E5E0
	jr nc,loc_E5FD	; E5E2
	inc a	; E5E4
	jr loc_E5F2	; E5E5
; SsgText_Greater [I] letter > of the text: octave
SsgText_Greater:
	ld a,(ix+47)	; E5E7
	and a	; E5EA
	jr z,loc_E5FD	; E5EB
	dec a	; E5ED
	jr loc_E5F2	; E5EE
; SsgText_O [C] letter O of the text
SsgText_O:
	inc de	; E5F0
	ld a,(de)	; E5F1
loc_E5F2:
	ld (ix+47),a	; E5F2
	ld hl,dat_E601	; E5F5
	rst 008h	; E5F8
	ld a,(hl)	; E5F9
	ld (ix+46),a	; E5FA
loc_E5FD:
	inc de	; E5FD
	jp loc_E33F	; E5FE
dat_E601:
	defb 000h,000h,018h,030h,048h,060h,078h,090h,0a8h,0c0h	; E601
loc_E60B:
	inc de	; E60B
	ld a,(de)	; E60C
	cp 023h	; E60D
	jr z,loc_E617	; E60F
	cp 062h	; E611
	jr z,loc_E61C	; E613
	dec de	; E615
	ret	; E616
loc_E617:
	ld (ix+37),002h	; E617
	ret	; E61B
loc_E61C:
	ld (ix+37),0feh	; E61C
	ret	; E620
; SsgText_BraceOpen [C] letter { of the text
SsgText_BraceOpen:
	call loc_DED2	; E621
	jp loc_E33F	; E624
; SsgText_BraceClose [C] letter } of the text
SsgText_BraceClose:
	call loc_DEE4	; E627
	jp loc_E33F	; E62A
; SsgText_BracketOpen [C] letter [ of the text
SsgText_BracketOpen:
	call loc_DF09	; E62D
	jp loc_E33F	; E630
; SsgText_BracketClose [C] letter ] of the text
SsgText_BracketClose:
	call loc_DF1B	; E633
	jp loc_E33F	; E636
; SsgText_Slash [C] letter / of the text
SsgText_Slash:
	call loc_DF3A	; E639
	jp loc_E33F	; E63C
; SsgText_Dollar [C] letter $ of the text
SsgText_Dollar:
	call loc_DF53	; E63F
	jp loc_E33F	; E642
; SsgText_Percent [C] letter % of the text
SsgText_Percent:
	call loc_DF5B	; E645
	jp loc_E33F	; E648
; SsgText_Bar [C] letter | of the text
SsgText_Bar:
	call loc_DF68	; E64B
	jp loc_E33F	; E64E
; SsgText_Star [C] letter * of the text
SsgText_Star:
	call loc_DF99	; E651
	jp loc_E33F	; E654
; SsgText_ParenOpen [C] letter ( of the text
SsgText_ParenOpen:
	call loc_DFD0	; E657
	jp loc_E33F	; E65A
; SsgText_ParenClose [C] letter ) of the text
SsgText_ParenClose:
	call loc_DFD8	; E65D
	jp loc_E33F	; E660
; SsgText_Equal [C] letter = of the text
SsgText_Equal:
	call SsgText_End	; E663
	inc de	; E666
	ld hl,(00208h)	; E667
	ld a,(de)	; E66A
	and 01fh	; E66B
	add a,a	; E66D
	rst 010h	; E66E
	ld (ix+0),l	; E66F
	ld (ix+1),h	; E672
	ld (ix+32),001h	; E675
	ret	; E679
; SsgText_End [C] letter $FF of the text: end of the text
SsgText_End:
	call Ssg_SetMixer	; E67A
	xor a	; E67D
	ld (ix+0),a	; E67E
	ld (ix+1),a	; E681
	ld (ix+6),a	; E684
	ld (ix+9),a	; E687
	ld (ix+13),a	; E68A
	ld (ix+21),a	; E68D
	ld (ix+20),a	; E690
	ld (ix+32),a	; E693
	ld (ix+33),a	; E696
	ld (ix+34),a	; E699
	ld (ix+35),a	; E69C
	ret	; E69F
dat_E6A0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; E6A0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; E6B0
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h	; E6C0
	defb 000h,000h,000h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,003h,003h,003h	; E6D0
	defb 000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,003h,004h	; E6E0
	defb 000h,000h,001h,001h,001h,002h,002h,002h,003h,004h,003h,004h,004h,004h,004h,005h	; E6F0
	defb 000h,000h,001h,001h,002h,002h,002h,003h,003h,005h,004h,004h,005h,005h,005h,006h	; E700
	defb 000h,001h,001h,001h,002h,002h,003h,003h,004h,004h,004h,005h,005h,006h,006h,007h	; E710
	defb 000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h,006h,007h,007h,008h	; E720
	defb 000h,001h,001h,002h,002h,003h,004h,004h,005h,005h,005h,007h,007h,008h,008h,009h	; E730
	defb 000h,001h,001h,002h,003h,003h,004h,005h,005h,006h,006h,008h,008h,009h,009h,00ah	; E740
	defb 000h,001h,001h,002h,003h,004h,004h,005h,006h,007h,007h,009h,009h,00ah,00ah,00bh	; E750
	defb 000h,001h,002h,003h,003h,004h,005h,006h,006h,008h,008h,002h,009h,00ah,00bh,00ch	; E760
	defb 000h,001h,002h,003h,003h,004h,005h,006h,007h,008h,009h,002h,00ah,00bh,00ch,00dh	; E770
	defb 000h,001h,002h,003h,004h,005h,006h,007h,007h,008h,009h,002h,00bh,00ch,00dh,00eh	; E780
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; E790
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; E7A0
dat_E7B0:
	defb 0d0h,0e7h,0d7h,0e7h,0e0h,0e7h,0eah,0e7h,0fbh,0e7h,00bh,0e8h,014h,0e8h,014h,0e8h	; E7B0
	defb 014h,0e8h,014h,0e8h,014h,0e8h,014h,0e8h,014h,0e8h,014h,0e8h,014h,0e8h,014h,0e8h	; E7C0
	defb 00fh,00ch,009h,006h,003h,000h,0ffh,00eh,00ch,00ah,008h,006h,004h,002h,000h,0ffh	; E7D0
	defb 00fh,00dh,00bh,009h,007h,005h,003h,001h,000h,0ffh,00fh,00eh,00dh,00ch,00bh,00ah	; E7E0
	defb 009h,008h,007h,006h,005h,004h,003h,002h,001h,000h,0ffh,001h,002h,003h,004h,005h	; E7F0
	defb 006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,0ffh,001h,003h,005h,007h,009h	; E800
	defb 00bh,00dh,00fh,0ffh,0ffh,0c0h,060h,030h,020h,018h,000h,010h,000h,00ch,000h,000h	; E810
	defb 000h,008h,008h,007h,006h,006h,006h,006h,006h,005h,005h,005h,005h,004h,004h,004h	; E820
	defb 004h,004h,004h,004h,004h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; E830
	defb 003h,003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; E840
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; E850
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; E860
	defb 002h,002h,002h,002h,002h,001h	; E870
dat_E876:
	defb 0e9h,001h,0f0h,001h,0f8h,001h,0ffh,001h,007h,002h,00eh,002h,016h,002h,01dh,002h	; E876
	defb 025h,002h,02dh,002h,035h,002h,03dh,002h,046h,002h,04eh,002h,057h,002h,060h,002h	; E886
	defb 069h,002h,072h,002h,07bh,002h,084h,002h,08dh,002h,096h,002h,0a0h,002h,0aah,002h	; E896
	defb 0b4h,002h,0beh,002h,0c8h,002h,0d2h,002h,0ddh,002h,0e8h,002h,0f3h,002h,0feh,002h	; E8A6
	defb 009h,003h,014h,003h,020h,003h,02bh,003h,037h,003h,043h,003h,04fh,003h,05bh,003h	; E8B6
	defb 068h,003h,075h,003h,082h,003h,08fh,003h,09ch,003h,0a9h,003h,0b7h,003h,0c5h,003h	; E8C6
	defb 0d3h,003h,0e1h,003h,0f0h,003h,0feh,003h,00dh,004h,01ch,004h,02ch,004h,04bh,004h	; E8D6
	defb 04bh,004h,05bh,004h,06bh,004h,07bh,004h,08ch,004h,09dh,004h,0aeh,004h,0bfh,004h	; E8E6
	defb 0d1h,004h,0e3h,004h,0f6h,004h,008h,005h	; E8F6
dat_E8FE:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; E8FE
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; E90E
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; E91E
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; E92E
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; E93E
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; E94E
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; E95E
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; E96E
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; E97E
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; E98E
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; E99E
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; E9AE
dat_E9BE:
	defb 0d4h,004h,01dh,005h,06bh,005h,08eh,005h,015h,006h,072h,006h,0d4h,006h,03ch,007h	; E9BE
	defb 0aah,007h,01eh,008h,09ah,008h,01dh,009h,0a7h,009h,03ah,00ah,0d6h,00ah,07bh,00bh	; E9CE
	defb 02ah,00ch,0e3h,00ch,0a7h,00dh,077h,00eh,053h,00fh,03dh,010h,034h,011h,039h,012h	; E9DE
	defb 04fh,013h,075h,014h,0ach,015h,0f6h,016h,054h,018h,0c6h,019h,04eh,01bh,0eeh,01ch	; E9EE
	defb 0a6h,01eh,079h,020h,067h,022h,073h,024h,09eh,026h,0eah,028h,059h,02bh,0ech,02dh	; E9FE
	defb 0a7h,030h,08ch,033h,09dh,036h,0dch,039h,04dh,03dh,0f2h,040h,0cfh,044h,0e6h,048h	; EA0E
	defb 03ch,04dh,0d4h,051h,0b1h,056h,0d9h,05bh,04fh,061h,019h,067h,039h,06dh,0b8h,073h	; EA1E
	defb 09ah,07ah,0e4h,081h,09dh,089h,0cch,091h,077h,09ah,0a7h,0a3h,062h,0adh,0b2h,0b7h	; EA2E
	defb 09dh,0c2h,031h,0ceh,073h,0dah,070h,0e7h,034h,0f5h,012h,083h,0ddh,08ah,01fh,093h	; EA3E
dat_EA4E:
	defb 05eh,0eah,073h,0eah,088h,0eah,0a7h,0eah,0d0h,0eah,0e5h,0eah,0fah,0eah,019h,0ebh	; EA4E
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; EA5E
	defb 002h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,0feh	; EA6E
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,000h,002h,002h,001h,002h,002h,001h	; EA7E
	defb 002h,002h,001h,002h,002h,001h,002h,002h,001h,0feh,0feh,001h,0feh,0feh,001h,0feh	; EA8E
	defb 0feh,001h,0feh,0feh,001h,0feh,0feh,001h,000h,002h,001h,002h,001h,002h,001h,002h	; EA9E
	defb 001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,0feh,001h,0feh	; EAAE
	defb 001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh	; EABE
	defb 001h,000h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; EACE
	defb 0feh,0feh,0feh,0feh,0feh,0feh,000h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; EADE
	defb 0feh,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,0feh,0feh,001h,0feh	; EAEE
	defb 0feh,001h,0feh,0feh,001h,0feh,0feh,001h,0feh,0feh,001h,002h,002h,001h,002h,002h	; EAFE
	defb 001h,002h,002h,001h,002h,002h,001h,002h,002h,001h,000h,0feh,001h,0feh,001h,0feh	; EB0E
	defb 001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,002h	; EB1E
	defb 001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h	; EB2E
	defb 001h,002h,001h,000h	; EB3E
dat_EB42:
	defb 011h,012h,013h,00ah,00bh,00bh,00ch,00dh,00dh,00eh,00fh,010h	; EB42
loc_EB4E:
	ld a,005h	; EB4E
	ld (0f837h),a	; EB50
	ld ix,0f880h	; EB53
	ld e,(ix+0)	; EB57
	ld d,(ix+1)	; EB5A
	call Fm_Channel	; EB5D
	ld a,006h	; EB60
	ld (0f837h),a	; EB62
	ld ix,0f8c0h	; EB65
	ld e,(ix+0)	; EB69
	ld d,(ix+1)	; EB6C
	call Fm_Channel	; EB6F
	ret	; EB72
loc_EB73:
	push de	; EB73
	ld l,a	; EB74
	ld h,000h	; EB75
	add hl,hl	; EB77
	add hl,hl	; EB78
	add hl,hl	; EB79
	ld b,h	; EB7A
	ld c,l	; EB7B
	add hl,hl	; EB7C
	add hl,hl	; EB7D
	add hl,bc	; EB7E
	ex de,hl	; EB7F
	ld hl,(0020ah)	; EB80
	add hl,de	; EB83
	ld (ix+58),l	; EB84
	ld (ix+59),h	; EB87
	push hl	; EB8A
	pop iy	; EB8B
	ld hl,dat_EC8B	; EB8D
	ld c,(ix+17)	; EB90
	call loc_EB9B	; EB93
	call loc_EBF8	; EB96
	pop de	; EB99
	ret	; EB9A
loc_EB9B:
	ld b,(iy+32)	; EB9B
	ld (ix+48),000h	; EB9E
	ld a,(iy+14)	; EBA2
	sub b	; EBA5
	ld (ix+49),a	; EBA6
	ld a,(iy+23)	; EBA9
	sub b	; EBAC
	ld (ix+50),a	; EBAD
	ld a,(iy+5)	; EBB0
	sub b	; EBB3
	ld (ix+51),a	; EBB4
	ld a,(iy+31)	; EBB7
	rrca	; EBBA
	rrca	; EBBB
	rrca	; EBBC
	rrca	; EBBD
	or (iy+30)	; EBBE
	ld (ix+52),a	; EBC1
	ld a,(iy+13)	; EBC4
	rrca	; EBC7
	rrca	; EBC8
	rrca	; EBC9
	rrca	; EBCA
	or (iy+12)	; EBCB
	ld (ix+53),a	; EBCE
	ld a,(iy+22)	; EBD1
	rrca	; EBD4
	rrca	; EBD5
	rrca	; EBD6
	rrca	; EBD7
	or (iy+21)	; EBD8
	ld (ix+54),a	; EBDB
	ld a,(iy+4)	; EBDE
	rrca	; EBE1
	rrca	; EBE2
	rrca	; EBE3
	rrca	; EBE4
	or (iy+3)	; EBE5
	ld (ix+55),a	; EBE8
	ld a,(iy+37)	; EBEB
	ld (ix+29),a	; EBEE
	ld a,(iy+38)	; EBF1
	ld (ix+30),a	; EBF4
	ret	; EBF7
loc_EBF8:
	ld b,004h	; EBF8
loc_EBFA:
	call loc_EC1D	; EBFA
	call loc_EC37	; EBFD
	call loc_EC44	; EC00
	call loc_EC29	; EC03
	inc iy	; EC06
	call loc_EC44	; EC08
	inc iy	; EC0B
	call loc_EC29	; EC0D
	inc iy	; EC10
	djnz loc_EBFA	; EC12
	call loc_EC49	; EC14
	inc iy	; EC17
	call loc_EC56	; EC19
	ret	; EC1C
loc_EC1D:
	ld d,(iy+0)	; EC1D
	ld a,(iy+6)	; EC20
	rrca	; EC23
	rrca	; EC24
	or d	; EC25
	ld d,a	; EC26
	jr loc_EC61	; EC27
loc_EC29:
	ld d,(iy+0)	; EC29
	ld a,(iy+1)	; EC2C
	rlca	; EC2F
	rlca	; EC30
	rlca	; EC31
	rlca	; EC32
	or d	; EC33
	ld d,a	; EC34
	jr loc_EC61	; EC35
loc_EC37:
	ld d,(iy+0)	; EC37
	ld a,(ix+28)	; EC3A
	and a	; EC3D
	jr z,loc_EC61	; EC3E
	set 7,d	; EC40
	jr loc_EC61	; EC42
loc_EC44:
	ld d,(iy+0)	; EC44
	jr loc_EC61	; EC47
loc_EC49:
	ld a,(iy+0)	; EC49
	ld d,(iy+1)	; EC4C
	rlca	; EC4F
	rlca	; EC50
	rlca	; EC51
	or d	; EC52
	ld d,a	; EC53
	jr loc_EC61	; EC54
loc_EC56:
	ld a,(ix+30)	; EC56
	ld d,(iy+0)	; EC59
	or d	; EC5C
	ld (ix+30),a	; EC5D
	ld d,a	; EC60
loc_EC61:
	ld a,(0f805h)	; EC61
	and a	; EC64
	jr z,loc_EC79	; EC65
	ld a,(hl)	; EC67
	add a,(ix+16)	; EC68
	di	; EC6B
	out (c),a	; EC6C
	inc c	; EC6E
	nop	; EC6F
	nop	; EC70
	out (c),d	; EC71
	ei	; EC73
	dec c	; EC74
	inc hl	; EC75
	inc iy	; EC76
	ret	; EC78
loc_EC79:
	ld a,(hl)	; EC79
	add a,(ix+16)	; EC7A
	nop	; EC7D
	out (c),a	; EC7E
	inc c	; EC80
	nop	; EC81
	nop	; EC82
	out (c),d	; EC83
	nop	; EC85
	dec c	; EC86
	inc hl	; EC87
	inc iy	; EC88
	ret	; EC8A
dat_EC8B:
	defb 050h,060h,070h,080h,040h,030h,058h,068h,078h,088h,048h,038h,054h,064h,074h,084h	; EC8B
	defb 044h,034h,05ch,06ch,07ch,08ch,04ch,03ch,0b0h,0b4h,0ffh	; EC9B
; Ym_WriteListA [C] pairs register, value up to $FF, first port
Ym_WriteListA:
	ld a,(0f805h)	; ECA6
	and a	; ECA9
	jr z,loc_ECBD	; ECAA
loc_ECAC:
	ld a,(hl)	; ECAC
	cp 0ffh	; ECAD
	ret z	; ECAF
	di	; ECB0
	out (004h),a	; ECB1
	inc hl	; ECB3
	ld a,(hl)	; ECB4
	out (005h),a	; ECB5
	ei	; ECB7
	inc hl	; ECB8
	push af	; ECB9
	pop af	; ECBA
	jr loc_ECAC	; ECBB
loc_ECBD:
	ld a,(hl)	; ECBD
	cp 0ffh	; ECBE
	ret z	; ECC0
	nop	; ECC1
	out (004h),a	; ECC2
	inc hl	; ECC4
	ld a,(hl)	; ECC5
	out (005h),a	; ECC6
	nop	; ECC8
	inc hl	; ECC9
	push af	; ECCA
	pop af	; ECCB
	jr loc_ECBD	; ECCC
; Ym_WriteListB [C] pairs register, value up to $FF, second port
Ym_WriteListB:
	ld a,(0f805h)	; ECCE
	and a	; ECD1
	jr z,loc_ECE5	; ECD2
loc_ECD4:
	ld a,(hl)	; ECD4
	cp 0ffh	; ECD5
	ret z	; ECD7
	di	; ECD8
	out (006h),a	; ECD9
	inc hl	; ECDB
	ld a,(hl)	; ECDC
	out (007h),a	; ECDD
	ei	; ECDF
	inc hl	; ECE0
	push af	; ECE1
	pop af	; ECE2
	jr loc_ECD4	; ECE3
loc_ECE5:
	ld a,(hl)	; ECE5
	cp 0ffh	; ECE6
	ret z	; ECE8
	nop	; ECE9
	out (006h),a	; ECEA
	inc hl	; ECEC
	ld a,(hl)	; ECED
	out (007h),a	; ECEE
	nop	; ECF0
	inc hl	; ECF1
	push af	; ECF2
	pop af	; ECF3
	jr loc_ECE5	; ECF4
	defb 006h,005h,018h,002h,006h,004h,016h,000h,05fh,0cbh,023h,0cbh,012h,010h,0fah,019h	; ECF6
	defb 0c9h	; ED06
; Tune_GetAddress [C] hl = hl + 24 x A
Tune_GetAddress:
	add a,a	; ED07
	add a,a	; ED08
	add a,a	; ED09
	ld de,00000h	; ED0A
	ld c,a	; ED0D
	ld b,002h	; ED0E
loc_ED10:
	add a,c	; ED10
	ld e,a	; ED11
	jr nc,loc_ED15	; ED12
	inc d	; ED14
loc_ED15:
	djnz loc_ED10	; ED15
	add hl,de	; ED17
	ret	; ED18
; Sample_GetOffset [C] de = 6 x A
Sample_GetOffset:
	ld d,000h	; ED19
	ld e,a	; ED1B
	add a,a	; ED1C
	jr nc,loc_ED20	; ED1D
	inc d	; ED1F
loc_ED20:
	add a,a	; ED20
	jr nc,loc_ED24	; ED21
	inc d	; ED23
loc_ED24:
	add a,e	; ED24
	jr nc,loc_ED28	; ED25
	inc d	; ED27
loc_ED28:
	add a,e	; ED28
	jr nc,loc_ED2C	; ED29
	inc d	; ED2B
loc_ED2C:
	ld e,a	; ED2C
	ret	; ED2D
; AdpcmA_Tick [C] 6 channels, states at $FA00
AdpcmA_Tick:
	ld ix,0fa00h	; ED2E
	ld b,006h	; ED32
	ld de,00040h	; ED34
	ld a,001h	; ED37
loc_ED39:
	push af	; ED39
	push bc	; ED3A
	push de	; ED3B
	ld (0f83ah),a	; ED3C
	ld e,(ix+0)	; ED3F
	ld d,(ix+1)	; ED42
	call AdpcmA_Channel	; ED45
	pop de	; ED48
	pop bc	; ED49
	pop af	; ED4A
	add ix,de	; ED4B
	inc a	; ED4D
	djnz loc_ED39	; ED4E
	call loc_EF5D	; ED50
	ret	; ED53
; AdpcmA_Channel [C] one ADPCM-A channel
AdpcmA_Channel:
	ld a,(ix+32)	; ED54
	and a	; ED57
	ret z	; ED58
	ld c,(ix+34)	; ED59
	ld b,(ix+35)	; ED5C
	ld a,b	; ED5F
	or c	; ED60
	jr z,loc_ED81	; ED61
	dec bc	; ED63
	ld (ix+34),c	; ED64
	ld (ix+35),b	; ED67
	ld l,(ix+44)	; ED6A
	ld h,(ix+45)	; ED6D
	ld a,h	; ED70
	or l	; ED71
	ret z	; ED72
	dec hl	; ED73
	ld (ix+44),l	; ED74
	ld (ix+45),h	; ED77
	ld a,h	; ED7A
	or l	; ED7B
	ret nz	; ED7C
	call AdpcmA_KeyOff	; ED7D
	ret	; ED80
loc_ED81:
	call loc_ED92	; ED81
	ld c,(ix+34)	; ED84
	ld b,(ix+35)	; ED87
	dec bc	; ED8A
	ld (ix+34),c	; ED8B
	ld (ix+35),b	; ED8E
	ret	; ED91
loc_ED92:
	ld a,(de)	; ED92
	cp 03fh	; ED93
	jp z,AdpcmAText_Question	; ED95
	cp 055h	; ED98
	jp z,AdpcmAText_U	; ED9A
	cp 056h	; ED9D
	jp z,AdpcmAText_V	; ED9F
	cp 06ch	; EDA2
	jp z,AdpcmAText_LowL	; EDA4
	cp 073h	; EDA7
	jp z,AdpcmAText_LowS	; EDA9
	cp 072h	; EDAC
	jp z,AdpcmAText_LowR	; EDAE
	cp 051h	; EDB1
	jp z,AdpcmAText_Q	; EDB3
	cp 052h	; EDB6
	jp z,AdpcmAText_R	; EDB8
	cp 058h	; EDBB
	jp z,AdpcmAText_X	; EDBD
	call loc_D975	; EDC0
	jp z,loc_EEDC	; EDC3
	cp 07bh	; EDC6
	jp z,AdpcmAText_BraceOpen	; EDC8
	cp 07dh	; EDCB
	jp z,AdpcmAText_BraceClose	; EDCD
	cp 05bh	; EDD0
	jp z,AdpcmAText_BracketOpen	; EDD2
	cp 05dh	; EDD5
	jp z,AdpcmAText_BracketClose	; EDD7
	cp 028h	; EDDA
	jp z,AdpcmAText_ParenOpen	; EDDC
	cp 029h	; EDDF
	jp z,AdpcmAText_ParenClose	; EDE1
	cp 02fh	; EDE4
	jp z,AdpcmAText_Slash	; EDE6
	cp 07ch	; EDE9
	jp z,AdpcmAText_Bar	; EDEB
	cp 02ah	; EDEE
	jp z,AdpcmAText_Star	; EDF0
	cp 024h	; EDF3
	jp z,AdpcmAText_Dollar	; EDF5
	cp 025h	; EDF8
	jp z,AdpcmAText_Percent	; EDFA
	cp 0ffh	; EDFD
	jp z,AdpcmAText_End	; EDFF
	ret	; EE02
; AdpcmAText_Question [C] letter ? of the text
AdpcmAText_Question:
	inc de	; EE03
	ld a,(de)	; EE04
	ld (ix+19),a	; EE05
	ld (ix+36),a	; EE08
	push de	; EE0B
	call Sample_GetOffset	; EE0C
	ld hl,(00204h)	; EE0F
	add hl,de	; EE12
	pop de	; EE13
	call AdpcmA_SetAddresses	; EE14
	inc de	; EE17
	jp loc_ED92	; EE18
; AdpcmAText_U [C] letter U of the text
AdpcmAText_U:
	inc de	; EE1B
	ld a,(de)	; EE1C
	and 03fh	; EE1D
	ld b,a	; EE1F
	call AdpcmA_SetTotalVolume	; EE20
	inc de	; EE23
	jp loc_ED92	; EE24
; AdpcmA_SetTotalVolume [C] register 1 of the second port
AdpcmA_SetTotalVolume:
	ld a,(0f808h)	; EE27
	and a	; EE2A
	ret nz	; EE2B
	ld c,(ix+17)	; EE2C
	ld a,001h	; EE2F
	di	; EE31
	out (c),a	; EE32
	inc c	; EE34
	ld a,b	; EE35
	ld (0f80ch),a	; EE36
	out (c),a	; EE39
	ei	; EE3B
	dec c	; EE3C
	ret	; EE3D
; AdpcmAText_V [I] letter V of the text: volume
AdpcmAText_V:
	inc de	; EE3E
	ld a,(de)	; EE3F
	ld b,a	; EE40
	ld a,(ix+56)	; EE41
	and 0c0h	; EE44
	or b	; EE46
	ld (ix+56),a	; EE47
	inc de	; EE4A
	jp loc_ED92	; EE4B
; AdpcmAText_LowL [I] letter l of the text: left
AdpcmAText_LowL:
	ld b,080h	; EE4E
	jr loc_EE58	; EE50
; AdpcmAText_LowS [I] letter s of the text: both sides
AdpcmAText_LowS:
	ld b,0c0h	; EE52
	jr loc_EE58	; EE54
; AdpcmAText_LowR [I] letter r of the text: right
AdpcmAText_LowR:
	ld b,040h	; EE56
loc_EE58:
	ld c,(ix+17)	; EE58
	ld a,(ix+30)	; EE5B
	di	; EE5E
	out (c),a	; EE5F
	ld a,(ix+56)	; EE61
	and 03fh	; EE64
	or b	; EE66
	ld (ix+56),a	; EE67
	inc c	; EE6A
	out (c),a	; EE6B
	ei	; EE6D
	dec c	; EE6E
	inc de	; EE6F
	jp loc_ED92	; EE70
; AdpcmAText_Q [C] letter Q of the text
AdpcmAText_Q:
	inc de	; EE73
	ld a,(de)	; EE74
	and 00fh	; EE75
	ld (ix+43),a	; EE77
	inc de	; EE7A
	jp loc_ED92	; EE7B
; AdpcmAText_X [C] letter X of the text
AdpcmAText_X:
	call loc_DC81	; EE7E
	call loc_EEBA	; EE81
	call loc_EECC	; EE84
	call loc_DD42	; EE87
	inc de	; EE8A
	ld (ix+0),e	; EE8B
	ld (ix+1),d	; EE8E
	ret	; EE91
; AdpcmA_SetAddresses [C] 4 bytes of a sample record, then its side bits
AdpcmA_SetAddresses:
	push ix	; EE92
	ld c,(ix+17)	; EE94
	ld b,004h	; EE97
loc_EE99:
	ld a,(ix+26)	; EE99
	di	; EE9C
	out (c),a	; EE9D
	ld a,(hl)	; EE9F
	inc c	; EEA0
	out (c),a	; EEA1
	ei	; EEA3
	dec c	; EEA4
	inc ix	; EEA5
	inc hl	; EEA7
	djnz loc_EE99	; EEA8
	pop ix	; EEAA
	ld a,(hl)	; EEAC
	and 0c0h	; EEAD
	ld b,a	; EEAF
	ld a,(ix+56)	; EEB0
	and 01fh	; EEB3
	or b	; EEB5
	ld (ix+56),a	; EEB6
	ret	; EEB9
loc_EEBA:
	ld c,(ix+17)	; EEBA
	ld a,(ix+30)	; EEBD
	di	; EEC0
	out (c),a	; EEC1
	ld a,(ix+56)	; EEC3
	inc c	; EEC6
	out (c),a	; EEC7
	ei	; EEC9
	dec c	; EECA
	ret	; EECB
loc_EECC:
	ld c,(ix+17)	; EECC
	xor a	; EECF
	di	; EED0
	out (c),a	; EED1
	ld a,(ix+31)	; EED3
	inc c	; EED6
	out (c),a	; EED7
	ei	; EED9
	dec c	; EEDA
	ret	; EEDB
loc_EEDC:
	call loc_DAEE	; EEDC
	jp loc_ED92	; EEDF
	defb 0cdh,090h,0dbh,0c9h	; EEE2
; AdpcmAText_R [C] letter R of the text
AdpcmAText_R:
	call loc_DC81	; EEE6
	call loc_EF48	; EEE9
	inc de	; EEEC
	ld (ix+0),e	; EEED
	ld (ix+1),d	; EEF0
	ret	; EEF3
; AdpcmAText_BraceOpen [C] letter { of the text
AdpcmAText_BraceOpen:
	call loc_DED2	; EEF4
	jp loc_ED92	; EEF7
; AdpcmAText_BraceClose [C] letter } of the text
AdpcmAText_BraceClose:
	call loc_DEE4	; EEFA
	jp loc_ED92	; EEFD
; AdpcmAText_BracketOpen [C] letter [ of the text
AdpcmAText_BracketOpen:
	call loc_DF09	; EF00
	jp loc_ED92	; EF03
; AdpcmAText_BracketClose [C] letter ] of the text
AdpcmAText_BracketClose:
	call loc_DF1B	; EF06
	jp loc_ED92	; EF09
; AdpcmAText_Slash [C] letter / of the text
AdpcmAText_Slash:
	call loc_DF3A	; EF0C
	jp loc_ED92	; EF0F
; AdpcmAText_Dollar [C] letter $ of the text
AdpcmAText_Dollar:
	call loc_DF53	; EF12
	jp loc_ED92	; EF15
; AdpcmAText_Percent [C] letter % of the text
AdpcmAText_Percent:
	call loc_DF5B	; EF18
	jp loc_ED92	; EF1B
; AdpcmAText_Bar [C] letter | of the text
AdpcmAText_Bar:
	call loc_DF68	; EF1E
	jp loc_ED92	; EF21
; AdpcmAText_Star [C] letter * of the text
AdpcmAText_Star:
	call loc_DF99	; EF24
	jp loc_ED92	; EF27
; AdpcmAText_ParenOpen [C] letter ( of the text
AdpcmAText_ParenOpen:
	call loc_DFD0	; EF2A
	jp loc_ED92	; EF2D
; AdpcmAText_ParenClose [C] letter ) of the text
AdpcmAText_ParenClose:
	call loc_DFD8	; EF30
	jp loc_ED92	; EF33
; AdpcmA_KeyOff [C]
AdpcmA_KeyOff:
	ld c,(ix+17)	; EF36
	xor a	; EF39
	di	; EF3A
	out (c),a	; EF3B
	inc c	; EF3D
	ld a,(ix+31)	; EF3E
	or 080h	; EF41
	out (c),a	; EF43
	ei	; EF45
	dec c	; EF46
	ret	; EF47
loc_EF48:
	call AdpcmA_KeyOff	; EF48
	ret	; EF4B
; AdpcmAText_End [C] letter $FF of the text: end of the text
AdpcmAText_End:
	call AdpcmA_KeyOff	; EF4C
	xor a	; EF4F
	ld (ix+32),a	; EF50
	ld (ix+33),a	; EF53
	ld (ix+34),a	; EF56
	ld (ix+35),a	; EF59
	ret	; EF5C
loc_EF5D:
	ld a,(0f808h)	; EF5D
	and a	; EF60
	ret z	; EF61
	ld a,(0f809h)	; EF62
	and a	; EF65
	ret nz	; EF66
	call loc_EF6B	; EF67
	ret	; EF6A
loc_EF6B:
	ld a,(0f80ch)	; EF6B
	and a	; EF6E
	ret z	; EF6F
	sub 001h	; EF70
	ld (0f80ch),a	; EF72
	ld c,006h	; EF75
	ld a,001h	; EF77
	di	; EF79
	out (c),a	; EF7A
	ld a,(0f80ch)	; EF7C
	inc c	; EF7F
	out (c),a	; EF80
	ei	; EF82
	dec c	; EF83
	ret	; EF84
; AdpcmB_Tick [C] the ADPCM-B channel, state at $FB80
AdpcmB_Tick:
	ld ix,0fb80h	; EF85
	ld a,007h	; EF89
	ld (0f83ah),a	; EF8B
	ld e,(ix+0)	; EF8E
	ld d,(ix+1)	; EF91
	call AdpcmB_Channel	; EF94
	call loc_F22C	; EF97
	ret	; EF9A
; AdpcmB_Channel [C]
AdpcmB_Channel:
	ld a,(ix+32)	; EF9B
	and a	; EF9E
	ret z	; EF9F
	ld c,(ix+34)	; EFA0
	ld b,(ix+35)	; EFA3
	ld a,b	; EFA6
	or c	; EFA7
	jr z,loc_EFCB	; EFA8
	dec bc	; EFAA
	ld (ix+34),c	; EFAB
	ld (ix+35),b	; EFAE
	call loc_EFDC	; EFB1
	ld l,(ix+44)	; EFB4
	ld h,(ix+45)	; EFB7
	ld a,h	; EFBA
	or l	; EFBB
	ret z	; EFBC
	dec hl	; EFBD
	ld (ix+44),l	; EFBE
	ld (ix+45),h	; EFC1
	ld a,h	; EFC4
	or l	; EFC5
	ret nz	; EFC6
	call AdpcmB_KeyOff	; EFC7
	ret	; EFCA
loc_EFCB:
	call loc_EFEA	; EFCB
	ld c,(ix+34)	; EFCE
	ld b,(ix+35)	; EFD1
	dec bc	; EFD4
	ld (ix+34),c	; EFD5
	ld (ix+35),b	; EFD8
	ret	; EFDB
loc_EFDC:
	ld c,004h	; EFDC
	call loc_D892	; EFDE
	ld c,a	; EFE1
	ld a,b	; EFE2
	and a	; EFE3
	ret z	; EFE4
	ld b,c	; EFE5
	call AdpcmB_SetVolume	; EFE6
	ret	; EFE9
loc_EFEA:
	ld a,(de)	; EFEA
	cp 03fh	; EFEB
	jp z,AdpcmBText_Question	; EFED
	cp 056h	; EFF0
	jp z,AdpcmBText_V	; EFF2
	cp 065h	; EFF5
	jp z,AdpcmBText_LowE	; EFF7
	cp 06ch	; EFFA
	jp z,AdpcmBText_LowL	; EFFC
	cp 073h	; EFFF
	jp z,AdpcmBText_LowS	; F001
	cp 072h	; F004
	jp z,AdpcmBText_LowR	; F006
	cp 051h	; F009
	jp z,AdpcmBText_Q	; F00B
	cp 052h	; F00E
	jp z,AdpcmBText_R	; F010
	cp 058h	; F013
	jp z,AdpcmBText_X	; F015
	cp 04fh	; F018
	jp z,AdpcmBText_O	; F01A
	cp 03ch	; F01D
	jp z,AdpcmBText_Less	; F01F
	cp 03eh	; F022
	jp z,AdpcmBText_Greater	; F024
	cp 041h	; F027
	jp c,loc_F031	; F029
	cp 048h	; F02C
	jp c,loc_F133	; F02E
loc_F031:
	call loc_D975	; F031
	jp z,loc_F1A3	; F034
	cp 07bh	; F037
	jp z,AdpcmBText_BraceOpen	; F039
	cp 07dh	; F03C
	jp z,AdpcmBText_BraceClose	; F03E
	cp 05bh	; F041
	jp z,AdpcmBText_BracketOpen	; F043
	cp 05dh	; F046
	jp z,AdpcmBText_BracketClose	; F048
	cp 028h	; F04B
	jp z,AdpcmBText_ParenOpen	; F04D
	cp 029h	; F050
	jp z,AdpcmBText_ParenClose	; F052
	cp 02fh	; F055
	jp z,AdpcmBText_Slash	; F057
	cp 07ch	; F05A
	jp z,AdpcmBText_Bar	; F05C
	cp 02ah	; F05F
	jp z,AdpcmBText_Star	; F061
	cp 024h	; F064
	jp z,AdpcmBText_Dollar	; F066
	cp 025h	; F069
	jp z,AdpcmBText_Percent	; F06B
	cp 04bh	; F06E
	jp z,AdpcmBText_K	; F070
	cp 0ffh	; F073
	jp z,AdpcmBText_End	; F075
	ret	; F078
; AdpcmBText_Question [C] letter ? of the text
AdpcmBText_Question:
	inc de	; F079
	ld a,(de)	; F07A
	ld (ix+31),a	; F07B
	call loc_F085	; F07E
	inc de	; F081
	jp loc_EFEA	; F082
loc_F085:
	call AdpcmB_GetRecord	; F085
	ld c,(ix+17)	; F088
	call loc_F296	; F08B
	call loc_F29C	; F08E
	inc hl	; F091
	call loc_F2A2	; F092
	ret	; F095
; AdpcmBText_V [I] letter V of the text: volume
AdpcmBText_V:
	inc de	; F096
	ld a,(de)	; F097
	ld (ix+56),a	; F098
	ld b,a	; F09B
	call AdpcmB_SetVolume	; F09C
	inc de	; F09F
	jp loc_EFEA	; F0A0
; AdpcmB_SetVolume [I]
AdpcmB_SetVolume:
	ld a,(0f808h)	; F0A3
	and a	; F0A6
	ret nz	; F0A7
loc_F0A8:
	ld c,(ix+17)	; F0A8
	ld a,01bh	; F0AB
	di	; F0AD
	out (c),a	; F0AE
	inc c	; F0B0
	ld a,b	; F0B1
	nop	; F0B2
	out (c),a	; F0B3
	ei	; F0B5
	dec c	; F0B6
	ret	; F0B7
; AdpcmBText_LowE [C] letter e of the text
AdpcmBText_LowE:
	call loc_DE64	; F0B8
	jp loc_EFEA	; F0BB
; AdpcmBText_LowL [I] letter l of the text: left
AdpcmBText_LowL:
	ld b,080h	; F0BE
	jr loc_F0C8	; F0C0
; AdpcmBText_LowS [I] letter s of the text: both sides
AdpcmBText_LowS:
	ld b,0c0h	; F0C2
	jr loc_F0C8	; F0C4
; AdpcmBText_LowR [I] letter r of the text: right
AdpcmBText_LowR:
	ld b,040h	; F0C6
loc_F0C8:
	ld c,(ix+17)	; F0C8
	ld a,011h	; F0CB
	di	; F0CD
	out (c),a	; F0CE
	ld a,b	; F0D0
	ld (ix+57),a	; F0D1
	inc c	; F0D4
	out (c),a	; F0D5
	ei	; F0D7
	dec c	; F0D8
	inc de	; F0D9
	jp loc_EFEA	; F0DA
; AdpcmBText_Q [C] letter Q of the text
AdpcmBText_Q:
	inc de	; F0DD
	ld a,(de)	; F0DE
	and 00fh	; F0DF
	ld (ix+43),a	; F0E1
	inc de	; F0E4
	jp loc_EFEA	; F0E5
; AdpcmBText_Less [I] letter < of the text: octave
AdpcmBText_Less:
	ld a,(ix+47)	; F0E8
	cp 007h	; F0EB
	jr nc,loc_F108	; F0ED
	inc a	; F0EF
	jr loc_F0FD	; F0F0
; AdpcmBText_Greater [I] letter > of the text: octave
AdpcmBText_Greater:
	ld a,(ix+47)	; F0F2
	and a	; F0F5
	jr z,loc_F108	; F0F6
	dec a	; F0F8
	jr loc_F0FD	; F0F9
; AdpcmBText_O [C] letter O of the text
AdpcmBText_O:
	inc de	; F0FB
	ld a,(de)	; F0FC
loc_F0FD:
	ld (ix+47),a	; F0FD
	ld hl,dat_F10C	; F100
	rst 008h	; F103
	ld a,(hl)	; F104
	ld (ix+46),a	; F105
loc_F108:
	inc de	; F108
	jp loc_EFEA	; F109
dat_F10C:
	defb 000h,000h,018h,030h,048h,060h,078h,090h,0a8h,0c0h	; F10C
; AdpcmBText_X [C] letter X of the text
AdpcmBText_X:
	call loc_DC81	; F116
	ld c,(ix+17)	; F119
	call loc_F2E5	; F11C
	call loc_F282	; F11F
	call loc_F2BC	; F122
	call loc_F2CF	; F125
	call loc_DD42	; F128
	inc de	; F12B
	ld (ix+0),e	; F12C
	ld (ix+1),d	; F12F
	ret	; F132
loc_F133:
	call loc_F147	; F133
	call loc_F172	; F136
	call loc_F193	; F139
	call loc_DD42	; F13C
	inc de	; F13F
	ld (ix+0),e	; F140
	ld (ix+1),d	; F143
	ret	; F146
loc_F147:
	call loc_DC81	; F147
	ld a,(de)	; F14A
	ld (ix+36),a	; F14B
	sub 041h	; F14E
	ld hl,dat_E56B	; F150
	rst 008h	; F153
	ld a,(hl)	; F154
	ld b,a	; F155
	call loc_E60B	; F156
	ld a,b	; F159
	add a,(ix+46)	; F15A
	add a,(ix+37)	; F15D
	ld (ix+37),000h	; F160
	ld hl,dat_E9BE	; F164
	rst 008h	; F167
	ld a,(hl)	; F168
	ld (ix+38),a	; F169
	inc hl	; F16C
	ld a,(hl)	; F16D
	ld (ix+39),a	; F16E
	ret	; F171
loc_F172:
	ld c,(ix+17)	; F172
	ld a,019h	; F175
	di	; F177
	out (c),a	; F178
	ld b,(ix+38)	; F17A
	inc c	; F17D
	out (c),b	; F17E
	ei	; F180
	dec c	; F181
	inc a	; F182
	ld b,(ix+39)	; F183
	nop	; F186
	nop	; F187
	di	; F188
	out (c),a	; F189
	inc c	; F18B
	nop	; F18C
	nop	; F18D
	out (c),b	; F18E
	ei	; F190
	dec c	; F191
	ret	; F192
loc_F193:
	ld c,(ix+17)	; F193
	call loc_F2E5	; F196
	call loc_F282	; F199
	call loc_F2BC	; F19C
	call loc_F2CF	; F19F
	ret	; F1A2
loc_F1A3:
	call loc_DAEE	; F1A3
	jp loc_EFEA	; F1A6
; AdpcmBText_R [C] letter R of the text
AdpcmBText_R:
	call loc_DC81	; F1A9
	call AdpcmB_KeyOff	; F1AC
	inc de	; F1AF
	ld (ix+0),e	; F1B0
	ld (ix+1),d	; F1B3
	ret	; F1B6
; AdpcmBText_BraceOpen [C] letter { of the text
AdpcmBText_BraceOpen:
	call loc_DED2	; F1B7
	jp loc_EFEA	; F1BA
; AdpcmBText_BraceClose [C] letter } of the text
AdpcmBText_BraceClose:
	call loc_DEE4	; F1BD
	jp loc_EFEA	; F1C0
; AdpcmBText_BracketOpen [C] letter [ of the text
AdpcmBText_BracketOpen:
	call loc_DF09	; F1C3
	jp loc_EFEA	; F1C6
; AdpcmBText_BracketClose [C] letter ] of the text
AdpcmBText_BracketClose:
	call loc_DF1B	; F1C9
	jp loc_EFEA	; F1CC
; AdpcmBText_Slash [C] letter / of the text
AdpcmBText_Slash:
	call loc_DF3A	; F1CF
	jp loc_EFEA	; F1D2
; AdpcmBText_Dollar [C] letter $ of the text
AdpcmBText_Dollar:
	call loc_DF53	; F1D5
	jp loc_EFEA	; F1D8
; AdpcmBText_Percent [C] letter % of the text
AdpcmBText_Percent:
	call loc_DF5B	; F1DB
	jp loc_EFEA	; F1DE
; AdpcmBText_Bar [C] letter | of the text
AdpcmBText_Bar:
	call loc_DF68	; F1E1
	jp loc_EFEA	; F1E4
; AdpcmBText_Star [C] letter * of the text
AdpcmBText_Star:
	call loc_DF99	; F1E7
	jp loc_EFEA	; F1EA
; AdpcmBText_ParenOpen [C] letter ( of the text
AdpcmBText_ParenOpen:
	call loc_DFD0	; F1ED
	jp loc_EFEA	; F1F0
; AdpcmBText_ParenClose [C] letter ) of the text
AdpcmBText_ParenClose:
	call loc_DFD8	; F1F3
	jp loc_EFEA	; F1F6
; AdpcmBText_K [C] letter K of the text
AdpcmBText_K:
	inc de	; F1F9
	ld a,(de)	; F1FA
	and 010h	; F1FB
	ld b,a	; F1FD
	ld a,(ix+57)	; F1FE
	and 0efh	; F201
	or b	; F203
	ld (ix+57),a	; F204
	inc de	; F207
	jp loc_EFEA	; F208
; AdpcmBText_End [C] letter $FF of the text: end of the text
AdpcmBText_End:
	call AdpcmB_KeyOff	; F20B
	xor a	; F20E
	ld (ix+32),a	; F20F
	ld (ix+33),a	; F212
	ld (ix+34),a	; F215
	ld (ix+35),a	; F218
	ret	; F21B
; AdpcmB_KeyOff [C] register $10: reset
AdpcmB_KeyOff:
	ld c,(ix+17)	; F21C
	ld a,010h	; F21F
	di	; F221
	out (c),a	; F222
	inc c	; F224
	ld a,001h	; F225
	out (c),a	; F227
	ei	; F229
	dec c	; F22A
	ret	; F22B
loc_F22C:
	ld a,(0f808h)	; F22C
	and a	; F22F
	ret z	; F230
	ld a,(0f809h)	; F231
	and a	; F234
	ret nz	; F235
	call loc_F23A	; F236
	ret	; F239
loc_F23A:
	ld a,(ix+56)	; F23A
	cp 010h	; F23D
	ret c	; F23F
	sub 00ch	; F240
	ld (ix+56),a	; F242
	ld c,(ix+17)	; F245
	ld a,01bh	; F248
	di	; F24A
	out (c),a	; F24B
	ld a,(ix+56)	; F24D
	inc c	; F250
	out (c),a	; F251
	ei	; F253
	dec c	; F254
	ret	; F255
loc_F256:
	call AdpcmB_GetRecord	; F256
	ld c,004h	; F259
	call loc_F2E5	; F25B
	call loc_F282	; F25E
	call loc_F2BC	; F261
	call loc_F296	; F264
	call loc_F29C	; F267
	call loc_F2A8	; F26A
	call loc_F2A2	; F26D
	call loc_F2CB	; F270
	ret	; F273
; AdpcmB_GetRecord [C] 8 bytes per sample
AdpcmB_GetRecord:
	push de	; F274
	ld h,000h	; F275
	ld l,a	; F277
	add hl,hl	; F278
	add hl,hl	; F279
	add hl,hl	; F27A
	ex de,hl	; F27B
	ld hl,(00206h)	; F27C
	add hl,de	; F27F
	pop de	; F280
	ret	; F281
loc_F282:
	ld a,01ch	; F282
	di	; F284
	out (c),a	; F285
	inc c	; F287
	ld a,080h	; F288
	out (c),a	; F28A
	xor a	; F28C
	push af	; F28D
	pop af	; F28E
	push af	; F28F
	pop af	; F290
	out (c),a	; F291
	ei	; F293
	dec c	; F294
	ret	; F295
loc_F296:
	ld b,004h	; F296
	ld a,012h	; F298
	jr loc_F2AC	; F29A
loc_F29C:
	ld b,002h	; F29C
	ld a,019h	; F29E
	jr loc_F2AC	; F2A0
loc_F2A2:
	ld b,001h	; F2A2
	ld a,011h	; F2A4
	jr loc_F2AC	; F2A6
loc_F2A8:
	ld b,001h	; F2A8
	ld a,01bh	; F2AA
loc_F2AC:
	push af	; F2AC
	di	; F2AD
	out (c),a	; F2AE
	inc c	; F2B0
	ld a,(hl)	; F2B1
	out (c),a	; F2B2
	ei	; F2B4
	dec c	; F2B5
	inc hl	; F2B6
	pop af	; F2B7
	inc a	; F2B8
	djnz loc_F2AC	; F2B9
	ret	; F2BB
loc_F2BC:
	ld a,010h	; F2BC
	di	; F2BE
	out (c),a	; F2BF
	nop	; F2C1
	xor a	; F2C2
	inc c	; F2C3
	out (c),a	; F2C4
	ei	; F2C6
	dec c	; F2C7
	nop	; F2C8
	nop	; F2C9
	ret	; F2CA
loc_F2CB:
	dec hl	; F2CB
	ld a,(hl)	; F2CC
	jr loc_F2D2	; F2CD
loc_F2CF:
	ld a,(ix+57)	; F2CF
loc_F2D2:
	and 010h	; F2D2
	ld b,a	; F2D4
	ld a,010h	; F2D5
	di	; F2D7
	out (c),a	; F2D8
	ld a,080h	; F2DA
	or b	; F2DC
	inc c	; F2DD
	out (c),a	; F2DE
	ei	; F2E0
	dec c	; F2E1
	nop	; F2E2
	nop	; F2E3
	ret	; F2E4
loc_F2E5:
	ld a,010h	; F2E5
	di	; F2E7
	out (c),a	; F2E8
	ld a,001h	; F2EA
	inc c	; F2EC
	out (c),a	; F2ED
	ei	; F2EF
	dec c	; F2F0
	nop	; F2F1
	nop	; F2F2
	ret	; F2F3
dat_F2F4:
	defb 04ah,001h,057h,001h,064h,001h,071h,001h,07dh,001h,089h,001h,094h,001h,09fh,001h	; F2F4
	defb 0a9h,001h,0b3h,001h,0bdh,001h,0c7h,001h,0d0h,001h,0d9h,001h,0e1h,001h,0eah,001h	; F304
	defb 0f2h,001h,0fah,001h,001h,002h,009h,002h,010h,002h,017h,002h,01eh,002h,024h,002h	; F314
	defb 02bh,002h,031h,002h,037h,002h,03dh,002h,043h,002h,048h,002h,04eh,002h,053h,002h	; F324
	defb 059h,002h,05eh,002h,063h,002h,068h,002h,06ch,002h,071h,002h,075h,002h,07ah,002h	; F334
	defb 07eh,002h,082h,002h,087h,002h,08bh,002h,08fh,002h,093h,002h,096h,002h,09ah,002h	; F344
	defb 09eh,002h,0a1h,002h,0a5h,002h,0a8h,002h,0ach,002h,0afh,002h,0b2h,002h,0b5h,002h	; F354
	defb 0b8h,002h,0bbh,002h,0beh,002h,0c1h,002h,0c4h,002h,0c7h,002h,0cah,002h,0cdh,002h	; F364
	defb 0cfh,002h,0d2h,002h,0d5h,002h,0d7h,002h,0dah,002h,0dch,002h,0dfh,002h,0e1h,002h	; F374
	defb 0e3h,002h,0e6h,002h,0e8h,002h,0eah,002h,0ech,002h,0efh,002h,0f1h,002h,0f3h,002h	; F384
	defb 0f5h,002h,0f7h,002h,0f9h,002h,0fbh,002h,0fdh,002h,0ffh,002h,001h,003h,003h,003h	; F394
	defb 004h,003h,006h,003h,008h,003h,00ah,003h,00bh,003h,00dh,003h,00fh,003h,011h,003h	; F3A4
	defb 012h,003h,014h,003h,015h,003h,017h,003h,019h,003h,01ah,003h,01ch,003h,01dh,003h	; F3B4
	defb 01fh,003h,020h,003h,021h,003h,023h,003h,024h,003h,026h,003h,027h,003h,028h,003h	; F3C4
	defb 02ah,003h,02bh,003h,02ch,003h,02eh,003h,02fh,003h,030h,003h,031h,003h,033h,003h	; F3D4
	defb 034h,003h,035h,003h,036h,003h,037h,003h,038h,003h,03ah,003h,03bh,003h,03ch,003h	; F3E4
	defb 03dh,003h,03eh,003h,03fh,003h,040h,003h,041h,003h,042h,003h,043h,003h,044h,003h	; F3F4
	defb 045h,003h,046h,003h,047h,003h,048h,003h,049h,003h,04ah,003h,04bh,003h,04ch,003h	; F404
	defb 04dh,003h,04eh,003h,04fh,003h,050h,003h,051h,003h,052h,003h,052h,003h,053h,003h	; F414
	defb 054h,003h,055h,003h,056h,003h,057h,003h,057h,003h,058h,003h,059h,003h,05ah,003h	; F424
	defb 05bh,003h,05bh,003h,05ch,003h,05dh,003h,05eh,003h,05fh,003h,05fh,003h,060h,003h	; F434
	defb 061h,003h,061h,003h,061h,003h,063h,003h,064h,003h,064h,003h,065h,003h,066h,003h	; F444
	defb 066h,003h,067h,003h,068h,003h,068h,003h,069h,003h,06ah,003h,06ah,003h,06bh,003h	; F454
	defb 06ch,003h,06ch,003h,06dh,003h,06dh,003h,06eh,003h,06fh,003h,06fh,003h,070h,003h	; F464
	defb 071h,003h,071h,003h,072h,003h,072h,003h,073h,003h,073h,003h,074h,003h,075h,003h	; F474
	defb 075h,003h,076h,003h,076h,003h,077h,003h,077h,003h,078h,003h	; F484
loc_F490:
	ld a,089h	; F490
	out (00fh),a	; F492
loc_F494:
	ld a,(0f818h)	; F494
	ld b,a	; F497
	and 00fh	; F498
	ld hl,dat_F4B0	; F49A
	ld d,h	; F49D
	ld e,l	; F49E
	rst 008h	; F49F
	ld a,(hl)	; F4A0
	out (00ch),a	; F4A1
	ld a,b	; F4A3
	and 0f0h	; F4A4
	rrca	; F4A6
	rrca	; F4A7
	rrca	; F4A8
	rrca	; F4A9
	ex de,hl	; F4AA
	rst 008h	; F4AB
	ld a,(hl)	; F4AC
	out (00dh),a	; F4AD
	ret	; F4AF
dat_F4B0:
	defb 03fh,006h,05bh,04fh,066h,06dh,07dh,027h,07fh,06fh,077h,07ch,039h,05eh,079h,071h	; F4B0
loc_F4C0:
	ld a,(00108h)	; F4C0
	and a	; F4C3
	ret z	; F4C4
	ld a,(0f819h)	; F4C5
	and a	; F4C8
	jr z,loc_F4D7	; F4C9
	inc a	; F4CB
	ld (0f819h),a	; F4CC
	cp 010h	; F4CF
	ret c	; F4D1
	xor a	; F4D2
	ld (0f819h),a	; F4D3
	ret	; F4D6
loc_F4D7:
	in a,(00eh)	; F4D7
	ld (0f81ah),a	; F4D9
	bit 0,a	; F4DC
	jr z,loc_F502	; F4DE
	bit 1,a	; F4E0
	jr z,loc_F506	; F4E2
	bit 2,a	; F4E4
	jr z,loc_F50A	; F4E6
	bit 3,a	; F4E8
	jr z,loc_F50E	; F4EA
	bit 4,a	; F4EC
	jr z,loc_F4FA	; F4EE
	bit 5,a	; F4F0
	ret nz	; F4F2
	ld a,0ffh	; F4F3
	ld (0f802h),a	; F4F5
	jr loc_F518	; F4F8
loc_F4FA:
	ld a,(0f818h)	; F4FA
	ld (0f802h),a	; F4FD
	jr loc_F518	; F500
loc_F502:
	ld a,001h	; F502
	jr loc_F510	; F504
loc_F506:
	ld a,0ffh	; F506
	jr loc_F510	; F508
loc_F50A:
	ld a,010h	; F50A
	jr loc_F510	; F50C
loc_F50E:
	ld a,0f0h	; F50E
loc_F510:
	ld b,a	; F510
	ld a,(0f818h)	; F511
	add a,b	; F514
	ld (0f818h),a	; F515
loc_F518:
	ld a,001h	; F518
	ld (0f819h),a	; F51A
	ret	; F51D
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F51E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F52E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F53E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F54E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F55E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F56E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F57E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F58E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F59E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5AE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5BE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5CE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5DE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5EE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F5FE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F60E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F61E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F62E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F63E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F64E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F65E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F66E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F67E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F68E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F69E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6AE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6BE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6CE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6DE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6EE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F6FE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F70E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F71E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F72E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F73E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F74E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F75E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F76E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F77E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F78E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F79E
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F7AE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F7BE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F7CE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F7DE
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; F7EE
	defb 0ffh,0ffh	; F7FE
; the bytes come from the dump (build/m1_music1.bin)
	incbin "build/m1_music1.bin"
