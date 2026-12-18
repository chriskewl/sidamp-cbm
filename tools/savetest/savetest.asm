; SAVETEST 1.1 by Chris Kewl - https://github.com/chriskewl/sidamp-cbm
; License: GPL-3.0 (see the repository's LICENSE)
;
; Are saves at turbo speed reliable? Writes a 2 KB pattern file 20 times
; with the CPU fast, reads each back at 1 MHz and checks every byte; then
; the same 20 times with the CPU at 1 MHz. Fast = the C64U/U64 turbo
; registers ($D031: the speed set in the menu, or 48 MHz if it's at 1 MHz)
; or a SuperCPU at 20 MHz. A stock C64 runs only the 1 MHz pass.
; Uses the drive it was loaded from (8 if none), through the KERNAL.
;
; Result, for a person or an automated test:
;   border green: every run matched (PASS); border red: any bad run (FAIL)
;   $033C  bad runs at fast speed (0-20; 0 on a stock C64)
;   $033D  bad runs at 1 MHz (0-20)
;   $033E  $00 while running, $01 PASS, $FF FAIL
;
; Build: acme -f cbm -o savetest.prg savetest.asm
CHROUT  = $FFD2
GETIN   = $FFE4
SETNAM  = $FFBD
SETLFS  = $FFBA
SAVE    = $FFD8
LOAD    = $FFD5
OPEN    = $FFC0
CLOSE   = $FFC3
BUF     = $3000 ; the pattern (2 KB)
RBUF    = $3800 ; read back here
RUNS    = 20
RESF    = $033c                 ; the result (in the tape buffer)
RESS    = $033d
RESST   = $033e
        * = $0801
        !byte $0B,$08,$E9,$07,$9E,$32,$30,$36,$31,$00,$00,$00
start   lda $BA
        cmp #8
        bcs st1
        lda #8
st1     sta dev
        lda #0
        sta RESF
        sta RESS
        sta RESST
        sta $D020
        sta $D021
        jsr prs
        !byte 147,5 : !raw "SAVETEST 1.1 - CHRIS KEWL" : !byte 13,13,155,0
        lda #0 ; machine
        sta mach
        lda $D031
        cmp #$FF
        beq m1
        sta tspd ; C64U / U64: the speed set now (0 = 1 MHz: use 48)
        and #15
        bne m0
        lda tspd
        ora #15
        sta tspd
m0      lda #1
        sta mach
        jsr prs
        !raw "MACHINE: C64U / ULTIMATE 64" : !byte 13,0
        jmp m3
m1      clc
        !byte $E2,$01 ; 65816? (SuperCPU)
        bcc m2
        lda $D0BC
        asl
        bcs m2
        lda #2
        sta mach
        jsr prs
        !raw "MACHINE: SUPERCPU" : !byte 13,0
        jmp m3
m2      jsr prs
        !raw "MACHINE: STOCK (1 MHZ ONLY)" : !byte 13,0
m3      jsr prs
        !raw "DRIVE: " : !byte 0
        lda dev
        jsr pnum
        jsr prs
        !byte 13,13,0
        ldx #0 ; the pattern
pt1     txa
        eor #$A5
        sta BUF,x
        txa
        clc
        adc #$37
        sta BUF+$100,x
        txa
        asl
        eor #$5A
        sta BUF+$200,x
        txa
        lsr
        sta BUF+$300,x
        txa
        eor #$FF
        sta BUF+$400,x
        txa
        adc #$11
        sta BUF+$500,x
        txa
        eor #$3C
        sta BUF+$600,x
        lda #$55
        sta BUF+$700,x
        inx
        bne pt1
        lda mach
        beq slow
        jsr prs
        !raw "FAST: " : !byte 0
        lda #1
        sta fast
        jsr pass
        lda bad
        sta badf
slow    jsr prs
        !raw "1 MHZ: " : !byte 0
        lda #0
        sta fast
        jsr pass
        lda badf                ; the result
        sta RESF
        lda bad
        sta RESS
        ora badf
        beq rpass
        lda #$ff
        sta RESST
        lda #2                  ; red
        sta $d020
        jsr prs
        !byte 13,28 : !raw "RESULT: FAIL" : !byte 5,0
        jmp rdone
rpass   lda #1
        sta RESST
        lda #5                  ; green
        sta $d020
        jsr prs
        !byte 13,30 : !raw "RESULT: PASS" : !byte 5,0
rdone   jsr prs
        !byte 13 : !raw "SCRATCHING TEST FILE" : !byte 13,0
        jsr slowcpu
        lda #15
        ldx dev
        ldy #15
        jsr SETLFS
        lda #nsl
        ldx #<nsc
        ldy #>nsc
        jsr SETNAM
        jsr OPEN
        lda #15
        jsr CLOSE
        jsr prs
        !byte 13,5 : !raw "DONE - SEND A PHOTO OF THIS SCREEN." : !byte 13,0
        rts
 ; pass: RUNS saves (fast or 1 MHz), each read back at 1 MHz and compared; prints "n BAD OF 20"
pass    lda #0
        sta bad
        sta run
ps1     lda #46 ; "." per run
        jsr CHROUT
        lda fast
        beq ps2
        jsr fastcpu
        jmp ps3
ps2     jsr slowcpu
ps3     lda #1
        ldx dev
        ldy #0
        jsr SETLFS
        lda #nwl
        ldx #<nwr
        ldy #>nwr
        jsr SETNAM
        lda #<BUF
        sta $FB
        lda #>BUF
        sta $FC
        lda #$FB
        ldx #<(BUF+$800)
        ldy #>(BUF+$800)
        jsr SAVE
        php
        jsr slowcpu
        plp
        bcc ps3a
        jmp psbad
ps3a    
        ldx #0 ; clear the read buffer, then load it
        lda #0
ps4     sta RBUF,x
        sta RBUF+$100,x
        sta RBUF+$200,x
        sta RBUF+$300,x
        sta RBUF+$400,x
        sta RBUF+$500,x
        sta RBUF+$600,x
        sta RBUF+$700,x
        inx
        bne ps4
        lda #1
        ldx dev
        ldy #0
        jsr SETLFS
        lda #nrl
        ldx #<nrd
        ldy #>nrd
        jsr SETNAM
        lda #0
        ldx #<RBUF
        ldy #>RBUF
        jsr LOAD
        bcs psb2
        cpx #<(RBUF+$800) ; right length?
        bne psb2
        cpy #>(RBUF+$800)
        bne psb2
        ldx #0
ps5     lda BUF,x
        cmp RBUF,x
        bne ps5b
        lda BUF+$100,x
        cmp RBUF+$100,x
        bne ps5b
        lda BUF+$200,x
        cmp RBUF+$200,x
        bne ps5b
        lda BUF+$300,x
        cmp RBUF+$300,x
        bne ps5b
        lda BUF+$400,x
        cmp RBUF+$400,x
        bne ps5b
        lda BUF+$500,x
        cmp RBUF+$500,x
        bne ps5b
        lda BUF+$600,x
        cmp RBUF+$600,x
        bne ps5b
        lda BUF+$700,x
        cmp RBUF+$700,x
        bne ps5b
        inx
        bne ps5
        jmp psnext
ps5b    jmp psbad
psb2    
psbad   inc bad
psnext  inc run
        lda run
        cmp #RUNS
        beq ps9
        jmp ps1
ps9     lda #32
        jsr CHROUT
        lda bad
        jsr pnum
        jsr prs
        !raw " BAD OF 20" : !byte 13,0
        rts
fastcpu lda mach
        cmp #1
        bne fc2
        lda tspd
        sta $D031
        rts
fc2     cmp #2
        bne fc9
        sta $D07B ; SuperCPU 20 MHz
fc9     rts
slowcpu lda mach
        cmp #1
        bne sc2
        lda #0
        sta $D031
        rts
sc2     cmp #2
        bne sc9
        sta $D07A ; SuperCPU 1 MHz
sc9     rts
 ; print the inline string after the jsr
prs     pla
        sta $FD
        pla
        sta $FE
pr1     inc $FD
        bne pr2
        inc $FE
pr2     ldy #0
        lda ($FD),y
        beq pr3
        jsr CHROUT
        jmp pr1
pr3     lda $FE
        pha
        lda $FD
        pha
        rts
 ; A as a decimal number (0-255)
pnum    ldx #0
pn1     cmp #100
        bcc pn2
        sbc #100
        inx
        bne pn1
pn2     sta tmp
        txa
        beq pn3
        ora #48
        jsr CHROUT
        lda #1
        sta nz
        !byte $2C
pn3     sta nz
        lda tmp
        ldx #0
pn4     cmp #10
        bcc pn5
        sbc #10
        inx
        bne pn4
pn5     sta tmp
        txa
        bne pn6
        lda nz
        beq pn7
        txa
pn6     ora #48
        jsr CHROUT
pn7     lda tmp
        ora #48
        jmp CHROUT
nwr     !raw "@0:SAVETEST.TMP"
nwl     = 15
nrd     !raw "SAVETEST.TMP"
nrl     = 12
nsc     !raw "S0:SAVETEST.TMP"
nsl     = 15
dev     !byte 8
mach    !byte 0
tspd    !byte 0
fast    !byte 0
bad     !byte 0
badf    !byte 0
run     !byte 0
tmp     !byte 0
nz      !byte 0
