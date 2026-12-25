; ==========================================================================
; Flight Deck II (Pony Canyon, 1986), ROM de 64 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; DATOS relleno_vectores: Todo C9: si algo salta ahi con el cartucho en la
;   pagina 0, vuelve
;   0x0000..0x0038  (56 bytes)
DATA_relleno_vectores:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0000  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0010  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0020  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0030  ........

; ----------------------------------------------------------------------
; DATOS vector_rst38: jp 4010: la interrupcion mientras se lee la pagina 0. En
;   el otro volcado japones, tres C9
;   0x0038..0x003b  (3 bytes)
DATA_vector_rst38:
	defb 0c3h	; 0038
	defw 04010h	; 0039  -> rst38

; ----------------------------------------------------------------------
; DATOS relleno_vectores_2: Todo C9
;   0x003b..0x0080  (69 bytes)
DATA_relleno_vectores_2:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 003b  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 004b  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 005b  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 006b  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h	; 007b

; ----------------------------------------------------------------------
; DATOS firma: Rotulo de la version japonesa: autor, version 1.01 y fecha, 5
;   de noviembre de 1986. No lo lee nadie
;   0x0080..0x013a  (186 bytes)
DATA_firma:
	defb 046h,06ch,069h,067h,068h,074h,020h,044h,065h,063h,06bh,020h,049h,049h,02ch,020h	; 0080  Flight Deck II, 
	defb 04ah,061h,070h,061h,06eh,065h,073h,065h,020h,052h,04fh,04dh,020h,076h,065h,072h	; 0090  Japanese ROM ver
	defb 073h,069h,06fh,06eh,00dh,00ah,028h,043h,029h,020h,043h,06fh,070h,079h,072h,069h	; 00a0  sion..(C) Copyri
	defb 067h,068h,074h,020h,054h,068h,065h,020h,042h,079h,074h,065h,062h,075h,073h,074h	; 00b0  ght The Bytebust
	defb 065h,072h,073h,00dh,00ah,061h,06eh,064h,020h,041h,061h,063h,06bh,06fh,073h,06fh	; 00c0  ers..and Aackoso
	defb 066h,074h,020h,049h,06eh,074h,065h,072h,06eh,061h,074h,069h,06fh,06eh,061h,06ch	; 00d0  ft International
	defb 020h,062h,02eh,076h,02eh,00dh,00ah,054h,068h,065h,020h,04eh,065h,074h,068h,065h	; 00e0   b.v...The Nethe
	defb 072h,06ch,061h,06eh,064h,073h,00dh,00ah,057h,072h,069h,074h,074h,065h,06eh,020h	; 00f0  rlands..Written 
	defb 062h,079h,020h,042h,065h,06eh,020h,04bh,06fh,06bh,078h,00dh,00ah,052h,04fh,04dh	; 0100  by Ben Kokx..ROM
	defb 020h,076h,065h,072h,073h,069h,06fh,06eh,020h,072h,065h,06ch,065h,061h,073h,065h	; 0110   version release
	defb 020h,031h,02eh,030h,031h,02ch,020h,035h,074h,068h,020h,06eh,06fh,076h,065h,06dh	; 0120   1.01, 5th novem
	defb 062h,065h,072h,020h,031h,039h,038h,036h,00dh,00ah	; 0130  ber 1986..

; ----------------------------------------------------------------------
; DATOS relleno_c9: Todo C9
;   0x013a..0x0400  (710 bytes)
DATA_relleno_c9:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 013a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 014a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 015a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 016a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 017a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 018a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 019a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01aa  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01ba  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01ca  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01da  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01ea  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01fa  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 020a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 021a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 022a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 023a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 024a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 025a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 026a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 027a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 028a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 029a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02aa  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02ba  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02ca  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02da  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02ea  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02fa  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 030a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 031a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 032a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 033a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 034a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 035a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 036a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 037a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 038a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 039a  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03aa  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03ba  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03ca  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03da  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03ea  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03fa

; ----------------------------------------------------------------------
; DATOS cuadro_nueva_york_dibujo: Nueva York, 128 x 64: 8 filas de 16
;   caracteres (0x702F, 0x6C66 y 0x6E25)
;   0x0400..0x0800  (1024 bytes)
DATA_cuadro_nueva_york_dibujo:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07dh,07dh,07dh	; 0410  .............}}}
	defb 000h,000h,000h,000h,000h,0f0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 0470  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh	; 0490  ........}}}}}}}}
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 04a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,006h	; 04b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,03eh	; 04d0  ...............>
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 04f0  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh	; 0510  ........}}}}}}}}
	defb 0f0h,0f0h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,000h,000h,0e0h,0e0h,0e0h,0e0h,0e0h,0eeh	; 0520  ................
	defb 000h,000h,000h,000h,007h,007h,007h,007h,006h,006h,00fh,00fh,00fh,00fh,00fh,00fh	; 0530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; 0550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 0570  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh	; 0590  ........}}}}}}}}
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05a0  ................
	defb 007h,0e7h,0e7h,0e7h,0e7h,0e7h,0e7h,0f7h,00fh,00fh,00fh,00fh,00fh,00fh,0ffh,0ffh	; 05b0  ................
	defb 000h,000h,000h,000h,000h,01ch,0dch,0dch,007h,007h,077h,077h,077h,077h,077h,07fh	; 05c0  ..........wwwww.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,078h	; 05d0  ..............xx
	defb 000h,000h,030h,038h,0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; 05e0  ..08............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 05f0  ................
	defb 0c0h,0c0h,0c7h,0c7h,0c7h,0cfh,0cfh,0ffh,000h,007h,007h,007h,00fh,08fh,08fh,0cfh	; 0600  ................
	defb 000h,0e0h,0feh,0feh,0feh,0feh,0ffh,0ffh,07dh,07dh,07dh,07fh,07fh,07fh,0ffh,0ffh	; 0610  ........}}}.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0620  ................
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0630  ................
	defb 0dch,0dch,0dch,0fch,0fch,0fch,0ffh,0ffh,07fh,07fh,07fh,07fh,07fh,07fh,0ffh,0ffh	; 0640  ................
	defb 003h,003h,0e3h,0e3h,0e3h,0e3h,0e3h,0ffh,0f8h,0f8h,0f8h,0f8h,0f8h,0ffh,0ffh,0ffh	; 0650  ................
	defb 0f8h,0f9h,0f9h,0f9h,0f9h,0ffh,0ffh,0ffh,000h,0fch,0fch,0fch,0ffh,0ffh,0ffh,0ffh	; 0660  ................
	defb 000h,007h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,003h,003h,003h,07fh,0ffh,0ffh,0ffh,0ffh	; 0670  ................
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0cfh,0dfh,0ffh,0ffh,000h,000h,018h,000h	; 0680  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,001h,000h,078h,0ffh,0ffh,0ffh,0ffh,000h,080h,01ch,000h	; 0690  .......x........
	defb 0ffh,0ffh,0ffh,0ffh,000h,010h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,041h,000h,000h	; 06a0  .............A..
	defb 0ffh,0ffh,0ffh,0ffh,000h,003h,030h,000h,0ffh,0ffh,0ffh,0ffh,000h,084h,000h,0c0h	; 06b0  ......0.........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0e0h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,001h,000h	; 06c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,010h,000h,0c0h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,01ch,000h	; 06d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,0c0h,006h,000h,0ffh,0ffh,0ffh,0ffh,000h,084h,000h,000h	; 06e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,078h,000h,003h,0ffh,0ffh,0ffh,0ffh,003h,003h,003h,083h	; 06f0  .....x..........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,01ch	; 0700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,038h,000h,000h,000h	; 0710  ............8...
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh,000h,000h	; 0720  .............>..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h,000h,000h,000h	; 0730  ..........8.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ch,000h,000h,000h	; 0740  ............|...
	defb 003h,000h,000h,000h,001h,000h,000h,000h,0c1h,000h,000h,000h,0e0h,000h,000h,000h	; 0750  ................
	defb 0f0h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,007h,000h,000h,080h,000h,001h	; 0760  ................
	defb 000h,000h,080h,000h,000h,000h,000h,0f0h,003h,003h,003h,003h,003h,003h,003h,003h	; 0770  ................
	defb 0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 0780  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0ffh,003h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 0790  ................
	defb 0f0h,000h,000h,000h,0ffh,0ffh,000h,0ffh,000h,003h,000h,000h,0ffh,0ffh,000h,0ffh	; 07a0  ................
	defb 000h,0f0h,000h,000h,0ffh,0ffh,000h,0ffh,00fh,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 07b0  ................
	defb 0c0h,000h,000h,000h,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 07c0  ................
	defb 001h,000h,000h,000h,0ffh,0ffh,000h,0ffh,0f0h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 07d0  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 07e0  ................
	defb 000h,000h,000h,001h,0ffh,0ffh,000h,0ffh,003h,003h,003h,0e3h,0ffh,0ffh,000h,0ffh	; 07f0  ................

; ----------------------------------------------------------------------
; DATOS cuadro_nueva_york_color: Sus colores, linea a linea
;   0x0800..0x0c00  (1024 bytes)
DATA_cuadro_nueva_york_color:
	defb 016h,016h,016h,016h,016h,016h,016h,016h,046h,016h,046h,046h,046h,046h,046h,046h	; 0800  ........F.FFFFFF
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0810  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0820  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0830  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0840  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0850  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0860  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 0870  ................
	defb 016h,018h,018h,018h,018h,018h,018h,018h,046h,048h,048h,048h,048h,048h,048h,048h	; 0880  ........FHHHHHHH
	defb 016h,018h,018h,018h,018h,018h,018h,018h,016h,018h,01ch,01ch,01ch,01ch,01ch,01ch	; 0890  ................
	defb 016h,018h,018h,018h,018h,018h,018h,018h,016h,018h,018h,018h,018h,018h,018h,018h	; 08a0  ................
	defb 016h,018h,018h,018h,018h,018h,018h,018h,016h,018h,018h,018h,018h,018h,018h,018h	; 08b0  ................
	defb 016h,018h,018h,018h,018h,018h,018h,018h,016h,018h,018h,018h,018h,018h,018h,018h	; 08c0  ................
	defb 016h,016h,018h,018h,018h,018h,018h,018h,016h,016h,018h,018h,018h,018h,018h,018h	; 08d0  ................
	defb 016h,016h,018h,018h,018h,018h,018h,018h,016h,018h,018h,018h,018h,018h,018h,018h	; 08e0  ................
	defb 016h,018h,018h,018h,018h,018h,018h,018h,016h,016h,018h,018h,018h,018h,018h,018h	; 08f0  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,048h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f9h	; 0900  ........H.......
	defb 018h,018h,018h,018h,018h,018h,018h,018h,01ch,01ch,01ch,01ch,01ch,01ch,01ch,018h	; 0910  ................
	defb 018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; 0920  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,018h,018h,018h,018h,018h,018h,018h,019h	; 0930  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,018h,018h,018h,018h,018h,018h,018h,019h	; 0940  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,018h,018h,018h,018h,018h,018h,018h,019h	; 0950  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,018h,018h,018h,018h,018h,018h,018h,019h	; 0960  ................
	defb 018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; 0970  ................
	defb 019h,019h,019h,019h,019h,019h,019h,01bh,019h,019h,019h,019h,019h,019h,019h,01bh	; 0980  ................
	defb 019h,019h,019h,019h,019h,019h,019h,01bh,019h,019h,019h,019h,019h,019h,019h,019h	; 0990  ................
	defb 019h,019h,019h,019h,019h,019h,01bh,01ch,01ch,01ch,01ch,01ch,01ch,019h,01bh,01bh	; 09a0  ................
	defb 019h,019h,019h,019h,019h,019h,01bh,01bh,019h,019h,019h,019h,019h,019h,01bh,01ch	; 09b0  ................
	defb 019h,019h,019h,019h,019h,019h,01bh,01bh,019h,019h,019h,019h,019h,019h,019h,01bh	; 09c0  ................
	defb 019h,019h,019h,019h,019h,019h,019h,01bh,019h,019h,019h,019h,019h,019h,019h,01bh	; 09d0  ................
	defb 019h,019h,019h,019h,019h,019h,019h,01bh,019h,019h,019h,019h,019h,019h,019h,01bh	; 09e0  ................
	defb 019h,019h,019h,019h,019h,019h,019h,01bh,019h,019h,019h,019h,019h,019h,019h,01bh	; 09f0  ................
	defb 01bh,01bh,01ch,01ch,01ch,01ch,01ch,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; 0a00  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch,019h,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; 0a10  ................
	defb 01bh,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch	; 0a20  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch,01ch,01ch,01ch,01bh,01ch,01ch	; 0a30  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01ch,01ch,01ch,01ch,01bh,01ch,01ch	; 0a40  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01ch	; 0a50  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01ch,012h	; 0a60  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01ch,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01ch,01ch	; 0a70  ................
	defb 01ch,01ch,01ch,01ch,014h,014h,014h,014h,01bh,01bh,01ch,01ch,044h,0f4h,074h,074h	; 0a80  ............D.tt
	defb 01ch,01ch,01ch,01ch,074h,074h,074h,074h,01bh,01ch,01ch,01ch,014h,074h,074h,074h	; 0a90  ....tttt.....ttt
	defb 01ch,01ch,01ch,01ch,014h,074h,074h,074h,01ch,01ch,01ch,01ch,014h,074h,074h,074h	; 0aa0  .....ttt.....ttt
	defb 01ch,01ch,01ch,01ch,014h,074h,074h,074h,01ch,01ch,01ch,01ch,074h,074h,074h,074h	; 0ab0  .....ttt....tttt
	defb 01ch,01ch,01ch,01ch,074h,074h,074h,074h,01ch,01ch,01ch,01ch,074h,074h,074h,074h	; 0ac0  ....tttt....tttt
	defb 01ch,01ch,01ch,01ch,074h,074h,074h,074h,01ch,01ch,01ch,01ch,014h,014h,074h,074h	; 0ad0  ....tttt......tt
	defb 01ch,01ch,01ch,01ch,074h,074h,074h,074h,012h,012h,01ch,01ch,074h,074h,074h,074h	; 0ae0  ....tttt....tttt
	defb 01ch,01ch,01ch,01ch,014h,074h,074h,074h,01ch,01ch,01ch,01ch,014h,014h,014h,014h	; 0af0  .....ttt........
	defb 014h,014h,014h,014h,014h,014h,014h,014h,044h,0f4h,0f4h,074h,074h,074h,074h,074h	; 0b00  ........D..ttttt
	defb 014h,014h,014h,014h,014h,014h,074h,014h,074h,014h,014h,014h,074h,074h,074h,074h	; 0b10  ......t.t...tttt
	defb 074h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,074h,074h,074h	; 0b20  t............ttt
	defb 014h,014h,014h,014h,014h,014h,014h,074h,014h,014h,074h,074h,074h,074h,074h,074h	; 0b30  .......t..tttttt
	defb 014h,014h,014h,014h,014h,014h,074h,074h,014h,014h,014h,014h,074h,074h,074h,074h	; 0b40  ......tt....tttt
	defb 074h,014h,014h,014h,074h,074h,074h,074h,074h,014h,014h,014h,074h,074h,074h,074h	; 0b50  t...ttttt...tttt
	defb 074h,014h,014h,014h,014h,074h,014h,014h,074h,074h,074h,074h,074h,074h,074h,074h	; 0b60  t....t..tttttttt
	defb 074h,074h,074h,074h,074h,074h,074h,074h,014h,014h,014h,014h,014h,014h,014h,014h	; 0b70  tttttttt........
	defb 014h,014h,014h,014h,01ch,01ch,04ch,0fch,044h,0f4h,0f4h,0f4h,01ch,01ch,04ch,0fch	; 0b80  ......L.D.....L.
	defb 014h,014h,014h,014h,01ch,01ch,01ch,0f7h,074h,014h,014h,014h,01ch,01ch,04ch,0fch	; 0b90  ........t.....L.
	defb 074h,014h,014h,014h,014h,01ch,04ch,0fch,074h,074h,014h,014h,01ch,01ch,04ch,0fch	; 0ba0  t.....L.tt....L.
	defb 074h,074h,014h,014h,014h,01ch,04ch,0f7h,074h,014h,014h,014h,014h,01ch,04ch,0f7h	; 0bb0  tt....L.t.....L.
	defb 074h,014h,014h,014h,01ch,01ch,01ch,0fch,074h,014h,014h,014h,01ch,01ch,01ch,0fch	; 0bc0  t.......t.......
	defb 074h,014h,014h,01ch,01ch,01ch,0fch,0fch,074h,014h,014h,014h,014h,01ch,0fch,0fch	; 0bd0  t.......t.......
	defb 014h,014h,014h,014h,014h,01ch,0fch,0fch,014h,014h,014h,014h,014h,01ch,01ch,0fch	; 0be0  ................
	defb 074h,074h,074h,074h,014h,01ch,01ch,0fch,014h,014h,014h,014h,014h,01ch,0fch,0fch	; 0bf0  tttt............

; ----------------------------------------------------------------------
; DATOS cuadro_flight_deck: El rotulo FLIGHT DECK de la presentacion, solo
;   dibujo (0x7026)
;   0x0c00..0x1000  (1024 bytes)
DATA_cuadro_flight_deck:
	defb 0c0h,0c0h,0c3h,0c2h,0c2h,0c2h,0c2h,0c2h,000h,000h,0ffh,000h,000h,000h,000h,000h	; 0c00  ................
	defb 000h,000h,0fch,006h,006h,006h,006h,006h,000h,000h,07fh,040h,040h,040h,040h,040h	; 0c10  ...........@@@@@
	defb 000h,000h,0c0h,060h,060h,060h,060h,060h,000h,000h,00fh,008h,008h,008h,008h,008h	; 0c20  ...`````........
	defb 000h,000h,0f8h,00ch,00ch,00ch,00ch,00ch,000h,000h,00fh,010h,020h,040h,0c0h,080h	; 0c30  ............ @..
	defb 000h,000h,0ffh,001h,001h,001h,001h,001h,000h,000h,00fh,088h,088h,088h,088h,088h	; 0c40  ................
	defb 000h,000h,0f9h,00dh,00dh,00dh,00dh,00dh,000h,000h,0ffh,001h,001h,001h,001h,001h	; 0c50  ................
	defb 000h,000h,01fh,090h,090h,090h,090h,090h,000h,000h,0ffh,000h,000h,000h,000h,000h	; 0c60  ................
	defb 000h,000h,0f0h,018h,018h,018h,018h,018h,003h,003h,003h,003h,003h,003h,003h,003h	; 0c70  ................
	defb 0c2h,0c2h,0c3h,0c1h,0c1h,0c1h,0c1h,0c1h,000h,003h,003h,003h,003h,003h,003h,003h	; 0c80  ................
	defb 006h,086h,0feh,0feh,0feh,000h,0f0h,098h,040h,040h,060h,020h,020h,020h,020h,020h	; 0c90  ........@@`     
	defb 060h,060h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,008h,008h,00ch,004h,004h,004h,004h,004h	; 0ca0  ``..............
	defb 00ch,00ch,01ch,018h,018h,018h,018h,018h,080h,081h,081h,081h,081h,081h,081h,081h	; 0cb0  ................
	defb 001h,081h,0ffh,0ffh,080h,080h,080h,080h,088h,088h,08ch,084h,004h,004h,004h,004h	; 0cc0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,001h,001h,003h,003h,003h,003h,003h,003h	; 0cd0  ................
	defb 090h,090h,09fh,000h,000h,000h,000h,000h,082h,082h,083h,083h,083h,083h,083h,083h	; 0ce0  ................
	defb 018h,018h,0f8h,0f8h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 0cf0  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,000h,000h,000h,000h,000h,007h,007h,007h	; 0d00  ................
	defb 018h,018h,018h,018h,018h,098h,0f8h,0f8h,020h,020h,020h,020h,020h,020h,020h,020h	; 0d10  ........        
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,004h,004h,004h,004h,004h,004h,004h,004h	; 0d20  ................
	defb 018h,018h,018h,018h,018h,018h,018h,018h,081h,081h,081h,081h,081h,081h,081h,081h	; 0d30  ................
	defb 080h,080h,080h,080h,09fh,091h,091h,091h,004h,004h,004h,004h,004h,084h,084h,084h	; 0d40  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 0d50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,083h,083h,083h,083h,083h,083h,083h,083h	; 0d60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 0d70  ................
	defb 0c3h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,007h,003h,003h,003h,003h,003h,003h,003h	; 0d80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,060h,040h,040h,040h,040h,040h,040h,040h	; 0d90  ........`@@@@@@@
	defb 0ffh,0e0h,000h,000h,000h,000h,000h,000h,08ch,0c8h,0c8h,0dfh,0d0h,0d0h,0d0h,0d0h	; 0da0  ................
	defb 018h,00ch,00ch,0feh,001h,000h,000h,000h,081h,080h,080h,083h,082h,082h,062h,032h	; 0db0  ..............b2
	defb 0f1h,001h,001h,0ffh,000h,000h,000h,000h,08ch,088h,088h,0fch,004h,004h,004h,004h	; 0dc0  ................
	defb 00fh,00fh,00dh,00fh,00ch,008h,010h,020h,003h,001h,001h,0ffh,000h,000h,000h,000h	; 0dd0  ....... ........
	defb 001h,001h,081h,08fh,088h,0c8h,0c8h,0c8h,083h,001h,001h,0fbh,00eh,00eh,00eh,00eh	; 0de0  ................
	defb 080h,080h,080h,0feh,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 0df0  ................
	defb 0c3h,0c1h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0ffh,0f7h,000h,000h,000h,000h,000h,000h	; 0e00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,03fh,000h,000h,000h,000h,000h,000h	; 0e10  .........?......
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,0d0h,0d0h,010h,018h,008h,008h,008h,008h	; 0e20  ................
	defb 000h,000h,040h,060h,070h,068h,064h,064h,03eh,032h,032h,033h,031h,031h,031h,031h	; 0e30  ..@`phdd>2231111
	defb 000h,000h,007h,007h,006h,006h,006h,006h,007h,007h,0c6h,0feh,03eh,000h,000h,000h	; 0e40  ............>...
	defb 0c0h,0c0h,040h,040h,040h,040h,040h,040h,000h,000h,070h,07fh,07fh,060h,060h,060h	; 0e50  ..@@@@@@..p..```
	defb 0c8h,0c8h,0c8h,0cch,0c4h,004h,004h,004h,00eh,00eh,00ch,008h,000h,000h,000h,000h	; 0e60  ................
	defb 003h,003h,003h,003h,006h,00ch,018h,030h,003h,003h,003h,003h,003h,003h,003h,003h	; 0e70  .......0........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,008h,008h,008h,008h,008h,008h	; 0ea0  ................
	defb 064h,064h,064h,064h,064h,064h,064h,068h,031h,031h,031h,031h,031h,031h,031h,031h	; 0eb0  dddddddh11111111
	defb 007h,000h,000h,000h,007h,007h,006h,006h,0c0h,060h,060h,060h,0e0h,0e0h,000h,000h	; 0ec0  .........```....
	defb 040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h,060h,060h	; 0ed0  @@@@@@@@````````
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ee0  ................
	defb 060h,0e0h,0c0h,040h,020h,010h,008h,004h,003h,003h,003h,003h,003h,003h,003h,003h	; 0ef0  `..@ ...........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,010h,010h,010h,010h,010h,010h,010h	; 0f20  ................
	defb 070h,060h,000h,000h,000h,000h,001h,003h,033h,032h,032h,032h,072h,0e2h,0c2h,082h	; 0f30  p`......3222r...
	defb 006h,007h,000h,000h,000h,000h,000h,000h,03ch,0c6h,006h,006h,006h,006h,006h,006h	; 0f40  ........<.......
	defb 040h,040h,040h,040h,020h,010h,008h,004h,07fh,070h,000h,000h,000h,000h,000h,000h	; 0f50  @@@@ ....p......
	defb 08ch,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,000h,008h,00ch,00eh,00eh,00eh,00eh,00eh	; 0f60  ................
	defb 002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 0f70  ................
	defb 0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 0f80  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh	; 0f90  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0ffh,01fh,00fh,000h,000h,0ffh,0ffh,000h,0ffh	; 0fa0  ................
	defb 0ffh,0feh,000h,000h,0ffh,0ffh,000h,0ffh,003h,001h,000h,000h,0ffh,0ffh,000h,0ffh	; 0fb0  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,0ffh,0feh,0feh,000h,000h,0ffh,0ffh,000h,0ffh	; 0fc0  ................
	defb 003h,001h,000h,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,0ffh	; 0fd0  ................
	defb 0cfh,0c7h,000h,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,0ffh	; 0fe0  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,0ffh,003h,003h,003h,003h,0ffh,0ffh,000h,0ffh	; 0ff0  ................

; ----------------------------------------------------------------------
; DATOS mapas: Ocho mapas de 16 x 16 casillas. 68 es agua, de 28 a 67 tierra,
;   por debajo de 28 costa y por encima de 68 mas agua
;   0x1000..0x1800  (2048 bytes)
DATA_mapas:
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1000  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,019h,019h,019h,009h,000h,006h,01ah,068h,068h,068h,068h	; 1010  hhhhh.......hhhh
	defb 068h,068h,068h,009h,006h,05eh,05dh,05ch,060h,05bh,061h,010h,015h,067h,024h,068h	; 1020  hhh..^]\`[a..g$h
	defb 068h,068h,016h,062h,060h,05ch,05dh,05eh,067h,03ah,046h,00fh,01bh,067h,068h,068h	; 1030  hh.b`\]^g:F..ghh
	defb 068h,068h,004h,015h,00bh,001h,004h,068h,005h,001h,004h,019h,016h,023h,068h,068h	; 1040  hh.....h.....#hh
	defb 068h,011h,017h,068h,068h,019h,068h,068h,068h,068h,025h,038h,03ch,01ah,068h,068h	; 1050  h..hh.hhhh%8<.hh
	defb 068h,003h,05eh,067h,067h,067h,019h,068h,000h,006h,059h,03ch,060h,068h,068h,068h	; 1060  h.^ggg.h..Y<`hhh
	defb 068h,00dh,022h,057h,04bh,04bh,067h,00fh,067h,03ch,040h,060h,013h,068h,068h,068h	; 1070  h."WKKg.g<@`.hhh
	defb 068h,068h,005h,022h,05dh,04ch,04ah,050h,03ch,062h,060h,060h,002h,068h,068h,068h	; 1080  hh."]LJP<b``.hhh
	defb 068h,068h,068h,00dh,022h,061h,067h,03ch,028h,029h,02ah,067h,00ch,068h,068h,068h	; 1090  hhh."ag<()*g.hhh
	defb 068h,068h,068h,068h,018h,022h,05fh,067h,02ch,02dh,02eh,02fh,01ah,068h,068h,068h	; 10a0  hhhh."_g,-./.hhh
	defb 068h,068h,068h,068h,068h,068h,01eh,022h,030h,031h,032h,02bh,01ah,068h,068h,068h	; 10b0  hhhhhh."012+.hhh
	defb 068h,068h,068h,068h,068h,068h,068h,01bh,067h,035h,057h,063h,007h,000h,01dh,068h	; 10c0  hhhhhhh.g5Wc...h
	defb 068h,068h,068h,068h,01bh,05ch,007h,006h,067h,00bh,00ah,056h,034h,023h,01fh,068h	; 10d0  hhhh.\..g..V4#.h
	defb 068h,068h,068h,068h,011h,05dh,05ch,023h,004h,068h,068h,01ch,023h,01fh,068h,068h	; 10e0  hhhh.]\#.hh.#.hh
	defb 068h,068h,068h,068h,01eh,01fh,018h,068h,068h,068h,068h,01eh,01fh,068h,068h,068h	; 10f0  hhhh...hhhh..hhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1100  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,016h,007h,008h,009h,000h,006h,01ah,021h,007h,068h,068h	; 1110  hhhhh.......!.hh
	defb 068h,068h,068h,009h,006h,058h,058h,067h,060h,067h,061h,068h,012h,037h,024h,068h	; 1120  hhh..XXg`gah.7$h
	defb 068h,068h,011h,062h,060h,044h,03ah,03ah,03ah,05bh,023h,068h,00dh,02bh,068h,068h	; 1130  hh.b`D:::[#h.+hh
	defb 068h,068h,00eh,067h,04bh,03dh,004h,068h,068h,068h,068h,019h,016h,067h,068h,068h	; 1140  hh.gK=.hhhh..ghh
	defb 068h,011h,05dh,05dh,05ch,01dh,068h,068h,068h,068h,025h,060h,062h,023h,068h,068h	; 1150  h.]]\.hhhh%`b#hh
	defb 068h,003h,05ch,05ch,05eh,05ch,017h,068h,000h,006h,063h,064h,061h,00ch,068h,068h	; 1160  h.\\^\.h..cda.hh
	defb 068h,00dh,04bh,05dh,05ch,05ch,05ch,04ch,047h,067h,060h,061h,013h,068h,068h,068h	; 1170  h.K]\\\LGg`a.hhh
	defb 068h,068h,005h,00ah,04ah,04ah,04ah,067h,067h,046h,060h,067h,002h,068h,068h,068h	; 1180  hh..JJJggF`g.hhh
	defb 068h,068h,068h,068h,015h,067h,067h,067h,067h,059h,03dh,05bh,00ch,068h,068h,068h	; 1190  hhhh.ggggY=[.hhh
	defb 068h,068h,068h,068h,011h,067h,067h,067h,067h,067h,059h,046h,068h,068h,068h,068h	; 11a0  hhhh.gggggYFhhhh
	defb 068h,068h,068h,068h,00dh,028h,034h,067h,067h,067h,067h,03ch,024h,068h,068h,068h	; 11b0  hhhh.(4gggg<$hhh
	defb 068h,068h,068h,068h,068h,02ch,067h,067h,067h,061h,05fh,067h,010h,068h,068h,068h	; 11c0  hhhhh,ggga_g.hhh
	defb 068h,068h,068h,068h,068h,028h,033h,029h,031h,00bh,004h,005h,01fh,068h,068h,068h	; 11d0  hhhhh(3)1....hhh
	defb 068h,068h,068h,068h,011h,031h,02bh,023h,004h,068h,068h,068h,068h,068h,068h,068h	; 11e0  hhhh.1+#.hhhhhhh
	defb 068h,068h,068h,068h,01eh,01fh,018h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 11f0  hhhh...hhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1200  hhhhhhhhhhhhhhhh
	defb 068h,068h,01ch,000h,000h,01dh,009h,01dh,068h,068h,016h,02dh,02ah,010h,068h,068h	; 1210  hh......hh.-*.hh
	defb 068h,01ch,021h,05bh,067h,020h,015h,00fh,068h,011h,067h,033h,037h,002h,068h,068h	; 1220  h.![g ..h.g37.hh
	defb 068h,003h,03ch,045h,05bh,013h,01bh,067h,068h,003h,05fh,067h,067h,00fh,068h,068h	; 1230  h.<E[..gh._gg.hh
	defb 068h,00dh,05bh,038h,066h,023h,011h,067h,010h,003h,046h,060h,061h,063h,010h,068h	; 1240  h.[8f#.g..F`ac.h
	defb 068h,068h,067h,03ch,00bh,01fh,003h,067h,002h,00eh,061h,03dh,062h,060h,002h,068h	; 1250  hhg<...g..a=b`.h
	defb 068h,011h,038h,00bh,068h,068h,00dh,067h,048h,061h,023h,001h,005h,022h,002h,068h	; 1260  h.8.hh.gHa#..".h
	defb 068h,003h,03ch,068h,068h,068h,068h,067h,048h,061h,002h,068h,01ch,021h,002h,068h	; 1270  h.<hhhhgHa.h.!.h
	defb 068h,00dh,039h,016h,010h,068h,011h,067h,04ch,049h,00ch,068h,003h,061h,00fh,068h	; 1280  h.9..h.gLI.h.a.h
	defb 068h,011h,039h,023h,01fh,068h,00eh,04ch,05dh,04dh,010h,068h,003h,061h,013h,068h	; 1290  h.9#.h.L]M.h.a.h
	defb 068h,003h,039h,020h,01dh,068h,015h,05ch,05ch,05eh,00ch,068h,00dh,05bh,00fh,068h	; 12a0  h.9 .h.\\^.h.[.h
	defb 068h,00eh,047h,061h,002h,068h,068h,015h,05ch,05ch,010h,068h,068h,012h,061h,068h	; 12b0  h.Ga.hh.\\.hh.ah
	defb 011h,063h,061h,05fh,002h,068h,068h,068h,05dh,023h,01fh,068h,068h,00eh,00bh,068h	; 12c0  .ca_.hhh]#.hh..h
	defb 00dh,062h,064h,062h,00ch,068h,068h,025h,023h,01fh,068h,00eh,061h,013h,068h,068h	; 12d0  .bdb.hh%#.h.a.hh
	defb 068h,005h,001h,004h,068h,068h,068h,068h,068h,068h,068h,033h,034h,00ch,068h,068h	; 12e0  h...hhhhhhh34.hh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 12f0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1300  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,009h,000h,000h,000h,006h,037h,034h,007h,068h,068h,068h	; 1310  hhhhh.....74.hhh
	defb 068h,068h,068h,068h,011h,067h,05fh,067h,05ch,04bh,067h,051h,062h,01ah,068h,068h	; 1320  hhhh.g_g\KgQb.hh
	defb 068h,068h,068h,011h,067h,067h,046h,067h,05ch,05dh,050h,048h,061h,068h,068h,068h	; 1330  hhh.ggFg\]PHahhh
	defb 068h,068h,068h,00eh,064h,062h,038h,067h,05ch,05ch,05ch,04ch,067h,017h,068h,068h	; 1340  hhh.db8g\\\Lg.hh
	defb 068h,068h,011h,03bh,060h,061h,038h,067h,067h,04ah,04ah,04dh,067h,067h,01ah,068h	; 1350  hh.;`a8ggJJMgg.h
	defb 068h,068h,00eh,05bh,03dh,060h,038h,067h,067h,067h,067h,067h,04eh,067h,068h,068h	; 1360  hh.[=`8gggggNghh
	defb 068h,01bh,067h,067h,067h,03dh,03ch,067h,067h,067h,037h,034h,057h,04ch,00fh,068h	; 1370  h.ggg=<ggg74WL.h
	defb 068h,011h,065h,066h,03bh,03ch,03ah,03ah,03ah,046h,02bh,062h,053h,067h,023h,068h	; 1380  h.ef;<:::F+bSg#h
	defb 068h,00eh,065h,059h,028h,029h,02ah,028h,029h,02ah,03dh,061h,014h,068h,068h,068h	; 1390  h.eY()*()*=a.hhh
	defb 068h,067h,065h,066h,02ch,02dh,02eh,031h,032h,032h,038h,067h,024h,068h,068h,068h	; 13a0  hgef,-.1228g$hhh
	defb 068h,067h,067h,067h,030h,031h,032h,02dh,02eh,02bh,038h,067h,068h,068h,068h,068h	; 13b0  hggg012-.+8ghhhh
	defb 068h,067h,05ch,05eh,067h,035h,04ch,02ch,02ch,02fh,038h,05bh,017h,068h,068h,068h	; 13c0  hg\^g5L,,/8[.hhh
	defb 068h,005h,022h,05ch,05dh,052h,04dh,00bh,02ch,02fh,060h,060h,062h,068h,068h,068h	; 13d0  h."\]RM.,/``bhhh
	defb 068h,068h,068h,018h,068h,068h,018h,068h,068h,068h,015h,062h,014h,068h,068h,068h	; 13e0  hhh.hh.hhh.b.hhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 13f0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1400  hhhhhhhhhhhhhhhh
	defb 068h,01ch,008h,009h,000h,008h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1410  h.....hhhhhhhhhh
	defb 068h,00eh,028h,029h,037h,02ah,017h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1420  h.()7*.hhhhhhhhh
	defb 068h,012h,02ch,02bh,061h,029h,034h,020h,068h,01ch,006h,00fh,068h,068h,068h,068h	; 1430  h.,+a)4 h...hhhh
	defb 068h,00dh,03bh,038h,05fh,056h,022h,013h,068h,00dh,05eh,013h,068h,068h,068h,068h	; 1440  h.;8_V".h.^.hhhh
	defb 068h,025h,058h,045h,067h,067h,010h,068h,068h,01bh,04ch,00ch,068h,068h,068h,068h	; 1450  h%XEgg.hh.L.hhhh
	defb 068h,01bh,067h,00ch,005h,001h,01fh,068h,068h,068h,004h,068h,068h,068h,068h,068h	; 1460  h.g....hhh.hhhhh
	defb 068h,068h,005h,068h,068h,01ch,006h,00fh,009h,01dh,068h,068h,068h,068h,068h,068h	; 1470  hh.hh.....hhhhhh
	defb 068h,068h,068h,068h,068h,00eh,028h,029h,02eh,020h,000h,008h,068h,068h,068h,068h	; 1480  hhhhh.(). ..hhhh
	defb 068h,068h,068h,068h,025h,067h,02ch,02dh,034h,059h,067h,067h,007h,01dh,068h,068h	; 1490  hhhh%g,-4Ygg..hh
	defb 068h,068h,068h,068h,068h,012h,05eh,031h,033h,05bh,03dh,067h,067h,020h,068h,068h	; 14a0  hhhhh.^13[=gg hh
	defb 068h,009h,01dh,068h,068h,00dh,05ch,055h,02ch,02fh,00bh,039h,00bh,00ah,024h,068h	; 14b0  h..hh.\U,/.9..$h
	defb 025h,05dh,05dh,024h,068h,068h,022h,013h,005h,01fh,068h,068h,068h,068h,068h,068h	; 14c0  %]]$hh"...hhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 14d0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 14e0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 14f0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1500  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,009h,000h,008h,068h,068h,068h,068h,068h,068h	; 1510  hhhhhhh...hhhhhh
	defb 068h,068h,01ch,021h,00fh,068h,011h,028h,029h,032h,00fh,068h,068h,068h,068h,068h	; 1520  hh.!.h.()2.hhhhh
	defb 068h,068h,00dh,034h,013h,068h,00eh,033h,037h,029h,031h,010h,008h,068h,068h,068h	; 1530  hh.4.h.37)1..hhh
	defb 068h,068h,011h,02ch,002h,068h,012h,05bh,00bh,00ah,022h,02eh,067h,010h,068h,068h	; 1540  hh.,.h.[..".g.hh
	defb 068h,068h,00eh,031h,020h,008h,01eh,004h,068h,068h,00dh,031h,031h,020h,068h,068h	; 1550  hh.1 ...hh.11 hh
	defb 068h,025h,04bh,052h,04ch,037h,00fh,068h,068h,068h,068h,067h,067h,014h,068h,068h	; 1560  h%KRL7.hhhhgg.hh
	defb 068h,068h,00eh,067h,057h,02bh,058h,01dh,068h,068h,006h,067h,013h,068h,068h,068h	; 1570  hh.gW+X.hh.g.hhh
	defb 068h,011h,067h,067h,060h,061h,046h,00fh,068h,011h,067h,067h,00ch,068h,068h,068h	; 1580  h.gg`aF.h.gg.hhh
	defb 068h,00dh,067h,067h,067h,067h,067h,044h,008h,00eh,067h,067h,01ah,068h,068h,068h	; 1590  h.gggggD..gg.hhh
	defb 068h,068h,05ah,039h,067h,067h,067h,039h,067h,056h,05eh,067h,068h,068h,068h,068h	; 15a0  hhZ9ggg9gV^ghhhh
	defb 068h,068h,012h,047h,03bh,03bh,042h,03bh,05fh,067h,050h,067h,024h,068h,068h,068h	; 15b0  hh.G;;B;_gPg$hhh
	defb 068h,068h,01eh,00ah,067h,067h,067h,067h,067h,064h,060h,004h,068h,068h,068h,068h	; 15c0  hh..gggggd`.hhhh
	defb 068h,068h,068h,068h,018h,015h,067h,067h,067h,061h,014h,068h,068h,068h,068h,068h	; 15d0  hhhh..ggga.hhhhh
	defb 068h,068h,068h,068h,068h,068h,015h,00bh,001h,004h,068h,068h,068h,068h,068h,068h	; 15e0  hhhhhh....hhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 15f0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1600  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1610  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,009h,006h,00fh,068h,068h,068h,068h,068h,068h	; 1620  hhhhhhh...hhhhhh
	defb 068h,068h,068h,068h,068h,068h,021h,067h,05fh,067h,020h,068h,068h,068h,068h,068h	; 1630  hhhhhh!g_g hhhhh
	defb 068h,068h,068h,068h,068h,011h,067h,067h,067h,047h,03bh,01ah,068h,068h,068h,068h	; 1640  hhhhh.gggG;.hhhh
	defb 068h,068h,068h,068h,009h,021h,067h,067h,067h,03ch,067h,00fh,068h,068h,068h,068h	; 1650  hhhh.!ggg<g.hhhh
	defb 068h,068h,068h,01bh,028h,029h,067h,067h,067h,039h,067h,05eh,01ah,068h,068h,068h	; 1660  hhh.()ggg9g^.hhh
	defb 068h,068h,068h,011h,031h,02dh,02eh,067h,058h,039h,067h,048h,010h,068h,068h,068h	; 1670  hhh.1-.gX9gH.hhh
	defb 068h,068h,068h,003h,061h,063h,060h,067h,067h,039h,067h,04ch,002h,068h,068h,068h	; 1680  hhh.ac`gg9gL.hhh
	defb 068h,068h,068h,003h,060h,061h,062h,067h,058h,039h,067h,02eh,00fh,068h,068h,068h	; 1690  hhh.`abgX9g..hhh
	defb 068h,068h,068h,00eh,033h,060h,067h,067h,067h,02ah,037h,032h,013h,068h,068h,068h	; 16a0  hhh.3`ggg*72.hhh
	defb 068h,068h,068h,018h,005h,004h,068h,005h,022h,067h,033h,034h,01fh,068h,068h,068h	; 16b0  hhh...h."g34.hhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,005h,004h,068h,068h,068h,068h,068h	; 16c0  hhhhhhhhh..hhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 16d0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 16e0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 16f0  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1700  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1710  hhhhhhhhhhhhhhhh
	defb 068h,068h,068h,009h,000h,008h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1720  hhh...hhhhhhhhhh
	defb 068h,068h,016h,05ch,05ch,064h,024h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1730  hh.\\d$hhhhhhhhh
	defb 068h,068h,05ch,060h,05ch,004h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1740  hh\`\.hhhhhhhhhh
	defb 068h,068h,022h,05ch,01fh,068h,011h,010h,068h,068h,068h,068h,068h,068h,068h,068h	; 1750  hh"\.h..hhhhhhhh
	defb 068h,068h,068h,068h,068h,068h,00eh,00fh,068h,068h,068h,068h,068h,068h,068h,068h	; 1760  hhhhhh..hhhhhhhh
	defb 068h,068h,068h,068h,068h,011h,05bh,05ch,010h,068h,068h,068h,068h,068h,068h,068h	; 1770  hhhhh.[\.hhhhhhh
	defb 068h,068h,068h,068h,068h,00eh,05dh,05ch,00fh,068h,068h,068h,068h,068h,068h,068h	; 1780  hhhhh.]\.hhhhhhh
	defb 068h,068h,068h,068h,068h,060h,063h,060h,064h,007h,000h,008h,068h,068h,068h,068h	; 1790  hhhhh`c`d...hhhh
	defb 068h,068h,068h,068h,068h,015h,05eh,064h,060h,062h,037h,029h,007h,008h,068h,068h	; 17a0  hhhhh.^d`b7)..hh
	defb 068h,068h,068h,068h,068h,068h,005h,001h,004h,005h,001h,004h,02eh,02ah,024h,068h	; 17b0  hhhhhh.......*$h
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,01bh,02bh,02fh,024h,068h	; 17c0  hhhhhhhhhhh.+/$h
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,025h,02ch,032h,068h,068h	; 17d0  hhhhhhhhhhh%,2hh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,025h,024h,00ah,00bh,068h,068h	; 17e0  hhhhhhhhhh%$..hh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 17f0  hhhhhhhhhhhhhhhh

; ----------------------------------------------------------------------
; DATOS voz_9: Grabacion 9
;   0x1800..0x1d21  (1313 bytes)
DATA_voz_9:
	defb 015h,00ah,00eh,019h,018h,006h,010h,017h,02fh,012h,018h,00ah,006h,012h,01dh,00bh	; 1800  ......../.......
	defb 00eh,012h,01dh,008h,00fh,012h,035h,012h,013h,00eh,002h,011h,01bh,00bh,00dh,012h	; 1810  ......5.........
	defb 01fh,005h,010h,011h,035h,012h,001h,00fh,002h,001h,001h,01ch,01bh,00ah,00eh,013h	; 1820  ....5...........
	defb 01eh,003h,015h,00dh,036h,044h,01dh,008h,00fh,01ah,016h,003h,018h,00ah,017h,001h	; 1830  ....6D..........
	defb 001h,006h,015h,011h,007h,024h,01fh,006h,010h,021h,02ah,007h,00dh,012h,001h,005h	; 1840  .....$...!*.....
	defb 013h,007h,00dh,01ch,001h,00ah,017h,003h,016h,01eh,00ch,005h,03bh,00fh,00ch,008h	; 1850  ............;...
	defb 015h,019h,00dh,005h,010h,004h,017h,008h,008h,00ah,009h,007h,03fh,013h,003h,00eh	; 1860  ............?...
	defb 005h,001h,00eh,017h,00fh,001h,014h,002h,019h,003h,00dh,007h,013h,009h,03ah,00ah	; 1870  ..............:.
	defb 009h,00eh,012h,006h,005h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0cfh,003h,006h,001h,01ah,002h,008h,003h	; 1890  ................
	defb 005h,003h,00fh,001h,009h,001h,008h,002h,025h,003h,006h,002h,005h,003h,005h,001h	; 18a0  ........%.......
	defb 013h,003h,003h,002h,004h,004h,004h,003h,004h,003h,005h,004h,005h,003h,006h,003h	; 18b0  ................
	defb 008h,005h,006h,003h,006h,001h,006h,003h,004h,004h,005h,004h,004h,003h,005h,002h	; 18c0  ................
	defb 007h,002h,006h,003h,01eh,003h,005h,001h,011h,003h,006h,002h,006h,003h,004h,002h	; 18d0  ................
	defb 005h,004h,004h,003h,004h,003h,005h,002h,005h,001h,005h,003h,004h,003h,006h,001h	; 18e0  ................
	defb 004h,002h,006h,003h,006h,002h,015h,001h,009h,002h,004h,003h,004h,003h,007h,004h	; 18f0  ................
	defb 005h,003h,004h,002h,005h,006h,009h,001h,004h,002h,005h,003h,004h,004h,006h,001h	; 1900  ................
	defb 001h,002h,006h,003h,003h,002h,005h,004h,008h,003h,005h,003h,005h,002h,003h,002h	; 1910  ................
	defb 004h,002h,005h,003h,004h,003h,009h,002h,003h,002h,005h,003h,006h,003h,006h,003h	; 1920  ................
	defb 00ch,003h,006h,003h,002h,001h,005h,004h,004h,003h,003h,004h,004h,003h,004h,004h	; 1930  ................
	defb 004h,003h,004h,002h,005h,003h,005h,003h,005h,003h,005h,003h,003h,003h,005h,003h	; 1940  ................
	defb 008h,003h,004h,004h,004h,002h,006h,003h,005h,002h,005h,002h,004h,004h,005h,004h	; 1950  ................
	defb 004h,003h,005h,004h,004h,004h,004h,004h,004h,003h,004h,004h,007h,002h,008h,004h	; 1960  ................
	defb 00bh,005h,004h,005h,008h,005h,003h,003h,003h,004h,004h,005h,004h,003h,001h,001h	; 1970  ................
	defb 009h,005h,004h,004h,004h,002h,004h,003h,006h,005h,004h,004h,006h,001h,003h,002h	; 1980  ................
	defb 001h,001h,004h,005h,004h,004h,004h,004h,005h,004h,004h,004h,004h,004h,004h,004h	; 1990  ................
	defb 005h,003h,004h,003h,005h,004h,006h,005h,008h,005h,006h,004h,009h,004h,006h,005h	; 19a0  ................
	defb 00dh,001h,00fh,003h,007h,002h,005h,001h,004h,002h,007h,003h,006h,002h,008h,004h	; 19b0  ................
	defb 00fh,003h,005h,001h,006h,001h,008h,001h,00ah,001h,00ah,004h,005h,003h,004h,003h	; 19c0  ................
	defb 00fh,001h,00ah,002h,006h,002h,00dh,001h,00bh,004h,00fh,001h,01eh,002h,008h,004h	; 19d0  ................
	defb 006h,003h,009h,001h,018h,001h,006h,004h,014h,001h,004h,003h,006h,003h,008h,005h	; 19e0  ................
	defb 016h,001h,004h,003h,007h,001h,005h,001h,009h,002h,004h,003h,006h,003h,00dh,002h	; 19f0  ................
	defb 006h,002h,01bh,003h,01ah,005h,00bh,006h,027h,001h,015h,005h,025h,004h,005h,002h	; 1a00  ........'...%...
	defb 012h,003h,002h,003h,010h,007h,003h,002h,00fh,006h,004h,001h,015h,003h,027h,004h	; 1a10  ..............'.
	defb 003h,003h,017h,004h,01eh,005h,015h,003h,01dh,003h,01bh,002h,032h,007h,03ch,005h	; 1a20  ............2.<.
	defb 026h,002h,011h,001h,004h,003h,001h,003h,008h,007h,009h,002h,01bh,004h,007h,001h	; 1a30  &...............
	defb 00eh,001h,008h,004h,016h,006h,044h,002h,00fh,00ah,038h,005h,00ah,008h,026h,002h	; 1a40  ......D...8...&.
	defb 013h,00dh,013h,002h,018h,009h,009h,003h,00dh,006h,020h,002h,00dh,008h,006h,004h	; 1a50  .......... .....
	defb 00bh,00fh,001h,001h,001h,001h,00fh,001h,004h,003h,00dh,003h,005h,006h,015h,007h	; 1a60  ................
	defb 015h,006h,00dh,006h,009h,001h,005h,009h,009h,003h,009h,008h,00eh,005h,009h,00ch	; 1a70  ................
	defb 029h,009h,00dh,00ch,035h,007h,014h,008h,018h,005h,00dh,00ah,00ch,003h,00dh,008h	; 1a80  )...5...........
	defb 00ch,004h,013h,00ch,00fh,003h,01ch,008h,015h,004h,021h,003h,013h,005h,00dh,009h	; 1a90  ..........!.....
	defb 00bh,00ch,00bh,003h,00ah,004h,017h,004h,00ah,007h,00eh,009h,030h,001h,00ah,008h	; 1aa0  ............0...
	defb 00dh,00ch,016h,004h,00bh,00ch,00ch,006h,00dh,008h,023h,007h,010h,007h,00eh,004h	; 1ab0  ..........#.....
	defb 025h,00ah,00ch,004h,003h,001h,01ch,002h,016h,009h,00ah,00ah,014h,005h,00dh,008h	; 1ac0  %...............
	defb 02fh,002h,021h,003h,011h,003h,013h,006h,00dh,008h,006h,005h,016h,005h,007h,005h	; 1ad0  /.!.............
	defb 01fh,005h,035h,005h,023h,001h,001h,009h,00bh,008h,00dh,00bh,00dh,005h,007h,00ch	; 1ae0  ..5.#...........
	defb 040h,005h,04eh,001h,001h,001h,00fh,004h,01ch,007h,00ah,006h,003h,00ch,00dh,007h	; 1af0  @.N.............
	defb 083h,002h,00fh,001h,01ah,00dh,008h,00dh,096h,003h,00eh,00ah,001h,001h,00dh,00ch	; 1b00  ................
	defb 006h,011h,03fh,003h,060h,00ch,00dh,023h,033h,009h,065h,012h,00fh,01ah,02ch,00eh	; 1b10  ..?.`..#3.e...,.
	defb 03ah,003h,023h,015h,00ch,011h,02ah,01ah,025h,008h,02ch,01bh,00bh,00fh,022h,010h	; 1b20  :.#...*.%.,...".
	defb 038h,006h,024h,005h,009h,015h,00ah,00ch,021h,012h,035h,00bh,025h,023h,00bh,006h	; 1b30  8.$.....!.5.%#..
	defb 01ch,017h,02eh,013h,018h,031h,027h,018h,02ch,013h,01ch,037h,01eh,016h,031h,012h	; 1b40  .....1'.,..7..1.
	defb 01eh,034h,01bh,016h,035h,00fh,022h,033h,018h,018h,037h,00dh,025h,017h,004h,014h	; 1b50  .4..5."3..7.%...
	defb 016h,018h,038h,00dh,016h,008h,008h,016h,006h,012h,015h,018h,016h,006h,018h,00eh	; 1b60  ..8.............
	defb 017h,005h,00ch,016h,006h,013h,014h,019h,015h,008h,013h,011h,016h,003h,010h,015h	; 1b70  ................
	defb 007h,011h,015h,018h,016h,008h,010h,014h,016h,006h,00dh,016h,008h,011h,014h,019h	; 1b80  ................
	defb 014h,00ah,00fh,013h,017h,006h,00eh,014h,00bh,010h,014h,019h,015h,00ah,00eh,012h	; 1b90  ................
	defb 01eh,002h,00dh,011h,00dh,010h,015h,018h,015h,00ah,00fh,012h,017h,007h,00eh,00fh	; 1ba0  ................
	defb 012h,010h,014h,018h,016h,009h,010h,012h,016h,008h,00fh,00fh,011h,011h,015h,017h	; 1bb0  ................
	defb 016h,008h,011h,011h,017h,007h,00fh,00eh,014h,011h,015h,016h,017h,009h,011h,010h	; 1bc0  ................
	defb 015h,005h,013h,00eh,014h,013h,015h,016h,018h,007h,011h,011h,015h,001h,017h,00dh	; 1bd0  ................
	defb 016h,012h,016h,015h,01ah,006h,013h,00eh,014h,006h,014h,00eh,014h,014h,016h,014h	; 1be0  ................
	defb 01ch,003h,013h,00fh,014h,004h,016h,00fh,015h,014h,017h,014h,035h,00fh,02eh,011h	; 1bf0  ............5...
	defb 016h,013h,016h,015h,036h,00eh,012h,005h,013h,011h,016h,016h,017h,013h,037h,00eh	; 1c00  ....6.........7.
	defb 013h,002h,013h,010h,01ah,015h,018h,014h,037h,00dh,012h,004h,012h,00fh,01ch,017h	; 1c10  ........7.......
	defb 017h,014h,036h,00eh,013h,005h,010h,00fh,01dh,019h,018h,014h,00dh,003h,024h,00fh	; 1c20  ..6...........$.
	defb 012h,004h,011h,00eh,01dh,01ah,019h,013h,00ch,007h,023h,00eh,012h,006h,010h,00bh	; 1c30  ..........#.....
	defb 020h,01ah,01ah,013h,00ah,009h,022h,010h,012h,007h,010h,00bh,022h,019h,01ah,013h	; 1c40   ....."....."...
	defb 00ah,00ah,022h,010h,013h,007h,014h,008h,01eh,01eh,01bh,013h,009h,00ch,022h,00eh	; 1c50  .."...........".
	defb 019h,001h,01ch,00dh,013h,021h,01bh,013h,009h,00ch,023h,010h,033h,00eh,017h,020h	; 1c60  .....!....#.3.. 
	defb 01bh,012h,009h,00eh,022h,010h,035h,00eh,018h,01ch,019h,012h,009h,00fh,023h,00eh	; 1c70  ....".5.......#.
	defb 00ch,007h,019h,007h,004h,002h,029h,015h,018h,011h,00ah,010h,023h,007h,010h,00bh	; 1c80  ......).....#...
	defb 021h,005h,034h,017h,017h,007h,001h,006h,00ah,011h,03bh,00eh,032h,00eh,017h,003h	; 1c90  !.4.......;.2...
	defb 00eh,012h,015h,006h,004h,004h,00ah,011h,014h,002h,023h,00eh,00fh,006h,02ah,004h	; 1ca0  ..........#...*.
	defb 02ch,013h,015h,006h,004h,003h,00bh,010h,012h,006h,023h,00bh,00fh,00bh,03ch,006h	; 1cb0  ,.........#...<.
	defb 01bh,004h,009h,012h,013h,005h,005h,002h,00ch,00fh,00ah,002h,003h,006h,028h,002h	; 1cc0  ..............(.
	defb 014h,00ch,05ch,005h,03ah,006h,001h,00ah,011h,004h,005h,003h,00dh,001h,004h,005h	; 1cd0  ..\.:...........
	defb 013h,005h,00ch,003h,017h,001h,016h,003h,016h,001h,000h,01fh,001h,000h,000h,000h	; 1ce0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cf0  ................
	defb 000h,000h,000h,0a8h,004h,004h,005h,017h,004h,014h,005h,014h,002h,008h,003h,017h	; 1d00  ................
	defb 002h,047h,002h,001h,005h,010h,003h,003h,006h,017h,004h,005h,003h,01ah,004h,004h	; 1d10  .G..............
	defb 001h	; 1d20

; ----------------------------------------------------------------------
; DATOS voz_0: Grabacion 0
;   0x1d21..0x2282  (1377 bytes)
DATA_voz_0:
	defb 023h,018h,020h,001h,006h,009h,006h,00ah,032h,003h,008h,00ah,025h,01ch,019h,001h	; 1d21  #. .....2...%...
	defb 007h,019h,01dh,005h,004h,00ah,006h,009h,041h,00bh,022h,01ah,019h,001h,007h,019h	; 1d31  ........A.".....
	defb 01ch,006h,003h,00ah,007h,008h,041h,00ch,022h,019h,01ah,001h,007h,018h,01dh,005h	; 1d41  ......A.".......
	defb 004h,00ah,007h,008h,021h,003h,008h,006h,006h,009h,01dh,01ah,026h,019h,01dh,005h	; 1d51  ....!.......&...
	defb 005h,00ah,008h,006h,033h,003h,006h,00ch,01ah,019h,01ah,001h,007h,019h,01dh,016h	; 1d61  ....3...........
	defb 007h,003h,040h,00bh,01ch,01bh,025h,018h,01eh,006h,001h,00dh,008h,003h,03fh,00bh	; 1d71  ..@...%.......?.
	defb 021h,016h,019h,005h,006h,018h,01dh,007h,002h,00ah,008h,006h,03dh,00ah,01eh,01ah	; 1d81  !...........=...
	defb 01bh,001h,007h,019h,01dh,005h,004h,00bh,007h,006h,040h,00ah,01ah,01dh,01bh,001h	; 1d91  ..........@.....
	defb 007h,019h,01eh,004h,004h,00ch,007h,006h,03dh,00bh,019h,004h,004h,016h,01ah,002h	; 1da1  ........=.......
	defb 007h,018h,01eh,003h,007h,00ah,007h,006h,01bh,004h,01bh,009h,005h,006h,00ch,005h	; 1db1  ................
	defb 004h,018h,01ah,003h,006h,018h,01fh,002h,006h,00bh,007h,005h,03eh,013h,01bh,017h	; 1dc1  ............>...
	defb 01ah,003h,006h,018h,01eh,003h,006h,00ah,00ah,004h,03dh,012h,010h,002h,009h,014h	; 1dd1  ..........=.....
	defb 01ah,003h,005h,019h,01eh,002h,008h,00bh,008h,005h,03dh,00fh,011h,006h,007h,013h	; 1de1  ..........=.....
	defb 01bh,003h,004h,019h,01fh,002h,009h,00ah,007h,005h,03dh,00bh,014h,008h,006h,013h	; 1df1  ..........=.....
	defb 01ch,003h,003h,019h,021h,001h,00ah,007h,007h,006h,03dh,00dh,012h,00ah,004h,013h	; 1e01  ....!.....=.....
	defb 01ch,003h,003h,018h,02eh,009h,005h,007h,03eh,00ch,012h,00bh,002h,014h,01ch,005h	; 1e11  ........>.......
	defb 001h,00fh,004h,004h,02fh,007h,004h,008h,03dh,00dh,013h,00ch,001h,015h,01bh,018h	; 1e21  ..../...=.......
	defb 039h,009h,001h,009h,03ch,00bh,016h,00bh,002h,015h,01bh,018h,03ah,015h,03ah,00bh	; 1e31  9...<.......:.:.
	defb 016h,025h,01ch,017h,03ah,015h,03bh,00dh,014h,025h,01bh,017h,03bh,014h,03ah,00dh	; 1e41  .%..:.;..%..;.:.
	defb 015h,026h,01bh,007h,001h,00ch,03bh,014h,03ah,00fh,012h,00dh,004h,014h,01bh,016h	; 1e51  .&....;.:.......
	defb 00ah,001h,02eh,014h,03eh,00ah,011h,00dh,005h,014h,01ah,016h,00ah,003h,02dh,014h	; 1e61  ....>.........-.
	defb 03dh,00bh,00fh,010h,007h,00eh,01ch,015h,00ah,004h,02ch,014h,010h,001h,02dh,006h	; 1e71  =.........,...-.
	defb 009h,019h,007h,00dh,01bh,016h,009h,008h,029h,007h,002h,008h,00fh,002h,031h,002h	; 1e81  ........).....1.
	defb 006h,01ch,004h,011h,01bh,015h,008h,00ch,028h,003h,008h,011h,002h,001h,03ch,01ch	; 1e91  ........(.....<.
	defb 004h,010h,01ch,011h,00ah,010h,035h,011h,03bh,022h,002h,010h,01dh,003h,016h,012h	; 1ea1  ......5.;"......
	defb 034h,001h,003h,00eh,039h,035h,01eh,001h,016h,014h,039h,00ch,003h,001h,03bh,02dh	; 1eb1  4...95....9...;-
	defb 037h,017h,037h,00dh,002h,001h,03fh,028h,037h,019h,036h,00ah,006h,005h,004h,007h	; 1ec1  7.7...?(7.6.....
	defb 02ch,027h,038h,018h,039h,005h,00dh,012h,02bh,023h,03bh,018h,04eh,010h,02dh,010h	; 1ed1  ,'8.9...+#;.N.-.
	defb 003h,00bh,03ch,018h,005h,001h,047h,002h,001h,00ah,02dh,011h,003h,00ch,03fh,001h	; 1ee1  ..<...G...-...?.
	defb 002h,012h,002h,001h,047h,00fh,02fh,012h,003h,00ah,049h,00eh,001h,002h,048h,00dh	; 1ef1  ....G./...I...H.
	defb 02fh,012h,004h,009h,04ah,014h,04eh,002h,035h,013h,004h,00ah,04bh,009h,002h,001h	; 1f01  /...J.N.5...K...
	defb 08bh,016h,003h,00bh,068h,001h,07bh,015h,003h,00dh,0e7h,029h,0e9h,005h,00bh,011h	; 1f11  ....h.{....)....
	defb 0f4h,001h,009h,006h,008h,003h,0f4h,002h,0fah,002h,00ah,004h,00bh,002h,0fah,003h	; 1f21  ................
	defb 000h,008h,005h,0b0h,001h,058h,005h,0f7h,004h,00ah,007h,001h,00eh,001h,006h,094h	; 1f31  .....X..........
	defb 005h,04fh,001h,001h,001h,006h,00dh,002h,006h,094h,002h,05fh,00eh,001h,00ah,084h	; 1f41  .O........._....
	defb 001h,009h,001h,008h,006h,052h,00bh,002h,00dh,088h,001h,013h,003h,04ch,001h,008h	; 1f51  .....R.......L..
	defb 00ch,001h,006h,001h,001h,088h,004h,010h,006h,04ch,003h,006h,014h,077h,002h,012h	; 1f61  .........L...w..
	defb 00fh,00ah,001h,03bh,007h,008h,021h,064h,00bh,01dh,007h,041h,00fh,001h,001h,001h	; 1f71  ...;..!d...A....
	defb 031h,045h,012h,002h,01ah,05ah,004h,001h,00fh,001h,001h,008h,019h,004h,010h,043h	; 1f81  1E...Z.........C
	defb 014h,007h,010h,045h,004h,025h,003h,013h,015h,006h,014h,041h,012h,00ah,00fh,042h	; 1f91  ...E.%.....A...B
	defb 008h,01dh,006h,016h,015h,006h,015h,040h,013h,00bh,00eh,041h,00bh,03bh,015h,005h	; 1fa1  .......@...A.;..
	defb 019h,03eh,014h,00ah,00eh,040h,00ch,03bh,016h,006h,018h,03ch,017h,00bh,00dh,03fh	; 1fb1  .>...@.;...<...?
	defb 00dh,03ch,015h,006h,01ah,018h,001h,021h,016h,00bh,00dh,03eh,00fh,03ch,018h,004h	; 1fc1  .<.....!...>.<..
	defb 01ah,017h,004h,01ah,01bh,00ch,00dh,03eh,00fh,03dh,015h,006h,01ch,017h,003h,01ah	; 1fd1  .......>.=......
	defb 003h,003h,014h,00ch,00dh,03fh,00dh,03ch,03ch,017h,003h,01bh,002h,004h,013h,00dh	; 1fe1  .....?.<<.......
	defb 00ch,03fh,00eh,03ch,01dh,002h,01ah,01bh,001h,01bh,01bh,00dh,00ch,03fh,00eh,03ch	; 1ff1  .?.<.........?.<
	defb 03ch,01bh,001h,01ch,018h,011h,00ah,021h,005h,017h,00ch,03ch,020h,005h,015h,01fh	; 2001  <......!...< ...
	defb 003h,018h,009h,001h,00dh,016h,005h,024h,006h,016h,00ah,03ch,025h,001h,016h,01eh	; 2011  .......$...<%...
	defb 004h,018h,007h,004h,00ah,019h,004h,025h,007h,015h,008h,03eh,00fh,002h,012h,003h	; 2021  .......%...>....
	defb 014h,01eh,002h,01ah,006h,005h,008h,01ch,001h,028h,006h,015h,008h,03dh,012h,001h	; 2031  .........(...=..
	defb 02bh,01eh,003h,019h,005h,007h,00ah,045h,007h,014h,006h,03fh,023h,005h,014h,01fh	; 2041  +......E...?#...
	defb 003h,019h,005h,008h,006h,018h,008h,027h,006h,014h,006h,03eh,012h,001h,010h,004h	; 2051  .......'...>....
	defb 015h,01fh,004h,018h,005h,00bh,006h,018h,005h,027h,007h,013h,006h,03eh,00dh,007h	; 2061  .........'...>..
	defb 011h,006h,013h,01fh,004h,018h,003h,02dh,006h,029h,005h,013h,005h,03fh,00dh,006h	; 2071  .......-.)...?..
	defb 012h,002h,015h,020h,003h,01ah,003h,02ch,007h,041h,003h,040h,004h,006h,001h,007h	; 2081  ... ...,.A.@....
	defb 014h,004h,018h,01ch,003h,04ch,006h,08ah,001h,001h,001h,001h,001h,007h,016h,001h	; 2091  .....L..........
	defb 01ch,019h,003h,04eh,003h,098h,01ah,002h,01bh,01ah,003h,04eh,003h,02dh,001h,05bh	; 20a1  ...N.......N.-.[
	defb 004h,00ch,038h,017h,003h,04fh,001h,020h,001h,07eh,014h,001h,023h,015h,003h,04eh	; 20b1  ..8..O. .~..#..N
	defb 002h,01dh,004h,01ch,002h,05eh,015h,001h,021h,08ch,004h,086h,00ch,001h,001h,001h	; 20c1  .....^..!.......
	defb 024h,000h,02dh,024h,000h,02eh,028h,000h,028h,026h,000h,02bh,025h,000h,02ah,027h	; 20d1  $.-$..(.(&.+%.*'
	defb 000h,02eh,027h,000h,02eh,027h,000h,032h,027h,000h,031h,029h,000h,031h,029h,000h	; 20e1  ..'..'.2'.1).1).
	defb 035h,026h,000h,031h,029h,000h,035h,02ah,000h,034h,02ah,000h,032h,029h,000h,036h	; 20f1  5&.1).5*.4*.2).6
	defb 028h,000h,036h,029h,000h,036h,001h,001h,001h,001h,001h,00bh,00eh,000h,03fh,001h	; 2101  (.6).6........?.
	defb 001h,001h,001h,001h,001h,001h,001h,002h,001h,00eh,000h,047h,001h,001h,00fh,001h	; 2111  ...........G....
	defb 001h,000h,043h,001h,001h,002h,001h,006h,001h,001h,001h,001h,000h,048h,001h,001h	; 2121  ..C..........H..
	defb 001h,001h,001h,001h,001h,001h,001h,002h,001h,000h,000h,000h,000h,000h,000h,000h	; 2131  ................
	defb 000h,000h,000h,0b2h,006h,00bh,002h,081h,005h,00fh,001h,028h,004h,017h,004h,00bh	; 2141  ...........(....
	defb 003h,008h,005h,006h,003h,01bh,002h,006h,003h,007h,001h,009h,003h,01fh,003h,008h	; 2151  ................
	defb 003h,00dh,003h,007h,002h,00fh,002h,024h,002h,005h,001h,005h,001h,00ch,001h,01fh	; 2161  .......$........
	defb 002h,006h,004h,00ch,004h,006h,003h,006h,002h,005h,002h,005h,003h,006h,002h,02dh	; 2171  ...............-
	defb 001h,02ch,004h,007h,002h,00ah,003h,006h,001h,014h,002h,006h,001h,00ch,001h,009h	; 2181  .,..............
	defb 003h,008h,003h,008h,003h,010h,002h,005h,003h,005h,003h,005h,003h,006h,001h,004h	; 2191  ................
	defb 001h,006h,002h,008h,004h,009h,004h,007h,002h,012h,003h,007h,003h,007h,001h,006h	; 21a1  ................
	defb 002h,009h,003h,00eh,001h,008h,001h,00dh,004h,007h,003h,005h,003h,006h,001h,006h	; 21b1  ................
	defb 002h,006h,002h,005h,003h,00dh,002h,016h,001h,005h,001h,007h,001h,00eh,004h,007h	; 21c1  ................
	defb 002h,005h,001h,005h,003h,005h,004h,006h,001h,00fh,002h,007h,004h,006h,003h,01ah	; 21d1  ................
	defb 003h,009h,003h,006h,003h,006h,003h,019h,001h,004h,004h,005h,002h,005h,001h,007h	; 21e1  ................
	defb 005h,005h,003h,006h,001h,004h,001h,006h,003h,007h,002h,00bh,003h,007h,003h,007h	; 21f1  ................
	defb 001h,001h,001h,007h,004h,006h,008h,007h,004h,008h,004h,009h,003h,005h,004h,005h	; 2201  ................
	defb 004h,005h,004h,00eh,001h,006h,002h,008h,002h,006h,003h,008h,004h,005h,005h,007h	; 2211  ................
	defb 004h,005h,004h,006h,004h,007h,002h,00ch,003h,007h,002h,009h,001h,00bh,003h,007h	; 2221  ................
	defb 003h,00fh,001h,006h,004h,007h,002h,00bh,003h,00fh,001h,008h,003h,009h,002h,00bh	; 2231  ................
	defb 001h,008h,004h,007h,003h,005h,001h,006h,004h,006h,002h,00eh,003h,009h,005h,008h	; 2241  ................
	defb 002h,00bh,003h,006h,005h,006h,005h,009h,003h,007h,001h,007h,003h,00dh,001h,006h	; 2251  ................
	defb 002h,03bh,001h,008h,001h,00ch,002h,00ah,003h,00ch,003h,007h,001h,010h,002h,01dh	; 2261  .;..............
	defb 001h,007h,002h,007h,001h,00fh,002h,006h,003h,00fh,002h,007h,001h,010h,003h,009h	; 2271  ................
	defb 03bh	; 2281

; ----------------------------------------------------------------------
; DATOS voz_2: Grabacion 2
;   0x2282..0x25d9  (855 bytes)
DATA_voz_2:
	defb 00ah,001h,006h,008h,005h,007h,058h,0b6h,014h,006h,006h,006h,058h,0b5h,00bh,001h	; 2282  ......X.....X...
	defb 005h,007h,008h,002h,058h,0b7h,00ah,001h,006h,001h,001h,001h,064h,0b5h,009h,001h	; 2292  ....X.......d...
	defb 009h,002h,064h,0b7h,00bh,001h,06ch,0b8h,00ah,002h,069h,0a6h,001h,00eh,00fh,001h	; 22a2  ..d...l...i.....
	defb 064h,0a6h,001h,00eh,00bh,001h,001h,001h,061h,0a5h,001h,001h,001h,00bh,00eh,001h	; 22b2  d.......a.......
	defb 001h,001h,05eh,0a8h,001h,00bh,00eh,001h,001h,001h,049h,001h,011h,0a9h,001h,001h	; 22c2  ..^.......I.....
	defb 001h,006h,00ah,001h,001h,001h,001h,001h,045h,004h,010h,0a2h,001h,001h,001h,001h	; 22d2  ........E.......
	defb 001h,00ah,00bh,001h,001h,001h,044h,005h,011h,0a5h,009h,006h,00bh,006h,044h,004h	; 22e2  ......D.......D.
	defb 011h,0a5h,001h,001h,002h,009h,00bh,006h,043h,006h,00fh,08bh,001h,017h,007h,009h	; 22f2  ........C.......
	defb 00ah,007h,03fh,007h,00eh,08bh,001h,01ah,004h,00dh,002h,001h,001h,001h,001h,001h	; 2302  ..?.............
	defb 033h,019h,007h,05fh,007h,008h,013h,006h,008h,029h,03fh,04bh,009h,028h,01ch,039h	; 2312  3.._.....)?K.(.9
	defb 043h,020h,011h,042h,01bh,037h,01dh,006h,02bh,020h,010h,040h,01ah,038h,00ah,01ch	; 2322  C .B.7..+ .@.8..
	defb 029h,021h,010h,03dh,01bh,027h,004h,00dh,006h,016h,001h,004h,029h,018h,01ah,022h	; 2332  )!.=.'......).."
	defb 005h,011h,00fh,004h,008h,028h,004h,00ch,006h,017h,02eh,018h,01ah,021h,009h,00fh	; 2342  .....(.......!..
	defb 00ch,008h,007h,027h,004h,00dh,004h,014h,031h,018h,019h,022h,00ah,00eh,00bh,00ch	; 2352  ...'....1.."....
	defb 004h,029h,003h,00eh,004h,013h,02fh,017h,01ah,021h,00bh,00fh,009h,00dh,006h,026h	; 2362  .)..../..!.....&
	defb 005h,00ch,005h,011h,006h,002h,026h,017h,01ah,021h,00bh,00fh,007h,00fh,006h,026h	; 2372  ......&..!.....&
	defb 005h,00dh,004h,013h,02dh,017h,01ah,019h,002h,002h,00eh,010h,005h,00eh,005h,02ah	; 2382  ....-..........*
	defb 002h,00eh,002h,014h,02dh,017h,019h,01bh,013h,010h,003h,010h,008h,025h,006h,00bh	; 2392  ....-........%..
	defb 005h,011h,005h,003h,023h,017h,019h,01ah,014h,010h,003h,00eh,00ah,026h,004h,00bh	; 23a2  ....#........&..
	defb 006h,01bh,023h,017h,019h,019h,015h,026h,009h,024h,005h,00ah,007h,010h,003h,006h	; 23b2  ..#....&.$......
	defb 023h,017h,019h,019h,016h,025h,00ah,026h,001h,00bh,008h,010h,002h,007h,023h,016h	; 23c2  #....%.&......#.
	defb 01ah,018h,017h,025h,009h,00bh,003h,014h,005h,00ah,008h,010h,001h,008h,023h,016h	; 23d2  ...%..........#.
	defb 019h,018h,017h,026h,00ah,009h,002h,016h,006h,00ah,007h,00eh,002h,009h,023h,017h	; 23e2  ...&..........#.
	defb 019h,018h,016h,029h,009h,00ah,001h,019h,004h,009h,007h,01bh,023h,015h,01ah,017h	; 23f2  ...)........#...
	defb 017h,02ah,009h,008h,004h,018h,006h,009h,006h,01ah,024h,015h,01ah,017h,017h,02ch	; 2402  .*........$....,
	defb 009h,008h,003h,01ch,005h,007h,005h,01bh,024h,015h,01ah,016h,019h,02ch,009h,007h	; 2412  ........$....,..
	defb 003h,01ah,004h,00bh,005h,01bh,025h,016h,019h,017h,018h,02dh,00ah,007h,002h,019h	; 2422  ......%....-....
	defb 006h,00ah,007h,01bh,026h,015h,01ah,015h,01ah,00fh,004h,019h,00bh,006h,001h,01ch	; 2432  ....&...........
	defb 006h,009h,005h,01ch,013h,001h,013h,014h,019h,016h,01ah,00fh,003h,01bh,00ch,023h	; 2442  ...............#
	defb 006h,02ch,015h,002h,013h,014h,019h,015h,019h,011h,006h,017h,011h,036h,004h,01bh	; 2452  .,...........6..
	defb 013h,003h,014h,013h,019h,016h,00bh,001h,00ah,010h,008h,015h,004h,003h,00bh,024h	; 2462  ...............$
	defb 001h,014h,005h,013h,017h,005h,012h,013h,019h,015h,00ah,003h,00bh,00fh,008h,01bh	; 2472  ................
	defb 012h,038h,007h,014h,019h,006h,010h,014h,019h,015h,00ah,003h,009h,010h,00ah,01dh	; 2482  .8..............
	defb 010h,01dh,005h,014h,008h,018h,016h,006h,011h,014h,018h,016h,009h,004h,007h,012h	; 2492  ................
	defb 00ah,016h,001h,003h,010h,03fh,006h,011h,005h,006h,012h,004h,012h,014h,018h,016h	; 24a2  .....?..........
	defb 007h,020h,00bh,01dh,010h,043h,002h,012h,005h,00ch,00fh,002h,014h,014h,018h,015h	; 24b2  . ...C..........
	defb 008h,020h,00ch,01ah,012h,013h,001h,040h,00ch,012h,023h,014h,018h,016h,007h,012h	; 24c2  . .....@..#.....
	defb 004h,007h,00fh,019h,014h,05ah,009h,010h,025h,014h,018h,016h,006h,012h,005h,006h	; 24d2  .....Z..%.......
	defb 011h,01ah,013h,03ah,008h,019h,001h,005h,008h,00dh,022h,014h,018h,003h,002h,00fh	; 24e2  ...:......".....
	defb 006h,012h,005h,006h,011h,019h,014h,039h,00ch,016h,010h,003h,003h,009h,024h,014h	; 24f2  .......9......$.
	defb 018h,002h,003h,010h,004h,013h,005h,004h,013h,018h,016h,013h,001h,024h,00bh,01eh	; 2502  .............$..
	defb 011h,01ah,019h,015h,016h,019h,005h,014h,01ch,017h,015h,013h,005h,01ch,013h,029h	; 2512  ...............)
	defb 015h,001h,002h,010h,017h,015h,016h,01ah,008h,016h,016h,017h,008h,002h,008h,013h	; 2522  ................
	defb 005h,022h,00fh,02fh,001h,004h,011h,013h,01ah,016h,014h,006h,001h,013h,006h,017h	; 2532  ."./............
	defb 016h,018h,003h,022h,009h,022h,00eh,03eh,010h,01dh,01dh,015h,01fh,013h,003h,018h	; 2542  ...".".>........
	defb 017h,02ch,002h,00dh,00bh,025h,00bh,03eh,00ch,01ah,002h,005h,006h,01dh,021h,012h	; 2552  .,...%.>......!.
	defb 01eh,010h,007h,022h,00eh,027h,004h,011h,00bh,023h,00dh,03dh,00dh,0a6h,001h,006h	; 2562  ...".'...#.=....
	defb 004h,012h,001h,009h,012h,019h,009h,001h,009h,011h,007h,022h,011h,03dh,00dh,024h	; 2572  ...........".=.$
	defb 00bh,041h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2582  .A..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2592  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,001h,001h,0d2h,000h,03bh	; 25a2  ..........D....;
	defb 09ch,0e0h,060h,000h,011h,00fh,006h,002h,00ah,005h,001h,002h,001h,001h,004h,004h	; 25b2  ..`.............
	defb 005h,001h,001h,001h,087h,044h,07ah,002h,005h,01bh,007h,00ah,000h,0e3h,009h,002h	; 25c2  .....Dz.........
	defb 002h,001h,019h,003h,018h,006h,000h	; 25d2

; ----------------------------------------------------------------------
; DATOS voz_7: Grabacion 7
;   0x25d9..0x2bb2  (1497 bytes)
DATA_voz_7:
	defb 010h,007h,007h,002h,009h,003h,011h,009h,007h,00ah,006h,00eh,009h,00ah,00bh,004h	; 25d9  ................
	defb 05fh,002h,00bh,006h,010h,007h,007h,002h,009h,003h,00dh,001h,001h,008h,008h,009h	; 25e9  _...............
	defb 006h,011h,009h,009h,00ah,005h,06ch,006h,013h,003h,009h,004h,019h,00ch,008h,00ah	; 25f9  ......l.........
	defb 005h,016h,007h,009h,008h,004h,046h,001h,012h,007h,005h,009h,03fh,00fh,004h,025h	; 2609  ......F.....?..%
	defb 011h,005h,029h,00bh,00bh,015h,016h,006h,03fh,00dh,003h,031h,03fh,015h,009h,009h	; 2619  ..).....?..1?...
	defb 022h,005h,014h,013h,016h,006h,00dh,030h,032h,01dh,00ah,007h,021h,009h,00fh,012h	; 2629  "......02...!...
	defb 01ch,001h,00dh,031h,017h,002h,015h,01dh,034h,017h,003h,00bh,021h,009h,004h,032h	; 2639  ...1....4...!..2
	defb 018h,008h,010h,01bh,034h,016h,032h,043h,019h,00ah,010h,017h,036h,012h,033h,02ah	; 2649  ....4.2C....6.3*
	defb 005h,013h,019h,00ah,003h,002h,009h,017h,01ah,004h,015h,011h,031h,02ch,005h,014h	; 2659  ............1,..
	defb 019h,00ah,003h,002h,009h,016h,01ah,009h,012h,00fh,034h,012h,009h,00bh,005h,014h	; 2669  ..........4.....
	defb 019h,00ah,001h,006h,008h,00ah,001h,008h,01ah,00ch,00eh,00fh,025h,001h,00ch,011h	; 2679  ............%...
	defb 00ah,00ah,005h,015h,017h,013h,008h,009h,004h,006h,018h,010h,00ch,00fh,022h,002h	; 2689  ..............".
	defb 010h,00fh,00ah,00ah,006h,013h,017h,014h,008h,008h,005h,005h,018h,011h,00ch,00fh	; 2699  ................
	defb 020h,005h,00fh,00ch,00ch,00bh,005h,013h,017h,013h,009h,007h,007h,004h,018h,011h	; 26a9   ...............
	defb 00ch,00dh,021h,007h,00eh,00dh,00ah,009h,006h,013h,017h,013h,00ah,006h,007h,005h	; 26b9  ..!.............
	defb 017h,011h,00ch,00ch,022h,006h,010h,00ch,009h,00ah,005h,014h,016h,014h,00ah,005h	; 26c9  ...."...........
	defb 007h,005h,017h,00fh,00eh,00bh,021h,006h,011h,00ch,008h,009h,008h,012h,016h,014h	; 26d9  ......!.........
	defb 00ah,004h,008h,005h,017h,00eh,010h,00bh,021h,005h,010h,00fh,004h,00ah,008h,011h	; 26e9  ........!.......
	defb 016h,015h,00ah,003h,009h,005h,016h,00eh,010h,00ch,01eh,005h,013h,00ch,004h,00ch	; 26f9  ................
	defb 009h,010h,016h,014h,00ch,001h,009h,006h,016h,00dh,010h,00dh,01ch,004h,015h,00bh	; 2709  ................
	defb 002h,00dh,008h,011h,016h,015h,018h,005h,017h,00ch,012h,00ch,038h,00ah,003h,009h	; 2719  ............8...
	defb 00ah,010h,016h,014h,00ch,001h,00ah,006h,016h,00bh,016h,009h,038h,016h,008h,012h	; 2729  ............8...
	defb 016h,014h,018h,006h,016h,00bh,017h,008h,036h,016h,008h,011h,017h,013h,019h,006h	; 2739  ........6.......
	defb 016h,00bh,018h,008h,018h,004h,017h,016h,008h,010h,017h,014h,019h,006h,015h,00bh	; 2749  ................
	defb 018h,007h,01bh,001h,01bh,013h,007h,010h,016h,015h,019h,004h,017h,00ah,019h,006h	; 2759  ................
	defb 034h,016h,006h,012h,017h,013h,01bh,002h,017h,00bh,00fh,004h,005h,004h,038h,014h	; 2769  4.............8.
	defb 002h,012h,018h,013h,00ch,002h,026h,00ah,010h,004h,004h,004h,01ch,003h,018h,028h	; 2779  ......&........(
	defb 017h,013h,00bh,004h,00bh,001h,017h,00ah,010h,007h,001h,002h,039h,02bh,017h,00ah	; 2789  ............9+..
	defb 013h,004h,00ah,002h,017h,009h,010h,006h,004h,001h,01dh,001h,019h,01fh,001h,008h	; 2799  ................
	defb 016h,009h,006h,001h,00bh,004h,00ah,002h,018h,006h,013h,007h,03eh,02ah,016h,009h	; 27a9  ............>*..
	defb 014h,005h,008h,004h,018h,004h,015h,00ch,039h,02ah,015h,007h,015h,006h,007h,005h	; 27b9  ........9*......
	defb 019h,001h,018h,00ch,037h,029h,017h,006h,016h,005h,007h,005h,038h,008h,039h,029h	; 27c9  ....7)......8.9)
	defb 017h,005h,017h,004h,007h,006h,03ah,001h,001h,001h,03ah,028h,017h,004h,018h,003h	; 27d9  ......:...:(....
	defb 007h,007h,07ch,028h,017h,003h,025h,007h,07eh,028h,042h,003h,082h,027h,0deh,013h	; 27e9  ..|(..%.~(B..'..
	defb 0dch,025h,0cch,02ch,001h,001h,0c2h,031h,0cah,02fh,0cbh,032h,0c8h,034h,010h,001h	; 27f9  .%.,...1./.2.4..
	defb 0b4h,032h,001h,001h,00fh,001h,0b3h,034h,0c7h,011h,001h,021h,001h,001h,00fh,001h	; 2809  .2.....4...!....
	defb 0b1h,010h,002h,025h,00fh,004h,0b0h,00fh,008h,026h,00bh,003h,0b2h,005h,012h,02ah	; 2819  ...%.....&.....*
	defb 006h,005h,0c6h,033h,0cfh,036h,0d0h,036h,0d3h,037h,0d2h,037h,0d1h,039h,0d4h,037h	; 2829  ...3.6.6.7.7.9.7
	defb 0d5h,039h,0d4h,038h,0d7h,039h,0dah,037h,0dch,001h,001h,032h,0ddh,001h,001h,001h	; 2839  .9.8.9.7...2....
	defb 001h,02eh,0f2h,01ch,000h,000h,000h,000h,000h,000h,078h,003h,024h,003h,014h,007h	; 2849  ..........x.$...
	defb 00fh,002h,002h,009h,002h,002h,001h,004h,003h,013h,0f7h,004h,006h,02dh,010h,002h	; 2859  .............-..
	defb 067h,007h,016h,002h,049h,009h,005h,02eh,06eh,011h,05ah,040h,057h,005h,013h,00fh	; 2869  g...I...n.Z@W...
	defb 053h,004h,001h,040h,012h,003h,03fh,010h,009h,00eh,053h,049h,013h,003h,03eh,015h	; 2879  S..@..?...SI..>.
	defb 006h,00eh,052h,049h,015h,004h,03bh,017h,005h,00dh,053h,04dh,015h,003h,03ah,018h	; 2889  ..RI..;...SM..:.
	defb 006h,00ah,03dh,003h,014h,04eh,016h,005h,018h,002h,01ch,00eh,010h,009h,03fh,003h	; 2899  ..=..N........?.
	defb 014h,013h,002h,038h,016h,005h,017h,004h,011h,006h,002h,00eh,010h,009h,052h,001h	; 28a9  ...8..........R.
	defb 009h,00ah,001h,006h,006h,031h,015h,006h,017h,004h,010h,005h,001h,012h,00bh,00dh	; 28b9  .....1..........
	defb 050h,00bh,00fh,00bh,004h,007h,005h,024h,013h,006h,017h,003h,010h,005h,005h,00fh	; 28c9  P......$........
	defb 00ch,00ch,04fh,00ch,010h,00ah,008h,005h,006h,025h,011h,006h,017h,004h,00fh,004h	; 28d9  ..O......%......
	defb 006h,010h,00dh,00ah,04fh,00ch,012h,007h,009h,005h,006h,026h,012h,006h,017h,004h	; 28e9  ....O......&....
	defb 00fh,003h,005h,011h,00ah,00fh,038h,001h,015h,00ch,010h,009h,00eh,002h,001h,029h	; 28f9  ......8........)
	defb 012h,006h,017h,004h,010h,003h,001h,014h,009h,00fh,03eh,003h,00dh,009h,016h,002h	; 2909  ..........>.....
	defb 01ah,029h,012h,006h,017h,004h,010h,01ah,009h,00fh,03ch,001h,012h,008h,016h,005h	; 2919  .)........<.....
	defb 013h,02fh,013h,006h,017h,005h,00eh,01ah,009h,010h,050h,004h,008h,002h,018h,004h	; 2929  ./........P.....
	defb 00dh,00ah,004h,01fh,013h,007h,016h,005h,00eh,01bh,009h,00fh,050h,008h,017h,003h	; 2939  ............P...
	defb 017h,00bh,005h,01dh,014h,007h,016h,006h,00dh,01ah,00ah,00eh,012h,001h,03dh,008h	; 2949  ..............=.
	defb 016h,005h,014h,00ch,008h,01dh,013h,007h,015h,006h,00eh,019h,00bh,00ch,013h,003h	; 2959  ................
	defb 01eh,003h,019h,008h,016h,003h,017h,00ch,007h,01fh,014h,007h,015h,006h,00dh,00eh	; 2969  ................
	defb 007h,003h,00ah,008h,017h,004h,01dh,003h,01ch,004h,031h,00fh,006h,021h,013h,007h	; 2979  ..........1..!..
	defb 015h,006h,00dh,00fh,006h,004h,00ah,006h,018h,005h,01eh,001h,056h,00fh,006h,022h	; 2989  ............V.."
	defb 015h,006h,016h,006h,00bh,00fh,007h,005h,00ah,004h,019h,004h,01ch,005h,019h,001h	; 2999  ................
	defb 03ch,00bh,006h,024h,016h,006h,016h,006h,00bh,00fh,007h,004h,00bh,003h,01ah,004h	; 29a9  <..$............
	defb 017h,008h,04dh,007h,009h,009h,002h,028h,015h,007h,016h,006h,00bh,00fh,007h,004h	; 29b9  ..M....(........
	defb 00ah,004h,019h,006h,013h,006h,052h,004h,00bh,00eh,002h,024h,018h,007h,015h,007h	; 29c9  ......R....$....
	defb 00ah,00eh,009h,003h,00bh,003h,01ah,005h,013h,008h,013h,001h,01fh,005h,014h,009h	; 29d9  ................
	defb 00ah,00bh,003h,025h,017h,006h,015h,008h,00ah,00eh,00bh,001h,00bh,003h,019h,006h	; 29e9  ...%............
	defb 014h,009h,04eh,007h,00fh,00dh,003h,021h,019h,007h,014h,008h,00bh,00ch,00ch,001h	; 29f9  ..N....!........
	defb 00ch,001h,01ah,007h,013h,009h,010h,001h,021h,004h,014h,009h,00ch,00dh,005h,021h	; 2a09  ........!......!
	defb 018h,007h,015h,007h,00ah,00dh,00ch,001h,00bh,003h,019h,006h,014h,008h,011h,005h	; 2a19  ................
	defb 01bh,003h,016h,008h,00eh,00dh,00ah,01dh,00bh,002h,00bh,007h,015h,006h,00bh,00bh	; 2a29  ................
	defb 00dh,002h,00ch,001h,01ah,006h,012h,009h,012h,003h,023h,003h,012h,009h,00dh,00bh	; 2a39  ..........#.....
	defb 009h,006h,002h,00dh,001h,007h,009h,003h,00bh,006h,016h,006h,00bh,00ch,00ch,003h	; 2a49  ................
	defb 009h,002h,01bh,005h,013h,007h,013h,004h,038h,007h,010h,00ch,00bh,026h,013h,007h	; 2a59  ........8....&..
	defb 016h,005h,00bh,00ah,00fh,002h,00bh,001h,01ah,006h,012h,007h,012h,005h,039h,007h	; 2a69  ..............9.
	defb 00fh,00ch,00bh,01bh,002h,00bh,002h,002h,00bh,007h,015h,006h,00ch,00ah,00eh,002h	; 2a79  ................
	defb 029h,005h,013h,006h,013h,004h,039h,006h,00fh,00dh,00bh,017h,001h,00eh,005h,002h	; 2a89  ).....9.........
	defb 00bh,007h,015h,006h,00ch,00ah,00eh,002h,01ah,001h,00ch,004h,014h,005h,014h,004h	; 2a99  ................
	defb 039h,006h,011h,00ah,00dh,02ah,006h,001h,00bh,007h,014h,007h,00ch,00ah,00fh,001h	; 2aa9  9....*..........
	defb 019h,002h,00bh,005h,015h,006h,010h,005h,03ch,003h,012h,009h,00dh,009h,003h,01ch	; 2ab9  ........<.......
	defb 006h,003h,00ah,008h,00bh,001h,006h,006h,00ch,009h,00fh,003h,018h,003h,00ah,005h	; 2ac9  ................
	defb 017h,003h,010h,006h,053h,008h,00eh,008h,005h,01ch,001h,008h,00ah,007h,016h,005h	; 2ad9  ....S...........
	defb 00ch,008h,011h,002h,017h,004h,00ah,005h,019h,002h,00fh,004h,057h,001h,012h,008h	; 2ae9  ............W...
	defb 005h,009h,001h,014h,006h,001h,00ah,007h,00ah,003h,007h,004h,00ch,006h,013h,003h	; 2af9  ................
	defb 016h,004h,00bh,003h,02ch,004h,06fh,004h,008h,01eh,001h,008h,00ah,007h,00bh,002h	; 2b09  ....,.o.........
	defb 007h,004h,00ch,006h,015h,001h,016h,004h,00bh,002h,019h,004h,00ch,005h,070h,005h	; 2b19  ..............p.
	defb 007h,029h,00ah,007h,00ah,002h,008h,004h,00bh,006h,02eh,004h,00ch,001h,0b1h,008h	; 2b29  .)..............
	defb 004h,015h,004h,004h,008h,006h,00ah,003h,008h,004h,00bh,005h,071h,001h,083h,008h	; 2b39  ............q...
	defb 002h,016h,001h,006h,009h,006h,00ah,003h,008h,004h,00bh,004h,05ah,003h,09ah,009h	; 2b49  ............Z...
	defb 001h,01fh,00ah,005h,00bh,001h,00ah,002h,00dh,002h,05bh,001h,0a6h,017h,001h,00bh	; 2b59  ..........[.....
	defb 008h,005h,00ch,001h,00bh,001h,000h,016h,024h,007h,003h,000h,03bh,021h,000h,043h	; 2b69  ........$...;!.C
	defb 024h,000h,043h,029h,000h,03fh,001h,001h,021h,000h,046h,026h,000h,047h,029h,000h	; 2b79  $.C).?..!.F&.G).
	defb 043h,02dh,000h,040h,028h,000h,044h,001h,001h,028h,000h,044h,025h,000h,048h,028h	; 2b89  C-.@(.D..(.D%.H(
	defb 000h,044h,02dh,000h,047h,02ah,000h,043h,001h,001h,02ah,001h,001h,000h,047h,001h	; 2b99  .D-.G*.C..*...G.
	defb 001h,001h,001h,021h,000h,054h,025h,000h,000h	; 2ba9  ...!.T%..

; ----------------------------------------------------------------------
; DATOS voz_1: Grabacion 1
;   0x2bb2..0x321d  (1643 bytes)
DATA_voz_1:
	defb 00ch,010h,00bh,00ch,00dh,00eh,00dh,011h,008h,011h,00bh,010h,00ah,016h,004h,005h	; 2bb2  ................
	defb 001h,010h,003h,00fh,001h,005h,004h,018h,004h,01bh,001h,011h,001h,003h,002h,011h	; 2bc2  ................
	defb 002h,059h,003h,006h,001h,04ah,002h,002h,003h,00eh,002h,001h,005h,00fh,002h,004h	; 2bd2  .Y...J..........
	defb 001h,013h,001h,008h,001h,083h,001h,046h,004h,03dh,001h,017h,005h,018h,001h,01eh	; 2be2  .......F.=......
	defb 006h,017h,004h,017h,002h,01dh,004h,011h,001h,022h,001h,076h,006h,010h,008h,015h	; 2bf2  .........".v....
	defb 001h,018h,001h,01ah,007h,00fh,00ch,00eh,00ah,011h,004h,008h,001h,00ah,011h,00bh	; 2c02  ................
	defb 008h,011h,00fh,00ah,00ch,00fh,006h,011h,005h,007h,004h,006h,004h,003h,002h,006h	; 2c12  ................
	defb 004h,00bh,009h,00dh,002h,005h,003h,0b3h,002h,079h,004h,012h,009h,009h,00dh,004h	; 2c22  .........y......
	defb 002h,004h,010h,003h,018h,001h,07eh,007h,00eh,00ch,00ah,011h,007h,001h,002h,008h	; 2c32  ......~.........
	defb 002h,00bh,006h,013h,005h,01dh,001h,070h,001h,042h,002h,019h,001h,01dh,003h,01ah	; 2c42  .......p.B......
	defb 002h,01bh,003h,022h,003h,02ah,002h,00fh,002h,03bh,009h,011h,009h,00dh,00fh,007h	; 2c52  ...".*...;......
	defb 011h,001h,005h,004h,005h,002h,010h,00eh,00ch,016h,001h,009h,001h,006h,002h,016h	; 2c62  ................
	defb 002h,00dh,00ah,00dh,009h,00ch,003h,010h,005h,00dh,006h,004h,001h,008h,004h,013h	; 2c72  ................
	defb 005h,012h,002h,02ah,003h,017h,002h,020h,008h,00ah,00fh,00ch,008h,002h,007h,002h	; 2c82  ...*... ........
	defb 02fh,003h,006h,006h,007h,007h,004h,01ch,002h,03fh,002h,011h,00ch,009h,005h,004h	; 2c92  /........?......
	defb 004h,003h,005h,005h,001h,006h,00fh,003h,013h,01dh,005h,076h,009h,010h,00fh,005h	; 2ca2  ...........v....
	defb 006h,002h,016h,005h,00dh,041h,005h,006h,002h,013h,003h,018h,006h,01dh,00eh,003h	; 2cb2  .....A..........
	defb 001h,005h,02dh,014h,001h,017h,004h,03ch,002h,014h,009h,003h,002h,00ch,044h,02fh	; 2cc2  ..-....<......D/
	defb 004h,003h,00ch,02ch,00dh,006h,003h,007h,00ch,001h,03dh,02ah,003h,002h,001h,05fh	; 2cd2  ...,......=*..._
	defb 007h,005h,005h,001h,032h,02ah,003h,004h,007h,039h,002h,026h,014h,001h,032h,028h	; 2ce2  ....2*...9.&..2(
	defb 00dh,00ah,004h,058h,017h,001h,02eh,01dh,001h,00ch,012h,02ch,001h,007h,005h,022h	; 2cf2  ...X.......,..."
	defb 01ah,009h,024h,017h,00bh,00ah,011h,033h,00dh,01eh,01bh,011h,01ch,015h,00eh,00ah	; 2d02  ..$....3........
	defb 010h,02dh,017h,01ah,020h,00ch,01eh,014h,00fh,00dh,010h,01eh,01eh,01fh,01fh,00ch	; 2d12  .-.. ...........
	defb 01eh,012h,010h,00dh,00fh,01eh,010h,00bh,007h,01ah,01fh,010h,01ah,013h,00fh,00eh	; 2d22  ................
	defb 00eh,020h,010h,00ah,007h,01bh,020h,00ch,01bh,013h,010h,00dh,00eh,01fh,011h,00bh	; 2d32  . .... .........
	defb 008h,019h,022h,00ah,01bh,013h,010h,00dh,00fh,01eh,010h,00ch,009h,018h,024h,00bh	; 2d42  .."...........$.
	defb 016h,013h,011h,00ch,00fh,01fh,010h,00dh,009h,018h,025h,004h,01ah,013h,011h,00ch	; 2d52  ..........%.....
	defb 00fh,020h,010h,00dh,008h,01ah,042h,014h,011h,00bh,00eh,021h,011h,00dh,006h,01bh	; 2d62  . ....B....!....
	defb 03fh,014h,011h,00bh,00fh,022h,011h,00ch,005h,01dh,039h,017h,011h,00ah,00fh,023h	; 2d72  ?...."....9....#
	defb 012h,008h,007h,026h,02bh,019h,011h,008h,011h,025h,013h,003h,00bh,026h,027h,019h	; 2d82  ...&+....%...&'.
	defb 00fh,00ah,012h,026h,022h,027h,024h,01ah,00ch,00ch,013h,029h,020h,02ah,021h,01ah	; 2d92  ...&"'$....) *!.
	defb 00bh,00dh,014h,02dh,01dh,02ch,01fh,01ch,007h,010h,015h,032h,019h,02bh,01eh,037h	; 2da2  ...-.,.....2.+.7
	defb 014h,034h,019h,02bh,01ch,038h,015h,036h,017h,02dh,01bh,01bh,005h,017h,014h,038h	; 2db2  .4.+.8.6.-.....8
	defb 017h,02dh,01ah,01ah,007h,017h,014h,03bh,014h,013h,003h,016h,019h,01ah,00ah,015h	; 2dc2  .-.....;........
	defb 014h,03ch,013h,013h,006h,014h,019h,019h,00bh,016h,014h,03dh,012h,017h,004h,011h	; 2dd2  .<.........=....
	defb 01ah,01bh,009h,017h,014h,03eh,013h,02ah,01dh,01ch,008h,016h,015h,03fh,014h,024h	; 2de2  .....>.*.....?.$
	defb 020h,01dh,007h,017h,015h,040h,015h,01eh,024h,01eh,007h,016h,016h,043h,013h,01dh	; 2df2   ....@..$....C..
	defb 025h,01eh,006h,018h,016h,046h,010h,01ch,027h,01eh,006h,018h,016h,048h,00fh,01bh	; 2e02  %....F..'....H..
	defb 027h,020h,004h,01ah,016h,048h,010h,01ah,028h,01fh,004h,01ah,016h,049h,011h,018h	; 2e12  ' ...H..(....I..
	defb 02bh,01fh,003h,01ah,017h,049h,011h,017h,029h,020h,004h,019h,017h,04bh,010h,017h	; 2e22  +....I..) ...K..
	defb 029h,020h,003h,01bh,017h,04ch,010h,014h,02ch,020h,002h,01bh,017h,04bh,00fh,018h	; 2e32  ) ...L.., ...K..
	defb 02eh,01fh,001h,01ah,018h,04ch,009h,01ch,031h,01dh,005h,018h,017h,04ch,00ah,01ch	; 2e42  .....L..1....L..
	defb 035h,01ch,005h,018h,018h,04ch,009h,01dh,01bh,004h,017h,019h,007h,018h,018h,04ch	; 2e52  5....L.........L
	defb 008h,01dh,03bh,018h,008h,018h,015h,072h,00fh,007h,029h,017h,009h,018h,012h,010h	; 2e62  ..;....r..).....
	defb 00eh,050h,003h,017h,02dh,017h,007h,018h,010h,00fh,010h,06bh,033h,017h,006h,019h	; 2e72  .P..-......k3...
	defb 00fh,00eh,012h,047h,004h,01bh,037h,017h,006h,018h,00fh,00fh,013h,042h,008h,018h	; 2e82  ...G..7......B..
	defb 011h,005h,022h,017h,008h,017h,00eh,00eh,013h,041h,009h,015h,011h,00ch,022h,016h	; 2e92  .."......A....".
	defb 008h,017h,00ch,00fh,013h,041h,009h,012h,00fh,011h,028h,015h,007h,016h,00bh,00fh	; 2ea2  .....A....(.....
	defb 011h,045h,007h,013h,00dh,011h,015h,001h,015h,013h,008h,016h,00bh,00eh,010h,00fh	; 2eb2  .E..............
	defb 005h,030h,006h,014h,00bh,012h,019h,001h,014h,013h,009h,014h,00ch,00fh,00fh,00eh	; 2ec2  .0..............
	defb 008h,02fh,003h,015h,00ah,010h,037h,012h,009h,014h,00ch,00eh,010h,00eh,009h,030h	; 2ed2  ./....7........0
	defb 001h,014h,00ah,00fh,00ch,008h,025h,012h,009h,013h,00bh,00fh,00eh,00eh,00ch,013h	; 2ee2  ......%.........
	defb 003h,030h,006h,010h,008h,00dh,012h,003h,011h,012h,009h,013h,009h,010h,00eh,00dh	; 2ef2  .0..............
	defb 00eh,014h,002h,05ah,030h,012h,008h,014h,008h,010h,00eh,00dh,00fh,056h,002h,016h	; 2f02  ...Z0........V..
	defb 00ah,005h,023h,013h,008h,013h,008h,010h,00dh,00ch,00fh,053h,008h,010h,00dh,009h	; 2f12  ..#........S....
	defb 025h,011h,008h,014h,007h,00fh,00dh,00ch,00eh,053h,008h,010h,00eh,00ah,012h,002h	; 2f22  %........S......
	defb 011h,012h,007h,016h,005h,00fh,00dh,00ch,00fh,038h,001h,016h,008h,010h,00bh,00eh	; 2f32  .........8......
	defb 011h,007h,00fh,012h,007h,017h,004h,00fh,00ch,00ch,011h,053h,007h,010h,00dh,00ch	; 2f42  ...........S....
	defb 012h,005h,010h,013h,006h,019h,001h,011h,00ah,00eh,013h,016h,005h,031h,003h,016h	; 2f52  .............1..
	defb 00ch,00eh,011h,008h,00fh,012h,007h,018h,003h,010h,00ah,012h,00eh,015h,004h,019h	; 2f62  ................
	defb 002h,018h,004h,016h,008h,012h,012h,007h,00fh,013h,007h,017h,003h,010h,00ah,011h	; 2f72  ................
	defb 00eh,019h,005h,017h,003h,015h,005h,013h,00ah,010h,013h,008h,00fh,015h,008h,016h	; 2f82  ................
	defb 004h,00fh,00bh,010h,00eh,01ch,003h,030h,005h,013h,00ah,00eh,01ah,004h,013h,013h	; 2f92  .......0........
	defb 008h,016h,003h,00fh,00bh,00fh,00fh,070h,007h,013h,02fh,014h,008h,016h,003h,010h	; 2fa2  .......p../.....
	defb 00ah,012h,00eh,053h,003h,015h,008h,011h,00eh,006h,01eh,013h,008h,014h,005h,00fh	; 2fb2  ...S............
	defb 00bh,013h,00ch,015h,005h,050h,005h,014h,009h,009h,026h,012h,008h,015h,005h,00fh	; 2fc2  .....P....&.....
	defb 00ah,014h,00ch,016h,005h,06eh,006h,00bh,010h,002h,014h,010h,008h,014h,006h,00eh	; 2fd2  .....n..........
	defb 00ah,014h,00eh,015h,006h,06fh,004h,00bh,011h,005h,011h,011h,008h,015h,005h,00fh	; 2fe2  .....o..........
	defb 00ah,014h,00eh,015h,006h,013h,002h,017h,005h,017h,005h,019h,005h,010h,00fh,008h	; 2ff2  ................
	defb 012h,010h,008h,014h,007h,00fh,00ah,013h,012h,010h,007h,015h,004h,015h,005h,01ah	; 3002  ................
	defb 004h,017h,007h,00eh,00fh,008h,013h,010h,008h,015h,006h,011h,009h,013h,013h,010h	; 3012  ................
	defb 005h,05ah,003h,015h,005h,00fh,00fh,007h,015h,010h,008h,014h,007h,00fh,00ah,012h	; 3022  .Z..............
	defb 015h,010h,005h,032h,006h,03bh,001h,013h,00eh,008h,017h,010h,008h,014h,007h,00fh	; 3032  ...2.;..........
	defb 00bh,011h,016h,011h,002h,01bh,002h,015h,008h,052h,00fh,006h,019h,00fh,008h,015h	; 3042  .........R......
	defb 006h,010h,00bh,010h,017h,030h,001h,016h,008h,03fh,003h,00fh,010h,005h,01ah,010h	; 3052  .....0...?......
	defb 008h,014h,007h,00eh,00eh,006h,014h,001h,008h,032h,003h,014h,00dh,03dh,001h,00eh	; 3062  .........2...=..
	defb 012h,003h,01ch,012h,007h,015h,007h,00dh,010h,001h,016h,005h,005h,032h,007h,00eh	; 3072  .............2..
	defb 012h,03ch,004h,00dh,013h,001h,01bh,017h,006h,015h,008h,00ch,01bh,003h,006h,041h	; 3082  .<.............A
	defb 00dh,00ah,00fh,03eh,00ah,008h,015h,002h,016h,01bh,005h,016h,009h,00bh,017h,050h	; 3092  ...>...........P
	defb 012h,008h,008h,043h,00fh,006h,014h,007h,011h,01eh,005h,016h,00ah,00ch,00fh,042h	; 30a2  ...C...........B
	defb 004h,00fh,010h,03fh,001h,013h,00fh,007h,013h,009h,00fh,020h,005h,016h,009h,00eh	; 30b2  ...?....... ....
	defb 00dh,041h,009h,00dh,00eh,03fh,005h,011h,00fh,008h,010h,00ah,00dh,023h,005h,016h	; 30c2  .A...?.......#..
	defb 009h,00eh,00bh,045h,008h,00dh,00ch,041h,008h,011h,00dh,00ah,001h,017h,00fh,021h	; 30d2  ...E...A.......!
	defb 006h,016h,009h,00eh,00ah,046h,009h,007h,005h,003h,004h,046h,00eh,00dh,00ah,023h	; 30e2  .....F.....F...#
	defb 017h,01ch,005h,017h,009h,00dh,00bh,046h,019h,04eh,00fh,00ch,007h,027h,01bh,019h	; 30f2  .......F.N...'..
	defb 004h,017h,009h,005h,005h,002h,009h,047h,019h,050h,010h,03bh,01bh,019h,004h,017h	; 3102  .......G.P.;....
	defb 022h,047h,01bh,04fh,00fh,028h,008h,00ah,01ch,018h,005h,017h,021h,034h,006h,00ah	; 3112  "G.O.(......!4..
	defb 01dh,086h,00eh,007h,01dh,017h,005h,017h,020h,034h,00bh,004h,017h,047h,004h,041h	; 3122  ........ 4...G.A
	defb 010h,007h,01ch,018h,005h,016h,021h,034h,01eh,097h,011h,007h,01ah,01bh,004h,017h	; 3132  ......!4........
	defb 020h,035h,01ch,099h,012h,006h,01ch,019h,004h,018h,01fh,036h,01bh,046h,006h,038h	; 3142   5.........6.F.8
	defb 006h,006h,012h,00dh,01ch,018h,004h,018h,01fh,036h,01bh,045h,009h,037h,00bh,001h	; 3152  .........6.E.7..
	defb 013h,00bh,01dh,01ah,003h,018h,01eh,038h,01ah,045h,009h,037h,00ah,002h,00fh,00fh	; 3162  .......8.E.7....
	defb 01eh,019h,003h,018h,020h,036h,01bh,043h,00bh,037h,008h,004h,00dh,013h,01ah,01dh	; 3172  .... 6.C.7......
	defb 002h,018h,01eh,038h,01bh,044h,009h,036h,008h,007h,00dh,010h,01ch,01bh,001h,019h	; 3182  ...8.D.6........
	defb 020h,036h,01ch,042h,00ah,036h,009h,007h,00bh,012h,01ch,01ch,001h,019h,021h,034h	; 3192   6.B.6........!4
	defb 01dh,043h,00ah,036h,007h,00ah,00bh,011h,01ch,038h,018h,005h,001h,035h,01dh,084h	; 31a2  .C.6.....8...5..
	defb 009h,00ch,00ch,00bh,01ch,038h,018h,03eh,01bh,043h,004h,03fh,009h,008h,001h,007h	; 31b2  .....8.>.C.?....
	defb 006h,00bh,019h,028h,002h,00eh,017h,03fh,017h,045h,006h,040h,009h,012h,008h,00ah	; 31c2  ...(...?.E.@....
	defb 019h,028h,001h,00fh,016h,040h,016h,042h,009h,041h,00ah,012h,008h,009h,018h,02ah	; 31d2  .(...@.B.A.....*
	defb 001h,00eh,017h,040h,015h,044h,007h,043h,009h,012h,009h,008h,018h,02ah,002h,00eh	; 31e2  ...@.D.C.....*..
	defb 016h,042h,014h,045h,005h,045h,008h,013h,00bh,006h,01ah,03ch,016h,042h,013h,093h	; 31f2  .B.E.E.....<.B..
	defb 004h,015h,00ch,005h,01bh,03ch,017h,041h,013h,0afh,00eh,002h,01dh,03ch,017h,042h	; 3202  .....<.A.....<.B
	defb 011h,0b2h,02eh,03eh,017h,042h,00fh,0b3h,030h,03fh,017h	; 3212  ...>.B..0?.

; ----------------------------------------------------------------------
; DATOS voz_5: Grabacion 5
;   0x321d..0x37ab  (1422 bytes)
DATA_voz_5:
	defb 01bh,029h,000h,01ch,001h,001h,029h,000h,016h,02fh,000h,014h,02fh,000h,00ch,033h	; 321d  .)....)../../..3
	defb 000h,001h,03ah,0f2h,042h,05dh,011h,07ch,041h,055h,01ch,007h,00eh,055h,049h,049h	; 322d  ..:.B].|AU...UII
	defb 02ah,001h,00fh,04fh,04ch,043h,029h,001h,011h,04ah,019h,012h,02ah,040h,016h,007h	; 323d  *..OLC)..J..*@..
	defb 017h,04ch,014h,018h,036h,03bh,019h,001h,015h,034h,001h,017h,013h,01ah,034h,039h	; 324d  .L..6;...4....49
	defb 018h,005h,011h,034h,004h,013h,012h,028h,02ah,037h,015h,009h,011h,032h,008h,00dh	; 325d  ...4...(*7...2..
	defb 013h,02ch,028h,035h,014h,006h,014h,033h,009h,007h,016h,02ch,02ah,033h,013h,006h	; 326d  .,(5...3...,*3..
	defb 014h,034h,009h,004h,017h,02ch,02bh,032h,013h,004h,014h,038h,020h,02fh,02ch,031h	; 327d  .4...,+2...8 /,1
	defb 029h,02fh,001h,00bh,01ch,031h,02dh,030h,027h,02dh,008h,008h,01ah,033h,02dh,013h	; 328d  )/...1-0'-...3-.
	defb 004h,016h,025h,02dh,00ah,007h,017h,035h,02dh,013h,005h,014h,024h,02eh,00bh,005h	; 329d  ..%-...5-...$...
	defb 017h,036h,02eh,013h,006h,012h,023h,02eh,00dh,004h,013h,039h,02eh,015h,006h,011h	; 32ad  .6....#....9....
	defb 022h,02eh,00eh,003h,012h,038h,031h,015h,007h,00fh,021h,02eh,026h,033h,036h,016h	; 32bd  "....81...!.&36.
	defb 007h,00eh,020h,02eh,026h,030h,03ah,016h,008h,00dh,01fh,02eh,011h,004h,00fh,033h	; 32cd  .. .&0:........3
	defb 037h,016h,009h,00dh,015h,001h,006h,02dh,011h,006h,00eh,031h,03ah,015h,009h,00dh	; 32dd  7......-...1:...
	defb 013h,004h,005h,02ch,010h,007h,00fh,033h,02dh,002h,008h,014h,009h,00eh,012h,006h	; 32ed  ...,...3-.......
	defb 003h,02ch,010h,007h,00eh,032h,02dh,004h,008h,014h,009h,00dh,013h,005h,004h,02bh	; 32fd  .,...2-........+
	defb 00fh,008h,00eh,034h,02bh,004h,009h,014h,009h,00dh,013h,006h,002h,02ch,00eh,008h	; 330d  ...4+........,..
	defb 00fh,034h,03ch,013h,009h,00eh,011h,007h,003h,02bh,00eh,008h,00eh,035h,02bh,004h	; 331d  .4<......+...5+.
	defb 00bh,013h,009h,00eh,011h,007h,003h,02bh,00eh,009h,00dh,035h,02ch,005h,00ah,014h	; 332d  .......+...5,...
	defb 009h,00dh,012h,007h,003h,02ah,00eh,009h,00ch,037h,03eh,012h,00ah,00eh,010h,008h	; 333d  .....*...7>.....
	defb 003h,010h,002h,016h,00dh,00ah,00ch,037h,03eh,013h,009h,00eh,010h,008h,003h,011h	; 334d  .......7>.......
	defb 001h,016h,00dh,00ah,00dh,036h,03fh,014h,009h,00eh,010h,009h,002h,029h,00eh,00ah	; 335d  .....6?......)..
	defb 00eh,025h,003h,00bh,012h,004h,029h,012h,00ah,00eh,00fh,00ah,001h,029h,00eh,00bh	; 336d  .%....)......)..
	defb 00eh,035h,042h,013h,009h,00eh,010h,00ah,001h,029h,00ch,00ch,00dh,029h,001h,009h	; 337d  .5B......)...)..
	defb 043h,013h,009h,00eh,010h,00ah,001h,029h,00ch,00ch,00fh,034h,044h,012h,009h,00eh	; 338d  C......)...4D...
	defb 010h,036h,00ch,00ch,00fh,035h,044h,012h,00ah,00dh,010h,035h,00ch,00ch,010h,036h	; 339d  .6...5D....5...6
	defb 009h,001h,038h,012h,009h,00fh,00eh,036h,00bh,00dh,011h,035h,009h,001h,038h,013h	; 33ad  ..8....6...5..8.
	defb 009h,00eh,00fh,035h,00ah,00eh,012h,02dh,001h,004h,008h,006h,036h,012h,00ah,00eh	; 33bd  ...5...-....6...
	defb 00eh,00ch,002h,025h,00ah,00eh,013h,02ch,004h,003h,005h,008h,035h,014h,009h,00eh	; 33cd  ...%...,....5...
	defb 00fh,00dh,00bh,01bh,009h,00fh,013h,02fh,008h,00ah,037h,014h,009h,00dh,00fh,00ch	; 33dd  ......./..7.....
	defb 00ch,01bh,008h,010h,011h,00fh,003h,01bh,002h,013h,037h,015h,009h,00dh,00fh,00ch	; 33ed  ..........7.....
	defb 00ch,01bh,007h,011h,012h,00dh,005h,01ah,005h,011h,038h,014h,009h,00dh,00fh,00bh	; 33fd  ..........8.....
	defb 00dh,01bh,007h,011h,00fh,00eh,008h,01ah,001h,014h,039h,015h,008h,00eh,00eh,00bh	; 340d  ..........9.....
	defb 00dh,01ch,006h,011h,00eh,00dh,00ah,031h,03ch,013h,009h,00dh,00eh,00bh,00dh,01bh	; 341d  .......1<.......
	defb 006h,012h,00dh,00bh,00dh,033h,03eh,012h,008h,00eh,00dh,00bh,00eh,01bh,005h,013h	; 342d  .....3>.........
	defb 00bh,00ch,00fh,032h,00bh,005h,02dh,011h,008h,00eh,00eh,00bh,00eh,01ah,005h,013h	; 343d  ...2..-.........
	defb 00ah,00bh,011h,031h,009h,008h,02eh,011h,008h,00fh,00dh,00bh,00eh,019h,006h,013h	; 344d  ...1............
	defb 009h,00bh,012h,035h,003h,00bh,030h,011h,008h,00eh,00dh,00bh,00fh,018h,005h,015h	; 345d  ...5..0.........
	defb 007h,00dh,00fh,047h,030h,011h,008h,00fh,00ch,00ch,00eh,018h,006h,014h,006h,00eh	; 346d  ...G0...........
	defb 00eh,049h,032h,00fh,008h,00fh,00bh,00ch,00eh,008h,005h,009h,006h,02bh,00ah,00ch	; 347d  .I2..........+..
	defb 00ah,037h,033h,00ch,008h,00fh,00ah,00dh,00ch,008h,007h,008h,007h,02ch,005h,00bh	; 348d  .73..........,..
	defb 006h,045h,030h,00ch,009h,00fh,009h,00fh,00bh,008h,005h,008h,009h,02ch,006h,015h	; 349d  .E0..........,..
	defb 007h,038h,00dh,005h,01dh,00ch,009h,00eh,00ah,00fh,00ah,00ah,006h,005h,009h,02dh	; 34ad  .8.............-
	defb 006h,014h,008h,049h,026h,00bh,008h,00dh,009h,010h,00ah,00ah,007h,007h,007h,016h	; 34bd  ...I&...........
	defb 001h,014h,005h,015h,007h,047h,02bh,00ch,008h,00dh,009h,011h,009h,00bh,004h,007h	; 34cd  .....G+.........
	defb 009h,014h,004h,012h,006h,014h,007h,017h,003h,016h,003h,010h,00ch,007h,019h,00dh	; 34dd  ................
	defb 008h,00dh,009h,011h,009h,00dh,004h,005h,008h,00dh,003h,005h,001h,011h,007h,012h	; 34ed  ................
	defb 008h,049h,00bh,009h,01ch,00ch,008h,00ch,00ah,010h,009h,00dh,006h,005h,006h,00ch	; 34fd  .I..............
	defb 009h,013h,007h,014h,005h,032h,002h,015h,00ah,00ah,023h,00ah,008h,00bh,008h,013h	; 350d  .....2....#.....
	defb 007h,00eh,006h,00bh,001h,00ch,008h,013h,007h,07dh,027h,00ah,009h,00bh,007h,013h	; 351d  .........}'.....
	defb 007h,00fh,005h,01ah,009h,012h,007h,07ch,02ah,00bh,009h,00bh,007h,013h,007h,00fh	; 352d  .......|*.......
	defb 006h,018h,008h,012h,008h,00fh,006h,016h,001h,04ah,00ah,008h,01dh,00ah,009h,00bh	; 353d  .........J......
	defb 009h,011h,008h,00eh,007h,016h,007h,016h,007h,00dh,007h,015h,003h,048h,007h,00bh	; 354d  .............H..
	defb 021h,009h,009h,00bh,008h,012h,007h,00fh,006h,016h,007h,017h,004h,010h,007h,012h	; 355d  !...............
	defb 003h,060h,00ch,002h,013h,00ah,009h,00ah,008h,013h,006h,010h,006h,017h,004h,02eh	; 356d  .`..............
	defb 007h,077h,00dh,002h,014h,00ah,00ah,00ah,008h,012h,007h,00fh,006h,018h,003h,00eh	; 357d  .w..............
	defb 002h,01dh,006h,010h,002h,017h,001h,04ch,009h,005h,015h,00ah,00bh,00ah,008h,012h	; 358d  .......L........
	defb 006h,010h,006h,019h,001h,00eh,005h,018h,007h,00eh,006h,014h,004h,04eh,003h,007h	; 359d  .............N..
	defb 017h,00ah,00bh,00ah,008h,012h,007h,010h,005h,02ah,006h,016h,008h,00eh,006h,014h	; 35ad  .........*......
	defb 005h,059h,01ah,00ch,00ah,00ah,008h,012h,006h,011h,004h,012h,001h,016h,005h,015h	; 35bd  .Y..............
	defb 006h,011h,007h,013h,005h,042h,001h,012h,00eh,003h,015h,004h,009h,00ah,007h,013h	; 35cd  .....B..........
	defb 005h,043h,004h,031h,006h,014h,003h,041h,003h,011h,00ah,008h,017h,005h,00ah,009h	; 35dd  .C.1...A........
	defb 007h,014h,004h,044h,002h,031h,006h,014h,003h,011h,001h,045h,008h,007h,01dh,003h	; 35ed  ...D.1.....E....
	defb 009h,00ah,007h,014h,004h,044h,001h,032h,006h,014h,004h,059h,008h,008h,01eh,004h	; 35fd  .....D.2...Y....
	defb 008h,00ah,006h,015h,004h,043h,002h,032h,006h,014h,004h,05ah,005h,004h,023h,005h	; 360d  .....C.2...Z..#.
	defb 009h,009h,006h,015h,004h,07eh,002h,017h,001h,05ch,003h,005h,025h,005h,008h,00ah	; 361d  .....~...\..%...
	defb 005h,017h,002h,000h,006h,024h,006h,007h,00bh,002h,000h,024h,025h,006h,007h,000h	; 362d  .....$.....$%...
	defb 039h,020h,005h,005h,000h,03bh,024h,003h,001h,000h,042h,028h,000h,044h,026h,000h	; 363d  9 ...;$...B(.D&.
	defb 048h,025h,000h,046h,028h,000h,049h,028h,000h,049h,029h,000h,047h,001h,001h,028h	; 364d  H%.F(.I(.I).G..(
	defb 000h,049h,02ch,000h,04ch,02bh,000h,04ch,02dh,000h,04ch,001h,001h,02bh,000h,04eh	; 365d  .I,.L+.L-.L..+.N
	defb 02eh,000h,054h,02ah,000h,055h,025h,001h,002h,000h,058h,02ah,000h,055h,001h,001h	; 366d  ..T*.U%...X*.U..
	defb 024h,000h,067h,001h,000h,000h,000h,000h,000h,000h,000h,03eh,005h,00fh,001h,000h	; 367d  $.g........>....
	defb 09bh,001h,03fh,001h,011h,003h,007h,002h,00fh,001h,00ah,002h,01fh,003h,00bh,002h	; 368d  ..?.............
	defb 00dh,001h,00eh,001h,048h,001h,056h,002h,008h,005h,009h,003h,007h,001h,005h,004h	; 369d  ....H.V.........
	defb 006h,002h,007h,003h,00ch,006h,00ah,005h,008h,004h,00ch,004h,008h,002h,028h,002h	; 36ad  ..............(.
	defb 007h,002h,007h,003h,00fh,002h,00dh,003h,00ah,004h,00ch,005h,009h,003h,015h,001h	; 36bd  ................
	defb 008h,004h,00ch,003h,00ch,002h,010h,001h,00ah,005h,00fh,002h,02bh,004h,00ch,004h	; 36cd  ............+...
	defb 00ah,004h,00ch,003h,00bh,001h,004h,001h,009h,005h,00fh,003h,007h,003h,032h,001h	; 36dd  ..............2.
	defb 008h,001h,00fh,004h,00eh,001h,010h,003h,00ch,004h,009h,003h,00dh,004h,00eh,004h	; 36ed  ................
	defb 006h,001h,006h,004h,006h,004h,00ch,005h,007h,001h,005h,003h,006h,004h,004h,004h	; 36fd  ................
	defb 007h,004h,011h,004h,007h,003h,005h,001h,007h,003h,007h,002h,00eh,004h,007h,005h	; 370d  ................
	defb 008h,004h,012h,004h,00eh,005h,009h,006h,00ah,006h,00ah,004h,00eh,005h,00dh,004h	; 371d  ................
	defb 009h,004h,00fh,001h,013h,005h,00ah,005h,00fh,002h,005h,002h,007h,005h,007h,004h	; 372d  ................
	defb 00eh,005h,008h,009h,008h,004h,00dh,004h,008h,003h,008h,003h,006h,005h,00ah,005h	; 373d  ................
	defb 00ch,001h,008h,001h,009h,001h,00eh,003h,008h,001h,00fh,004h,011h,001h,00dh,002h	; 374d  ................
	defb 008h,005h,008h,001h,007h,001h,005h,002h,007h,003h,006h,001h,024h,004h,012h,002h	; 375d  ............$...
	defb 007h,003h,00fh,003h,008h,001h,012h,003h,013h,005h,009h,006h,00ah,004h,00dh,004h	; 376d  ................
	defb 00dh,006h,008h,004h,006h,004h,00ch,005h,00eh,005h,008h,002h,005h,002h,008h,004h	; 377d  ................
	defb 00fh,004h,00fh,003h,00ah,005h,011h,001h,006h,003h,006h,004h,00fh,005h,00dh,006h	; 378d  ................
	defb 009h,004h,006h,004h,007h,004h,00eh,001h,00eh,002h,016h,003h,00bh,04bh	; 379d  .............K

; ----------------------------------------------------------------------
; DATOS relleno_voces: Sobras hasta 0x3800
;   0x37ab..0x3800  (85 bytes)
DATA_relleno_voces:
	defb 00eh,028h,016h,06ah,013h,029h,014h,07eh,014h,000h,000h,000h,000h,000h,000h,000h	; 37ab  .(.j.).~........
	defb 000h,000h,09eh,000h,0bah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,04ch,015h,00ah	; 37cb  .............L..
	defb 02eh,06ah,03fh,006h,048h,05bh,06eh,097h,079h,034h,00ch,0c4h,000h,000h,023h,000h	; 37db  .j?.H[n.y4....#.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37eb  ................
	defb 000h,000h,000h,000h,000h	; 37fb

; ----------------------------------------------------------------------
; DATOS cuadro_caza_dibujo: La foto del caza (0x4D35 y 0x7038)
;   0x3800..0x3c00  (1024 bytes)
DATA_cuadro_caza_dibujo:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,002h,010h,00eh,008h,020h,014h,020h,005h	; 3800  ............ . .
	defb 085h,046h,0a8h,019h,012h,030h,048h,045h,0a0h,038h,083h,081h,082h,010h,008h,000h	; 3810  .F...0HE.8......
	defb 000h,084h,034h,002h,004h,003h,04bh,004h,088h,068h,0ach,023h,020h,01ah,0b9h,018h	; 3820  ..4...K..h.# ...
	defb 044h,058h,051h,051h,000h,00ch,090h,000h,01fh,026h,09dh,0a0h,0a4h,0aah,024h,010h	; 3830  DXQQ.....&....$.
	defb 000h,0c0h,00dh,000h,038h,084h,040h,080h,008h,05fh,068h,081h,00ch,008h,010h,08ah	; 3840  ....8.@.._h.....
	defb 0a1h,056h,0a1h,044h,0f0h,004h,000h,040h,0a8h,0a0h,0d9h,01dh,005h,040h,000h,001h	; 3850  .V.D...@.....@..
	defb 0c1h,047h,03fh,082h,060h,021h,00ah,000h,034h,0b8h,040h,001h,008h,0cdh,0b2h,001h	; 3860  .G?.`!..4.@.....
	defb 030h,0d8h,050h,070h,088h,000h,008h,014h,003h,003h,003h,003h,003h,003h,003h,003h	; 3870  0.Pp............
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,001h,000h,000h,010h,008h,022h,000h	; 3880  ..............".
	defb 008h,048h,000h,080h,004h,080h,000h,000h,010h,028h,000h,002h,000h,001h,000h,000h	; 3890  .H.......(......
	defb 080h,000h,002h,000h,000h,01bh,000h,000h,014h,020h,004h,000h,000h,004h,020h,004h	; 38a0  ......... .... .
	defb 004h,085h,010h,080h,012h,008h,000h,000h,000h,000h,000h,088h,000h,044h,000h,000h	; 38b0  .............D..
	defb 000h,000h,080h,040h,002h,084h,000h,000h,000h,004h,002h,010h,020h,001h,014h,012h	; 38c0  ...@........ ...
	defb 000h,010h,00ah,094h,002h,020h,020h,020h,000h,053h,000h,000h,090h,003h,004h,000h	; 38d0  .....   .S......
	defb 000h,005h,000h,008h,000h,000h,0e8h,084h,024h,008h,000h,028h,000h,002h,082h,000h	; 38e0  ........$..(....
	defb 040h,000h,000h,080h,000h,040h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 38f0  @....@..........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c1h,0d7h,000h,000h,000h,000h,000h,000h,000h,000h	; 3900  ................
	defb 000h,002h,050h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 3910  ..P.............
	defb 008h,000h,000h,000h,000h,008h,00ch,000h,000h,042h,051h,000h,000h,003h,00ch,030h	; 3920  .........BQ....0
	defb 000h,080h,000h,000h,0fch,043h,022h,021h,000h,000h,000h,002h,008h,080h,060h,018h	; 3930  .....C"!......`.
	defb 000h,0a0h,07eh,060h,040h,0a8h,000h,000h,000h,000h,001h,002h,000h,020h,088h,000h	; 3940  ..~`@........ ..
	defb 000h,054h,000h,060h,000h,010h,080h,000h,000h,001h,022h,000h,080h,000h,020h,000h	; 3950  .T.`......"... .
	defb 000h,010h,000h,000h,000h,000h,084h,000h,000h,021h,000h,000h,040h,000h,000h,000h	; 3960  .........!..@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 3970  ................
	defb 0dfh,0dfh,0cfh,0cfh,0c7h,0cbh,0dbh,0d9h,080h,080h,0c0h,0e0h,0e0h,0f0h,0f0h,0fah	; 3980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,003h,00fh,01fh,03fh	; 3990  ....... .......?
	defb 000h,001h,01eh,0ffh,0ffh,0ffh,0ffh,0ffh,070h,0f8h,078h,00fh,0b0h,0dfh,0efh,0efh	; 39a0  ........p.x.....
	defb 021h,051h,092h,0ffh,000h,080h,0e0h,0e0h,03ch,07ch,07bh,0f0h,000h,01ch,0c2h,0f7h	; 39b0  !Q......<|{.....
	defb 000h,000h,080h,040h,038h,00ch,01fh,08fh,000h,000h,000h,000h,000h,000h,040h,0c1h	; 39c0  ...@8.........@.
	defb 000h,006h,00fh,01fh,03fh,077h,0f6h,0e6h,000h,000h,000h,000h,000h,000h,000h,000h	; 39d0  ....?w..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 39f0  ................
	defb 0fch,0fch,0fch,0fch,0fch,0ffh,0ffh,0ffh,0f1h,0c0h,001h,002h,004h,008h,014h,0a2h	; 3a00  ................
	defb 040h,080h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,07fh,01fh,007h,01fh,01fh	; 3a10  @...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0efh,0efh,0efh,0cfh,0dfh,09fh,0dfh	; 3a20  ................
	defb 0f9h,0f8h,0f8h,0f9h,0e1h,0aah,0d5h,0ebh,0f3h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f3h	; 3a30  ................
	defb 0e0h,0ffh,0e0h,0f0h,0f0h,0f0h,0e2h,0e8h,0f7h,0ffh,0ffh,07eh,03eh,01fh,05fh,0afh	; 3a40  ...........~>._.
	defb 0ceh,08eh,00ch,0cch,038h,00ch,086h,086h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a50  ....8...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 3a70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0ffh,0f5h,0f5h,0f5h	; 3a80  ................
	defb 000h,080h,0f8h,0f8h,080h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,080h	; 3a90  ................
	defb 0ffh,000h,000h,001h,003h,003h,001h,000h,08eh,061h,07fh,0ffh,0ffh,0ffh,0ffh,03fh	; 3aa0  .........a.....?
	defb 03fh,0eeh,0eah,0d5h,0fah,0ffh,0ffh,0ffh,0f0h,036h,0bbh,07fh,0bfh,07fh,0ffh,0ffh	; 3ab0  ?........6......
	defb 0d5h,0aah,0ffh,0f3h,0c0h,0e0h,0fch,0ffh,04fh,0afh,0d7h,0ffh,03fh,003h,000h,0f0h	; 3ac0  ........O...?...
	defb 0dch,0feh,0fbh,0f1h,0f0h,0f0h,03ch,003h,000h,000h,000h,080h,0c0h,020h,030h,0ffh	; 3ad0  ......<...... 0.
	defb 000h,000h,000h,000h,000h,000h,000h,0c2h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ae0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; 3af0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0d1h,0c8h,0c6h,0d8h,0ffh,0ffh,0ffh,0ffh,000h,002h,020h,008h	; 3b00  .............. .
	defb 040h,088h,0a0h,080h,0c0h,000h,030h,0c0h,004h,000h,000h,000h,000h,000h,008h,010h	; 3b10  @.....0.........
	defb 040h,040h,000h,001h,000h,0a0h,005h,002h,017h,028h,070h,0f8h,0f8h,0d2h,0f2h,0f0h	; 3b20  @@.......(p.....
	defb 0ffh,07fh,01fh,081h,000h,090h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,03fh,03ah,0fch	; 3b30  .............?:.
	defb 09fh,087h,0e5h,081h,0b0h,07fh,08fh,0c7h,0ffh,0ffh,0ffh,03fh,0beh,0f6h,0b9h,0b8h	; 3b40  ...........?....
	defb 000h,0ffh,0f9h,094h,00ch,009h,091h,0f8h,000h,0feh,07fh,01eh,01ah,012h,014h,03ah	; 3b50  ...............:
	defb 0ffh,001h,0feh,002h,000h,09ah,001h,008h,0ffh,0feh,043h,050h,011h,080h,040h,090h	; 3b60  ..........CP..@.
	defb 0c4h,081h,000h,000h,008h,010h,007h,000h,003h,003h,003h,003h,083h,083h,003h,09bh	; 3b70  ................
	defb 0c8h,0c0h,0c0h,0c2h,0dch,0c8h,0ffh,0ffh,000h,0c8h,009h,001h,080h,002h,0ffh,0ffh	; 3b80  ................
	defb 00ch,000h,0a8h,090h,007h,0c6h,0ffh,0ffh,069h,00fh,047h,031h,010h,0a4h,0ffh,0ffh	; 3b90  ........i.G1....
	defb 0feh,0ffh,0ffh,040h,046h,04bh,0ffh,0ffh,06fh,0ffh,0ffh,088h,040h,080h,0ffh,0ffh	; 3ba0  ...@FK..o...@...
	defb 0ffh,0ffh,0ffh,088h,000h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,050h,034h,000h,0ffh,0ffh	; 3bb0  ...........P4...
	defb 0fdh,0ffh,0f7h,092h,044h,010h,0ffh,0ffh,0eah,0ffh,0ffh,03fh,047h,020h,0ffh,0ffh	; 3bc0  ....D......?G ..
	defb 01fh,0ffh,0ffh,0ffh,0feh,019h,0ffh,0ffh,0e8h,0fch,0ffh,0ffh,000h,081h,0ffh,0ffh	; 3bd0  ................
	defb 084h,001h,0ffh,0ffh,0a6h,0dah,0ffh,0ffh,081h,058h,0ffh,020h,080h,056h,0ffh,0ffh	; 3be0  .........X. .V..
	defb 000h,010h,0e0h,006h,004h,0a0h,0ffh,0ffh,04bh,003h,0a3h,003h,01fh,097h,0ffh,0ffh	; 3bf0  ........K.......

; ----------------------------------------------------------------------
; DATOS cuadro_caza_color: Sus colores
;   0x3c00..0x4000  (1024 bytes)
DATA_cuadro_caza_color:
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c00  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c10  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c20  WWWWWWWWWWWWWWWW
	defb 047h,047h,047h,047h,047h,047h,047h,057h,047h,047h,047h,047h,047h,047h,047h,047h	; 3c30  GGGGGGGWGGGGGGGG
	defb 057h,057h,057h,057h,057h,057h,047h,047h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c40  WWWWWWGGWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,0f7h	; 3c50  WWWWWWWWWWWWWWW.
	defb 057h,057h,057h,057h,057h,057h,057h,0f7h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c60  WWWWWWW.WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; 3c70  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c80  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 3c90  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 3ca0  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 3cb0  WWWWWWWWWWWWWWWW
	defb 047h,0f7h,0f7h,0f7h,047h,047h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; 3cc0  G...GGWWWW......
	defb 057h,057h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; 3cd0  WW..............
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h	; 3ce0  ........WWWW....
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; 3cf0  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,017h,017h	; 3d00  ........WWWWWW..
	defb 057h,057h,057h,057h,057h,057h,017h,017h,057h,057h,057h,057h,057h,057h,057h,017h	; 3d10  WWWWWW..WWWWWWW.
	defb 057h,057h,057h,057h,057h,057h,057h,017h,057h,057h,057h,0f7h,007h,007h,007h,01fh	; 3d20  WWWWWWW.WWW.....
	defb 057h,057h,057h,0f7h,007h,0cfh,01fh,01fh,057h,057h,057h,057h,057h,007h,007h,017h	; 3d30  WWW.....WWWWW...
	defb 057h,057h,057h,057h,057h,057h,057h,057h,047h,047h,047h,057h,057h,057h,057h,057h	; 3d40  WWWWWWWWGGGWWWWW
	defb 057h,057h,047h,057h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h,057h,057h,057h,057h	; 3d50  WWGWWWWW....WWWW
	defb 0f7h,0f7h,057h,0f7h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h,057h,057h,057h,057h	; 3d60  ..W.WWWW....WWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; 3d70  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; 3d80  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; 3d90  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,01fh,01fh,013h,013h,013h,013h,013h,013h	; 3da0  ................
	defb 01fh,01fh,00fh,01fh,012h,01fh,01fh,01fh,017h,017h,01fh,01bh,01bh,01fh,01fh,01fh	; 3db0  ................
	defb 017h,017h,017h,017h,01fh,01fh,01fh,01fh,017h,017h,017h,017h,017h,017h,017h,0c7h	; 3dc0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,017h,017h,017h,017h,017h,017h,017h	; 3dd0  ........W.......
	defb 057h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; 3de0  W...............
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; 3df0  ................
	defb 017h,017h,017h,017h,017h,013h,013h,013h,017h,017h,017h,017h,017h,013h,013h,01fh	; 3e00  ................
	defb 017h,017h,017h,017h,013h,013h,01fh,01fh,017h,017h,017h,017h,013h,013h,01fh,01fh	; 3e10  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,013h,013h,012h,012h,012h,012h,012h,012h	; 3e20  ................
	defb 01ah,01ah,01ah,013h,013h,013h,013h,013h,01fh,01fh,01fh,01fh,01fh,013h,013h,013h	; 3e30  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01ah,01ah,01fh,01fh,01fh,01fh,01fh,01fh,01ah,01ah	; 3e40  ................
	defb 017h,017h,01fh,01fh,01fh,01fh,01ah,013h,017h,017h,017h,017h,017h,013h,013h,01fh	; 3e50  ................
	defb 017h,017h,017h,017h,017h,013h,01fh,01fh,017h,017h,017h,017h,017h,013h,01fh,01fh	; 3e60  ................
	defb 017h,017h,017h,017h,017h,013h,013h,01fh,017h,017h,017h,017h,017h,013h,013h,013h	; 3e70  ................
	defb 01bh,017h,01bh,01fh,014h,017h,016h,016h,01bh,017h,01bh,01fh,014h,017h,014h,016h	; 3e80  ................
	defb 01bh,017h,01bh,01fh,014h,017h,014h,016h,01bh,017h,01bh,01fh,014h,017h,014h,014h	; 3e90  ................
	defb 017h,017h,01bh,01fh,014h,017h,014h,014h,012h,012h,01bh,012h,012h,012h,01fh,014h	; 3ea0  ................
	defb 013h,012h,012h,012h,012h,012h,01fh,01fh,013h,013h,012h,012h,012h,012h,01fh,01fh	; 3eb0  ................
	defb 013h,013h,01fh,01fh,01fh,01fh,01bh,01fh,01ah,013h,013h,013h,01fh,01fh,01bh,01fh	; 3ec0  ................
	defb 01bh,01bh,01bh,017h,014h,017h,01fh,01fh,01bh,017h,01bh,01fh,014h,017h,014h,01fh	; 3ed0  ................
	defb 01bh,017h,01bh,01fh,014h,017h,014h,014h,01bh,017h,01bh,01fh,014h,017h,014h,014h	; 3ee0  ................
	defb 01bh,017h,01bh,01fh,014h,017h,014h,014h,01bh,017h,01bh,01fh,014h,017h,014h,014h	; 3ef0  ................
	defb 016h,016h,016h,016h,016h,016h,016h,018h,016h,016h,016h,016h,018h,018h,018h,018h	; 3f00  ................
	defb 016h,016h,016h,016h,018h,018h,018h,018h,016h,016h,016h,016h,016h,016h,018h,018h	; 3f10  ................
	defb 016h,016h,016h,016h,018h,018h,018h,018h,016h,016h,016h,016h,018h,018h,018h,018h	; 3f20  ................
	defb 016h,016h,016h,016h,018h,018h,018h,018h,01fh,01fh,01fh,016h,016h,016h,016h,016h	; 3f30  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,01fh,01fh,01fh,01fh,016h,016h,016h,016h	; 3f40  ................
	defb 01fh,01fh,016h,016h,016h,016h,016h,016h,01fh,01fh,016h,016h,018h,018h,018h,018h	; 3f50  ................
	defb 01fh,01bh,016h,016h,018h,018h,018h,018h,01fh,01fh,016h,016h,016h,016h,016h,018h	; 3f60  ................
	defb 016h,016h,016h,016h,016h,016h,016h,018h,016h,016h,016h,016h,016h,016h,016h,016h	; 3f70  ................
	defb 018h,019h,01bh,01bh,01bh,01bh,016h,016h,019h,019h,019h,01bh,01bh,01bh,016h,016h	; 3f80  ................
	defb 019h,019h,019h,019h,01bh,01bh,01fh,01fh,018h,018h,018h,019h,01bh,01bh,01fh,01fh	; 3f90  ................
	defb 018h,018h,018h,019h,01bh,01bh,01fh,01fh,018h,018h,018h,019h,01bh,01bh,01fh,01fh	; 3fa0  ................
	defb 018h,018h,018h,019h,019h,01bh,016h,01fh,016h,019h,019h,019h,019h,01bh,016h,01fh	; 3fb0  ................
	defb 016h,019h,019h,019h,019h,01bh,018h,01fh,016h,016h,016h,016h,019h,01bh,018h,01fh	; 3fc0  ................
	defb 018h,018h,018h,018h,019h,01bh,018h,01fh,018h,018h,018h,018h,019h,019h,01fh,01fh	; 3fd0  ................
	defb 018h,019h,019h,019h,019h,019h,01fh,01fh,018h,019h,019h,019h,019h,019h,019h,01fh	; 3fe0  ................
	defb 018h,018h,018h,019h,019h,019h,019h,01fh,018h,018h,018h,019h,019h,019h,01fh,01fh	; 3ff0  ................

; ----------------------------------------------------------------------
; DATOS cabecera: "AB", INIT en 0x4013 y lo demas a 0
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h	; 4000
	defw 04013h,00000h,00000h,00000h,00000h,00000h,00000h	; 4002

; ======================================================================
; CODIGO 0x4010..0x4099  (137 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA INTERRUPCION CON LA PAGINA 0 DEL CARTUCHO =====
; En 0x0038 del cartucho hay un jp a esta direccion: solo sirve si salta una interrupcion mientras la pagina 0 es el cartucho y no la BIOS.
; ----------------------------------------------------------------------
rst38:		; El destino de 0x0038
	jp rst38_cartucho		;4010

; ----------------------------------------------------------------------
; ===== ARRANQUE =====
; ----------------------------------------------------------------------
init:		; INIT: la BIOS salta aqui
	di			;4013   ; sin interrupciones mientras se reparten las ranuras
	im 1		;4014
	ld sp,0f300h		;4016   ; la pila, justo debajo del area de trabajo de la BIOS
	ld hl,0fd9ah		;4019   ; todos los ganchos, de 0xFD9A a 0xFFC9, a C9 (ret)
	ld de,0fd9bh		;401c
	ld bc,00230h		;401f
	ld (hl),0c9h		;4022
	ldir		;4024   ; copia
	call 00138h		;4026   ; BIOS RSLREG - Reads the primary slot register | la ranura en la que esta el cartucho: se mira la pagina 1, que es donde corre este codigo
	srl a		;4029   ; bits 2 y 3 del puerto A8: la ranura de la pagina 1
	srl a		;402b
	and 003h		;402d   ; 0 a 3
	ld c,a			;402f
	ld b,000h		;4030
	ld hl,0fcc1h		;4032   ; 0xFCC1: la ranura de la BIOS
	add hl,bc			;4035   ; EXPTBL: si esa ranura tiene subranuras
	ld a,(hl)			;4036
	and 080h		;4037
	or c			;4039   ; bit 7: expandida
	jp p,L_4046		;403a   ; si no lo esta, basta el numero
	ld hl,0fcc5h		;403d   ; SLTTBL: lo que hay en el registro de subranuras
	add hl,bc			;4040
	ld c,a			;4041
	ld a,(hl)			;4042
	and 00ch		;4043   ; la subranura de la pagina 1
	or c			;4045   ; numero de ranura completo, como lo quiere la BIOS
L_4046:
	ld (0f87ch),a		;4046   ; 0xF87C guarda la ranura mientras se copia
	ld h,080h		;4049   ; pagina 2 (0x8000-0xBFFF)...
	call pon_ranura		;404b   ; ...tambien del cartucho; la BIOS solo habia puesto la 1

; ----------------------------------------------------------------------
; La pagina 3 es la RAM, y el cartucho tambien tiene datos ahi: se leen byte a byte y se escriben en la RAM en la misma direccion.
; ----------------------------------------------------------------------
	ld hl,0c000h		;404e   ; de 0xC000 a 0xF2FF: 13.056 bytes de rutinas, tablas y dibujos
L_4051:
	ld a,(0f87ch)		;4051   ; A = la ranura del cartucho
	call lee_de_ranura		;4054   ; lee (HL) del cartucho
	ld (hl),a			;4057   ; y lo deja en la RAM, en la misma direccion
	inc hl			;4058
	ld a,h			;4059
	cp 0f3h		;405a   ; hasta 0xF300: no pisa la pila ni las variables de la BIOS
	jp nz,L_4051		;405c
	ld a,(0f87ch)		;405f   ; la ranura, a su sitio: lo que habia ahi acaba de ser pisado por la copia
	ld (0d880h),a		;4062   ; 0xD880: la ranura del cartucho
	ld a,026h		;4065   ; LINL40: 38 columnas
	ld (0f3aeh),a		;4067   ; otra de las que llegan
	ld a,006h		;406a   ; borde rojo oscuro
	ld (0f3eah),a		;406c   ; 0xF3EA: fondo
	ld a,007h		;406f   ; fondo azul claro
	ld (0f3e9h),a		;4071   ; 0xF3E9: tinta
	call 0006ch		;4074   ; BIOS INITXT - Switches to SCREEN 0 (text screen with 40*24 characters) | pantalla de texto para preguntar por el mando
	ld hl,04099h		;4077   ; "FLIGHT DECK", "Press [1] for keyboard control", "[2] for joystick control"
	ld a,(hl)			;407a   ; el texto acaba en 0
L_407B:
	call 000a2h		;407b   ; BIOS CHPUT - Displays one character
	inc hl			;407e
	ld a,(hl)			;407f
	and a			;4080   ; otro caracter?
	jr nz,L_407B		;4081
	call 00156h		;4083   ; BIOS KILBUF - Clears keyboard buffer | vacia el teclado antes de preguntar
pregunta_mando:		; Espera el 1 o el 2
	call 0009fh		;4086   ; BIOS CHGET - One character input (waiting) | espera una tecla
	cp 031h		;4089   ; '1': teclado
	jr z,L_4091		;408b
	cp 032h		;408d   ; '2': mando
	jr nz,pregunta_mando		;408f   ; cualquier otra, nada
L_4091:
	sub 031h		;4091   ; 0, teclado; 1, mando
	ld (0d881h),a		;4093   ; 0xD881: teclado (0) o mando (1)
	jp presentacion		;4096   ; y a la presentacion

; ----------------------------------------------------------------------
; DATOS pregunta_inicial: El texto del principio, para CHPUT, acabado en 0
;   0x4099..0x40fa  (97 bytes)
DATA_pregunta_inicial:
	defb 00dh,00ah,00ah,00ah,00ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,046h	; 4099  .....          F
	defb 04ch,049h,047h,048h,054h,020h,044h,045h,043h,04bh,00dh,00ah,00ah,00ah,050h,072h	; 40a9  LIGHT DECK....Pr
	defb 065h,073h,073h,020h,05bh,031h,05dh,020h,066h,06fh,072h,020h,06bh,065h,079h,062h	; 40b9  ess [1] for keyb
	defb 06fh,061h,072h,064h,020h,063h,06fh,06eh,074h,072h,06fh,06ch,00dh,00ah,00ah,020h	; 40c9  oard control... 
	defb 020h,020h,020h,020h,020h,05bh,032h,05dh,020h,066h,06fh,072h,020h,06ah,06fh,079h	; 40d9       [2] for joy
	defb 073h,074h,069h,063h,06bh,020h,063h,06fh,06eh,074h,072h,06fh,06ch,00dh,00ah,00ah	; 40e9  stick control...
	defb 000h	; 40f9

; ======================================================================
; CODIGO 0x40fa..0x4539  (1087 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PARTIDA: LA CUBIERTA (F1) =====
; ----------------------------------------------------------------------
partida_nueva:
	call prepara		;40fa   ; todas las variables de la partida, y el mapa al azar
	call pon_camion		;40fd   ; el camion remolcador
	call pinta_cubierta		;4100   ; dibuja la pantalla del portaaviones
	call pinta_cola		;4103   ; los aviones que hay abajo
	call nada		;4106   ; un ret
cubierta:		; Se vuelve aqui desde las otras dos pantallas con F1
	xor a			;4109   ; los puntos de los misiles, a la vista
	ld (0decch),a		;410a   ; 0xDECC: 1: hay una foto en el cuadro verde
	call limpia_centro		;410d   ; el cuadro verde, vacio
bucle_cubierta:		; Una vuelta de la pantalla de la cubierta
	call pinta_reloj		;4110   ; el reloj, en la pantalla
	call cuenta_aviones		;4113   ; aviones listos o perdidos
	call mira_stop		;4116   ; STOP vuelve a la presentacion
	call pausa		;4119   ; P: pausa
	call gira_viento		;411c   ; el viento cambia de direccion
	call cambia_fuerza		;411f   ; y de fuerza
	call pinta_danio		;4122   ; la barra de danios
	ld hl,0db97h		;4125   ; el marcador, en la fila 2 desde la columna 2
	ld de,00202h		;4128   ; fila 2, columna 2
	call marcador		;412b   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	call gobierna		;412e   ; timon y velocidad del barco
	call mira_hora_limite		;4131   ; se han cumplido las doce horas?
	call conduce		;4134   ; el camion
	call faena		;4137   ; recoger, soltar, bajar o lanzar un avion
	call choques		;413a   ; choques sobre la cubierta
	call mira_final		;413d   ; se acabo la partida?
	call mira_tiempo		;4140   ; el tiempo que hace, si ha cambiado la hora
	call vuelan		;4143   ; los aviones que vuelan
	call misiles_enemigos		;4146   ; los misiles contra el barco
	call avanza		;4149   ; el barco avanza
	call enemigo		;414c   ; el avion enemigo
	call dispara_el_enemigo		;414f   ; su disparo
	call busca_presa		;4152   ; a quien persigue
	call enemigo_gira		;4155   ; y hacia donde gira
	call mira_f2		;4158   ; F2: la carta de navegacion
	jp z,a_la_carta		;415b
	call mira_f3		;415e   ; F3: el mapa de las islas
	jp z,a_las_islas		;4161
	xor a			;4164   ; los aterrizajes vuelven a estar permitidos
	ld (0dd64h),a		;4165   ; 0xDD64: 1: nadie puede aterrizar
	jp bucle_cubierta		;4168
fila6:		; Fila 6 del teclado: F1, F2 y F3
	ld a,006h		;416b   ; fila 6 del teclado
	call 00141h		;416d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ret			;4170
mira_f1:		; Z si F1 esta apretada
	call fila6		;4171   ; -> Fila 6 del teclado
	bit 5,a		;4174   ; bit 5: F1
	ret			;4176
mira_f2:		; Z si F2 esta apretada
	call fila6		;4177   ; -> Fila 6 del teclado
	bit 6,a		;417a   ; bit 6: F2
	ret			;417c
mira_f3:		; Z si F3 esta apretada
	call fila6		;417d   ; -> Fila 6 del teclado
	bit 7,a		;4180   ; bit 7: F3
	ret			;4182
mira_stop:		; STOP abandona la partida
	ld a,007h		;4183   ; fila 7
	call 00141h		;4185   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;4188   ; bit 4: STOP
	ret nz			;418a
	call apaga_radar		;418b   ; apaga el radar
	call quita_parpadeo		;418e   ; quita el gancho de los sprites que parpadean
	pop af			;4191   ; tira la direccion de vuelta y vuelve a la presentacion
	jp otra_vez		;4192

; ----------------------------------------------------------------------
; ===== LA ANTENA DEL RADAR =====
; ----------------------------------------------------------------------
enciende_radar:		; Los ocho dibujos de la antena de la torre, y a girar
	ld hl,0b634h		;4195   ; 0xB634: los ocho dibujos
	ld de,03e00h		;4198   ; patrones 0xC0 a 0xDF
	ld bc,00100h		;419b   ; 256 bytes
	call ldirvm		;419e   ; -> BC bytes de
	ld a,0ffh		;41a1   ; en marcha
	ld (0dd88h),a		;41a3   ; 0xDD88: FF: la antena gira
	ld (0dd87h),a		;41a6   ; 0xDD87: 1: hay que pintarla
	ld a,004h		;41a9   ; hacia adelante, de cuatro en cuatro (un sprite de 16 x 16)
	ld (0dd89h),a		;41ab   ; 0xDD89: hacia que lado va
	ret			;41ae
apaga_radar:		; La quita y repone los sprites de siempre
	xor a			;41af
	ld (0dd88h),a		;41b0   ; 0xDD88: FF: la antena gira
	ld (0dd87h),a		;41b3   ; 0xDD87: 1: hay que pintarla
	ld hl,0dd82h		;41b6   ; el sprite 31, fuera
	ld a,01fh		;41b9   ; el sprite 31
	call sprite_a_vram		;41bb   ; -> Al reves
	ld hl,0a834h		;41be   ; 0xA834: los 64 sprites
	ld de,03800h		;41c1   ; los patrones de los sprites
	ld bc,00800h		;41c4   ; 2048 bytes
	call ldirvm		;41c7   ; -> BC bytes de
	ret			;41ca   ; vuelve
gira_radar:		; Desde la interrupcion: el dibujo que toca
	push af			;41cb
	ld a,(0dd88h)		;41cc   ; 0xDD88: FF: la antena gira
	and a			;41cf   ; 0?
	jr nz,L_41D4		;41d0
	pop af			;41d2
	ret			;41d3
L_41D4:
	ld a,(0dd86h)		;41d4   ; uno de cada ocho cuadros
	inc a			;41d7
	ld (0dd86h),a		;41d8   ; 0xDD86: los cuadros de la antena
	cp 008h		;41db   ; es menor que 8
	jr c,L_41F8		;41dd
	xor a			;41df   ; se cumple la cuenta
	ld (0dd86h),a		;41e0   ; 0xDD86: los cuadros de la antena
	push hl			;41e3
	ld hl,0dd80h		;41e4   ; el patron del sprite 31
	ld a,(0dd89h)		;41e7   ; el sentido
	add a,(hl)			;41ea
	ld (hl),a			;41eb
	cp 0c0h		;41ec   ; entre C0 y DF; al salirse, da la vuelta
	jr c,L_41FA		;41ee
	cp 0e0h		;41f0   ; llega a 224
	jr nc,L_41FA		;41f2
L_41F4:
	pop hl			;41f4   ; hay que pintarlo
	ld (0dd87h),a		;41f5   ; 0xDD87: 1: hay que pintarla
L_41F8:
	pop af			;41f8
	ret			;41f9
L_41FA:
	ld a,(0dd89h)		;41fa   ; cambia de sentido: la antena va y viene
	neg		;41fd
	ld (0dd89h),a		;41ff   ; 0xDD89: hacia que lado va
	add a,(hl)			;4202
	ld (hl),a			;4203
	jr L_41F4		;4204
pinta_radar:		; Fuera de la interrupcion: el sprite 31, si ha cambiado
	ld a,(0dd87h)		;4206   ; ha cambiado?
	and a			;4209   ; 0?
	ret z			;420a
	xor a			;420b
	ld (0dd87h),a		;420c   ; 0xDD87: 1: hay que pintarla
	ld hl,0dd7eh		;420f   ; los cuatro bytes de 0xDD7E
	ld a,01fh		;4212   ; sprite 31
	jp sprite_a_vram		;4214
guarda_sprites:		; Los diez sprites de los aviones, de la VRAM a 0xDD8A
	ld hl,0dd8ah		;4217   ; 0xDD8A: los sprites guardados
	ld b,00ah		;421a   ; los sprites 0 a 9
	xor a			;421c   ; el sprite 0
L_421D:
	call sprite_a_ram		;421d   ; copia uno y HL y A pasan al siguiente
	djnz L_421D		;4220   ; hasta acabar
	ret			;4222
repone_sprites:		; Al reves: de 0xDD8A a la VRAM
	ld hl,0dd8ah		;4223   ; 0xDD8A: los sprites guardados
	ld b,00ah		;4226
	xor a			;4228   ; el sprite 0
L_4229:
	call sprite_a_vram		;4229   ; -> Al reves
	djnz L_4229		;422c
	call pinta_rumbo		;422e   ; y la rosa del rumbo
	xor a			;4231   ; deja pintar los misiles
	ld (0decch),a		;4232   ; 0xDECC: 1: hay una foto en el cuadro verde
	ret			;4235

; ----------------------------------------------------------------------
; ===== DE UNA PANTALLA A OTRA =====
; ----------------------------------------------------------------------
a_la_carta:		; F2
	call guarda_sprites		;4236   ; guarda los sprites de la cubierta
	call motor_calla		;4239   ; calla el motor
	ld a,001h		;423c   ; 1: la carta
	ld (0dcb9h),a		;423e   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld a,002h		;4241   ; la voz 2
	call voz		;4243   ; -> Dice la grabacion A
	call apaga_radar		;4246   ; apaga el radar
	jp carta		;4249   ; y al bucle de la carta
a_las_islas:		; F3
	call guarda_sprites		;424c   ; -> Los diez sprites de los aviones, de la VRAM a 0xDD8A
	call motor_calla		;424f   ; -> el motor del camion, callado
	ld a,002h		;4252   ; 2: las islas
	ld (0dcb9h),a		;4254   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	xor a			;4257   ; la voz 0
	call voz		;4258   ; -> Dice la grabacion A
	call apaga_radar		;425b   ; -> La quita y repone los sprites de siempre
	jp islas		;425e

; ----------------------------------------------------------------------
; ===== DANIOS, AVIONES Y FINALES =====
; ----------------------------------------------------------------------
pinta_danio:		; La barra DAMAGE; con 32 puntos el barco se hunde
	ld a,(0dd79h)		;4261   ; ha cambiado?
	and a			;4264   ; 0?
	ret z			;4265
	ld a,(0dcb9h)		;4266   ; solo se pinta en la cubierta
	and a			;4269   ; 0?
	jr nz,L_42A1		;426a
	ld hl,0dd71h		;426c   ; 8 bytes de RAM, a 0: el dibujo de un caracter
	ld bc,00007h		;426f   ; 8 bytes
	call borra		;4272   ; -> BC + 1 bytes a 0 desde HL
	xor a			;4275
	ld (0dd79h),a		;4276   ; 0xDD79: 1: hay que repintar la barra
	ld de,0101eh		;4279   ; columna 30, fila 16
	ld c,064h		;427c   ; rojo oscuro sobre azul: 6 y 4
	ld hl,0dd71h		;427e   ; 0xDD71: las ocho lineas del caracter de la barra
	ld b,018h		;4281   ; tres caracteres de alto: 24 lineas
	ld a,(0dd70h)		;4283   ; el danio
	ex af,af'			;4286   ; A' lleva lo que queda por pintar
L_4287:
	push bc			;4287
	ex af,af'			;4288   ; menos de lo que le toca a este caracter?
	cp b			;4289
	jr c,L_4292		;428a
	sub b			;428c
	call lineas_de_barra		;428d   ; -> Las A lineas de abajo de un caracter, llenas
	ld a,0ffh		;4290   ; A = FF: caracter vacio
L_4292:
	push af			;4292   ; dibuja las lineas de este caracter y lo escribe
	xor a			;4293   ; el caracter 0
	call letra		;4294   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc d			;4297   ; el de abajo
	pop af			;4298   ; lo que se guardo
	pop bc			;4299
	ex af,af'			;429a   ; ocho lineas menos
	ld a,b			;429b
	sub 008h		;429c
	ld b,a			;429e
	jr nc,L_4287		;429f
L_42A1:
	ld a,(0dd70h)		;42a1   ; y aqui se decide: con 32 (0x20) se hunde
	cp 020h		;42a4   ; es menor que 32
	ret c			;42a6
	ld hl,045ebh		;42a7   ; "SHIP DESTROYED GAME OVER"
	jp final_malo		;42aa   ; y al final malo
lineas_de_barra:		; Las A lineas de abajo de un caracter, llenas
	push af			;42ad   ; los registros, a la pila
	push bc			;42ae
	push de			;42af
	push hl			;42b0
	ld b,000h		;42b1
	cp 008h		;42b3   ; es menor que 8
	jr c,L_42B9		;42b5   ; como mucho, siete
	ld a,007h		;42b7
L_42B9:
	ld c,a			;42b9
	ld hl,0dd78h		;42ba   ; desde la ultima linea hacia arriba
	ld b,000h		;42bd
L_42BF:
	ld (hl),0ffh		;42bf   ; llena
	dec hl			;42c1
	inc b			;42c2
	ld a,c			;42c3
	and a			;42c4   ; hasta gastar A
	jr z,L_42CB		;42c5
	dec c			;42c7
	inc b			;42c8
	jr L_42BF		;42c9
L_42CB:
	ld a,007h		;42cb   ; el resto, vacias
	cp b			;42cd
	jr c,L_42D6		;42ce
	ld (hl),000h		;42d0
	dec hl			;42d2
	inc b			;42d3
	jr L_42CB		;42d4
L_42D6:
	pop hl			;42d6   ; y de vuelta
	pop de			;42d7
	pop bc			;42d8
	pop af			;42d9
	ret			;42da
pausa:		; Tecla P
	ld a,004h		;42db   ; fila 4
	call 00141h		;42dd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;42e0   ; bit 5: P
	ret nz			;42e2
	ld de,0de0bh		;42e3   ; lo que marca el reloj, aparte
	ld hl,0dba0h		;42e6   ; 0xDBA0: las decenas de las horas
	ld bc,00006h		;42e9
	ldir		;42ec   ; copia
	call motor_calla		;42ee   ; calla el motor
	xor a			;42f1   ; la trampa de la pausa se pierde cada vez que se vuelve a parar
	ld (0de0ah),a		;42f2   ; 0xDE0A: la trampa: FF, el enemigo no derriba
	ld a,001h		;42f5   ; y la antena vuelve a su color negro
	ld (0dd81h),a		;42f7   ; 0xDD81: su color
	ld (0dd7dh),a		;42fa   ; 0xDD7D: el color de la antena, el original
L_42FD:
	ld a,004h		;42fd   ; espera a que suelte la P
	call 00141h		;42ff   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4302
	jr z,L_42FD		;4304
L_4306:
	call sitio_de_pausa		;4306   ; "PAUSED" en el color que le toca a cada pantalla
	ld a,c			;4309   ; el fondo de siempre, en blanco
	and 00fh		;430a   ; de 0 a 15
	or 0f0h		;430c
	ld c,a			;430e
	ld hl,0de11h		;430f   ; donde lo escribe
	call texto_en_marco		;4312   ; -> HL, un texto acabado en $
	call rato_de_pausa		;4315   ; espera un rato; C si se ha apretado P
	jr c,L_4328		;4318
	call sitio_de_pausa		;431a   ; y ahora el hueco: el letrero parpadea
	ld hl,0de18h		;431d   ; 0xDE18: el hueco de PAUSED
	call texto_en_marco		;4320   ; -> HL, un texto acabado en $
	call rato_de_pausa		;4323   ; -> Media vuelta del parpadeo
	jr nc,L_4306		;4326
L_4328:
	ld a,004h		;4328   ; espera a que la suelte
	call 00141h		;432a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;432d
	jr z,L_4328		;432f
	ld hl,0de0bh		;4331   ; el reloj sigue donde estaba: la interrupcion no ha parado de contar
	ld de,0dba0h		;4334   ; 0xDBA0: las decenas de las horas
	ld bc,00006h		;4337
	ldir		;433a   ; copia
	call sitio_de_pausa		;433c   ; borra el letrero
	ld hl,0de18h		;433f   ; 0xDE18: el hueco de PAUSED
	call texto_en_marco		;4342   ; -> HL, un texto acabado en $
	ret			;4345
rato_de_pausa:		; Media vuelta del parpadeo. C si aprietan P
	ld bc,01000h		;4346   ; 0x1000 vueltas
	ld e,000h		;4349
L_434B:
	push bc			;434b
	call pinta_radar		;434c   ; la antena sigue girando
	inc e			;434f   ; uno de cada 96
	ld a,e			;4350
	cp 060h		;4351   ; es distinto de 96
	jr nz,L_435A		;4353
	call olas		;4355   ; y las olas
	xor a			;4358
	ld e,a			;4359
L_435A:
	ld a,004h		;435a   ; fila 4, para la P y para la trampa
	call 00141h		;435c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;435f
	bit 5,a		;4360
	scf			;4362
	ret z			;4363
	call trampa		;4364   ; -> K + L + M + N en la pausa
	dec bc			;4367
	ld a,b			;4368   ; queda algo?
	or c			;4369
	jr nz,L_434B		;436a   ; C a 0: no la han apretado
	ret			;436c
sitio_de_pausa:		; C, color, y DE, sitio, segun la pantalla
	ld hl,0de1fh		;436d   ; 0xDE1F: color, columna y fila en cada pantalla
	ld a,(0dcb9h)		;4370   ; 0, 1 o 2
	ld e,a			;4373
	ld d,000h		;4374
	add hl,de			;4376   ; tres bytes por pantalla: 0xDE1F
	add hl,de			;4377
	add hl,de			;4378
	ld c,(hl)			;4379
	inc hl			;437a
	ld e,(hl)			;437b
	inc hl			;437c
	ld d,(hl)			;437d
	ret			;437e

; ----------------------------------------------------------------------
; ===== LA TRAMPA =====
; Con el juego parado (P), la fila 4 del teclado tiene que dar F0 -apretadas K, L, M y N, y sueltas O, P, Q y R- y las otras ocho filas FF.
; ----------------------------------------------------------------------
trampa:		; K + L + M + N en la pausa: el enemigo ya no derriba aviones
	cp 0f0h		;437f   ; solo K, L, M y N
	ret nz			;4381
	push bc			;4382
	ld b,009h		;4383   ; las filas 8 a 0
L_4385:
	ld a,b			;4385
	dec a			;4386   ; la 4 no se vuelve a mirar
	cp 004h		;4387   ; es igual a 4
	jr z,L_4393		;4389
	push bc			;438b
	call 00141h		;438c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | fila A
	pop bc			;438f
	inc a			;4390   ; FF: ninguna tecla
	jr nz,L_43A2		;4391
L_4393:
	djnz L_4385		;4393
	ld a,0ffh		;4395   ; ACTIVADA: 0xDE0A a FF, que lee 0x6BB1 antes de dar un avion por derribado
	ld (0de0ah),a		;4397   ; 0xDE0A: la trampa: FF, el enemigo no derriba
	ld a,006h		;439a   ; y la antena del radar, en rojo oscuro: la senial de que ha entrado
	ld (0dd81h),a		;439c   ; 0xDD81: su color
	ld (0dd7dh),a		;439f   ; 0xDD7D: el color de la antena, el original
L_43A2:
	pop bc			;43a2
	ret			;43a3
cuenta_aviones:		; La casilla PLANES: cuantos quedan
	ld bc,00a0ah		;43a4   ; diez aviones
	ld hl,0dcc4h		;43a7   ; 0xDCC4: los estados de los diez aviones
L_43AA:
	ld a,(hl)			;43aa   ; FF: perdido
	inc hl			;43ab
	inc a			;43ac
	jr nz,L_43B0		;43ad
	dec c			;43af   ; uno menos
L_43B0:
	djnz L_43AA		;43b0
	ld a,c			;43b2   ; los diez?
	cp 00ah		;43b3   ; es igual a 10
	jr z,L_43C3		;43b5
	ld hl,0d912h		;43b7   ; la cifra, en blanco sobre negro
L_43BA:
	ld c,0f1h		;43ba   ; blanco sobre negro
	ld de,0161ch		;43bc   ; fila 22, columna 28
	call letra		;43bf   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	ret			;43c2
L_43C3:
	xor a			;43c3   ; con los diez, el 10 es una sola letra: 0xD90A es el caracter -1 de la fuente
	ld hl,0d90ah		;43c4   ; 0xD90A: la letra 10
	jr L_43BA		;43c7
mira_hora_limite:		; 1 y 2 en las horas: doce horas justas
	ld a,(0dba0h)		;43c9   ; las decenas de las horas
	cp 001h		;43cc   ; es distinto de 1
	ret nz			;43ce
	ld a,(0dba1h)		;43cf   ; y las unidades
	cp 002h		;43d2   ; es distinto de 2
	ret nz			;43d4
	ld hl,0460ah		;43d5   ; "DEADLINE REACHED GAME OVER"
	jp final_malo		;43d8

; ----------------------------------------------------------------------
; ===== PREPARAR UNA PARTIDA =====
; ----------------------------------------------------------------------
prepara:		; todas las variables
	call nada2		;43db   ; -> Un ret al que llaman dos sitios
	ld hl,0dd7ah		;43de   ; el sprite de la antena
	ld de,0dd7eh		;43e1   ; 0xDD7E: el sprite de la antena
	ld bc,00004h		;43e4
	ldir		;43e7   ; copia
	call nada_en_marcha		;43e9   ; nada en marcha
	ld a,r		;43ec   ; al azar: 1 o 2
	and 001h		;43ee   ; de 0 a 1
	inc a			;43f0
	ld b,a			;43f1
	ld a,(0dbaeh)		;43f2   ; 0xDBAE: el mapa en uso
	add a,b			;43f5   ; el mapa siguiente, o el otro: nunca se repite el de la partida anterior
	and 007h		;43f6   ; de 0 a 7
	ld (0dbaeh),a		;43f8   ; ocho mapas
	call prepara_mapa		;43fb   ; cuenta las islas y saca la carta en pequenio
	xor a			;43fe   ; pantalla de la cubierta, y las tres plazas libres
	ld (0dcb9h),a		;43ff   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld (0db94h),a		;4402   ; 0xDB94: los tres sprites de cubierta
	ld (0db95h),a		;4405   ; 0xDB95: el segundo
	ld (0db96h),a		;4408   ; 0xDB96: el tercero
	ld (0e718h),a		;440b   ; 0xE718: su disparo
	ld (0e71bh),a		;440e   ; 0xE71B: 1: ya ha salido el blanco
	ld (0e69fh),a		;4411   ; las dos cuentas de bombas
	ld (0e6a0h),a		;4414   ; 0xE6A0: las bombas del avion 10
	ld (0ec1bh),a		;4417   ; 0xEC1B: 1: no hay mar
	dec a			;441a   ; la hora que se ve no es la de ahora: que la pinte
	ld (0ded5h),a		;441b   ; 0xDED5: la hora del tiempo pintado
	ld a,(0fc9eh)		;441e   ; JIFFY, la cuenta de cuadros de la BIOS, sirve de azar
	and 03fh		;4421   ; de 0 a 63
	ld (0de3fh),a		;4423   ; 0xDE3F: el viento de costado
	ld a,r		;4426   ; fuerza del viento: 0 a 63
	and 03fh		;4428   ; de 0 a 63
	ld (0de41h),a		;442a   ; 0xDE41: la fuerza del viento
	ld a,(0fc9eh)		;442d   ; direccion del viento
	ld (0de40h),a		;4430   ; 0xDE40: la direccion del viento
	ld a,01fh		;4433   ; el primer enemigo tarda 31 vueltas en salir
	ld (0e6c2h),a		;4435   ; 0xE6C2: el enemigo
	ld de,0fd9ah		;4438   ; el gancho H.KEYI: jp 4B45, el reloj
	ld hl,04539h		;443b
	ld bc,00005h		;443e
	ldir		;4441   ; copia
	ld hl,0db97h		;4443   ; el marcador a 0
	ld bc,00007h		;4446   ; 8 bytes
	call borra		;4449   ; -> BC + 1 bytes a 0 desde HL
	ld b,00ah		;444c   ; los diez aviones, abajo y en orden
	ld a,001h		;444e
	ld hl,0dd32h		;4450   ; la cola de los que esperan abajo
L_4453:
	ld (hl),a			;4453   ; 1, 2, 3... 10
	inc hl			;4454
	inc a			;4455
	djnz L_4453		;4456
	ld de,0dcc4h		;4458   ; el estado inicial: tres listos y siete en el taller
	ld hl,0dd46h		;445b   ; 0xDD46: los estados del principio
	ld bc,0000ah		;445e
	ldir		;4461   ; copia
	ld b,00ah		;4463   ; al azar
	ld a,r		;4465   ; al azar: el registro de refresco
	ld c,a			;4467
L_4468:
	ld a,(hl)			;4468   ; lo que tarda cada uno en estar listo
	and a			;4469
	jr z,L_4476		;446a
	ld a,(0fc9eh)		;446c   ; 0xFC9E: JIFFY
	add a,c			;446f
	ld (0fc9eh),a		;4470   ; un poco de azar mas, hasta 31
	and 01fh		;4473   ; de 0 a 31
	add a,(hl)			;4475
L_4476:
	ld (de),a			;4476
	inc hl			;4477
	inc de			;4478
	djnz L_4468		;4479
	ld hl,0dcd8h		;447b   ; rumbos
	ld bc,00009h		;447e   ; 10 bytes
	call borra		;4481   ; -> BC + 1 bytes a 0 desde HL
	ld hl,0dd28h		;4484   ; los que han cambiado de rumbo
	ld bc,00009h		;4487   ; 10 bytes
	call borra		;448a   ; -> BC + 1 bytes a 0 desde HL
	ld hl,0dce2h		;448d   ; la cuenta fina del combustible, llena
	ld de,0dce3h		;4490   ; 0xDCE3: la del segundo avion
	ld bc,00009h		;4493
	ld (hl),0ffh		;4496
	ldir		;4498   ; copia
	ld hl,0dd3ch		;449a   ; acelerador de cada avion
	ld bc,00009h		;449d   ; 10 bytes
	call borra		;44a0   ; -> BC + 1 bytes a 0 desde HL
	ld hl,0dba0h		;44a3   ; la hora: 00:00:00
	ld bc,00005h		;44a6   ; 6 bytes
	call borra		;44a9   ; -> BC + 1 bytes a 0 desde HL
	ld hl,0ebd8h		;44ac   ; los tres misiles contra el barco, ninguno
	ld bc,00008h		;44af   ; 9 bytes
	call borra		;44b2   ; -> BC + 1 bytes a 0 desde HL

; ----------------------------------------------------------------------
; El mapa vive en la pagina 0 del cartucho, donde ahora esta la BIOS: se cambia de ranura, se copia a la RAM y se vuelve a cambiar.
; ----------------------------------------------------------------------
	ld a,(0dbaeh)		;44b5   ; 0x1000 + 256 x el mapa
	ld b,a			;44b8
	ld c,000h		;44b9
	ld hl,01000h		;44bb
	add hl,bc			;44be
	ld de,0dbb3h		;44bf   ; 0xDBB3: el mapa
	ld bc,00100h		;44c2   ; pagina 0: el cartucho
	call pon_cartucho		;44c5   ; -> La pagina 0, el cartucho
	di			;44c8
	ldir		;44c9   ; 256 bytes a 0xDBB3
	call pon_bios		;44cb   ; pagina 0: la BIOS
	ld b,000h		;44ce
	ld hl,0dbb3h		;44d0   ; 0xDBB3: el mapa
L_44D3:
	res 7,(hl)		;44d3   ; ninguna casilla fotografiada
	inc hl			;44d5
	djnz L_44D3		;44d6
L_44D8:
	ld hl,0dbb3h		;44d8   ; y el blanco: una casilla al azar
	ld a,(0fc9eh)		;44db   ; 0xFC9E: JIFFY
	ld e,a			;44de
	ld d,000h		;44df
	add hl,de			;44e1
	ld a,(hl)			;44e2   ; tiene que valer entre 0x28 y 0x67: tierra adentro
	sub 028h		;44e3
	cp 040h		;44e5   ; si no, otra
	jr nc,L_44D8		;44e7
	ld a,e			;44e9   ; su columna
	and 00fh		;44ea   ; x 8 pixeles
	sla a		;44ec   ; por 8
	sla a		;44ee
	sla a		;44f0
	add a,048h		;44f2   ; X en la pantalla de las islas
	ld (0de28h),a		;44f4   ; 0xDE28: la X del blanco
	ld a,e			;44f7
	srl a		;44f8   ; su fila
	and 0f8h		;44fa   ; fuera los 3 bits de abajo
	add a,01eh		;44fc   ; Y
	ld (0de29h),a		;44fe   ; 0xDE29: la Y del blanco
	ld hl,03000h		;4501   ; el mapa de las islas empieza en (0x30, 0x30) del mar
	ld (0dbafh),hl		;4504   ; 0xDBAF: la X de la esquina de las islas
	ld (0dbb1h),hl		;4507   ; 0xDBB1: la Y de la esquina de las islas
	ld a,r		;450a   ; el barco sale de una de las cuatro esquinas
	and 003h		;450c   ; de 0 a 3
	sla a		;450e   ; por 2
	ld c,a			;4510
	ld b,000h		;4511
	ld hl,0de2ah		;4513   ; 0xDE2A: las X de salida
	add hl,bc			;4516   ; 0xDE2A: la X
	ld e,(hl)			;4517
	inc hl			;4518
	ld d,(hl)			;4519
	ld (0dd65h),de		;451a   ; 0xDD65: la X del barco
	ld hl,0de32h		;451e   ; 0xDE32: las Y de salida
	add hl,bc			;4521   ; 0xDE32: la Y
	ld e,(hl)			;4522
	inc hl			;4523
	ld d,(hl)			;4524
	ld (0dd67h),de		;4525   ; 0xDD67: la Y del barco
	ld a,r		;4529   ; rumbo al azar
	ld (0dd6dh),a		;452b   ; 0xDD6D: el rumbo del barco
	xor a			;452e
	ld (0dd6fh),a		;452f   ; nadie dispara
	ld (0dd70h),a		;4532   ; sin danios
	ld (0dd6eh),a		;4535   ; parado
	ret			;4538   ; listo

; ----------------------------------------------------------------------
; DATOS gancho_reloj: Lo que se copia a H.KEYI: jp 4B45 y dos ret
;   0x4539..0x453e  (5 bytes)
DATA_gancho_reloj:
	defb 0c3h	; 4539
	defw 04b45h	; 453a  -> interrupcion_reloj
	defb 0c9h,0c9h	; 453c

; ======================================================================
; CODIGO 0x453e..0x458e  (80 bytes)
; ======================================================================


borra:		; BC + 1 bytes a 0 desde HL
	ld d,h			;453e
	ld e,l			;453f   ; DE, el byte siguiente
	inc de			;4540   ; el primero, a 0
	ld (hl),000h		;4541
	ldir		;4543   ; y se arrastra
	ret			;4545

; ----------------------------------------------------------------------
; ===== LAS MANERAS DE PERDER =====
; ----------------------------------------------------------------------
mira_final:		; quedan aviones, bombarderos y bombas?
	ld hl,0e6a1h		;4546   ; con una bomba cayendo no se decide nada
	ld a,(hl)			;4549
	and a			;454a
	ret nz			;454b
	ld hl,0e6a2h		;454c   ; 0xE6A2: la bomba del 10 esta cayendo
	ld a,(hl)			;454f
	and a			;4550
	ret nz			;4551
	ld b,00ah		;4552   ; quedan aviones?
	ld hl,0dcc4h		;4554   ; 0xDCC4: los estados de los diez aviones
L_4557:
	ld a,(hl)			;4557   ; FF: perdido
	inc a			;4558   ; FF + 1 da 0
	jr nz,L_456D		;4559
	inc hl			;455b   ; todos perdidos
	djnz L_4557		;455c
	ld hl,0458eh		;455e   ; "ALL PLANES LOST GAME OVER"
final_malo:		; HL, el letrero
	push hl			;4561
	call motor_calla		;4562   ; -> el motor del camion, callado
	call quita_parpadeo		;4565   ; quita el gancho de los sprites que parpadean
	pop hl			;4568   ; lo que se guardo
	pop af			;4569   ; tira la direccion de vuelta
	jp final_malo_2		;456a   ; la direccion a la que habria que volver
L_456D:
	ld hl,0dccch		;456d   ; los dos bombarderos, los aviones 9 y 10
	ld a,(hl)			;4570   ; el avion 9 sigue
	inc a			;4571
	jr nz,L_457E		;4572
	inc hl			;4574
	ld a,(hl)			;4575
	inc a			;4576
	jr nz,L_457E		;4577   ; el 10 sigue
	ld hl,045cch		;4579   ; "ALL BOMBERS LOST GAME OVER"
	jr final_malo		;457c
L_457E:
	ld a,(0e69fh)		;457e   ; las bombas que ha tirado cada uno
	ld b,a			;4581
	ld a,(0e6a0h)		;4582   ; 0xE6A0: las bombas del avion 10
	add a,b			;4585   ; cuatro entre los dos: no quedan
	cp 004h		;4586   ; es menor que 4
	ret c			;4588
	ld hl,045adh		;4589   ; "ALL BOMBS LOST GAME OVER"
	jr final_malo		;458c   ; el letrero de las bombas

; ----------------------------------------------------------------------
; DATOS letrero_aviones: ALL PLANES LOST GAME OVER, acabado en $. El [ es un
;   espacio
;   0x458e..0x45ad  (31 bytes)
DATA_letrero_aviones:
	defb 05bh,041h,04ch,04ch,05bh,050h,04ch,041h,04eh,045h,053h,05bh,04ch,04fh,053h,054h	; 458e  [ALL[PLANES[LOST
	defb 05bh,05bh,047h,041h,04dh,045h,05bh,05bh,04fh,056h,045h,052h,05bh,05bh,024h	; 459e  [[GAME[[OVER[[$

; ----------------------------------------------------------------------
; DATOS letrero_bombas: ALL BOMBS LOST GAME OVER
;   0x45ad..0x45cc  (31 bytes)
DATA_letrero_bombas:
	defb 05bh,041h,04ch,04ch,05bh,042h,04fh,04dh,042h,053h,05bh,05bh,04ch,04fh,053h,054h	; 45ad  [ALL[BOMBS[[LOST
	defb 05bh,05bh,047h,041h,04dh,045h,05bh,05bh,04fh,056h,045h,052h,05bh,05bh,024h	; 45bd  [[GAME[[OVER[[$

; ----------------------------------------------------------------------
; DATOS letrero_bombarderos: ALL BOMBERS LOST GAME OVER
;   0x45cc..0x45eb  (31 bytes)
DATA_letrero_bombarderos:
	defb 05bh,041h,04ch,04ch,05bh,042h,04fh,04dh,042h,045h,052h,053h,05bh,04ch,04fh,053h	; 45cc  [ALL[BOMBERS[LOS
	defb 054h,05bh,05bh,047h,041h,04dh,045h,05bh,05bh,04fh,056h,045h,052h,05bh,024h	; 45dc  T[[GAME[[OVER[$

; ----------------------------------------------------------------------
; DATOS letrero_barco: SHIP DESTROYED GAME OVER
;   0x45eb..0x460a  (31 bytes)
DATA_letrero_barco:
	defb 05bh,053h,048h,049h,050h,05bh,05bh,044h,045h,053h,054h,052h,04fh,059h,045h,044h	; 45eb  [SHIP[[DESTROYED
	defb 05bh,05bh,047h,041h,04dh,045h,05bh,05bh,04fh,056h,045h,052h,05bh,05bh,024h	; 45fb  [[GAME[[OVER[[$

; ----------------------------------------------------------------------
; DATOS letrero_hora: DEADLINE REACHED GAME OVER
;   0x460a..0x4628  (30 bytes)
DATA_letrero_hora:
	defb 05bh,044h,045h,041h,044h,04ch,049h,04eh,045h,05bh,052h,045h,041h,043h,048h,045h	; 460a  [DEADLINE[REACHE
	defb 044h,05bh,05bh,047h,041h,04dh,045h,05bh,04fh,056h,045h,052h,05bh,024h	; 461a  D[[GAME[OVER[$

; ======================================================================
; CODIGO 0x4628..0x5478  (3664 bytes)
; ======================================================================


nada_en_marcha:		; Ni remolque, ni ascensor, ni aviones aparcados
	xor a			;4628
	ld (0dcb5h),a		;4629   ; 0xDCB5: el avion a remolque
	ld (0dec7h),a		;462c   ; 0xDEC7: 1: hay un avion en el ascensor
	ld (0decch),a		;462f   ; 0xDECC: 1: hay una foto en el cuadro verde
	ld (0dec8h),a		;4632   ; 0xDEC8: el boton estaba apretado
	ld (0dcb6h),a		;4635   ; 0xDCB6: los aviones aparcados
	ld (0dcb7h),a		;4638   ; 0xDCB7: el de la plaza 2
	ld (0dcb8h),a		;463b   ; 0xDCB8: el de la plaza 1
	ret			;463e
pon_camion:		; El camion, en su sitio y con sus limites
	ld bc,0d020h		;463f   ; limites X: 32 a 208
	ld de,05820h		;4642   ; limites Y: 32 a 88
	ld hl,08050h		;4645   ; en (128, 80)
	ld ix,00111h		;4648   ; un paso de un pixel cada vez. El sitio y el color dan igual: los tapan los sprites del principio (0x46A3)
	ld iy,08000h		;464c   ; sprite 0, sin animar
	call prepara_cursor		;4650   ; -> BC y DE, limites en X e Y
	ld a,02fh		;4653   ; los dos puntos del reloj
	ld (0dba8h),a		;4655   ; 0xDBA8: los dos puntos
	ld (0dbabh),a		;4658   ; 0xDBAB: los otros dos puntos
	ld bc,(0de45h)		;465b   ; borra la aguja del rumbo, que se pinta con XOR
	ld hl,(0de47h)		;465f   ; 0xDE47: y la otra
	ld e,002h		;4662
	call recta		;4664   ; -> De
	ret			;4667
pinta_cubierta:		; La pantalla del portaaviones, entera
	ld a,001h		;4668   ; fondo azul, borde amarillo
	ld b,001h		;466a
	ld c,00ah		;466c
	call colores		;466e   ; -> A tinta, B fondo, C borde
	call 00072h		;4671   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | INIGRP: SCREEN 2
	ld a,0e2h		;4674   ; E2: sprites de 16 x 16
	ld (0f3e0h),a		;4676   ; 0xF3E0: copia del registro 1
	call 00069h		;4679   ; BIOS CLRSPR - Initialises all sprites
	ld hl,09bc9h		;467c   ; los dibujos del fondo, empaquetados
	ld de,00000h		;467f
	ld bc,01800h		;4682   ; la tabla de nombres
	call desempaqueta		;4685   ; -> HL, parejas
	ld hl,09800h		;4688   ; y sus colores
	ld de,02000h		;468b   ; la tabla de colores
	ld bc,01800h		;468e   ; la tabla de nombres
	call desempaqueta		;4691   ; -> HL, parejas
	call cuadro_verde		;4694   ; el cuadro del centro, vacio
	ld hl,0a834h		;4697   ; los sprites
	ld de,03800h		;469a   ; los patrones de los sprites
	ld bc,00800h		;469d   ; 2048 bytes
	call ldirvm		;46a0   ; -> BC bytes de
	ld hl,0d882h		;46a3   ; los 32 sprites del principio
	ld de,01b00h		;46a6   ; el sprite 0: la Y
	ld b,020h		;46a9
	xor a			;46ab   ; el sprite 0
L_46AC:
	call sprite_a_vram		;46ac   ; -> Al reves
	djnz L_46AC		;46af
	call enciende_radar		;46b1   ; la antena
	call nada		;46b4   ; -> Un ret
	call pinta_tiempo		;46b7   ; el tiempo que hace
	ld bc,(0de45h)		;46ba   ; las tres agujas: rumbo...
	ld hl,(0de47h)		;46be   ; 0xDE47: y la otra
	ld e,002h		;46c1
	call recta		;46c3   ; -> De
	ld bc,(0de49h)		;46c6   ; ...viento...
	ld hl,(0de4bh)		;46ca   ; 0xDE4B: y la otra
	ld e,002h		;46cd
	call recta		;46cf   ; -> De
	ld bc,(0de4dh)		;46d2   ; ...y viento de costado
	ld hl,(0de4fh)		;46d6   ; 0xDE4F: y la otra
	ld e,002h		;46d9
	call recta		;46db   ; -> De
	call aguja_rumbo		;46de   ; al dia
	call gira_viento_ya		;46e1
	call pinta_velocidad		;46e4   ; -> SHIP VEL
	call pinta_viento		;46e7   ; -> WIND VEL
	call pinta_de_frente		;46ea   ; -> VEL
	call cuenta_aviones		;46ed   ; -> La casilla PLANES
	ld a,001h		;46f0   ; la barra de danios
	ld (0dd79h),a		;46f2   ; 0xDD79: 1: hay que repintar la barra
	call pinta_danio		;46f5   ; -> La barra DAMAGE
	call pinta_rumbo		;46f8   ; -> El barquito del centro del cuadro verde, en 16 rumbos
	ret			;46fb
pinta_cola:		; Los aviones que hay abajo, en orden de subida
	ld b,00ah		;46fc   ; diez huecos
	ld de,0dd32h		;46fe   ; 0xDD32: la cola
L_4701:
	ld a,(de)			;4701   ; hueco vacio?
	and a			;4702
	jr nz,L_4722		;4703   ; hay alguien en la cola
	ld a,00ah		;4705   ; columna 7 + 2 x hueco
	sub b			;4707
	add a,a			;4708   ; por 2
	add a,007h		;4709   ; dos caracteres por avion
	ld e,a			;470b
	ld d,017h		;470c
L_470E:
	ld a,024h		;470e   ; el 0x24 es un espacio
	ld c,041h		;4710   ; azul sobre negro
	ld hl,0d912h		;4712   ; 0xD912: las letras
	call letra		;4715   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc de			;4718
	ld a,024h		;4719   ; el caracter vacio
	call letra		;471b   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc de			;471e
	djnz L_470E		;471f   ; hasta acabar
	ret			;4721
L_4722:
	dec a			;4722   ; numero de avion, de 0 a 9
	push de			;4723   ; de 1-10 a 0-9
	ld hl,0dcc4h		;4724   ; 0xDCC4: los estados de los diez aviones
	ld d,000h		;4727
	ld e,a			;4729
	add hl,de			;472a
	ld a,(hl)			;472b   ; el estado, a la pila
	bit 7,a		;472c   ; bit 7: en el taller
	push af			;472e
	ld hl,0dd5ah		;472f   ; el color de su clase
	add hl,de			;4732
	ld c,(hl)			;4733
	ld a,00ah		;4734
	sub b			;4736
	add a,a			;4737   ; por 2
	add a,007h		;4738
	ld e,a			;473a   ; columna
	ld d,017h		;473b
	pop af			;473d
	ld a,001h		;473e
	jr z,L_4744		;4740   ; negro sobre su color, listo
	ld a,006h		;4742   ; rojo oscuro: en el taller
L_4744:
	or c			;4744   ; el avion, en dos letras: 2D y 2E
	ld c,a			;4745
	ld a,02dh		;4746   ; el caracter medio avion
	ld hl,0d912h		;4748   ; 0xD912: las letras
	call letra		;474b   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc de			;474e
	ld a,02eh		;474f   ; el caracter el otro medio
	ld hl,0d912h		;4751   ; 0xD912: las letras
	call letra		;4754   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop de			;4757
	inc de			;4758
	djnz L_4701		;4759   ; hasta acabar
	ret			;475b
corre_cola:		; El primero ha subido: los demas avanzan un sitio
	ld hl,0dd33h		;475c   ; 0xDD33: el segundo de la cola
	ld de,0dd32h		;475f   ; 0xDD32: la cola
	ld bc,00009h		;4762   ; nueve bytes
	ldir		;4765   ; el ultimo sitio queda libre
	xor a			;4767
	ld (0dd3bh),a		;4768   ; 0xDD3B: el ultimo de la cola
	ret			;476b

; ----------------------------------------------------------------------
; ===== GOBERNAR EL BARCO =====
; ----------------------------------------------------------------------
gobierna:		; A y S giran, W y Z aceleran y frenan (los cursores, si se juega con mando)
	ld hl,0de3ah		;476c   ; una de cada cuatro vueltas
	inc (hl)			;476f
	ret nz			;4770
	ld (hl),0fch		;4771
	xor a			;4773   ; el del barco o el segundo boton
	call direccion		;4774   ; lee las teclas del barco
	bit 0,a		;4777   ; bit 0: a babor
	jp nz,a_babor		;4779
	bit 1,a		;477c   ; bit 1: a estribor
	jp nz,a_estribor		;477e
	bit 2,a		;4781   ; bit 2: mas velocidad
	jp nz,acelera		;4783
	bit 3,a		;4786   ; bit 3: menos
	jp nz,frena		;4788
	ret			;478b
a_babor:
	ld a,(0dd6eh)		;478c   ; cuanto mas deprisa va, antes gira: (100 - velocidad) / 32 + 1
	and a			;478f   ; sin moverse
	ld l,a			;4790   ; cien menos la velocidad
	ld a,064h		;4791
	sub l			;4793
	srl a		;4794   ; entre 32
	srl a		;4796
	srl a		;4798
	srl a		;479a
	srl a		;479c
	inc a			;479e   ; una vuelta como poco
	ld l,a			;479f
	ld a,(0de3dh)		;47a0   ; las vueltas que lleva pulsado
	inc a			;47a3
	ld (0de3dh),a		;47a4   ; 0xDE3D: la cuenta de babor
	cp l			;47a7
	ret c			;47a8
	xor a			;47a9
	ld (0de3dh),a		;47aa   ; 0xDE3D: la cuenta de babor
	ld hl,0dd6dh		;47ad   ; el rumbo: 256 en la vuelta entera
	dec (hl)			;47b0   ; un paso menos
	ld a,(hl)			;47b1
	inc a			;47b2   ; la rosa solo se repinta cada cuatro
	and 003h		;47b3   ; de 0 a 3
	ret nz			;47b5
	ld a,(0dcb9h)		;47b6   ; en las otras pantallas no hay rosa
	and a			;47b9   ; 0?
	ret nz			;47ba
	call aguja_rumbo		;47bb   ; la aguja
	call pinta_rumbo		;47be   ; y el barco de la rosa
	ret			;47c1
a_estribor:
	ld a,(0dd6eh)		;47c2   ; 0xDD6E: la velocidad del barco
	and a			;47c5
	ld l,a			;47c6
	ld a,064h		;47c7
	sub l			;47c9
	srl a		;47ca   ; entre 32
	srl a		;47cc
	srl a		;47ce
	srl a		;47d0
	srl a		;47d2
	inc a			;47d4
	ld l,a			;47d5
	ld a,(0de3ch)		;47d6   ; su propia cuenta
	inc a			;47d9
	ld (0de3ch),a		;47da   ; 0xDE3C: la cuenta de estribor
	cp l			;47dd
	ret c			;47de
	xor a			;47df
	ld (0de3ch),a		;47e0   ; 0xDE3C: la cuenta de estribor
	ld hl,0dd6dh		;47e3   ; un paso mas
	inc (hl)			;47e6
	ld a,(hl)			;47e7
	and 003h		;47e8   ; de 0 a 3
	ret nz			;47ea
	ld a,(0dcb9h)		;47eb   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;47ee   ; 0?
	ret nz			;47ef
	call aguja_rumbo		;47f0   ; -> la aguja SHIP ANG
	call pinta_rumbo		;47f3   ; -> El barquito del centro del cuadro verde, en 16 rumbos
	ret			;47f6
acelera:
	ld a,(0de3bh)		;47f7   ; 0xDE3B: la cuenta del acelerador
	inc a			;47fa
	ld (0de3bh),a		;47fb   ; 0xDE3B: la cuenta del acelerador
	bit 0,a		;47fe   ; una de cada dos veces
	ret z			;4800
	ld a,(0dd6eh)		;4801   ; hasta 99
	inc a			;4804
	cp 064h		;4805   ; 100 seria pasarse
	ret z			;4807
	ld (0dd6eh),a		;4808   ; 0xDD6E: la velocidad del barco
L_480B:
	ld a,(0dcb9h)		;480b   ; la cifra, solo en la cubierta
	and a			;480e   ; 0?
	call z,pinta_velocidad		;480f   ; -> SHIP VEL
	ret			;4812
frena:
	ld a,(0de3bh)		;4813   ; 0xDE3B: la cuenta del acelerador
	inc a			;4816
	ld (0de3bh),a		;4817   ; 0xDE3B: la cuenta del acelerador
	bit 0,a		;481a
	ret z			;481c
	ld a,(0dd6eh)		;481d   ; no baja de 0
	and a			;4820   ; 0?
	ret z			;4821
	dec a			;4822
	ld (0dd6eh),a		;4823   ; 0xDD6E: la velocidad del barco
	jr L_480B		;4826

; ----------------------------------------------------------------------
; ===== EL VIENTO =====
; ----------------------------------------------------------------------
cambia_fuerza:		; Cuanto mas tarde es, mas a menudo cambia
	ld hl,0de44h		;4828   ; 0xDE44: la cuenta del cambio de fuerza
	inc (hl)			;482b
	ret nz			;482c
	ld a,(0ded5h)		;482d   ; la hora: a cada hora le quedan ocho vueltas menos entre cambios
	ld b,a			;4830
	ld a,00ah		;4831
	sub b			;4833   ; diez menos la hora
	add a,a			;4834   ; por 8
	add a,a			;4835   ; por ocho
	add a,a			;4836
	ld b,a			;4837
	xor a			;4838
	sub b			;4839   ; recarga la cuenta
	ld (hl),a			;483a
	ld a,r		;483b   ; y aun asi, la mitad de las veces no cambia
	bit 1,a		;483d
	ret z			;483f
	ld hl,0de41h		;4840   ; la fuerza
	ld a,(0fc9eh)		;4843   ; de 0 a 3 al azar
	and 003h		;4846   ; de 0 a 3
	ld b,a			;4848   ; sube o baja
	ld a,r		;4849   ; al azar: el registro de refresco
	bit 0,a		;484b
	jr z,L_4859		;484d
	ld a,(hl)			;484f
	sub b			;4850   ; no baja de 0
	jr c,descompone		;4851
	ld (hl),a			;4853
	call pinta_viento		;4854   ; -> WIND VEL
	jr descompone		;4857
L_4859:
	ld a,b			;4859
	add a,(hl)			;485a   ; no llega a 100
	cp 064h		;485b   ; llega a 100
	jr nc,descompone		;485d
	ld (hl),a			;485f
	call pinta_viento		;4860   ; -> WIND VEL
descompone:		; El viento respecto al barco: de costado (0xDE3F) y de frente (0xDE42)
	ld hl,0dd6dh		;4863   ; 0xDD6D: el rumbo del barco
	ld a,(0de40h)		;4866   ; direccion del viento menos rumbo
	sub (hl)			;4869
	bit 6,a		;486a   ; que cuadrante
	jr nz,L_4872		;486c   ; en la otra mitad, al reves
	and 03fh		;486e   ; de 0 a 63
	jr L_4878		;4870
L_4872:
	and 03fh		;4872   ; de 0 a 63
	ld b,a			;4874
	ld a,03fh		;4875
	sub b			;4877
L_4878:
	srl a		;4878   ; el angulo dentro del cuadrante, de 1 a 32
	inc a			;487a
	ld b,a			;487b
	ld a,(0de41h)		;487c   ; 0xDE41: la fuerza del viento
	ld e,a			;487f
	ld d,000h		;4880
	ld hl,00000h		;4882   ; fuerza x angulo...
	di			;4885
L_4886:
	add hl,de			;4886
	djnz L_4886		;4887   ; tantas veces como el angulo
	ld de,0001fh		;4889
	ld b,0ffh		;488c   ; ...entre 31
L_488E:
	inc b			;488e   ; resta 31 hasta que no se pueda
	and a			;488f   ; sin acarreo, para restar
	sbc hl,de		;4890
	jr nc,L_488E		;4892
	ei			;4894
	ld a,(0de41h)		;4895   ; 0xDE41: la fuerza del viento
	cp b			;4898   ; no puede pasar de la fuerza
	jr nc,L_489C		;4899
	ld b,a			;489b
L_489C:
	ld a,b			;489c
	ld (0de3fh),a		;489d   ; la fuerza es el limite
	ld hl,0dd6dh		;48a0   ; 0xDD6D: el rumbo del barco
	ld a,(0de40h)		;48a3   ; lo mismo con un cuarto de vuelta mas
	add a,040h		;48a6
	sub (hl)			;48a8
	bit 6,a		;48a9
	jr nz,L_48B1		;48ab
	and 03fh		;48ad   ; de 0 a 63
	jr L_48B7		;48af
L_48B1:
	and 03fh		;48b1   ; de 0 a 63
	ld b,a			;48b3
	ld a,03fh		;48b4
	sub b			;48b6
L_48B7:
	srl a		;48b7   ; entre 2
	inc a			;48b9
	ld b,a			;48ba
	ld a,(0de41h)		;48bb   ; 0xDE41: la fuerza del viento
	ld e,a			;48be
	ld d,000h		;48bf   ; multiplica
	ld hl,00000h		;48c1
	di			;48c4
L_48C5:
	add hl,de			;48c5
	djnz L_48C5		;48c6
	ld de,0001fh		;48c8
	ld b,0ffh		;48cb   ; divide
L_48CD:
	inc b			;48cd
	and a			;48ce   ; sin acarreo, para restar
	sbc hl,de		;48cf
	jr nc,L_48CD		;48d1
	ei			;48d3
	ld a,(0de41h)		;48d4   ; 0xDE41: la fuerza del viento
	cp b			;48d7
	jr nc,L_48DB		;48d8
	ld b,a			;48da
L_48DB:
	ld a,b			;48db
	ld (0de42h),a		;48dc   ; 0xDE42: el viento de frente
	ld hl,0dd6dh		;48df   ; de proa o de popa?
	ld a,(0de40h)		;48e2   ; 0xDE40: la direccion del viento
	sub (hl)			;48e5
	add a,040h		;48e6
	bit 7,a		;48e8
	jr nz,L_48F8		;48ea
	ld a,(0dd6eh)		;48ec   ; de proa: el barco suma su media velocidad
	srl a		;48ef   ; entre 2
	ld l,a			;48f1
	ld a,(0de42h)		;48f2   ; 0xDE42: el viento de frente
	add a,l			;48f5
	jr L_4906		;48f6
L_48F8:
	ld a,(0dd6eh)		;48f8   ; de popa: la resta
	srl a		;48fb   ; entre 2
	ld l,a			;48fd
	ld a,(0de42h)		;48fe   ; 0xDE42: el viento de frente
	sub l			;4901
	jr nc,L_4906		;4902
	neg		;4904   ; sin signo
L_4906:
	cp 064h		;4906   ; como mucho, 99
	jr c,L_490C		;4908
	ld a,063h		;490a
L_490C:
	ld (0de42h),a		;490c   ; 0xDE42: el viento de frente
	call pinta_de_frente		;490f   ; VEL, a la derecha
	ret			;4912
gira_viento:		; la direccion del viento
	ld hl,0de43h		;4913   ; 0xDE43: la cuenta del cambio de direccion
	inc (hl)			;4916
	ret nz			;4917
	ld (hl),0e0h		;4918   ; una de cada 32 vueltas
gira_viento_ya:		; la direccion, sin mirar la cuenta
	ld a,r		;491a   ; y una de cada cuatro veces, ni eso
	and 003h		;491c   ; de 0 a 3
	ret z			;491e
	ld a,(0fc9eh)		;491f   ; al azar, entre -2 y +2
	ld l,a			;4922
	ld a,r		;4923   ; al azar: el registro de refresco
	sub l			;4925
	and 003h		;4926   ; de 0 a 3
	sub 002h		;4928
	ld l,a			;492a
	ld a,r		;492b   ; al azar: el registro de refresco
	and 001h		;492d   ; de 0 a 1
	add a,l			;492f
	ld hl,0de40h		;4930   ; 0xDE40: la direccion del viento
	add a,(hl)			;4933   ; la direccion nueva
	ld (hl),a			;4934
	ld d,a			;4935
	ld a,(0db3bh)		;4936   ; la X de su centro: 52
	ld bc,(0de49h)		;4939   ; donde esta pintada
	ld hl,(0de4bh)		;493d   ; y la otra punta
	call mueve_aguja		;4940   ; la borra y la pinta en su sitio nuevo
	ld (0de49h),bc		;4943   ; 0xDE49: una punta de la del viento
	ld (0de4bh),hl		;4947   ; 0xDE4B: y la otra
aguja_costado:		; La aguja de X-WIND
	ld hl,0dd6dh		;494a   ; 0xDD6D: el rumbo del barco
	ld a,(0de40h)		;494d   ; viento menos rumbo
	sub (hl)			;4950
	ld (0de3eh),a		;4951   ; 0xDE3E: el viento respecto al rumbo
	ld d,a			;4954
	ld a,(0db3ch)		;4955   ; 0xDB3C: el centro de la aguja de costado
	ld bc,(0de4dh)		;4958   ; 0xDE4D: una punta de la de costado
	ld hl,(0de4fh)		;495c   ; 0xDE4F: y la otra
	call mueve_aguja		;495f   ; -> Borra la linea BC-HL y pinta la del angulo D alrededor de la X A
	ld (0de4dh),bc		;4962   ; 0xDE4D: una punta de la de costado
	ld (0de4fh),hl		;4966   ; 0xDE4F: y la otra
	ret			;4969
aguja_rumbo:		; la aguja SHIP ANG
	call descompone		;496a   ; -> El viento respecto al barco
	ld bc,(0de45h)		;496d   ; 0xDE45: una punta de la aguja del rumbo
	ld hl,(0de47h)		;4971   ; 0xDE47: y la otra
	ld a,(0dd6dh)		;4974   ; 0xDD6D: el rumbo del barco
	ld d,a			;4977
	ld a,(0db3ah)		;4978   ; 0xDB3A: el centro de la aguja del rumbo
	call mueve_aguja		;497b   ; -> Borra la linea BC-HL y pinta la del angulo D alrededor de la X A
	ld (0de45h),bc		;497e   ; 0xDE45: una punta de la aguja del rumbo
	ld (0de47h),hl		;4982   ; 0xDE47: y la otra
	jr aguja_costado		;4985
mueve_aguja:		; Borra la linea BC-HL y pinta la del angulo D alrededor de la X A
	push af			;4987
	srl d		;4988   ; entre 4
	srl d		;498a
	push de			;498c   ; 2: XOR, borra lo que habia
	ld e,002h		;498d
	call recta		;498f   ; -> De
	ld a,d			;4992   ; el angulo, de 0 a 63
	and 00fh		;4993   ; de 0 a 15
	ld e,a			;4995
	ld a,d			;4996   ; los cuadrantes impares van al reves
	ld d,000h		;4997
	bit 4,a		;4999
	jr z,L_49A1		;499b
	ld a,00fh		;499d
	sub e			;499f
	ld e,a			;49a0
L_49A1:
	ld ix,0db3dh		;49a1   ; 0xDB3D: un cuarto de circulo de radio 9
	ld iy,0db3dh		;49a5
	add iy,de		;49a9   ; desde el principio de la tabla
	ld a,00fh		;49ab   ; y el otro, desde el final
	sub e			;49ad
	ld e,a			;49ae
	add ix,de		;49af
	pop de			;49b1   ; lo que se guardo
	pop bc			;49b2
	ld c,07eh		;49b3   ; el centro: linea 126
	ld a,d			;49b5   ; segun el cuadrante, con un signo o con otro
	bit 5,a		;49b6
	ld a,(ix+000h)		;49b8
	jr z,L_49BF		;49bb
	neg		;49bd   ; hacia el otro lado
L_49BF:
	add a,b			;49bf   ; X
	ld h,a			;49c0   ; desde el centro
	ld a,d			;49c1
	sub 010h		;49c2
	bit 5,a		;49c4
	ld a,(iy+000h)		;49c6
	jr z,L_49CD		;49c9
	neg		;49cb
L_49CD:
	add a,c			;49cd   ; Y
	ld l,a			;49ce
	ld e,002h		;49cf
	call recta		;49d1   ; y la pinta, tambien con XOR
	ret			;49d4

; ----------------------------------------------------------------------
; ===== EL BARCO AVANZA =====
; ----------------------------------------------------------------------
avanza:		; el barco avanza
	ld a,(0dd6eh)		;49d5   ; parado?
	and a			;49d8   ; 0?
	ret z			;49d9
	ld hl,0de51h		;49da   ; la cuenta que da el paso
	inc (hl)			;49dd
	ret nz			;49de
	add a,a			;49df   ; 0x37 + 2 x velocidad: cuanto mas deprisa, menos vueltas entre pasos
	add a,037h		;49e0
	ld (hl),a			;49e2
	ld iy,0de56h		;49e3   ; el paso en X y en Y para los 16 rumbos
	ld ix,0de56h		;49e7   ; 0xDE56: los pasos del barco
	ld d,000h		;49eb
	ld a,(0dd6dh)		;49ed   ; el rumbo entre 4, en palabras
	srl a		;49f0   ; entre 8
	srl a		;49f2
	srl a		;49f4
	and 0feh		;49f6   ; fuera los 1 bits de abajo
	ld e,a			;49f8
	add iy,de		;49f9   ; un cuarto de vuelta mas para la X
	add a,008h		;49fb
	and 01fh		;49fd   ; en el circulo de 16
	ld e,a			;49ff
	add ix,de		;4a00
	ld e,(ix+000h)		;4a02   ; paso en X
	ld d,(ix+001h)		;4a05
	ld c,(iy+000h)		;4a08   ; paso en Y
	ld b,(iy+001h)		;4a0b
	ld hl,00000h		;4a0e   ; de momento, no se ha movido
	ld (0dd69h),hl		;4a11   ; 0xDD69: lo que se ha movido en X
	ld (0dd6bh),hl		;4a14   ; 0xDD6B: lo que se ha movido en Y
	ld hl,(0dd65h)		;4a17   ; X nueva
	add hl,de			;4a1a
	ld a,h			;4a1b   ; entre 0x0D y 0x73
	cp 00dh		;4a1c   ; es menor que 13
	jr c,L_4A42		;4a1e
	cp 074h		;4a20   ; llega a 116
	jr nc,L_4A42		;4a22
	ld (0dd69h),de		;4a24   ; vale
	ld (0dd65h),hl		;4a28   ; 0xDD65: la X del barco
	ld hl,(0dd67h)		;4a2b   ; Y nueva
	add hl,bc			;4a2e
	ld a,h			;4a2f   ; entre 0x04 y 0x6A
	cp 004h		;4a30   ; es menor que 4
	jr c,L_4A42		;4a32
	ld a,h			;4a34
	cp 06bh		;4a35   ; llega a 107
	jr nc,L_4A42		;4a37
	ld (0dd6bh),bc		;4a39   ; 0xDD6B: lo que se ha movido en Y
	ld (0dd67h),hl		;4a3d   ; 0xDD67: la Y del barco
	jr L_4A5F		;4a40
L_4A42:
	xor a			;4a42   ; el borde del mar: el barco se para en seco
	ld (0dd6eh),a		;4a43   ; 0xDD6E: la velocidad del barco
	call guarda_psg		;4a46   ; -> Los 14 registros, a 0xDF9C
	ld hl,0de52h		;4a49   ; y lo dicen: las voces 0, 3, 4 y 5
	ld b,004h		;4a4c
L_4A4E:
	ld a,(hl)			;4a4e
	call voz		;4a4f   ; -> Dice la grabacion A
	inc hl			;4a52
	djnz L_4A4E		;4a53
	call repone_psg		;4a55   ; repone el sonido
	ld a,(0dcb9h)		;4a58   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;4a5b   ; 0?
	call z,pinta_velocidad		;4a5c   ; -> SHIP VEL
L_4A5F:
	ld a,(0dcb9h)		;4a5f   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;4a62   ; 0?
	call z,pinta_rumbo		;4a63   ; -> El barquito del centro del cuadro verde, en 16 rumbos
	ld a,(0dcb9h)		;4a66   ; en la carta, el barco se mueve por el dibujo
	cp 001h		;4a69   ; es igual a 1
	call z,pinta_barco_carta		;4a6b   ; -> el barco, en la carta

; ----------------------------------------------------------------------
; Los aviones que dan vueltas esperando para aterrizar (bit 1) van con el barco.
; ----------------------------------------------------------------------
mueve_a_los_que_esperan:
	ld ix,0dcc4h		;4a6e   ; 0xDCC4: los estados de los diez aviones
	ld b,00ah		;4a72
L_4A74:
	bit 1,(ix+064h)		;4a74   ; bit 1: esperando
	jr z,L_4A9C		;4a78
	ld l,(ix+032h)		;4a7a   ; su X
	ld h,(ix+03ch)		;4a7d   ; el avion que espera
	ld de,(0dd69h)		;4a80   ; lo que ha avanzado el barco
	add hl,de			;4a84
	ld (ix+032h),l		;4a85   ; su X, el byte bajo
	ld (ix+03ch),h		;4a88   ; su X nueva
	ld l,(ix+046h)		;4a8b   ; y su Y
	ld h,(ix+050h)		;4a8e   ; su Y, el byte alto
	ld de,(0dd6bh)		;4a91   ; 0xDD6B: lo que se ha movido en Y
	add hl,de			;4a95   ; su Y nueva
	ld (ix+046h),l		;4a96   ; su Y, el byte bajo
	ld (ix+050h),h		;4a99   ; su Y, el byte alto
L_4A9C:
	inc ix		;4a9c
	djnz L_4A74		;4a9e   ; los diez
mira_zona:		; Demasiado cerca de las islas?
	ld c,000h		;4aa0   ; C juntara de que lados
	ld hl,(0dd65h)		;4aa2   ; 0xDD65: la X del barco
	ld de,(0dbafh)		;4aa5   ; 0xDBAF: la X de la esquina de las islas
	and a			;4aa9   ; al oeste de la esquina de las islas?
	sbc hl,de		;4aaa
	jr c,L_4ABC		;4aac
	ld de,03600h		;4aae   ; a menos de 0x36 al este
	and a			;4ab1   ; sin acarreo, para restar
	sbc hl,de		;4ab2
	jr nc,L_4B15		;4ab4
	ld a,c			;4ab6   ; bit 1
	or 002h		;4ab7
	ld c,a			;4ab9
	jr L_4ACF		;4aba
L_4ABC:
	ld hl,(0dd65h)		;4abc   ; 0xDD65: la X del barco
	ex de,hl			;4abf
	and a			;4ac0   ; sin acarreo, para restar
	sbc hl,de		;4ac1
	ld de,01600h		;4ac3   ; a menos de 0x16 al oeste
	and a			;4ac6   ; sin acarreo, para restar
	sbc hl,de		;4ac7
	jr nc,L_4B15		;4ac9
	ld a,c			;4acb   ; bit 0
	or 001h		;4acc
	ld c,a			;4ace
L_4ACF:
	ld hl,(0dd67h)		;4acf   ; 0xDD67: la Y del barco
	ld de,(0dbb1h)		;4ad2   ; 0xDBB1: la Y de la esquina de las islas
	and a			;4ad6   ; sin acarreo, para restar
	sbc hl,de		;4ad7
	jr c,L_4AE9		;4ad9
	ld de,03300h		;4adb   ; a menos de 0x33 al sur
	and a			;4ade   ; sin acarreo, para restar
	sbc hl,de		;4adf
	jr nc,L_4B15		;4ae1
	ld a,c			;4ae3   ; bit 3
	or 008h		;4ae4
	ld c,a			;4ae6
	jr L_4AFC		;4ae7
L_4AE9:
	ld hl,(0dd67h)		;4ae9   ; 0xDD67: la Y del barco
	ex de,hl			;4aec
	and a			;4aed   ; sin acarreo, para restar
	sbc hl,de		;4aee
	ld de,02200h		;4af0   ; a menos de 0x22 al norte
	and a			;4af3   ; sin acarreo, para restar
	sbc hl,de		;4af4
	jr nc,L_4B15		;4af6
	ld a,c			;4af8   ; bit 2
	or 004h		;4af9
	ld c,a			;4afb
L_4AFC:
	ld a,(0dd6fh)		;4afc   ; ya estaba dentro?
	and a			;4aff
	ld a,c			;4b00
	ld (0dd6fh),a		;4b01   ; 0xDD6F: si esta en la zona de las islas, y por que lados
	ret nz			;4b04
	ld a,001h		;4b05   ; acaba de entrar: voces 1, 8 y 9
	call voz		;4b07   ; -> Dice la grabacion A
	ld a,008h		;4b0a   ; la voz 8: "bajo", segun donde suena
	call voz		;4b0c   ; -> Dice la grabacion A
	ld a,009h		;4b0f   ; la voz 9: "ataque", segun donde suena
	call voz		;4b11   ; -> Dice la grabacion A
	ret			;4b14
L_4B15:
	xor a			;4b15   ; fuera: nadie le dispara
	ld (0dd6fh),a		;4b16   ; 0xDD6F: si esta en la zona de las islas, y por que lados
	ret			;4b19
pinta_rumbo:		; El barquito del centro del cuadro verde, en 16 rumbos
	ld a,(0decch)		;4b1a   ; 0xDECC: 1: hay una foto en el cuadro verde
	and a			;4b1d   ; 0?
	ret nz			;4b1e
	ld a,(0dd6dh)		;4b1f   ; dos sprites, uno encima del otro
	srl a		;4b22   ; entre 4
	srl a		;4b24
	and 0fch		;4b26   ; patrones 60 a 9C
	add a,060h		;4b28
	ld hl,01b17h		;4b2a
	push af			;4b2d   ; color 14, gris
	ld a,00eh		;4b2e   ; el valor que va a la VRAM: 14
	call escribe		;4b30   ; -> WRTVRM
	pop af			;4b33   ; el patron
	dec hl			;4b34
	call escribe		;4b35   ; -> WRTVRM
	dec hl			;4b38   ; X: 128
	ld a,080h		;4b39   ; el valor que va a la VRAM: 128
	call escribe		;4b3b   ; -> WRTVRM
	dec hl			;4b3e   ; Y: 132
	ld a,084h		;4b3f   ; el valor que va a la VRAM: 132
	call escribe		;4b41   ; -> WRTVRM
	ret			;4b44

; ----------------------------------------------------------------------
; ===== EL RELOJ =====
; ----------------------------------------------------------------------
interrupcion_reloj:		; Gancho H.KEYI: cada dos cuadros, un segundo del juego
	call gira_radar		;4b45   ; la antena
	ld hl,0de76h		;4b48   ; uno de cada dos cuadros
	inc (hl)			;4b4b
	ret nz			;4b4c
	ld (hl),0feh		;4b4d
	ld b,006h		;4b4f   ; seis cifras
	ld ix,0dba5h		;4b51   ; desde las unidades de los segundos
	ld hl,0de7ch		;4b55   ; los topes: 10, 6, 10, 6, 10, 10
L_4B58:
	inc (ix+000h)		;4b58   ; una mas
	ld a,(ix+000h)		;4b5b
	cp (hl)			;4b5e   ; llega al tope?
	ret c			;4b5f
	sub (hl)			;4b60   ; pasa a 0 y sigue con la de la izquierda
	ld (ix+000h),a		;4b61
	dec ix		;4b64
	dec hl			;4b66
	djnz L_4B58		;4b67   ; hasta acabar
	ret			;4b69
pinta_reloj:		; HH:MM:SS, si ha cambiado el segundo
	call guarda_todo		;4b6a   ; -> que los registros, salvo A, vuelvan como estaban
	call pinta_radar		;4b6d   ; de paso, la antena
	call olas		;4b70   ; y las olas
	ld a,(0dba5h)		;4b73   ; 0xDBA5: las unidades de los segundos
	ld c,a			;4b76
	ld a,(0de7dh)		;4b77   ; 0xDE7D: el segundo pintado
	cp c			;4b7a
	ret z			;4b7b
	ld a,c			;4b7c
	ld (0de7dh),a		;4b7d   ; 0xDE7D: el segundo pintado
	ld de,0dba6h		;4b80   ; lo separa en tres parejas con los dos puntos en medio
	ld hl,0dba0h		;4b83   ; 0xDBA0: las decenas de las horas
	ld bc,00002h		;4b86
	ldir		;4b89   ; copia
	inc de			;4b8b
	ld bc,00002h		;4b8c
	ldir		;4b8f   ; copia
	inc de			;4b91
	ld bc,00002h		;4b92
	ldir		;4b95   ; copia
	ld hl,0dba6h		;4b97   ; ocho letras
	ld b,008h		;4b9a
	ld de,00217h		;4b9c   ; fila 2, columna 23
L_4B9F:
	ld a,(hl)			;4b9f
	push hl			;4ba0
	ld hl,0d912h		;4ba1   ; amarillo sobre negro
	ld c,061h		;4ba4   ; rojo oscuro sobre negro
	call letra		;4ba6   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;4ba9
	inc de			;4baa
	inc hl			;4bab
	djnz L_4B9F		;4bac   ; hasta acabar
	ret			;4bae

; ----------------------------------------------------------------------
; ===== EL CAMION =====
; Antes de moverlo se le recortan los limites: 0xDE8D y 0xDEA1 dicen, segun la columna, hasta donde se puede subir y bajar, y las dos tablas siguientes hacen lo mismo con las filas. Asi no se cae de la cubierta.
; ----------------------------------------------------------------------
conduce:		; El camion: se mueve, gira y arrastra el avion
	ld hl,01b00h		;4baf   ; su Y
	call lee		;4bb2   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 018h		;4bb5   ; desde la 24, en casillas de 8
	srl a		;4bb7   ; entre 8
	srl a		;4bb9
	srl a		;4bbb
	ld h,000h		;4bbd
	ld l,a			;4bbf
	ld de,0dfb2h		;4bc0   ; 0xDFB2: los limites de ahora
	ld bc,0de8dh		;4bc3   ; 0xDE8D: las orillas izquierda y derecha
	add hl,bc			;4bc6
	ldi		;4bc7   ; el tope izquierdo para esta fila
	ld bc,00007h		;4bc9   ; ocho mas alla...
	add hl,bc			;4bcc
	ldi		;4bcd   ; ...el derecho
	ld hl,01b01h		;4bcf   ; su X
	call lee		;4bd2   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 028h		;4bd5   ; desde la 40, en casillas de 8
	srl a		;4bd7   ; entre 8
	srl a		;4bd9
	srl a		;4bdb
	ld h,000h		;4bdd
	ld l,a			;4bdf
	ld bc,0de9dh		;4be0   ; 0xDE9D: las orillas de arriba y abajo
	add hl,bc			;4be3   ; el tope de arriba para esta columna
	ldi		;4be4
	ld bc,00014h		;4be6   ; 21 mas alla...
	add hl,bc			;4be9
	ldi		;4bea   ; ...el de abajo
	ld a,001h		;4bec   ; la direccion de la palanca, en bits
	call direccion		;4bee   ; -> A <> 0
	and a			;4bf1
	push af			;4bf2   ; si la aprietan, el motor suena
	call nz,motor_suena		;4bf3   ; -> el motor del camion, en marcha
	pop af			;4bf6
	push af			;4bf7   ; si no, se calla
	call z,motor_calla		;4bf8   ; -> el motor del camion, callado
	pop af			;4bfb
	call mueve_cursor		;4bfc   ; y lo mueve
	ld a,(0df40h)		;4bff   ; que mando se eligio
	call 000d5h		;4c02   ; BIOS GTSTCK - Returns the joystick status | GTSTCK: 1 a 8
	and a			;4c05
	ret z			;4c06
	dec a			;4c07   ; ocho direcciones: 0 es arriba...
	xor 004h		;4c08   ; ...y el patron 0x40 mas 4 x la direccion contraria: marcha atras
	add a,a			;4c0a   ; por 4
	add a,a			;4c0b
	ld e,a			;4c0c
	ld hl,01b02h		;4c0d   ; su patron
	call lee		;4c10   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	and 01fh		;4c13   ; ya mira ahi?
	cp e			;4c15
	ret z			;4c16
	ld d,a			;4c17   ; D, donde mira; E, donde quiere mirar
	push de			;4c18
L_4C19:
	ld a,d			;4c19
	and a			;4c1a
	jr z,L_4C29		;4c1b
	ld a,d			;4c1d   ; por que lado llega antes
	sub 004h		;4c1e
	ld d,a			;4c20
	ld a,e			;4c21
	sub 004h		;4c22
	and 01fh		;4c24   ; de 0 a 31
	ld e,a			;4c26
	jr L_4C19		;4c27
L_4C29:
	ld a,e			;4c29   ; la diferencia
	sub d			;4c2a
	pop de			;4c2b
	bit 4,a		;4c2c   ; mas de media vuelta: al reves
	jr nz,L_4C38		;4c2e
L_4C30:
	ld a,d			;4c30   ; gira de 45 en 45 grados a un lado
	add a,004h		;4c31
	call gira_camion		;4c33   ; -> Un octavo de vuelta, con lo que lleve detras
	jr L_4C30		;4c36
L_4C38:
	ld a,d			;4c38   ; o al otro
	sub 004h		;4c39
	call gira_camion		;4c3b   ; -> Un octavo de vuelta, con lo que lleve detras
	jr L_4C38		;4c3e
gira_camion:		; Un octavo de vuelta, con lo que lleve detras
	and 01fh		;4c40   ; de 0 a 31
	and 01fh		;4c42   ; de 0 a 31
	ld d,a			;4c44   ; los patrones del camion: 40 a 5C
	add a,040h		;4c45
	ld hl,01b02h		;4c47   ; el patron del sprite 0
	call escribe		;4c4a   ; -> WRTVRM
	ld h,a			;4c4d   ; lleva algo?
	ld a,(0dcb5h)		;4c4e   ; 0xDCB5: el avion a remolque
	and a			;4c51
	ld a,h			;4c52
	jr z,L_4C96		;4c53
	push de			;4c55   ; el sprite del avion
	push af			;4c56
	call sprite_del_avion		;4c57   ; -> HL, su sprite en la VRAM
	inc hl			;4c5a   ; 2 bytes mas alla
	inc hl			;4c5b
	pop af			;4c5c   ; del patron del camion...
	sub 030h		;4c5d
	and 01fh		;4c5f   ; de 0 a 31
	sla a		;4c61   ; ...al del avion, que tiene 16 rumbos
	call escribe		;4c63   ; -> WRTVRM
	ld de,01b02h		;4c66   ; y su sitio: pegado al camion
	ex de,hl			;4c69
	call lee		;4c6a   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 040h		;4c6d   ; la direccion, en palabras
	srl a		;4c6f   ; entre 2
	ld c,a			;4c71
	ld b,000h		;4c72
	ld ix,0df02h		;4c74   ; 0xDF02: ocho pares (dY, dX)
	add ix,bc		;4c78
	dec de			;4c7a
	dec de			;4c7b
	dec hl			;4c7c   ; 2 bytes mas atras
	dec hl			;4c7d   ; de vuelta a la Y del camion
	call lee		;4c7e   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	add a,(ix+000h)		;4c81   ; Y del avion
	ex de,hl			;4c84
	call escribe		;4c85   ; -> WRTVRM
	ex de,hl			;4c88
	inc de			;4c89
	inc hl			;4c8a
	call lee		;4c8b   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	add a,(ix+001h)		;4c8e   ; X del avion
	ex de,hl			;4c91
	call escribe		;4c92   ; -> WRTVRM
	pop de			;4c95
L_4C96:
	ld bc,00800h		;4c96   ; espera un poco entre octavo y octavo
L_4C99:
	dec bc			;4c99
	push bc			;4c9a
	ld a,c			;4c9b   ; sin parar el reloj
	and a			;4c9c
	call z,pinta_reloj		;4c9d   ; -> HH
	pop bc			;4ca0
	ld a,b			;4ca1   ; queda algo?
	or c			;4ca2
	jr nz,L_4C99		;4ca3
	ld a,d			;4ca5   ; mira ya donde queria?
	cp e			;4ca6
	ret nz			;4ca7
	pop af			;4ca8   ; si: vuelve al que llamo a 0x4BAF
	ret			;4ca9
motor_suena:		; el motor del camion, en marcha
	call guarda_todo		;4caa   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0de8ch)		;4cad   ; ya suena
	and a			;4cb0   ; 0?
	ret nz			;4cb1
	ld a,001h		;4cb2
	ld (0de8ch),a		;4cb4   ; 0xDE8C: 1: el motor suena
	ld hl,0de7eh		;4cb7   ; 14 registros del PSG
	call pon_psg		;4cba   ; -> Los 14 registros desde HL
	ret			;4cbd
motor_calla:		; el motor del camion, callado
	call guarda_todo		;4cbe   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0de8ch)		;4cc1   ; ya esta callado
	and a			;4cc4   ; 0?
	ret z			;4cc5
	xor a			;4cc6
	ld (0de8ch),a		;4cc7   ; 0xDE8C: 1: el motor suena
	jr L_4CCF		;4cca
calla:		; Todos los registros a 0 y los tres canales cerrados
	call guarda_todo		;4ccc   ; -> que los registros, salvo A, vuelvan como estaban
L_4CCF:
	ld b,007h		;4ccf
	xor a			;4cd1
	ld e,a			;4cd2
	dec a			;4cd3
L_4CD4:
	inc a			;4cd4   ; registros 0 a 6
	call 00093h		;4cd5   ; BIOS WRTPSG - Writes data to PSG-register
	djnz L_4CD4		;4cd8
	inc a			;4cda   ; registro 7: tonos y ruidos, fuera
	ld e,0bfh		;4cdb   ; el valor: 0xBF
	call 00093h		;4cdd   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,000h		;4ce0   ; y del 8 al 13
	ld b,006h		;4ce2
L_4CE4:
	inc a			;4ce4
	call 00093h		;4ce5   ; BIOS WRTPSG - Writes data to PSG-register
	djnz L_4CE4		;4ce8   ; hasta acabar
	ret			;4cea

; ----------------------------------------------------------------------
; ===== EL TRABAJO DE CUBIERTA: SUBIR, DEJAR, RECOGER, BAJAR Y LANZAR =====
; ----------------------------------------------------------------------
faena:		; Con el boton, segun donde este el camion
	ld a,(0dec7h)		;4ceb   ; hay un avion subiendo en el ascensor de la izquierda?
	and a			;4cee   ; 0?
	jp nz,sube_ascensor		;4cef
	ld a,(0dec8h)		;4cf2   ; el boton de la vuelta anterior
	and a			;4cf5   ; 0?
	jr z,L_4D03		;4cf6
	ld a,001h		;4cf8   ; hay que soltarlo antes de volver a apretar
	call boton		;4cfa   ; -> A <> 0
	and a			;4cfd
	ret nz			;4cfe
	ld (0dec8h),a		;4cff   ; 0xDEC8: el boton estaba apretado
	ret			;4d02
L_4D03:
	ld a,001h		;4d03   ; boton del mando elegido
	call boton		;4d05   ; -> A <> 0
	and a			;4d08
	ret z			;4d09
	ld (0dec8h),a		;4d0a   ; 0xDEC8: el boton estaba apretado
	ld a,(0dcb5h)		;4d0d   ; lleva un avion a remolque?
	and a			;4d10   ; 0?
	jp nz,suelta		;4d11
	call en_el_ascensor		;4d14   ; esta en el ascensor de la izquierda?
	jp nz,recoge		;4d17
	ld hl,0db94h		;4d1a   ; en cubierta caben tres: busca sprite libre
	ld b,003h		;4d1d   ; busca un 0
L_4D1F:
	ld a,(hl)			;4d1f
	and a			;4d20
	jr z,L_4D27		;4d21
	inc hl			;4d23   ; ocupado
	djnz L_4D1F		;4d24   ; hasta acabar
	ret			;4d26
L_4D27:
	ld a,(0dd32h)		;4d27   ; y que haya alguno abajo
	and a			;4d2a   ; 0?
	ret z			;4d2b
	ld a,001h		;4d2c   ; el ascensor se pone en marcha
	ld (0dec7h),a		;4d2e   ; 0xDEC7: 1: hay un avion en el ascensor
	ld (0decch),a		;4d31   ; nada de misiles en el cuadro verde: va la foto del avion
	push bc			;4d34
	ld hl,03800h		;4d35   ; 0x3800: la foto del caza (aviones 1 a 4), en la pagina 0 del cartucho
	ld a,(0dd32h)		;4d38   ; 0xDD32: la cola
	cp 005h		;4d3b   ; es menor que 5
	jr c,L_4D49		;4d3d
	ld hl,0b834h		;4d3f   ; 0xB834: la del explorador (5 a 8)
	cp 009h		;4d42   ; es menor que 9
	jr c,L_4D49		;4d44
	ld hl,0c034h		;4d46   ; 0xC034: la del bombardero (9 y 10)
L_4D49:
	ld de,00e48h		;4d49   ; la foto, en el cuadro verde
	push hl			;4d4c
	ex de,hl			;4d4d
	push de			;4d4e   ; lo guarda para luego
	push hl			;4d4f
	call cuadro_blanco		;4d50   ; borra lo que hubiera
	pop hl			;4d53   ; lo que se guardo
	pop de			;4d54
	call copia_cuadro		;4d55   ; primero el dibujo
	pop hl			;4d58
	ld de,00400h		;4d59   ; y 0x400 mas alla, sus colores
	add hl,de			;4d5c
	ld de,02e48h		;4d5d
	ex de,hl			;4d60
	call copia_cuadro		;4d61   ; -> De DE a la VRAM en HL
	pop bc			;4d64
	ld a,003h		;4d65   ; el sprite libre: 2, 3 o 4
	sub b			;4d67
	sla a		;4d68   ; por 4
	sla a		;4d6a
	ld c,a			;4d6c
	ld b,000h		;4d6d
	push bc			;4d6f
	ld hl,0dabah		;4d70   ; el avion visto desde arriba, pequenio: crecera al subir
	ld de,03f00h		;4d73   ; los patrones E0 a FF
	ld bc,00020h		;4d76   ; 32 bytes
	call ldirvm		;4d79   ; -> BC bytes de
	pop bc			;4d7c
	ld hl,01b08h		;4d7d   ; su sprite
	add hl,bc			;4d80
	ld a,0b0h		;4d81   ; se ve primero abajo a la izquierda, en la casilla LIFT
	call escribe		;4d83   ; -> WRTVRM
	inc hl			;4d86
	ld a,008h		;4d87   ; X
	call escribe		;4d89   ; -> WRTVRM
	inc hl			;4d8c
	ld a,0e0h		;4d8d   ; patron
	call escribe		;4d8f   ; -> WRTVRM
	inc hl			;4d92
	ld de,03738h		;4d93   ; y el color, el de la clase de avion
	ex de,hl			;4d96
	call lee		;4d97   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;4d9a
	ld c,a			;4d9b
	and 00fh		;4d9c   ; de 0 a 15
	cp 006h		;4d9e   ; es igual a 6
	jr z,L_4DAD		;4da0
	ld a,c			;4da2   ; el nibble que toca
	and 0f0h		;4da3   ; fuera los 4 bits de abajo
	srl a		;4da5   ; entre 16
	srl a		;4da7
	srl a		;4da9
	srl a		;4dab
L_4DAD:
	call escribe		;4dad   ; -> WRTVRM
	dec hl			;4db0   ; vuelve a la Y del sprite
	dec hl			;4db1
	dec hl			;4db2
	ld (0decah),hl		;4db3   ; 0xDECA: su sprite
	ld a,(0dd32h)		;4db6   ; el numero del avion
	ld (0dec9h),a		;4db9   ; 0xDEC9: el avion que sube
	call corre_cola		;4dbc   ; sale de la cola
	call pinta_cola		;4dbf   ; -> Los aviones que hay abajo, en orden de subida
	ret			;4dc2
recoge:		; El camion vacio: hay un avion aparcado debajo?
	ld b,000h		;4dc3   ; donde esta el camion
	call casilla_de_sprite		;4dc5   ; -> D y E, fila y columna del sprite B, en casillas de 8
	call en_que_plaza		;4dc8   ; en cual de las tres plazas
	ld a,b			;4dcb   ; FF: en ninguna
	inc a			;4dcc
	ret z			;4dcd
	dec b			;4dce   ; la plaza
	ld e,b			;4dcf
	ld d,000h		;4dd0
	ld ix,0dcb6h		;4dd2   ; 0xDCB6: los aviones aparcados
	add ix,de		;4dd6   ; y el avion que tiene
	ld a,(ix+000h)		;4dd8
	and a			;4ddb
	ret z			;4ddc
	ld (0dcb5h),a		;4ddd   ; a remolque
	call estado_del_avion		;4de0   ; -> HL, el estado del avion a remolque
	ld a,(hl)			;4de3   ; deja de estar aparcado
	res 6,a		;4de4   ; a remolque desde ahora
	set 4,a		;4de6
	ld (hl),a			;4de8   ; la plaza queda libre
	ld (ix+000h),000h		;4de9
	ret			;4ded
en_que_plaza:		; B = 3, 2 o 1 si (D, E) cae en una plaza; FF si no
	ld b,003h		;4dee
	ld hl,0decfh		;4df0   ; 0xDECF: las tres plazas
L_4DF3:
	ld a,e			;4df3   ; columna, o la de al lado
	sub (hl)			;4df4
	jr z,L_4E00		;4df5
	dec a			;4df7
	jr z,L_4E00		;4df8
	inc hl			;4dfa   ; 2 bytes mas alla
L_4DFB:
	inc hl			;4dfb
	djnz L_4DF3		;4dfc
	dec b			;4dfe
	ret			;4dff
L_4E00:
	inc hl			;4e00   ; fila, o la de al lado
	ld a,d			;4e01
	sub (hl)			;4e02
	ret z			;4e03
	dec a			;4e04
	jr nz,L_4DFB		;4e05
	ret			;4e07
donde_el_avion:		; La casilla del avion que va a remolque
	call estado_del_avion		;4e08   ; su estado
	ld a,(hl)			;4e0b   ; bits 2 y 3: su sprite
	srl a		;4e0c   ; entre 4
	srl a		;4e0e
	and 003h		;4e10   ; de 0 a 3
	add a,002h		;4e12
	ld b,a			;4e14
	call casilla_de_sprite		;4e15   ; -> D y E, fila y columna del sprite B, en casillas de 8
	ret			;4e18
suelta:		; Con un avion a remolque
	call donde_el_avion		;4e19   ; donde cae el avion
	call en_que_plaza		;4e1c   ; sobre una plaza?
	ld a,b			;4e1f
	inc a			;4e20
	jr z,al_ascensor		;4e21
	ld ix,0dcb6h		;4e23   ; esta libre?
	ld d,000h		;4e27
	ld e,b			;4e29
	dec e			;4e2a
	add ix,de		;4e2b
	ld a,(ix+000h)		;4e2d
	and a			;4e30
	ret nz			;4e31
	ld a,(0dcb5h)		;4e32   ; se queda en ella
	ld (ix+000h),a		;4e35
	call estado_del_avion		;4e38   ; -> HL, el estado del avion a remolque
	ld a,(hl)			;4e3b   ; en su estado: aparcado (bit 6)
	res 4,a		;4e3c
	set 6,a		;4e3e
	and 0fch		;4e40   ; fuera los 2 bits de abajo
	or b			;4e42
	ld (hl),a			;4e43
	and 00ch		;4e44   ; bits 2 y 3: el sprite
	ld e,a			;4e46
	ld d,000h		;4e47
	xor a			;4e49
	ld (0dcb5h),a		;4e4a   ; el camion queda libre
	ld hl,01b08h		;4e4d   ; el sprite, al centro de la plaza
	add hl,de			;4e50
	ld ix,0decfh		;4e51   ; 0xDECF: las tres plazas
	ld d,000h		;4e55
	ld a,003h		;4e57
	sub b			;4e59
	sla a		;4e5a   ; por 2
	ld e,a			;4e5c
	add ix,de		;4e5d
	ld a,(ix+001h)		;4e5f   ; X e Y de la plaza, en casillas
	inc a			;4e62   ; x 8 y dos mas
	sla a		;4e63   ; por 8
	sla a		;4e65
	sla a		;4e67
	add a,002h		;4e69
	call escribe		;4e6b   ; -> WRTVRM
	inc hl			;4e6e
	ld a,(ix+000h)		;4e6f
	sla a		;4e72   ; por 8
	sla a		;4e74
	sla a		;4e76
	add a,002h		;4e78
	call escribe		;4e7a   ; -> WRTVRM
	inc hl			;4e7d   ; patron 0: mirando arriba
	xor a			;4e7e   ; el valor que va a la VRAM: 0
	call escribe		;4e7f   ; -> WRTVRM
	xor a			;4e82   ; vuelve el cuadro verde
	ld (0decch),a		;4e83   ; 0xDECC: 1: hay una foto en el cuadro verde
	call limpia_centro		;4e86   ; -> El cuadro verde vacio, con el barco y todo lo que vuela
	ret			;4e89
al_ascensor:		; Bajarlo por el ascensor de la derecha
	ld a,e			;4e8a   ; columna 20, o la de al lado
	sub 014h		;4e8b
	jr z,L_4E93		;4e8d
	dec a			;4e8f
	jp nz,a_la_catapulta		;4e90
L_4E93:
	ld a,d			;4e93   ; fila 8, o la de al lado
	sub 008h		;4e94
	jr z,L_4E9C		;4e96
	dec a			;4e98
	jp nz,a_la_catapulta		;4e99
L_4E9C:
	call estado_del_avion		;4e9c   ; -> HL, el estado del avion a remolque
	ld iy,0dd32h		;4e9f   ; un hueco en la cola
	ld b,00ah		;4ea3
L_4EA5:
	ld a,(iy+000h)		;4ea5
	and a			;4ea8   ; busca un 0
	jr z,L_4EB0		;4ea9
	inc iy		;4eab
	djnz L_4EA5		;4ead   ; hasta acabar
	ret			;4eaf
L_4EB0:
	ld a,00ah		;4eb0   ; su sitio en la cola
	sub b			;4eb2
	ld b,a			;4eb3
	ld a,(hl)			;4eb4   ; su estado
	ld c,a			;4eb5
	push af			;4eb6   ; los registros, a la pila
	push hl			;4eb7
	push bc			;4eb8
	ld hl,0dabah		;4eb9   ; el dibujo que ira menguando
	ld de,03f00h		;4ebc   ; los patrones E0 a FF
	ld bc,00020h		;4ebf   ; 32 bytes
	call ldirvm		;4ec2   ; -> BC bytes de
	pop bc			;4ec5   ; su plaza de cubierta queda libre
	push bc			;4ec6
	ld a,c			;4ec7
	and 00ch		;4ec8   ; bits 2 y 3: el sprite
	srl a		;4eca   ; entre 4
	srl a		;4ecc
	ld e,a			;4ece
	ld d,000h		;4ecf
	ld hl,0db94h		;4ed1   ; 0xDB94: los tres sprites de cubierta
	add hl,de			;4ed4
	ld (hl),000h		;4ed5
	ld hl,01b0ah		;4ed7   ; su sprite
	ld a,c			;4eda
	and 00ch		;4edb   ; bits 2 y 3: el sprite
	ld e,a			;4edd
	add hl,de			;4ede
	ld a,0e0h		;4edf   ; el valor que va a la VRAM: 224
	call escribe		;4ee1   ; -> WRTVRM
	dec hl			;4ee4   ; 2 bytes mas atras
	dec hl			;4ee5
	ld (0decah),hl		;4ee6   ; 0xDECA: su sprite
	ld a,048h		;4ee9   ; Y: 72
	call escribe		;4eeb   ; -> WRTVRM
	inc hl			;4eee
	ld a,0a6h		;4eef   ; X: 166
	call escribe		;4ef1   ; -> WRTVRM
	call crece		;4ef4   ; baja: cuatro dibujos, del grande al pequenio
	ld hl,(0decah)		;4ef7   ; y aparece en la casilla LIFT de la derecha
	ld a,0b0h		;4efa   ; el valor que va a la VRAM: 176
	call escribe		;4efc   ; -> WRTVRM
	inc hl			;4eff
	ld a,0f0h		;4f00   ; el valor que va a la VRAM: 240
	call escribe		;4f02   ; -> WRTVRM
	call mengua		;4f05   ; sigue menguando
	ld hl,(0decah)		;4f08   ; y desaparece
	ld a,0d2h		;4f0b   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;4f0d   ; -> WRTVRM
	pop bc			;4f10   ; y de vuelta
	pop hl			;4f11
	pop af			;4f12
	and 0e0h		;4f13   ; guarda el taller (bit 7) y su sitio
	or b			;4f15
	ld (hl),a			;4f16
	ld a,(0dcb5h)		;4f17   ; 0xDCB5: el avion a remolque
	ld (iy+000h),a		;4f1a   ; entra en la cola
	xor a			;4f1d
	ld (0dcb5h),a		;4f1e   ; 0xDCB5: el avion a remolque
	call pinta_cola		;4f21   ; -> Los aviones que hay abajo, en orden de subida
	xor a			;4f24
	ld (0decch),a		;4f25   ; 0xDECC: 1: hay una foto en el cuadro verde
	call limpia_centro		;4f28   ; -> El cuadro verde vacio, con el barco y todo lo que vuela
	ret			;4f2b
a_la_catapulta:		; Lanzarlo
	ld a,(0dcb5h)		;4f2c   ; el avion a remolque
	dec a			;4f2f
	ld b,000h		;4f30
	ld c,a			;4f32
	ld hl,0dcc4h		;4f33   ; de 1-10 a 0-9
	add hl,bc			;4f36   ; bit 7: todavia en el taller; no puede salir
	ld a,(hl)			;4f37
	bit 7,a		;4f38
	ret nz			;4f3a
	ld a,e			;4f3b   ; columna 23, o la de al lado
	sub 017h		;4f3c
	jr z,L_4F42		;4f3e
	dec a			;4f40
	ret nz			;4f41
L_4F42:
	ld a,d			;4f42   ; fila 6, o la de al lado
	sub 006h		;4f43
	jr z,L_4F49		;4f45
	dec a			;4f47
	ret nz			;4f48
L_4F49:
	ld a,(hl)			;4f49   ; su sprite
	and 00ch		;4f4a   ; bits 2 y 3: el sprite
	ld e,a			;4f4c
	ld d,000h		;4f4d
	ld hl,01b0ah		;4f4f   ; el patron del sprite 2
	add hl,de			;4f52
	ld a,010h		;4f53   ; mirando a la derecha
	call escribe		;4f55   ; -> WRTVRM
	push hl			;4f58
	dec hl			;4f59   ; X: 200
	ld a,0c8h		;4f5a   ; el valor que va a la VRAM: 200
	call escribe		;4f5c   ; -> WRTVRM
	dec hl			;4f5f
	ld a,03ch		;4f60   ; Y: 60
	call escribe		;4f62   ; -> WRTVRM
	ld a,03ch		;4f65   ; el camion se aparta: Y 60, X 216
	ld hl,01b00h		;4f67   ; el sprite 0: la Y
	call escribe		;4f6a   ; -> WRTVRM
	inc hl			;4f6d
	ld a,0d8h		;4f6e   ; el valor que va a la VRAM: 216
	call escribe		;4f70   ; -> WRTVRM
	inc hl			;4f73   ; patron del camion
	ld a,058h		;4f74   ; el valor que va a la VRAM: 88
	call escribe		;4f76   ; -> WRTVRM
	xor a			;4f79   ; el cuadro verde, vacio otra vez
	ld (0decch),a		;4f7a   ; 0xDECC: 1: hay una foto en el cuadro verde
	call cuadro_verde		;4f7d   ; -> El cuadro vacio, verde
	call pinta_rumbo		;4f80   ; -> El barquito del centro del cuadro verde, en 16 rumbos
	call misiles_enemigos		;4f83   ; -> los misiles contra el barco
	call espera		;4f86   ; una espera
	ld hl,01b02h		;4f89   ; el camion gira
	ld a,05ch		;4f8c   ; el valor que va a la VRAM: 92
	call escribe		;4f8e   ; -> WRTVRM
	call espera		;4f91   ; -> Unas 1
	ld a,040h		;4f94   ; el valor que va a la VRAM: 64
	call escribe		;4f96   ; -> WRTVRM
	dec hl			;4f99   ; 2 bytes mas atras
	dec hl			;4f9a
	ld b,009h		;4f9b   ; nueve pasos
L_4F9D:
	call resta_uno		;4f9d   ; retrocede
	call espera		;4fa0   ; -> Unas 1
	djnz L_4F9D		;4fa3
	call resta_uno		;4fa5   ; -> En la VRAM
	inc hl			;4fa8   ; gira y se queda
	inc hl			;4fa9
	ld a,044h		;4faa   ; el valor que va a la VRAM: 68
	call escribe		;4fac   ; -> WRTVRM
	call espera		;4faf   ; -> Unas 1
	ld a,048h		;4fb2   ; el valor que va a la VRAM: 72
	call escribe		;4fb4   ; -> WRTVRM
	dec hl			;4fb7   ; el sonido de la catapulta
	call sonido_catapulta		;4fb8   ; -> el silbido de la catapulta
	ld a,001h		;4fbb   ; nadie aterriza mientras tanto
	ld (0dd64h),a		;4fbd   ; 0xDD64: 1: nadie puede aterrizar
	ld b,030h		;4fc0   ; corre 48 pixeles
L_4FC2:
	call resta_uno		;4fc2   ; uno a la izquierda
	call sube_tono		;4fc5   ; y sube el tono
	djnz L_4FC2		;4fc8
	pop hl			;4fca
	xor a			;4fcb   ; la pantalla de despegue tiene sonido propio
	ld (0de8ch),a		;4fcc   ; 0xDE8C: 1: el motor suena
	ld (0decdh),sp		;4fcf   ; si algo va mal, se vuelve aqui
	call despegue		;4fd3   ; el despegue, en primer plano
	ld sp,(0decdh)		;4fd6   ; 0xDECD: la pila, para volver del despegue
	ld b,001h		;4fda   ; y ahora hay que soltar la palanca
L_4FDC:
	dec b			;4fdc   ; una de cada 40 vueltas
	jr nz,L_4FED		;4fdd
	call vuelan		;4fdf   ; el resto del juego no espera
	call misiles_enemigos		;4fe2   ; -> los misiles contra el barco
	call avanza		;4fe5   ; -> el barco avanza
	call pinta_reloj		;4fe8   ; -> HH
	ld b,028h		;4feb
L_4FED:
	push bc			;4fed
	ld a,001h		;4fee   ; el del jugador
	call direccion		;4ff0   ; sigue apretada?
	and a			;4ff3
	pop bc			;4ff4
	jr nz,L_4FDC		;4ff5
	call espera		;4ff7   ; -> Unas 1
	xor a			;4ffa
	ld (0dd64h),a		;4ffb   ; 0xDD64: 1: nadie puede aterrizar
	ret			;4ffe
espera:		; Unas 1.500 vueltas, sin parar el reloj
	call guarda_todo		;4fff   ; -> que los registros, salvo A, vuelvan como estaban
	ld de,005ffh		;5002
L_5005:
	ld a,e			;5005
	and a			;5006
	push de			;5007
	call z,pinta_reloj		;5008   ; -> HH
	pop de			;500b
	dec de			;500c
	ld a,d			;500d   ; queda algo?
	or e			;500e
	jr nz,L_5005		;500f
	ret			;5011
sube_ascensor:		; Hay un avion en el ascensor de la izquierda
	call en_el_ascensor		;5012   ; no sube hasta que el camion se aparta
	ret z			;5015
	ld a,(0dec9h)		;5016   ; el avion
	and a			;5019   ; 0?
	jr nz,L_5031		;501a
L_501C:
	xor a			;501c   ; no hay: nada que subir
	ld (0dec7h),a		;501d   ; 0xDEC7: 1: hay un avion en el ascensor
	call pinta_reloj		;5020   ; -> HH
	ret			;5023
limpia_centro:		; El cuadro verde vacio, con el barco y todo lo que vuela
	call cuadro_verde		;5024   ; -> El cuadro vacio, verde
	call pinta_rumbo		;5027   ; -> El barquito del centro del cuadro verde, en 16 rumbos
	call vuelan		;502a   ; -> Mueve los diez y los pinta en la pantalla que toque
	call misiles_enemigos		;502d   ; -> los misiles contra el barco
	ret			;5030
L_5031:
	ld b,003h		;5031   ; busca plaza de cubierta
	ld hl,0db94h		;5033   ; 0xDB94: los tres sprites de cubierta
L_5036:
	ld a,(hl)			;5036   ; busca una plaza
	and a			;5037
	jr z,L_503F		;5038   ; ocupada
	inc hl			;503a
	djnz L_5036		;503b
	jr L_501C		;503d
L_503F:
	ld a,003h		;503f   ; 0, 1 o 2
	sub b			;5041
	ld b,a			;5042
	ld a,(0dec9h)		;5043   ; se queda enganchado al camion desde ya
	ld (0dcb5h),a		;5046   ; 0xDCB5: el avion a remolque
	ld (hl),a			;5049   ; donde esta su estado
	call estado_del_avion		;504a   ; -> HL, el estado del avion a remolque
	ex de,hl			;504d   ; su estado: a remolque (bit 4) y su sprite
	ld a,(de)			;504e
	set 4,a		;504f
	and 0f0h		;5051   ; fuera los 4 bits de abajo
	sla b		;5053   ; por 4
	sla b		;5055
	or b			;5057   ; el sprite, en los bits 2 y 3
	ld (de),a			;5058
	xor a			;5059
	ld (0dec7h),a		;505a   ; 0xDEC7: 1: hay un avion en el ascensor
	call crece		;505d   ; crece: cuatro dibujos
	ld hl,(0decah)		;5060   ; y sale en la cubierta: Y 72, X 76
	ld a,048h		;5063   ; el valor que va a la VRAM: 72
	call escribe		;5065   ; -> WRTVRM
	inc hl			;5068
	ld a,04ch		;5069   ; el valor que va a la VRAM: 76
	call escribe		;506b   ; -> WRTVRM
	call mengua		;506e   ; termina de crecer
	ld hl,(0decah)		;5071   ; mirando arriba
	inc hl			;5074   ; 2 bytes mas alla
	inc hl			;5075
	xor a			;5076   ; el valor que va a la VRAM: 0
	call escribe		;5077   ; -> WRTVRM
	call pinta_reloj		;507a   ; -> HH
	call vuelan		;507d   ; -> Mueve los diez y los pinta en la pantalla que toque
	call misiles_enemigos		;5080   ; -> los misiles contra el barco
	ret			;5083
crece:		; Cuatro dibujos, del pequenio al grande
	ld de,03f00h		;5084   ; los patrones E0 a FF
	ld hl,0dabah		;5087   ; 0xDABA: el avion en los cuatro tamanios
	ld b,004h		;508a
L_508C:
	push bc			;508c
	ld bc,00020h		;508d   ; 32 bytes: un sprite
	call ldirvm		;5090   ; -> BC bytes de
	add hl,bc			;5093
	pop bc			;5094
	call rato_de_ascensor		;5095   ; -> lo que dura un dibujo
	djnz L_508C		;5098   ; hasta acabar
	ret			;509a
mengua:		; Los mismos, al reves
	ld de,03f00h		;509b   ; los patrones E0 a FF
	ld hl,0db1ah		;509e   ; 0xDB1A: el tamanio mas grande
	ld b,004h		;50a1
L_50A3:
	push bc			;50a3
	ld bc,00020h		;50a4   ; 32 bytes
	call ldirvm		;50a7   ; -> BC bytes de
	and a			;50aa   ; 32 bytes atras
	sbc hl,bc		;50ab
	pop bc			;50ad
	call rato_de_ascensor		;50ae   ; -> lo que dura un dibujo
	djnz L_50A3		;50b1   ; hasta acabar
	ret			;50b3
rato_de_ascensor:		; lo que dura un dibujo
	call guarda_todo		;50b4   ; -> que los registros, salvo A, vuelvan como estaban
	ld bc,01000h		;50b7
L_50BA:
	push bc			;50ba
	ld a,c			;50bb
	and a			;50bc
	call z,pinta_reloj		;50bd   ; -> HH
	pop bc			;50c0
	dec bc			;50c1
	ld a,b			;50c2   ; queda algo?
	or c			;50c3
	jr nz,L_50BA		;50c4
	ret			;50c6
en_el_ascensor:		; Z si el camion esta en el de la izquierda
	call guarda_todo		;50c7   ; -> que los registros, salvo A, vuelvan como estaban
	ld b,000h		;50ca   ; el sprite 0
	call casilla_de_sprite		;50cc   ; -> D y E, fila y columna del sprite B, en casillas de 8
	ld a,e			;50cf   ; columna 9, o la de al lado
	sub 009h		;50d0
	jr z,L_50D6		;50d2
	dec a			;50d4
	ret nz			;50d5
L_50D6:
	ld a,d			;50d6   ; fila 8, o la de al lado
	sub 008h		;50d7
	ret z			;50d9
	dec a			;50da
	ret			;50db

; ----------------------------------------------------------------------
; ===== CIFRAS DEL TABLERO =====
; ----------------------------------------------------------------------
pinta_velocidad:		; SHIP VEL
	ld de,01303h		;50dc   ; fila 19, columna 3
	ld a,(0dd6eh)		;50df   ; 0xDD6E: la velocidad del barco
	call dos_cifras		;50e2   ; -> A, en decimal, en
	call descompone		;50e5   ; -> El viento respecto al barco
	ret			;50e8
pinta_viento:		; WIND VEL
	ld de,01307h		;50e9
	ld a,(0de41h)		;50ec   ; 0xDE41: la fuerza del viento
	call dos_cifras		;50ef   ; -> A, en decimal, en
	ret			;50f2
pinta_de_frente:		; VEL
	ld de,0131bh		;50f3
	ld a,(0de42h)		;50f6   ; 0xDE42: el viento de frente
	call dos_cifras		;50f9   ; -> A, en decimal, en
	ret			;50fc
dos_cifras:		; A, en decimal, en (D, E) y la de su izquierda
	ld b,000h		;50fd   ; decenas
L_50FF:
	sub 00ah		;50ff   ; cuantas veces cabe 10
	inc b			;5101
	jr nc,L_50FF		;5102
	dec b			;5104   ; y unidades
	add a,00ah		;5105
	ld c,0f4h		;5107   ; blanco sobre azul
	ld hl,0d912h		;5109   ; 0xD912: las letras
	call letra		;510c   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	dec e			;510f
	ld a,b			;5110
	call letra		;5111   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	ret			;5114

; ----------------------------------------------------------------------
; ===== EL TIEMPO QUE HACE =====
; ----------------------------------------------------------------------
mira_tiempo:		; Cambia con la hora
	ld a,(0ded5h)		;5115   ; lo pintado
	ld hl,0dba1h		;5118   ; las unidades de la hora: a las diez vuelve a valer 0
	cp (hl)			;511b
	ret z			;511c
pinta_tiempo:		; WEATHER: tres dibujos por hora, en 0xDB4E
	ld hl,0dba1h		;511d   ; 0xDBA1: las unidades de las horas
	ld a,(hl)			;5120
	ld (0ded5h),a		;5121   ; 0xDED5: la hora del tiempo pintado
	ld b,a			;5124   ; tres por hora
	inc b			;5125
	ld hl,0db4bh		;5126   ; 0xDB4B: tres bytes antes de la tabla del tiempo
	ld de,00003h		;5129
L_512C:
	add hl,de			;512c
	djnz L_512C		;512d
	ld b,003h		;512f
	ld de,01603h		;5131   ; fila 22, columna 3
L_5134:
	ld a,(hl)			;5134
	push bc			;5135   ; letra y, en 0xDED6, su color
	push hl			;5136
	push de			;5137
	push af			;5138
	ld h,000h		;5139   ; el codigo de la letra desde 0x24
	sub 024h		;513b
	ld l,a			;513d
	ld de,0ded6h		;513e   ; 0xDED6: los colores del tiempo
	add hl,de			;5141
	ld c,(hl)			;5142
	pop af			;5143
	ld hl,0d912h		;5144   ; 0xD912: las letras
	pop de			;5147
	push de			;5148
	call letra		;5149   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop de			;514c   ; y de vuelta
	pop hl			;514d
	pop bc			;514e
	inc de			;514f
	inc hl			;5150
	djnz L_5134		;5151   ; hasta acabar
	ret			;5153

; ----------------------------------------------------------------------
; ===== EL MAPA AL AZAR =====
; ----------------------------------------------------------------------
prepara_mapa:		; Cuenta las casillas de tierra del mapa y dibuja la carta en pequenio
	ld hl,0da92h		;5154   ; 0xDA92: 16 x 16 puntos
	ld bc,0001fh		;5157   ; 32 bytes
	call borra		;515a   ; -> BC + 1 bytes a 0 desde HL
	ld hl,0e538h		;515d   ; 0xE538: 32 x 32 puntos
	ld bc,0007fh		;5160   ; 128 bytes
	call borra		;5163   ; -> BC + 1 bytes a 0 desde HL
	ld iy,01000h		;5166   ; el mapa, en la pagina 0 del cartucho
	ld a,(0dbaeh)		;516a   ; cada fila son 16 bytes
	ld d,a			;516d
	ld e,000h		;516e
	add iy,de		;5170
	ld hl,0da92h		;5172   ; 0xDA92: la carta de 16 x 16 puntos
	ld ix,0e538h		;5175   ; 0xE538: la carta de 32 x 32 puntos
	ld b,010h		;5179   ; 16 filas
L_517B:
	push bc			;517b   ; los registros, a la pila
	push hl			;517c
	push ix		;517d
	push iy		;517f   ; C, el punto de la carta pequenia; E, los dos de la grande
	ld c,080h		;5181
	ld e,0c0h		;5183   ; 16 casillas
	ld b,010h		;5185
	di			;5187   ; pagina 0: el cartucho
L_5188:
	call pon_cartucho		;5188   ; -> La pagina 0, el cartucho
	ld a,(iy+000h)		;518b   ; la casilla
	push af			;518e
	call pon_bios		;518f   ; pagina 0: la BIOS
	pop af			;5192
	cp 068h		;5193   ; 0x68 es agua
	jr z,L_51A8		;5195
	ld a,(hl)			;5197   ; un punto en la pequenia
	or c			;5198
	ld (hl),a			;5199
	ld a,(ix+000h)		;519a   ; y cuatro en la grande
	or e			;519d
	ld (ix+000h),a		;519e
	ld a,(ix+001h)		;51a1
	or e			;51a4
	ld (ix+001h),a		;51a5
L_51A8:
	inc iy		;51a8   ; la siguiente casilla
	rrc e		;51aa   ; dos puntos a la derecha
	rrc e		;51ac
	jr nc,L_51B7		;51ae
	push de			;51b0   ; el byte de al lado: 32 mas alla, que asi van los sprites
	ld de,00020h		;51b1
	add ix,de		;51b4
	pop de			;51b6
L_51B7:
	rrc c		;51b7   ; un punto a la derecha
	jr nc,L_51C1		;51b9
	push de			;51bb
	ld de,00010h		;51bc
	add hl,de			;51bf
	pop de			;51c0
L_51C1:
	djnz L_5188		;51c1   ; dieciseis columnas
	pop iy		;51c3   ; la fila siguiente
	push de			;51c5
	ld de,00010h		;51c6
	add iy,de		;51c9
	pop de			;51cb   ; y de vuelta
	pop ix		;51cc
	pop hl			;51ce
	inc hl			;51cf
	inc ix		;51d0   ; 2 bytes mas alla
	inc ix		;51d2
	pop bc			;51d4
	djnz L_517B		;51d5
	ei			;51d7
	ret			;51d8
nada:		; Un ret. Detras queda la rutina que habia aqui
	ret			;51d9

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: pintaba los caracteres 0x30 a 0x33 de dos en dos en la fila 19, columna 15, en rojo oscuro sobre verde. No llega nadie: justo delante, 0x51D9 es un ret, y es lo que llaman los demas.
; ----------------------------------------------------------------------
muerta_letrero:
	ld a,030h		;51da   ; el caracter 0x30
	ld b,002h		;51dc
	ld de,0130fh		;51de   ; fila 19, columna 15
	ld hl,0d912h		;51e1   ; 0xD912: las letras
L_51E4:
	ld c,b			;51e4
	ld b,002h		;51e5
L_51E7:
	push bc			;51e7
	ld c,06ch		;51e8   ; rojo oscuro sobre verde oscuro
	call letra		;51ea   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop bc			;51ed
	inc a			;51ee
	inc d			;51ef
	djnz L_51E7		;51f0
	ld d,013h		;51f2
	inc e			;51f4
	ld b,c			;51f5
	djnz L_51E4		;51f6   ; hasta acabar
	ret			;51f8

; ----------------------------------------------------------------------
; ===== CHOQUES EN CUBIERTA =====
; ----------------------------------------------------------------------
choques:		; los choques
	ld a,(0df40h)		;51f9   ; solo si la palanca se mueve
	call 000d5h		;51fc   ; BIOS GTSTCK - Returns the joystick status
	and a			;51ff
	ret z			;5200
	ld a,(0dcb5h)		;5201   ; con un avion a remolque o sin el
	and a			;5204   ; 0?
	jp nz,L_5250		;5205
	ld b,000h		;5208   ; el camion contra cada una de las tres plazas
	ld hl,0dcb6h		;520a   ; 0xDCB6: los aviones aparcados
	call camion_contra_plaza		;520d   ; -> esa plaza
	inc hl			;5210
	call camion_contra_plaza		;5211   ; -> esa plaza
	inc hl			;5214
	call camion_contra_plaza		;5215   ; -> esa plaza
	ret			;5218
camion_contra_plaza:		; esa plaza
	ld a,(hl)			;5219   ; vacia
	and a			;521a
	ret z			;521b
	ld e,a			;521c   ; su estado
	ld d,000h		;521d
	dec e			;521f
	ld ix,0dcc4h		;5220   ; 0xDCC4: los estados de los diez aviones
	add ix,de		;5224
	ld a,(ix+000h)		;5226
	and 00ch		;5229   ; bits 2 y 3: el sprite
	srl a		;522b   ; y su sprite
	srl a		;522d
	add a,002h		;522f
	ld c,a			;5231
	ld de,00606h		;5232   ; a menos de 6 pixeles
	call se_tocan		;5235   ; -> A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	and a			;5238
	ret nz			;5239
	pop af			;523a   ; lo embiste: avion perdido
	ld (ix+000h),0ffh		;523b
	ld (hl),000h		;523f   ; la plaza queda libre
	call explota		;5241   ; explota, y danio para el barco
	ld a,c			;5244
	call quita_de_cubierta		;5245   ; fuera el sprite
	xor a			;5248
	ld (0decch),a		;5249   ; 0xDECC: 1: hay una foto en el cuadro verde
	call limpia_centro		;524c   ; -> El cuadro verde vacio, con el barco y todo lo que vuela
	ret			;524f
L_5250:
	call estado_del_avion		;5250   ; con un avion a remolque
	ld a,(hl)			;5253
	push hl			;5254
	pop iy		;5255
	and 00ch		;5257   ; bits 2 y 3: el sprite
	srl a		;5259   ; entre 4
	srl a		;525b
	add a,002h		;525d   ; su sprite
	ld b,a			;525f
	ld hl,0dcb6h		;5260   ; contra las tres plazas
	call remolque_contra_plaza		;5263   ; -> esa plaza, con el avion a remolque
	inc hl			;5266
	call remolque_contra_plaza		;5267   ; -> esa plaza, con el avion a remolque
	inc hl			;526a
	call remolque_contra_plaza		;526b   ; -> esa plaza, con el avion a remolque
	ret			;526e
remolque_contra_plaza:		; esa plaza, con el avion a remolque
	ld a,(hl)			;526f
	and a			;5270
	ret z			;5271
	ld e,a			;5272
	ld d,000h		;5273
	dec e			;5275
	ld ix,0dcc4h		;5276   ; 0xDCC4: los estados de los diez aviones
	add ix,de		;527a
	ld a,(ix+000h)		;527c
	and 00ch		;527f   ; bits 2 y 3: el sprite
	srl a		;5281   ; entre 4
	srl a		;5283
	add a,002h		;5285
	ld c,a			;5287
	ld de,00e0eh		;5288   ; a menos de 14 pixeles, avion contra avion
	call se_tocan		;528b   ; -> A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	and a			;528e
	jr nz,L_52D0		;528f
	ld (ix+000h),0ffh		;5291   ; se pierden los dos
	ld (iy+000h),0ffh		;5295
	ld (hl),a			;5299
	ld (0dcb5h),a		;529a   ; 0xDCB5: el avion a remolque
	call explotan_dos		;529d   ; los dos explotan
	ld a,b			;52a0   ; y sus sprites, fuera
	call quita_de_cubierta		;52a1   ; -> El sprite A, y su plaza
	ld a,c			;52a4
	call quita_de_cubierta		;52a5   ; -> El sprite A, y su plaza
	xor a			;52a8
	ld (0decch),a		;52a9   ; 0xDECC: 1: hay una foto en el cuadro verde
	call limpia_centro		;52ac   ; -> El cuadro verde vacio, con el barco y todo lo que vuela
	pop af			;52af
	ret			;52b0
quita_de_cubierta:		; El sprite A, y su plaza
	sla a		;52b1   ; por 4
	sla a		;52b3
	ld e,a			;52b5
	ld d,000h		;52b6
	ld hl,01b00h		;52b8   ; el sprite 0: la Y
	add hl,de			;52bb
	ld a,0d2h		;52bc   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;52be   ; Y = D2: por debajo de la pantalla
	ld a,e			;52c1   ; de sprite a plaza
	srl a		;52c2   ; entre 4
	srl a		;52c4
	sub 002h		;52c6
	ld hl,0db94h		;52c8   ; 0xDB94: los tres sprites de cubierta
	ld e,a			;52cb
	add hl,de			;52cc
	ld (hl),000h		;52cd
	ret			;52cf
L_52D0:
	push bc			;52d0   ; o el camion contra el avion aparcado
	ld b,000h		;52d1   ; el sprite 0
	ld de,01010h		;52d3   ; a menos de 16
	call se_tocan		;52d6   ; -> A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	pop bc			;52d9
	and a			;52da
	ret nz			;52db
	pop af			;52dc
	ld (hl),000h		;52dd
	ld (ix+000h),0ffh		;52df
	call explota		;52e3   ; -> El sprite C revienta
	ld a,c			;52e6
	call quita_de_cubierta		;52e7   ; -> El sprite A, y su plaza
	ret			;52ea

; ----------------------------------------------------------------------
; ===== EXPLOSIONES =====
; ----------------------------------------------------------------------
explota:		; El sprite C revienta. Si es de cubierta (2 a 8), 2 puntos de danio
	call guarda_todo		;52eb   ; -> que los registros, salvo A, vuelvan como estaban
	ld de,00bffh		;52ee   ; para el camion, mas despacio
	ld a,c			;52f1
	and a			;52f2
	jr z,L_5308		;52f3
	ld de,008ffh		;52f5   ; a partir del 9 son aviones en vuelo: sin danio
	cp 009h		;52f8   ; llega a 9
	jr nc,L_5308		;52fa
	ld a,(0dd70h)		;52fc   ; dos puntos
	add a,002h		;52ff
	ld (0dd70h),a		;5301   ; 0xDD70: los danios
	ld (0dd79h),a		;5304   ; 0xDD79: 1: hay que repintar la barra
	ld a,c			;5307
L_5308:
	ld (0dedfh),de		;5308   ; 0xDEDF: la espera entre dibujos
	call empieza_explosion		;530c   ; el dibujo de la explosion en su sprite
L_530F:
	call dibujo_siguiente		;530f   ; ocho dibujos
	call rato_explosion		;5312   ; -> lo que dura un dibujo de la explosion
	ld a,(0dee1h)		;5315   ; 0xDEE1: el dibujo de la explosion
	and a			;5318   ; 0?
	jr nz,L_530F		;5319
	jp acaba_explosion		;531b   ; y vuelve el dibujo de los sprites
explotan_dos:		; Los sprites C y B a la vez: 3 puntos de danio
	call guarda_todo		;531e   ; -> que los registros, salvo A, vuelvan como estaban
	ld de,005ffh		;5321
	ld (0dedfh),de		;5324   ; la espera entre dibujos
	ld a,(0dd70h)		;5328   ; tres puntos
	add a,003h		;532b
	ld (0dd70h),a		;532d   ; 0xDD70: los danios
	ld (0dd79h),a		;5330   ; 0xDD79: 1: hay que repintar la barra
	push bc			;5333
	ld a,c			;5334
	call empieza_explosion		;5335   ; -> El sprite A
	call la_otra		;5338   ; se turnan las dos explosiones
	pop bc			;533b
	ld a,b			;533c
	call empieza_explosion		;533d   ; -> El sprite A
	call dibujo_siguiente		;5340   ; -> el dibujo que sigue
	call rato_explosion		;5343   ; -> lo que dura un dibujo de la explosion
	call dibujo_siguiente		;5346   ; -> el dibujo que sigue
	call rato_explosion		;5349   ; -> lo que dura un dibujo de la explosion
	call dibujo_siguiente		;534c   ; -> el dibujo que sigue
	call rato_explosion		;534f   ; -> lo que dura un dibujo de la explosion
	ld hl,0dee7h		;5352   ; otra vez el ruido
	call pon_psg		;5355   ; -> Los 14 registros desde HL
L_5358:
	call dibujo_siguiente		;5358   ; -> el dibujo que sigue
	call la_otra		;535b   ; -> Cambia de una explosion a la otra
	call dibujo_siguiente		;535e   ; -> el dibujo que sigue
	call la_otra		;5361   ; -> Cambia de una explosion a la otra
	call rato_explosion		;5364   ; -> lo que dura un dibujo de la explosion
	ld a,(0dee1h)		;5367   ; 0xDEE1: el dibujo de la explosion
	and a			;536a   ; 0?
	jr nz,L_5358		;536b
	call la_otra		;536d   ; -> Cambia de una explosion a la otra
	call dibujo_siguiente		;5370   ; -> el dibujo que sigue
	call rato_explosion		;5373   ; -> lo que dura un dibujo de la explosion
	call dibujo_siguiente		;5376   ; -> el dibujo que sigue
	call rato_explosion		;5379   ; -> lo que dura un dibujo de la explosion
	call dibujo_siguiente		;537c   ; -> el dibujo que sigue
	call rato_explosion		;537f   ; -> lo que dura un dibujo de la explosion
	jp acaba_explosion		;5382
explota_en_cubierta:		; Igual, para el despegue que acaba mal: 3 puntos
	call guarda_todo		;5385   ; -> que los registros, salvo A, vuelvan como estaban
	ld de,005ffh		;5388
	ld (0dedfh),de		;538b   ; 0xDEDF: la espera entre dibujos
	ld a,(0dd70h)		;538f   ; 0xDD70: los danios
	add a,003h		;5392
	ld (0dd70h),a		;5394   ; 0xDD70: los danios
	ld (0dd79h),a		;5397   ; 0xDD79: 1: hay que repintar la barra
	push bc			;539a
	ld a,c			;539b
	call empieza_explosion		;539c   ; -> El sprite A
	call la_otra		;539f   ; -> Cambia de una explosion a la otra
	pop bc			;53a2
	ld a,b			;53a3
	call empieza_explosion		;53a4   ; -> El sprite A
	ld hl,0dee7h		;53a7   ; 0xDEE7: el sonido de la explosion
	call pon_psg		;53aa   ; -> Los 14 registros desde HL
L_53AD:
	call dibujo_siguiente		;53ad   ; -> el dibujo que sigue
	call la_otra		;53b0   ; -> Cambia de una explosion a la otra
	call dibujo_siguiente		;53b3   ; -> el dibujo que sigue
	call la_otra		;53b6   ; -> Cambia de una explosion a la otra
	call rato_explosion		;53b9   ; -> lo que dura un dibujo de la explosion
	ld a,(0dee1h)		;53bc   ; 0xDEE1: el dibujo de la explosion
	and a			;53bf   ; 0?
	jr nz,L_53AD		;53c0
	jp acaba_explosion		;53c2
la_otra:		; Cambia de una explosion a la otra
	ld a,(0dee1h)		;53c5   ; 0xDEE1: el dibujo de la explosion
	ex af,af'			;53c8
	ld a,(0dee2h)		;53c9   ; 0xDEE2: el de la otra
	ld (0dee1h),a		;53cc   ; cambia los dibujos
	ex af,af'			;53cf
	ld (0dee2h),a		;53d0   ; 0xDEE2: el de la otra
	ld hl,(0dee3h)		;53d3   ; 0xDEE3: su sprite
	ld de,(0dee5h)		;53d6   ; y los sprites
	ld (0dee5h),hl		;53da   ; 0xDEE5: el sprite de la otra
	ld (0dee3h),de		;53dd   ; 0xDEE3: su sprite
	ret			;53e1
empieza_explosion:		; El sprite A
	push af			;53e2   ; el sprite 0 revienta con los dibujos que diga HL (el agua o los restos del avion); los demas, con los de siempre
	and a			;53e3
	jr z,L_53E9		;53e4
	ld hl,0b734h		;53e6   ; 0xB734: los ocho dibujos de la explosion
L_53E9:
	ld de,03f00h		;53e9   ; los patrones E0 a FF
	ld bc,00100h		;53ec   ; patrones E0 a FF
	call ldirvm		;53ef   ; -> BC bytes de
	pop af			;53f2   ; el patron del sprite
	sla a		;53f3   ; por 4
	sla a		;53f5
	ld e,a			;53f7
	ld d,000h		;53f8
	ld hl,01b00h		;53fa   ; el sprite 0: la Y
	add hl,de			;53fd
	inc hl			;53fe   ; 2 bytes mas alla
	inc hl			;53ff
	ld a,0e0h		;5400
	ld (0dee1h),a		;5402   ; E0, el primero
	ld (0dee3h),hl		;5405   ; 0xDEE3: su sprite
	call ruido_explosion		;5408   ; y el ruido
	ret			;540b
dibujo_siguiente:		; el dibujo que sigue
	ld a,(0dee1h)		;540c   ; 0xDEE1: el dibujo de la explosion
	ld hl,(0dee3h)		;540f   ; 0xDEE3: su sprite
	call escribe		;5412   ; -> WRTVRM
	ld a,(0dee1h)		;5415   ; 0xDEE1: el dibujo de la explosion
	add a,004h		;5418
	ld (0dee1h),a		;541a   ; 0xDEE1: el dibujo de la explosion
	ret			;541d
acaba_explosion:		; Repone los patrones E0 a FF
	ld hl,0af34h		;541e
	ld de,03f00h		;5421   ; los patrones E0 a FF
	ld bc,00100h		;5424   ; 256 bytes
	call ldirvm		;5427   ; -> BC bytes de
	call rato_explosion		;542a   ; -> lo que dura un dibujo de la explosion
	ld a,(0de8ch)		;542d   ; y si el motor sonaba, que vuelva a sonar
	and a			;5430   ; 0?
	ret z			;5431
	xor a			;5432
	ld (0de8ch),a		;5433   ; 0xDE8C: 1: el motor suena
	call motor_suena		;5436   ; -> el motor del camion, en marcha
	ret			;5439
ruido_explosion:		; el ruido
	ld hl,0dee7h		;543a   ; 0xDEE7: el sonido de la explosion
	call pon_psg		;543d   ; -> Los 14 registros desde HL
	ret			;5440
rato_explosion:		; lo que dura un dibujo de la explosion
	call guarda_todo		;5441   ; -> que los registros, salvo A, vuelvan como estaban
	ld de,(0dedfh)		;5444   ; 0xDEDF: la espera entre dibujos
L_5448:
	ld a,e			;5448
	and a			;5449   ; cada 256 vueltas, el reloj
	push de			;544a
	call z,pinta_reloj		;544b   ; -> HH
	pop de			;544e
	dec de			;544f
	ld a,d			;5450   ; queda algo?
	or e			;5451
	jr nz,L_5448		;5452
	ret			;5454

; ----------------------------------------------------------------------
; ===== SPRITES QUE PARPADEAN EN LAS CARTAS =====
; En la carta y en las islas, el cursor y el blanco los pinta la interrupcion: un cuadro si y otro no.
; ----------------------------------------------------------------------
pon_parpadeo:		; Cambia el gancho H.KEYI, y guarda el que habia
	ld a,(0def5h)		;5455   ; ya esta puesto
	and a			;5458   ; 0?
	ret nz			;5459
	ld hl,0fd9ah		;545a   ; guarda el gancho de ahora
	ld de,0def6h		;545d   ; 0xDEF6: el gancho de antes
	ld bc,00005h		;5460
	ldir		;5463   ; copia
	ld hl,05478h		;5465   ; jp 54AE
	ld de,0fd9ah		;5468   ; 0xFD9A: el gancho H.KEYI
	ld bc,00005h		;546b
	di			;546e
	ldir		;546f   ; copia
	ei			;5471
	ld a,001h		;5472
	ld (0def5h),a		;5474   ; 0xDEF5: 1: hay sprites que parpadean
	ret			;5477

; ----------------------------------------------------------------------
; DATOS gancho_parpadeo: Lo que se copia a H.KEYI: jp 54AE y dos ret
;   0x5478..0x547d  (5 bytes)
DATA_gancho_parpadeo:
	defb 0c3h	; 5478
	defw 054aeh	; 5479  -> interrupcion_parpadeo
	defb 0c9h,0c9h	; 547b

; ======================================================================
; CODIGO 0x547d..0x5912  (1173 bytes)
; ======================================================================


quita_parpadeo:		; Lo repone, y deja los dos sprites escritos
	ld a,(0def5h)		;547d   ; 0xDEF5: 1: hay sprites que parpadean
	and a			;5480   ; 0?
	ret z			;5481
	ld hl,0def6h		;5482   ; 0xDEF6: el gancho de antes
	ld de,0fd9ah		;5485   ; 0xFD9A: el gancho H.KEYI
	ld bc,00005h		;5488
	di			;548b
	ldir		;548c   ; copia
	ei			;548e
	ld hl,(0defch)		;548f   ; 0xDEFC: el sprite del cursor
	ld a,(0defeh)		;5492   ; el cursor
	call a_vram_a_pelo		;5495   ; -> Escribe A en HL sin tocar las interrupciones
	ld hl,(0deffh)		;5498   ; 0xDEFF: el sprite del blanco o del barco
	ld a,(0df01h)		;549b   ; y el blanco
	call a_vram_a_pelo		;549e   ; -> Escribe A en HL sin tocar las interrupciones
	ld a,0d2h		;54a1   ; D2: nada que hacer parpadear
	ld (0defeh),a		;54a3   ; 0xDEFE: la Y del cursor
	ld (0df01h),a		;54a6   ; 0xDF01: su Y
	xor a			;54a9
	ld (0def5h),a		;54aa   ; 0xDEF5: 1: hay sprites que parpadean
	ret			;54ad
interrupcion_parpadeo:		; Un cuadro los esconde y al otro los pone
	ld a,(0defbh)		;54ae   ; 0xDEFB: cuadro par o impar
	inc a			;54b1
	ld (0defbh),a		;54b2   ; 0xDEFB: cuadro par o impar
	bit 0,a		;54b5   ; par o impar
	jr z,L_54D6		;54b7
	ld hl,(0defch)		;54b9   ; par: fuera
	ld a,(0defeh)		;54bc   ; 0xDEFE: la Y del cursor
	cp 0d2h		;54bf   ; D2 quiere decir que no esta
	ld a,0d2h		;54c1
	call nz,a_vram_a_pelo		;54c3   ; -> Escribe A en HL sin tocar las interrupciones
	ld hl,(0deffh)		;54c6   ; el segundo
	ld a,(0df01h)		;54c9   ; 0xDF01: su Y
	cp 0d2h		;54cc   ; D2: ese sprite no se ve
	ld a,0d2h		;54ce
	call nz,a_vram_a_pelo		;54d0   ; -> Escribe A en HL sin tocar las interrupciones
	jp L_DEF6		;54d3   ; y sigue con el gancho que habia
L_54D6:
	ld hl,(0defch)		;54d6   ; impar: cada uno a su Y
	ld a,(0defeh)		;54d9   ; 0xDEFE: la Y del cursor
	cp 0d2h		;54dc   ; D2: ese sprite no se ve
	call nz,a_vram_a_pelo		;54de   ; -> Escribe A en HL sin tocar las interrupciones
	ld hl,(0deffh)		;54e1   ; 0xDEFF: el sprite del blanco o del barco
	ld a,(0df01h)		;54e4   ; 0xDF01: su Y
	cp 0d2h		;54e7   ; D2: ese sprite no se ve
	call nz,a_vram_a_pelo		;54e9   ; -> Escribe A en HL sin tocar las interrupciones
	jp L_DEF6		;54ec
a_vram_a_pelo:		; Escribe A en HL sin tocar las interrupciones
	push bc			;54ef   ; lo guarda para luego
	push af			;54f0
	ld a,(00007h)		;54f1   ; el puerto del VDP, que la BIOS deja en 0x0007
	ld c,a			;54f4
	inc c			;54f5
	ld a,l			;54f6
	out (c),a		;54f7   ; al VDP
	ld a,h			;54f9
	and 03fh		;54fa   ; bit 6: para escribir
	or 040h		;54fc
	out (c),a		;54fe   ; al VDP
	ld a,(00007h)		;5500
	ld c,a			;5503
	pop af			;5504
	out (c),a		;5505   ; al VDP
	pop bc			;5507
	ret			;5508

; ----------------------------------------------------------------------
; ===== LOS AVIONES QUE VUELAN =====
; Cada avion son una columna de diez tablas, de diez en diez bytes desde 0xDCBA: con IX = 0xDCC4 + n, IX-0A avisado del borde, IX+00 estado, +0A taller, +14 rumbo, +1E y +28 combustible, +32 y +3C la X, +46 y +50 la Y, +5A cuenta, +64 si esta cerca del barco, +78 acelerador.
; ----------------------------------------------------------------------
vuelan:		; Mueve los diez y los pinta en la pantalla que toque
	ld hl,0df15h		;5509   ; la cuenta del taller: una de cada 40 vueltas
	inc (hl)			;550c
	jr nz,L_5511		;550d
	ld (hl),0d8h		;550f
L_5511:
	ld b,00ah		;5511   ; diez aviones
	ld hl,0dcc4h		;5513   ; 0xDCC4: los estados de los diez aviones
L_5516:
	xor a			;5516   ; pasos de mas que ya ha dado en esta vuelta
	ld (0df1ah),a		;5517   ; 0xDF1A: pasos de mas ya dados
	ld (0df1bh),a		;551a   ; 0xDF1B: 1: se ha movido
un_avion:
	ld (0df16h),hl		;551d   ; 0xDF16: el avion de esta vuelta
	ld (0df18h),bc		;5520   ; 0xDF18: los que quedan
	ld de,0000ah		;5524
	ld a,(hl)			;5527
	cp 0ffh		;5528   ; perdido?
	jr z,L_553D		;552a
	bit 5,a		;552c   ; bit 5: en vuelo
	jp nz,vuela		;552e
	bit 4,a		;5531   ; bit 4: a remolque
	push af			;5533
	call nz,sigue_al_camion		;5534   ; -> El avion a remolque se queda pegado
	pop af			;5537
	bit 7,a		;5538   ; bit 7: necesita taller
	call nz,taller		;553a   ; -> Un avion que esta abajo, en reparacion
L_553D:
	ld a,(0dcb9h)		;553d   ; en las islas se vuela con acelerador
	cp 002h		;5540   ; es distinto de 2
	jr nz,L_557B		;5542
	ld hl,(0df16h)		;5544   ; 0xDF16: el avion de esta vuelta
	ld a,(hl)			;5547
	bit 5,a		;5548
	jr z,L_557B		;554a
	ld de,00078h		;554c   ; el del avion
	add hl,de			;554f
	ld a,(hl)			;5550
	and a			;5551
	jr z,L_557B		;5552
	bit 7,a		;5554   ; negativo: va mas despacio
	jr nz,L_556B		;5556
	ld a,(0df1ah)		;5558   ; positivo: hasta tres pasos de mas
	inc a			;555b
	ld (0df1ah),a		;555c   ; 0xDF1A: pasos de mas ya dados
	cp (hl)			;555f   ; ya los ha dado
	jr z,L_557B		;5560
	ld hl,(0df16h)		;5562   ; otro paso
	ld bc,(0df18h)		;5565   ; 0xDF18: los que quedan
	jr un_avion		;5569
L_556B:
	ld a,(0df1bh)		;556b   ; y si frena, tarda mas en volver a moverse
	and a			;556e   ; 0?
	jr z,L_557B		;556f
	ld a,(hl)			;5571   ; le quita vueltas a su cuenta
	ld hl,(0df16h)		;5572   ; 0xDF16: el avion de esta vuelta
	ld de,0005ah		;5575
	add hl,de			;5578
	add a,(hl)			;5579
	ld (hl),a			;557a
L_557B:
	ld hl,(0df16h)		;557b   ; el avion siguiente
	ld bc,(0df18h)		;557e   ; 0xDF18: los que quedan
	inc hl			;5582
	djnz L_5516		;5583   ; hasta acabar
	ret			;5585   ; acaba con los diez
taller:		; Un avion que esta abajo, en reparacion
	ld a,(0df15h)		;5586   ; toca ya?
	cp 0e0h		;5589   ; es distinto de 224
	ret nz			;558b
	bit 6,(hl)		;558c   ; aparcado en cubierta no se repara
	ret nz			;558e
	bit 4,(hl)		;558f   ; ni a remolque
	ret nz			;5591
	add hl,de			;5592   ; una menos
	dec (hl)			;5593
	push af			;5594
	and a			;5595   ; sin acarreo, para restar
	sbc hl,de		;5596
	pop af			;5598
	ret nz			;5599
	ld a,(hl)			;559a   ; listo: bit 7 a 0
	res 7,a		;559b
	ld (hl),a			;559d
	push bc			;559e   ; los registros, a la pila
	push de			;559f
	push hl			;55a0
	ld a,(0dcb9h)		;55a1   ; que cambie de color en la cola
	and a			;55a4   ; 0?
	call z,pinta_cola		;55a5   ; -> Los aviones que hay abajo, en orden de subida
	pop hl			;55a8   ; y de vuelta
	pop de			;55a9
	pop bc			;55aa
	ret			;55ab
sigue_al_camion:		; El avion a remolque se queda pegado
	call guarda_todo		;55ac   ; -> que los registros, salvo A, vuelvan como estaban
	ld e,a			;55af
	ld a,(0dcb9h)		;55b0   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;55b3   ; solo en la cubierta
	ret nz			;55b4
	ld a,e			;55b5
	and 00ch		;55b6   ; bits 2 y 3: el sprite
	ld hl,01b0ah		;55b8   ; su patron
	ld e,a			;55bb
	ld d,000h		;55bc
	add hl,de			;55be
	ld de,01b02h		;55bf   ; el del camion
	ex de,hl			;55c2
	call lee		;55c3   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 040h		;55c6   ; rumbo contrario
	push af			;55c8
	srl a		;55c9   ; entre 2
	and 0feh		;55cb   ; fuera los 1 bits de abajo
	ld c,a			;55cd
	ld b,000h		;55ce
	ld ix,0df02h		;55d0   ; cuanto se separa
	add ix,bc		;55d4
	pop af			;55d6
	add a,010h		;55d7
	and 01fh		;55d9   ; el patron del avion
	sla a		;55db   ; por 2
	ex de,hl			;55dd
	call escribe		;55de   ; -> WRTVRM
	dec de			;55e1
	dec de			;55e2
	dec hl			;55e3   ; su Y
	dec hl			;55e4
	ex de,hl			;55e5
	call lee		;55e6   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	add a,(ix+000h)		;55e9   ; el estado del avion
	ex de,hl			;55ec
	call escribe		;55ed   ; -> WRTVRM
	inc de			;55f0
	inc hl			;55f1
	ex de,hl			;55f2   ; y su X
	call lee		;55f3   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	add a,(ix+001h)		;55f6
	ex de,hl			;55f9
	call escribe		;55fa   ; -> WRTVRM
	ret			;55fd
vuela:		; El de HL esta en el aire
	push bc			;55fe   ; lo guarda para luego
	push hl			;55ff
	pop ix		;5600
	push ix		;5602   ; IX, su columna
	inc (ix+05ah)		;5604   ; su cuenta
	jp nz,mira_bordes		;5607
	ld a,001h		;560a   ; se mueve
	ld (0df1bh),a		;560c   ; 0xDF1B: 1: se ha movido
	ld (ix+05ah),0ffh		;560f   ; su cuenta
	ld a,(ix+01eh)		;5613   ; vuelve a contar de una en una
	sub 003h		;5616   ; COMBUSTIBLE: 3 menos en la cuenta fina
	ld (ix+01eh),a		;5618   ; la cuenta fina del combustible
	jr z,L_561F		;561b
	jr nc,L_5645		;561d
L_561F:
	dec (ix+028h)		;561f   ; y uno menos en la que se ve
	jr nz,L_5645		;5622
	call guarda_psg		;5624   ; a cero: se cae
	ld a,006h		;5627   ; y lo dicen: voces 6, 3, 4 y 10
	call voz		;5629   ; -> Dice la grabacion A
	ld a,003h		;562c   ; la voz 3: "fuera", segun donde suena
	call voz		;562e   ; -> Dice la grabacion A
	ld a,004h		;5631   ; la voz 4: "de", segun donde suena
	call voz		;5633   ; -> Dice la grabacion A
	ld a,00ah		;5636   ; la voz 10: "combustible", segun donde suena
	call voz		;5638   ; -> Dice la grabacion A
	ld (ix+000h),0ffh		;563b   ; perdido
	call repone_psg		;563f   ; -> los registros del PSG, como estaban
	jp no_se_ve		;5642
L_5645:
	ld a,(ix+064h)		;5645   ; bit 1: da vueltas alrededor del barco
	bit 1,a		;5648
	jr z,da_un_paso		;564a
	inc (ix+014h)		;564c   ; el rumbo cambia solo
	ld a,(0dd64h)		;564f   ; no durante un despegue
	and a			;5652   ; 0?
	jr nz,L_565C		;5653
	ld a,(0dcb9h)		;5655   ; ni fuera de la cubierta
	and a			;5658   ; 0?
	call z,aterriza		;5659   ; intenta aterrizar
L_565C:
	ld a,(0dcb9h)		;565c   ; en la cubierta, los que esperan no se mueven por el mar
	and a			;565f   ; 0?
	jr nz,da_un_paso		;5660
	jp pinta_avion		;5662
da_un_paso:
	ld e,(ix+014h)		;5665   ; el rumbo, en 16 partes
	srl e		;5668   ; entre 16
	srl e		;566a
	srl e		;566c
	srl e		;566e
	ld iy,0df1eh		;5670   ; 0xDF1E: 16 pasos en X, y 16 mas alla su signo
	ld d,000h		;5674
	add iy,de		;5676   ; X
	ld a,(ix+032h)		;5678   ; su X, el byte bajo
	add a,(iy+000h)		;567b
	ld (ix+032h),a		;567e   ; su X, el byte bajo
	ld a,(ix+03ch)		;5681   ; su X, el byte alto
	adc a,(iy+010h)		;5684   ; un cuarto de vuelta: para la Y
	ld (ix+03ch),a		;5687   ; su X, el byte alto
	ld a,e			;568a
	sub 004h		;568b
	and 00fh		;568d   ; de 0 a 15
	ld e,a			;568f
	ld iy,0df1eh		;5690   ; 0xDF1E: los 16 pasos
	add iy,de		;5694
	ld a,(ix+046h)		;5696   ; Y
	add a,(iy+000h)		;5699
	ld (ix+046h),a		;569c   ; su Y, el byte bajo
	ld a,(ix+050h)		;569f   ; su Y, el byte alto
	adc a,(iy+010h)		;56a2
	ld (ix+050h),a		;56a5   ; su Y, el byte alto
mira_bordes:		; Los que se salen del mar no vuelven
	xor a			;56a8
	ld (0df12h),a		;56a9   ; 0xDF12: 1: esta en el borde
	ld a,(ix+050h)		;56ac   ; fila 5
	cp 005h		;56af   ; es menor que 5
	call c,avisa_borde		;56b1   ; -> Una sola vez por salida
	cp 072h		;56b4   ; fila 72h
	call nc,avisa_borde		;56b6   ; -> Una sola vez por salida
	ld a,(ix+03ch)		;56b9   ; su X, el byte alto
	cp 00ah		;56bc   ; columna 0A
	call c,avisa_borde		;56be   ; -> Una sola vez por salida
	cp 077h		;56c1   ; columna 77h
	call nc,avisa_borde		;56c3   ; -> Una sola vez por salida
	ld a,(0df12h)		;56c6   ; lejos del borde, se olvida el aviso
	and a			;56c9   ; 0?
	jr nz,L_56D0		;56ca
	res 0,(ix-00ah)		;56cc   ; ya avisado del borde
L_56D0:
	ld a,(ix+050h)		;56d0   ; su Y, el byte alto
	and a			;56d3
	jr z,se_pierde		;56d4
	cp 077h		;56d6   ; y mas alla...
	jr nc,se_pierde		;56d8
	ld a,(ix+03ch)		;56da   ; su X, el byte alto
	cp 005h		;56dd   ; es menor que 5
	jr c,se_pierde		;56df
	cp 07ch		;56e1   ; es menor que 124
	jr c,mira_cerca		;56e3
se_pierde:		; Se ha salido: perdido
	ld (ix+000h),0ffh		;56e5   ; el estado del avion
	jp no_se_ve		;56e9
avisa_borde:		; Una sola vez por salida
	push af			;56ec
	ld a,001h		;56ed
	ld (0df12h),a		;56ef   ; 0xDF12: 1: esta en el borde
	bit 0,(ix-00ah)		;56f2   ; ya se ha avisado
	jr nz,L_5711		;56f6
	ld a,(0dd64h)		;56f8   ; 0xDD64: 1: nadie puede aterrizar
	and a			;56fb   ; 0?
	jr nz,L_5711		;56fc
	set 0,(ix-00ah)		;56fe   ; voces 6, 4 y 2
	ld a,006h		;5702   ; la voz 6: "avion", segun donde suena
	call voz		;5704   ; -> Dice la grabacion A
	ld a,004h		;5707   ; la voz 4: "de", segun donde suena
	call voz		;5709   ; -> Dice la grabacion A
	ld a,002h		;570c   ; la voz 2: "radar", segun donde suena
	call voz		;570e   ; -> Dice la grabacion A
L_5711:
	pop af			;5711
	ret			;5712
mira_cerca:		; Ha llegado al barco?
	ld a,(ix+064h)		;5713   ; bit 0: acaba de despegar
	bit 0,a		;5716
	jr nz,L_573B		;5718
	call a_menos_de_8		;571a   ; a menos de 8
	jr nc,pinta_avion		;571d
	bit 1,(ix+064h)		;571f   ; ya lo sabiamos
	jr nz,pinta_avion		;5723
	set 1,(ix+064h)		;5725   ; empieza a dar vueltas
	call guarda_psg		;5729   ; voces 6 y 7: avion dando vueltas
	ld a,006h		;572c   ; la voz 6: "avion", segun donde suena
	call voz		;572e   ; -> Dice la grabacion A
	ld a,007h		;5731   ; la voz 7: "dando vueltas", segun donde suena
	call voz		;5733   ; -> Dice la grabacion A
	call repone_psg		;5736   ; -> los registros del PSG, como estaban
	jr pinta_avion		;5739
L_573B:
	call a_menos_de_10		;573b   ; el recien despegado tiene que alejarse a mas de 10...
	jr c,pinta_avion		;573e
	ld (ix+064h),000h		;5740   ; ...para que se le vuelva a dejar aterrizar
	jr pinta_avion		;5744
a_menos_de_10:
	ld a,00ah		;5746
	jr L_574C		;5748
a_menos_de_8:		; C si el avion IX esta cerca del barco en X y en Y
	ld a,008h		;574a
L_574C:
	ld (0df13h),a		;574c   ; 0xDF13: la distancia en X
	ld (0df14h),a		;574f   ; 0xDF14: la distancia en Y
	ld e,(ix+03ch)		;5752   ; la X de los dos
	ld a,(0dd66h)		;5755   ; 0xDD66: el byte alto de la X del barco
	sub e			;5758
	jr nc,L_575D		;5759
	neg		;575b   ; sin signo
L_575D:
	push bc			;575d
	ld c,a			;575e
	ld a,(0df13h)		;575f   ; 0xDF13: la distancia en X
	ld b,a			;5762
	ld a,c			;5763
	cp b			;5764
	pop bc			;5765
	ret nc			;5766
	ld e,(ix+050h)		;5767   ; y la Y
	ld a,(0dd68h)		;576a   ; 0xDD68: el byte alto de la Y del barco
	sub e			;576d
	jr nc,L_5772		;576e
	neg		;5770   ; sin signo
L_5772:
	push bc			;5772
	ld c,a			;5773
	ld a,(0df14h)		;5774   ; 0xDF14: la distancia en Y
	ld b,a			;5777
	ld a,c			;5778
	cp b			;5779
	pop bc			;577a
	ret			;577b
pinta_avion:		; Cada pantalla tiene su escala
	ld a,(0dcb9h)		;577c   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;577f   ; 0?
	jp z,en_el_radar		;5780
	dec a			;5783   ; la carta
	jp z,en_la_carta		;5784
	ld bc,(0dbafh)		;5787   ; las islas: desde su esquina
	ld l,(ix+032h)		;578b   ; su X, el byte bajo
	ld h,(ix+03ch)		;578e   ; su X, el byte alto
	and a			;5791   ; sin acarreo, para restar
	sbc hl,bc		;5792
	jp c,L_57D2		;5794
	ld a,h			;5797   ; fuera de la zona, no se ve
	cp 020h		;5798   ; llega a 32
	jp nc,L_57D2		;579a
	ld b,006h		;579d   ; entre 64
L_579F:
	srl h		;579f   ; el par, entre 2
	rr l		;57a1
	djnz L_579F		;57a3
	ld a,l			;57a5   ; mas 65
	add a,041h		;57a6
	ld (0df1ch),a		;57a8   ; 0xDF1C: la X en la pantalla
	ld bc,(0dbb1h)		;57ab   ; y la Y igual
	ld l,(ix+046h)		;57af   ; su Y, el byte bajo
	ld h,(ix+050h)		;57b2   ; su Y, el byte alto
	and a			;57b5   ; sin acarreo, para restar
	sbc hl,bc		;57b6
	jp c,L_57D2		;57b8
	ld a,h			;57bb
	cp 020h		;57bc   ; llega a 32
	jp nc,L_57D2		;57be
	ld b,006h		;57c1
L_57C3:
	srl h		;57c3   ; el par, entre 2
	rr l		;57c5
	djnz L_57C3		;57c7
	ld a,l			;57c9   ; mas 25
	add a,019h		;57ca
	ld (0df1dh),a		;57cc   ; 0xDF1D: la Y en la pantalla
	jp L_5875		;57cf
L_57D2:
	ld hl,(0df16h)		;57d2   ; al salir de las islas, el acelerador vuelve a 0
	ld de,00078h		;57d5
	add hl,de			;57d8
	ld (hl),000h		;57d9
	jp no_se_ve		;57db
en_la_carta:		; Un pixel por cada 256
	ld c,(ix+032h)		;57de   ; su X, el byte bajo
	ld b,(ix+03ch)		;57e1   ; su X, el byte alto
	ld e,(ix+046h)		;57e4   ; su Y, el byte bajo
	ld d,(ix+050h)		;57e7   ; su Y, el byte alto
	ld a,b			;57ea
	add a,044h		;57eb
	ld (0df1ch),a		;57ed   ; X + 68
	ld a,d			;57f0
	add a,020h		;57f1   ; Y + 32
	ld (0df1dh),a		;57f3   ; 0xDF1D: la Y en la pantalla
	jp L_5875		;57f6
en_el_radar:		; En la cubierta, el cuadro verde, con el barco en el centro
	ld a,(ix+000h)		;57f9   ; el estado del avion
	bit 5,a		;57fc
	jp z,no_se_ve		;57fe
	inc a			;5801
	jp z,no_se_ve		;5802
	ld hl,(0dd65h)		;5805   ; lo que le separa del barco
	ld c,(ix+032h)		;5808   ; su X, el byte bajo
	ld b,(ix+03ch)		;580b   ; su X, el byte alto
	ld d,000h		;580e
	and a			;5810   ; sin acarreo, para restar
	sbc hl,bc		;5811
	jr nc,L_5819		;5813
	inc d			;5815
	call cambia_de_signo		;5816   ; -> HL = -HL
L_5819:
	ld a,h			;5819   ; mas de 0x20 no cabe
	cp 020h		;581a   ; llega a 32
	jp nc,no_se_ve		;581c
	ld b,007h		;581f   ; entre 128
L_5821:
	srl h		;5821   ; siete veces entre dos
	rr l		;5823
	djnz L_5821		;5825
	ld e,l			;5827   ; desde el centro, a un lado o a otro
	ld a,080h		;5828
	dec d			;582a
	jr z,L_5833		;582b
	ld d,a			;582d
	ld a,e			;582e
	neg		;582f   ; al otro lado del centro
	ld e,a			;5831
	ld a,d			;5832
L_5833:
	add a,e			;5833
	ld (0df1ch),a		;5834   ; 0xDF1C: la X en la pantalla
	ld hl,(0dd67h)		;5837   ; 0xDD67: la Y del barco
	ld c,(ix+046h)		;583a   ; su Y, el byte bajo
	ld b,(ix+050h)		;583d   ; su Y, el byte alto
	ld d,000h		;5840
	and a			;5842   ; sin acarreo, para restar
	sbc hl,bc		;5843
	jr nc,L_584B		;5845
	inc d			;5847
	call cambia_de_signo		;5848   ; al sur caben menos
L_584B:
	ld a,d			;584b
	and a			;584c
	jr nz,L_5857		;584d
	ld a,h			;584f
	cp 00eh		;5850   ; llega a 14
	jp nc,no_se_ve		;5852
	jr L_585D		;5855
L_5857:
	ld a,h			;5857
	cp 010h		;5858   ; llega a 16
	jp nc,no_se_ve		;585a
L_585D:
	ld b,007h		;585d   ; entre 128
L_585F:
	srl h		;585f   ; siete veces entre dos
	rr l		;5861
	djnz L_585F		;5863
	ld e,l			;5865
	ld a,084h		;5866
	dec d			;5868
	jr z,L_5871		;5869
	ld d,a			;586b
	ld a,e			;586c
	neg		;586d   ; al otro lado del centro
	ld e,a			;586f
	ld a,d			;5870
L_5871:
	add a,e			;5871
	ld (0df1dh),a		;5872   ; 0xDF1D: la Y en la pantalla
L_5875:
	ld a,(0dcb9h)		;5875   ; si en el cuadro hay una foto, no se pinta
	and a			;5878   ; 0?
	jr nz,L_5881		;5879
	ld a,(0decch)		;587b   ; 0xDECC: 1: hay una foto en el cuadro verde
	and a			;587e   ; 0?
	jr nz,L_58DF		;587f
L_5881:
	pop hl			;5881   ; el numero del avion
	pop bc			;5882
	push bc			;5883   ; lo guarda para luego
	push hl			;5884
	ld hl,01b24h		;5885   ; sprites 9 a 18, del ultimo avion al primero
	ld e,b			;5888
	ld d,000h		;5889
	sla e		;588b   ; por 4
	sla e		;588d
	add hl,de			;588f
	ld a,(0df1dh)		;5890   ; 0xDF1D: la Y en la pantalla
	call escribe		;5893   ; Y
	inc hl			;5896
	ld a,(0df1ch)		;5897   ; X
	call escribe		;589a   ; -> WRTVRM
	inc hl			;589d   ; patron
	ld a,(0dcb9h)		;589e   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;58a1   ; en las cartas, la flecha de su rumbo
	jr z,L_58B3		;58a2
	pop ix		;58a4
	push ix		;58a6
	ld a,(ix+014h)		;58a8   ; su rumbo
	srl a		;58ab   ; entre 4
	srl a		;58ad
	and 0fch		;58af   ; fuera los 2 bits de abajo
	jr L_58B5		;58b1
L_58B3:
	ld a,0b8h		;58b3   ; en la cubierta, un punto
L_58B5:
	call escribe		;58b5   ; -> WRTVRM
	inc hl			;58b8
	pop de			;58b9
	push de			;58ba   ; que avion es
	push hl			;58bb
	ld hl,0dcc4h		;58bc   ; 0xDCC4: los estados de los diez aviones
	ex de,hl			;58bf
	and a			;58c0   ; sin acarreo, para restar
	sbc hl,de		;58c1
	ld a,l			;58c3   ; cuatro de cada clase
	cp 004h		;58c4   ; los cazas, azul claro (5)
	ld e,005h		;58c6
	jr c,L_58D2		;58c8   ; los exploradores, magenta (13)
	ld e,00dh		;58ca
	cp 008h		;58cc   ; es menor que 8
	jr c,L_58D2		;58ce
	ld e,00ch		;58d0   ; y los bombarderos, verde (12)
L_58D2:
	pop hl			;58d2
	ld a,(0dcb9h)		;58d3   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;58d6   ; 0?
	jr nz,L_58DB		;58d7
	ld e,00fh		;58d9   ; en la cubierta, todos blancos
L_58DB:
	ld a,e			;58db
	call escribe		;58dc   ; -> WRTVRM
L_58DF:
	pop hl			;58df   ; lo que se guardo
	pop bc			;58e0
	jp L_553D		;58e1
no_se_ve:		; Su sprite, fuera
	pop hl			;58e4   ; lo que se guardo
	pop bc			;58e5
	push hl			;58e6
	ld hl,01b24h		;58e7   ; el sprite 9
	ld e,b			;58ea
	ld d,000h		;58eb
	sla e		;58ed   ; por 4
	sla e		;58ef
	add hl,de			;58f1
	ld a,0d2h		;58f2   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;58f4   ; -> WRTVRM
	pop hl			;58f7
	jp L_553D		;58f8
cambia_de_signo:		; HL = -HL
	ld a,h			;58fb
	cpl			;58fc   ; invierte los 16 bits
	ld h,a			;58fd
	ld a,l			;58fe
	cpl			;58ff   ; del reves
	ld l,a			;5900
	inc hl			;5901
	ret			;5902   ; y suma uno
L_5903:
	push bc			;5903   ; a la pila todos los registros
	push de			;5904
	push hl			;5905
	push ix		;5906
	push iy		;5908
	ld iy,05912h		;590a   ; la vuelta es 0x5912
	push iy		;590e
	jp (ix)		;5910   ; y salta a IX

; ----------------------------------------------------------------------
; DATOS muerta_vuelta: El final de 0x5903: la direccion 0x5912 la mete el
;   mismo en la pila
;   0x5912..0x591a  (8 bytes)
DATA_muerta_vuelta:
	defb 0fdh,0e1h,0ddh,0e1h,0e1h,0d1h,0c1h,0c9h	; 5912  ........

; ======================================================================
; CODIGO 0x591a..0x71d3  (6329 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PUNTOS Y LETRAS =====
; ----------------------------------------------------------------------
punto:		; Un punto en X = D, Y = E: C = 0 lo pone, 1 lo quita, 2 lo invierte y 3 lo mira
	call guarda_todo		;591a   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,c			;591d
	and a			;591e
	jr z,L_592F		;591f   ; 0
	dec a			;5921   ; 1
	jr z,quita_punto		;5922
	dec a			;5924   ; 2
	jr z,invierte_punto		;5925
	call sitio_del_punto		;5927   ; 3
	call rdvrm		;592a   ; -> A = lo que hay en HL
	and c			;592d
	ret			;592e
L_592F:
	call sitio_del_punto		;592f   ; -> HL, el byte de la VRAM, y C, el bit
	call rdvrm		;5932   ; -> A = lo que hay en HL
	or c			;5935
	call wrtvrm		;5936   ; -> A en HL
	ret			;5939
quita_punto:
	call sitio_del_punto		;593a   ; -> HL, el byte de la VRAM, y C, el bit
	ld a,0ffh		;593d
	sub c			;593f   ; todos menos ese
	ld c,a			;5940
	call rdvrm		;5941   ; -> A = lo que hay en HL
	and c			;5944
	call wrtvrm		;5945   ; -> A en HL
	ret			;5948
invierte_punto:
	call sitio_del_punto		;5949   ; -> HL, el byte de la VRAM, y C, el bit
	call rdvrm		;594c   ; -> A = lo que hay en HL
	xor c			;594f
	call wrtvrm		;5950   ; -> A en HL
	ret			;5953
sitio_del_punto:		; HL, el byte de la VRAM, y C, el bit
	ld a,e			;5954   ; Y entre 8: el byte alto
	srl a		;5955   ; entre 8
	srl a		;5957
	srl a		;5959
	ld h,a			;595b
	ld a,e			;595c   ; los 3 bits de abajo de Y: la linea
	and 007h		;595d   ; de 0 a 7
	ld b,a			;595f
	ld a,d			;5960   ; X, de 8 en 8
	and 0f8h		;5961   ; fuera los 3 bits de abajo
	or b			;5963
	ld l,a			;5964   ; el numero de punto
	ld a,d			;5965
	and 007h		;5966   ; de 0 a 7
	ld b,a			;5968   ; el primero, 80
	and a			;5969
	ld c,080h		;596a
	ret z			;596c
L_596D:
	srl c		;596d   ; y uno a la derecha cada vez
	djnz L_596D		;596f   ; hasta acabar
	ret			;5971
letra:		; El caracter A de la fuente HL, en la columna E y la fila D, de color C
	call guarda_todo		;5972   ; -> que los registros, salvo A, vuelvan como estaban
	ld (0df3eh),hl		;5975   ; 0xD902 o 0xD912
	push af			;5978   ; lo guarda para luego
	push af			;5979
	ld a,(0fcafh)		;597a   ; SCRMOD
	dec a			;597d   ; en SCREEN 1, por la tabla de nombres
	jr z,letra_en_screen1		;597e
	ld a,d			;5980   ; la direccion en la tabla de dibujos: fila x 256 + columna x 8
	ld d,000h		;5981
	sla e		;5983   ; por 2
	rl d		;5985
	sla e		;5987   ; por 2
	rl d		;5989
	sla e		;598b   ; por 2
	rl d		;598d
	add a,d			;598f
	ld d,a			;5990
	pop af			;5991
	ld h,000h		;5992   ; el dibujo: 8 bytes por letra
	ld l,a			;5994
	add hl,hl			;5995   ; por 8
	add hl,hl			;5996
	add hl,hl			;5997
	push de			;5998
	ld de,(0df3eh)		;5999   ; 0xDF3E: la fuente
	add hl,de			;599d
	pop de			;599e   ; su dibujo en la fuente
	push bc			;599f
	ld bc,00008h		;59a0   ; 8 bytes
	call ldirvm		;59a3   ; a la VRAM
	ld hl,02000h		;59a6   ; y 0x2000 mas alla, el color
	add hl,de			;59a9
	pop bc			;59aa
	ld a,c			;59ab
	ld bc,00008h		;59ac   ; 8 bytes
	call filvrm		;59af   ; ocho lineas iguales
	pop af			;59b2
	ret			;59b3
letra_en_screen1:		; Fila x 32 + columna
	ld h,000h		;59b4
	ld l,d			;59b6
	add hl,hl			;59b7   ; por 32
	add hl,hl			;59b8
	add hl,hl			;59b9
	add hl,hl			;59ba
	add hl,hl			;59bb
	ld d,000h		;59bc
	add hl,de			;59be
	ld de,01800h		;59bf   ; la tabla de nombres
	add hl,de			;59c2
	pop af			;59c3
	call wrtvrm		;59c4   ; -> A en HL
	pop af			;59c7
	ret			;59c8
colores:		; A tinta, B fondo, C borde
	call guarda_todo		;59c9   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;59cc
	ld (0f3e9h),a		;59cd   ; 0xF3E9: tinta
	ld a,b			;59d0
	ld (0f3eah),a		;59d1   ; 0xF3EA: fondo
	ld a,c			;59d4
	ld (0f3ebh),a		;59d5   ; 0xF3EB: borde
	push ix		;59d8
	call chgclr		;59da   ; la BIOS no esta de por medio: lo hace 0x7F89
	pop ix		;59dd   ; lo que se guardo
	pop af			;59df
	ret			;59e0

; ----------------------------------------------------------------------
; ===== TECLADO Y MANDO =====
; ----------------------------------------------------------------------
mira_boton_principal:		; El boton con el que se empieza decide que mando manda (0xDF40)
	call guarda_todo		;59e1   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0d881h)		;59e4   ; teclado o mando?
	and a			;59e7   ; 0?
	jr nz,L_59F2		;59e8
	xor a			;59ea   ; teclado: solo la barra
	call 000d8h		;59eb   ; BIOS GTTRIG - Returns current trigger status
	jr nz,L_5A0E		;59ee
	xor a			;59f0
	ret			;59f1
L_59F2:
	ld a,001h		;59f2   ; mando: el del puerto 1...
	call 000d8h		;59f4   ; BIOS GTTRIG - Returns current trigger status
	jr nz,L_5A02		;59f7
	ld a,002h		;59f9   ; ...o el del 2
	call 000d8h		;59fb   ; BIOS GTTRIG - Returns current trigger status
	jr nz,L_5A08		;59fe
	xor a			;5a00
	ret			;5a01
L_5A02:
	ld a,001h		;5a02
	ld (0df40h),a		;5a04   ; 0xDF40: el mando elegido
	ret			;5a07
L_5A08:
	ld a,002h		;5a08
	ld (0df40h),a		;5a0a   ; 0xDF40: el mando elegido
	ret			;5a0d
L_5A0E:
	xor a			;5a0e
	ld (0df40h),a		;5a0f   ; 0xDF40: el mando elegido
	ld a,0ffh		;5a12
	and a			;5a14
	ret			;5a15

; ----------------------------------------------------------------------
; Los bits: 0, izquierda; 1, derecha; 2, arriba; 3, abajo.
; ----------------------------------------------------------------------
direccion:		; A <> 0: la palanca del jugador, en bits; A = 0: las teclas del barco
	call guarda_todo		;5a16   ; -> que los registros, salvo A, vuelvan como estaban
	and a			;5a19
	jr z,teclas_del_barco		;5a1a
	ld a,(0df40h)		;5a1c   ; el mando elegido
L_5A1F:
	call 000d5h		;5a1f   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	and a			;5a22
	ret z			;5a23
	ld h,000h		;5a24   ; de 1 a 8, a bits
	ld l,a			;5a26
	ld de,0df41h		;5a27   ; 0xDF41: de GTSTCK a bits
	add hl,de			;5a2a
	ld a,(hl)			;5a2b
	ret			;5a2c
teclas_del_barco:
	ld a,(0d881h)		;5a2d   ; con mando, el barco va con los cursores
	and a			;5a30
	ld a,000h		;5a31
	jp nz,L_5A1F		;5a33
	ld (0df4ah),a		;5a36   ; nada
	ld a,005h		;5a39   ; fila 5
	call 00141h		;5a3b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;5a3e   ; bit 4: W
	jr nz,L_5A4A		;5a40
	ld a,(0df4ah)		;5a42   ; 0xDF4A: los bits de las teclas del barco
	set 2,a		;5a45   ; mas velocidad
	ld (0df4ah),a		;5a47   ; 0xDF4A: los bits de las teclas del barco
L_5A4A:
	ld a,005h		;5a4a   ; fila 5
	call 00141h		;5a4c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 7,a		;5a4f   ; bit 7: Z
	jr nz,L_5A5B		;5a51
	ld a,(0df4ah)		;5a53   ; 0xDF4A: los bits de las teclas del barco
	set 3,a		;5a56   ; menos
	ld (0df4ah),a		;5a58   ; 0xDF4A: los bits de las teclas del barco
L_5A5B:
	ld a,002h		;5a5b   ; fila 2
	call 00141h		;5a5d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;5a60   ; bit 6: A
	jr nz,L_5A6C		;5a62
	ld a,(0df4ah)		;5a64   ; 0xDF4A: los bits de las teclas del barco
	set 0,a		;5a67   ; a babor
	ld (0df4ah),a		;5a69   ; 0xDF4A: los bits de las teclas del barco
L_5A6C:
	ld a,005h		;5a6c   ; fila 5
	call 00141h		;5a6e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;5a71   ; bit 0: S
	jr nz,L_5A7D		;5a73
	ld a,(0df4ah)		;5a75   ; 0xDF4A: los bits de las teclas del barco
	set 1,a		;5a78   ; a estribor
	ld (0df4ah),a		;5a7a   ; 0xDF4A: los bits de las teclas del barco
L_5A7D:
	ld a,(0df4ah)		;5a7d   ; 0xDF4A: los bits de las teclas del barco
	and a			;5a80
	ret			;5a81
boton:		; A <> 0: el boton del jugador; A = 0: el segundo, M o N en el teclado y la barra si se juega con mando
	call guarda_todo		;5a82   ; -> que los registros, salvo A, vuelvan como estaban
	and a			;5a85
	jr z,L_5A92		;5a86
	ld a,(0df40h)		;5a88   ; el elegido
L_5A8B:
	call 000d8h		;5a8b   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	ret z			;5a8e
	ld a,001h		;5a8f
	ret			;5a91
L_5A92:
	ex af,af'			;5a92   ; A = 0
	ld a,(0d881h)		;5a93   ; 0xD881: teclado (0) o mando (1)
	and a			;5a96   ; 0?
	jr z,L_5A9C		;5a97
	ex af,af'			;5a99
	jr L_5A8B		;5a9a
L_5A9C:
	ex af,af'			;5a9c   ; con teclado
	and a			;5a9d
	ld a,000h		;5a9e
	jr nz,L_5A8B		;5aa0
	push bc			;5aa2
	ld a,004h		;5aa3   ; fila 4
	call 00141h		;5aa5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5aa8
	and 00ch		;5aa9   ; bits 2 y 3: M y N
	cp 00ch		;5aab
	ld a,000h		;5aad
	ret z			;5aaf
	ld a,001h		;5ab0
	ret			;5ab2
marcador:		; Lleva las decenas y pinta las ocho cifras de 0xDB97
	push de			;5ab3   ; desde la ultima cifra
	push hl			;5ab4
	ld bc,00007h		;5ab5
	add hl,bc			;5ab8
	ld bc,00700h		;5ab9
L_5ABC:
	ld a,(hl)			;5abc   ; se pasa de 9?
	sub 00ah		;5abd
	jr c,L_5ACD		;5abf
	ld (hl),a			;5ac1   ; le quita diez
	dec hl			;5ac2
	ld a,b			;5ac3
	and a			;5ac4
	jr nz,L_5AC9		;5ac5
	ld c,001h		;5ac7
L_5AC9:
	inc (hl)			;5ac9   ; y suma uno a la de la izquierda
	inc hl			;5aca
	jr L_5ABC		;5acb
L_5ACD:
	dec hl			;5acd
	djnz L_5ABC		;5ace   ; siete cifras mas
	pop hl			;5ad0   ; lo que se guardo
	pop de			;5ad1
	push bc			;5ad2
	ld b,008h		;5ad3   ; ocho cifras
L_5AD5:
	ld a,(hl)			;5ad5
	push hl			;5ad6
	ld hl,0d912h		;5ad7   ; 0xD912: las letras
	ld c,0b1h		;5ada   ; amarillo oscuro sobre negro
	call letra		;5adc   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;5adf
	inc de			;5ae0
	inc hl			;5ae1
	djnz L_5AD5		;5ae2
	pop bc			;5ae4
	ret			;5ae5
casilla_de_sprite:		; D y E, fila y columna del sprite B, en casillas de 8
	ld h,000h		;5ae6
	ld l,b			;5ae8
	add hl,hl			;5ae9   ; por 4
	add hl,hl			;5aea
	ld de,01b00h		;5aeb   ; el sprite 0: la Y
	add hl,de			;5aee   ; su Y en la VRAM
	call lee		;5aef   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	srl a		;5af2   ; entre 8
	srl a		;5af4
	srl a		;5af6
	ld d,a			;5af8   ; la X
	inc hl			;5af9
	call lee		;5afa   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	srl a		;5afd   ; entre 8
	srl a		;5aff
	srl a		;5b01
	ld e,a			;5b03
	ret			;5b04

; ----------------------------------------------------------------------
; ===== RECTAS =====
; ----------------------------------------------------------------------
recta:		; De (B, C) a (H, L), con el modo E de 0x591A
	call guarda_todo		;5b05   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,e			;5b08
	ld (0df6eh),a		;5b09   ; 0xDF6E: el modo de pintar
	ld (0df62h),bc		;5b0c   ; 0xDF62: un extremo de la recta
	ld (0df6ch),hl		;5b10   ; 0xDF6C: el otro extremo
	ld a,l			;5b13
	ld l,b			;5b14
	ld b,a			;5b15
	ex de,hl			;5b16
	ld l,c			;5b17
	ld h,b			;5b18   ; ordena las dos puntas
	ld b,d			;5b19
	ld c,e			;5b1a
	push bc			;5b1b
	call cuanto_y_hacia_donde		;5b1c   ; cuanto en Y, y hacia donde
	ld (0df68h),a		;5b1f   ; 0xDF68: la distancia mayor
	ld a,b			;5b22
	ld (0df66h),a		;5b23   ; 0xDF66: el paso recto
	ld (0df64h),a		;5b26   ; 0xDF64: el paso en diagonal
	pop hl			;5b29
	call cuanto_y_hacia_donde		;5b2a   ; cuanto en X
	ld (0df69h),a		;5b2d   ; 0xDF69: la menor
	ld a,b			;5b30
	ld (0df65h),a		;5b31   ; 0xDF65: su X
	xor a			;5b34   ; de momento, pasos rectos
	ld (0df67h),a		;5b35   ; 0xDF67: su X
	ld (0df6bh),a		;5b38   ; 0xDF6B: su byte alto
	ld hl,(0df68h)		;5b3b   ; la distancia mayor manda
	ld a,h			;5b3e
	sub l			;5b3f
	jr c,L_5B52		;5b40
	ld a,h			;5b42   ; las cambia
	ld h,l			;5b43
	ld l,a			;5b44
	ld (0df68h),hl		;5b45   ; 0xDF68: la distancia mayor
	xor a			;5b48
	ld (0df66h),a		;5b49   ; 0xDF66: el paso recto
	ld a,(0df65h)		;5b4c   ; 0xDF65: su X
	ld (0df67h),a		;5b4f   ; 0xDF67: su X
L_5B52:
	xor a			;5b52   ; el error empieza en la mitad
	ld a,l			;5b53
	rra			;5b54
	ld (0df6ah),a		;5b55   ; 0xDF6A: el error
	ld b,l			;5b58   ; un punto por paso
	inc b			;5b59
	ld hl,(0df62h)		;5b5a   ; 0xDF62: un extremo de la recta
L_5B5D:
	push bc			;5b5d   ; lo guarda para luego
	push hl			;5b5e
	ld a,(0df6eh)		;5b5f   ; 0xDF6E: el modo de pintar
	ld c,a			;5b62
	ex de,hl			;5b63
	call punto		;5b64   ; -> Un punto en X = D, Y = E
	ld hl,(0df6ah)		;5b67   ; suma la menor
	ld a,(0df69h)		;5b6a   ; 0xDF69: la menor
	ld e,a			;5b6d
	ld d,000h		;5b6e
	add hl,de			;5b70
	ld (0df6ah),hl		;5b71   ; llega a la mayor?
	ld a,(0df68h)		;5b74   ; 0xDF68: la distancia mayor
	ld e,a			;5b77
	xor a			;5b78
	sbc hl,de		;5b79
	jr c,L_5B85		;5b7b
	ld (0df6ah),hl		;5b7d   ; si: paso en diagonal
	ld hl,(0df64h)		;5b80   ; 0xDF64: el paso en diagonal
	jr L_5B88		;5b83
L_5B85:
	ld hl,(0df66h)		;5b85   ; no: paso recto
L_5B88:
	pop de			;5b88   ; avanza
	ld a,d			;5b89
	add a,h			;5b8a
	ld h,a			;5b8b
	ld a,e			;5b8c
	add a,l			;5b8d
	ld l,a			;5b8e
	pop bc			;5b8f
	djnz L_5B5D		;5b90   ; hasta acabar
	ret			;5b92
cuanto_y_hacia_donde:		; A = |H - L|; B = -1, 0 o 1
	ld a,h			;5b93
	sub l			;5b94
	ld b,000h		;5b95   ; iguales: 0
	ret z			;5b97
	ld b,001h		;5b98
	ret nc			;5b9a   ; a la derecha: 1
	ld b,0ffh		;5b9b
	neg		;5b9d   ; a la izquierda: -1
	ret			;5b9f

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: escribiria un texto acabado en $ desde (D, E). Hace lo mismo que 0x710B.
; ----------------------------------------------------------------------
muerta_letras:
	call guarda_todo		;5ba0   ; -> que los registros, salvo A, vuelvan como estaban
L_5BA3:
	ld a,(hl)			;5ba3   ; acaba en $
	cp 024h		;5ba4   ; es igual a 36
	ret z			;5ba6
	push hl			;5ba7
	ld hl,0d912h		;5ba8   ; 0xD912: las letras
	call letra		;5bab   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;5bae
	inc de			;5baf
	inc hl			;5bb0   ; la letra siguiente
	jr L_5BA3		;5bb1
se_tocan:		; A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	call guarda_todo		;5bb3   ; -> que los registros, salvo A, vuelvan como estaban
	ld l,b			;5bb6
	ld h,000h		;5bb7
	add hl,hl			;5bb9   ; por 4
	add hl,hl			;5bba
	push de			;5bbb
	ld de,01b00h		;5bbc   ; el sprite 0: la Y
	add hl,de			;5bbf
	push hl			;5bc0
	ld l,c			;5bc1
	ld h,000h		;5bc2
	add hl,hl			;5bc4   ; por 4
	add hl,hl			;5bc5
	add hl,de			;5bc6
	pop de			;5bc7   ; la Y de los dos
	call lee		;5bc8   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;5bcb
	ex de,hl			;5bcc
	call lee		;5bcd   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub c			;5bd0
	jr nc,L_5BD5		;5bd1
	neg		;5bd3   ; sin signo
L_5BD5:
	pop bc			;5bd5
	cp c			;5bd6
	ld a,001h		;5bd7   ; lejos: 1
	ret nc			;5bd9
	inc de			;5bda
	inc hl			;5bdb
	call lee		;5bdc   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;5bdf   ; y la X
	ex de,hl			;5be0
	call lee		;5be1   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub c			;5be4
	jr nc,L_5BE9		;5be5
	neg		;5be7   ; sin signo
L_5BE9:
	cp b			;5be9
	ld a,000h		;5bea
	ret c			;5bec
	inc a			;5bed
	ret			;5bee

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: llenaria de A la tabla de nombres, o los 14 KB en SCREEN 2.
; ----------------------------------------------------------------------
muerta_rellena:
	call guarda_todo		;5bef   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5bf2
	ld a,(0fcafh)		;5bf3   ; 0xFCAF: el modo de pantalla
	dec a			;5bf6
	jr nz,L_5C03		;5bf7
	pop af			;5bf9
	push af			;5bfa
	ld hl,01800h		;5bfb   ; SCREEN 1: 768 nombres
	ld bc,00300h		;5bfe
	jr L_5C0B		;5c01
L_5C03:
	pop af			;5c03
	push af			;5c04
	ld hl,00000h		;5c05   ; lo demas: 14 KB
	ld bc,03800h		;5c08   ; los patrones de los sprites
L_5C0B:
	call filvrm		;5c0b   ; -> Llena de A BC bytes desde HL
	pop af			;5c0e
	ret			;5c0f
apaga_pantalla:		; sin imagen mientras se dibuja
	call guarda_todo		;5c10   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5c13   ; R1 sin el bit 6
	ld a,(0f3e0h)		;5c14   ; 0xF3E0: copia del registro 1
	ld b,a			;5c17
	ld c,001h		;5c18
	res 6,b		;5c1a
	call wrtvdp		;5c1c   ; -> B en el registro C
	pop af			;5c1f
	ret			;5c20
enciende_pantalla:		; ya se puede ver
	call guarda_todo		;5c21   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5c24
	ld a,(0f3e0h)		;5c25   ; 0xF3E0: copia del registro 1
	ld b,a			;5c28
	ld c,001h		;5c29   ; R1 con el bit 6
	set 6,b		;5c2b
	call wrtvdp		;5c2d   ; -> B en el registro C
	pop af			;5c30
	ret			;5c31

; ----------------------------------------------------------------------
; ===== LAS VOCES =====
; Las once grabaciones son de un bit: cada byte dice cuanto dura el altavoz arriba o abajo antes de cambiar, y un 0 alarga el tramo sin cambiar. Suenan en el volumen del canal A (15 o 0), con el ordenador parado.
; ----------------------------------------------------------------------
voz:		; Dice la grabacion A
	call guarda_todo		;5c32   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5c35
	xor a			;5c36   ; registro 0: tono de A, byte bajo
	ld e,a			;5c37   ; periodo 0 en el canal A...
	call 00093h		;5c38   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;5c3b
	call 00093h		;5c3c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;5c3f   ; ...y tonos y ruidos cerrados: solo queda el volumen
	call 00096h		;5c41   ; BIOS RDPSG - Reads value from PSG-register
	or 03fh		;5c44
	ld e,a			;5c46
	ld a,007h		;5c47   ; registro 7: mezclador
	call 00093h		;5c49   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;5c4c
	ld ix,0df6fh		;5c4d   ; 0xDF6F: principio y final de cada una
	ld d,000h		;5c51   ; cuatro bytes por grabacion
	ld e,a			;5c53
	sla e		;5c54   ; por 4
	sla e		;5c56
	add ix,de		;5c58
	ld l,(ix+000h)		;5c5a   ; principio
	ld h,(ix+001h)		;5c5d
	ld e,(ix+002h)		;5c60   ; final
	ld d,(ix+003h)		;5c63
	call pon_cartucho		;5c66   ; pagina 0: el cartucho, que ahi estan siete de las once
	ld a,008h		;5c69   ; registro 8: volumen del canal A
	out (0a0h),a		;5c6b
	di			;5c6d   ; sin interrupciones hasta el final
	ld a,00fh		;5c6e
	ld (0df9bh),a		;5c70   ; empieza arriba
L_5C73:
	ld b,(hl)			;5c73   ; el tramo: tantas vueltas
	ld a,(0df9bh)		;5c74   ; 15 o 0
	out (0a1h),a		;5c77
	xor 00fh		;5c79   ; y la proxima, al reves
	ld (0df9bh),a		;5c7b   ; 0xDF9B: 15 o 0
L_5C7E:
	nop			;5c7e   ; cada vuelta son 49 ciclos: 13,7 microsegundos
	nop			;5c7f
	nop			;5c80
	nop			;5c81
	nop			;5c82
	nop			;5c83
	nop			;5c84
	djnz L_5C7E		;5c85
	ld a,(hl)			;5c87   ; un 0: el tramo siguiente sigue igual
	and a			;5c88
	jr nz,L_5C93		;5c89
	ld a,(0df9bh)		;5c8b   ; lo deshace
	xor 00fh		;5c8e
	ld (0df9bh),a		;5c90   ; 0xDF9B: 15 o 0
L_5C93:
	inc hl			;5c93   ; el siguiente
	and a			;5c94   ; sin acarreo, para restar
	sbc hl,de		;5c95
	add hl,de			;5c97
	jr c,L_5C73		;5c98
	call pon_bios		;5c9a   ; pagina 0: la BIOS
	xor a			;5c9d   ; y silencio
	out (0a1h),a		;5c9e
	ret			;5ca0
guarda_psg:		; Los 14 registros, a 0xDF9C
	call guarda_todo		;5ca1   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5ca4
	ld hl,0df9ch		;5ca5   ; 0xDF9C: los registros guardados
	ld b,00eh		;5ca8
L_5CAA:
	ld a,b			;5caa
	call 00096h		;5cab   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;5cae
	inc hl			;5caf
	djnz L_5CAA		;5cb0
	pop af			;5cb2
	ret			;5cb3
repone_psg:		; los registros del PSG, como estaban
	call guarda_todo		;5cb4   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5cb7
	ld hl,0df9ch		;5cb8   ; 0xDF9C: los registros guardados
	ld b,00eh		;5cbb
L_5CBD:
	ld e,(hl)			;5cbd
	ld a,b			;5cbe
	call 00093h		;5cbf   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;5cc2
	djnz L_5CBD		;5cc3
	pop af			;5cc5
	ret			;5cc6
nada2:		; Un ret al que llaman dos sitios
	ret			;5cc7

; ----------------------------------------------------------------------
; ===== RANURAS =====
; ----------------------------------------------------------------------
rst38_cartucho:		; Una interrupcion con el cartucho en la pagina 0: pone la BIOS, la atiende y vuelve
	di			;5cc8
	push af			;5cc9   ; los registros, a la pila
	push bc			;5cca
	push de			;5ccb
	push hl			;5ccc
	ld a,(0fcc1h)		;5ccd   ; la ranura de la BIOS
	ld h,000h		;5cd0   ; pagina 0
	call pon_ranura		;5cd2   ; -> Lo que hace ENASLT, sin la BIOS
	call 00038h		;5cd5   ; BIOS KEYINT - Executes the timer interrupt process routine | la rutina de interrupcion de la BIOS
	ld a,(0d880h)		;5cd8   ; la del cartucho
	ld h,000h		;5cdb
	call pon_ranura		;5cdd   ; -> Lo que hace ENASLT, sin la BIOS
	pop hl			;5ce0   ; y de vuelta
	pop de			;5ce1
	pop bc			;5ce2
	pop af			;5ce3
	ei			;5ce4
	ret			;5ce5
pon_bios:		; La pagina 0, otra vez la BIOS
	push af			;5ce6   ; los registros, a la pila
	push bc			;5ce7
	push de			;5ce8
	push hl			;5ce9
	ld a,(0fcc1h)		;5cea   ; 0xFCC1: la ranura de la BIOS
	ld h,000h		;5ced
	call pon_ranura		;5cef   ; pagina 0
	pop hl			;5cf2   ; y de vuelta
	pop de			;5cf3
	pop bc			;5cf4
	pop af			;5cf5
	ei			;5cf6
	ret			;5cf7
pon_cartucho:		; La pagina 0, el cartucho
	push af			;5cf8   ; los registros, a la pila
	push bc			;5cf9
	push de			;5cfa
	push hl			;5cfb
	ld a,(0d880h)		;5cfc   ; su ranura
	ld h,000h		;5cff
	call pon_ranura		;5d01   ; -> Lo que hace ENASLT, sin la BIOS
	pop hl			;5d04   ; y de vuelta
	pop de			;5d05
	pop bc			;5d06
	pop af			;5d07
	ret			;5d08
pon_ranura:		; Lo que hace ENASLT, sin la BIOS: ranura A en la pagina de H. Vuelve con las interrupciones cerradas
	ld b,a			;5d09
	and 003h		;5d0a   ; la ranura
	ld e,a			;5d0c
	rrca			;5d0d   ; a los bits 6 y 7, que son los de la pagina 3
	rrca			;5d0e
	ld l,a			;5d0f
	ld a,b			;5d10
	ld b,l			;5d11
	rrca			;5d12   ; entre 4
	rrca			;5d13
	and 003h		;5d14   ; la subranura
	ld d,a			;5d16
	ld a,h			;5d17   ; la pagina
	rlca			;5d18
	rlca			;5d19
	and 003h		;5d1a   ; de 0 a 3
	ld c,0fch		;5d1c
	and a			;5d1e   ; mascara
	jr z,L_5D30		;5d1f
L_5D21:
	rlc d		;5d21   ; lleva los bits a su pagina
	rlc d		;5d23
	rlc e		;5d25
	rlc e		;5d27
	rlc c		;5d29
	rlc c		;5d2b
	dec a			;5d2d   ; otra pagina mas
	jr nz,L_5D21		;5d2e
L_5D30:
	di			;5d30   ; pone la ranura en la pagina 3 un momento...
	in a,(0a8h)		;5d31   ; el reparto de ranuras
	ld l,a			;5d33
	and 03fh		;5d34   ; de 0 a 63
	or b			;5d36
	out (0a8h),a		;5d37   ; el reparto de ranuras
	ld a,(0ffffh)		;5d39   ; ...para llegar a su registro de subranuras
	cpl			;5d3c   ; del reves
	ld h,a			;5d3d
	and c			;5d3e   ; y cambia la que toca
	or d			;5d3f
	ld (0ffffh),a		;5d40
	ld a,l			;5d43   ; y la ranura en la pagina pedida
	and c			;5d44
	or e			;5d45
	out (0a8h),a		;5d46   ; el reparto de ranuras
	ret			;5d48

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: el final de 0x5D59, repetido.
; ----------------------------------------------------------------------
muerta_ranura:
	di			;5d49   ; como el final de 0x5D59
	in a,(0a8h)		;5d4a   ; el reparto de ranuras
	and 03fh		;5d4c   ; de 0 a 63
	or b			;5d4e
	out (0a8h),a		;5d4f   ; y el registro 0xFFFF
	ld a,h			;5d51
	ld (0ffffh),a		;5d52
	ld a,l			;5d55
	out (0a8h),a		;5d56   ; el reparto de ranuras
	ret			;5d58
lee_de_ranura:		; A = el byte HL de la ranura A, este en la pagina que este. No usa la pila mientras cambia la pagina 3
	push hl			;5d59
	exx			;5d5a   ; el juego de registros de reserva: la pila puede desaparecer
	pop hl			;5d5b
	ld b,a			;5d5c   ; igual que 0x5D09
	and 003h		;5d5d   ; de 0 a 3
	ld e,a			;5d5f
	rrca			;5d60   ; entre 4
	rrca			;5d61
	ld l,a			;5d62
	ld a,b			;5d63
	ld b,l			;5d64
	rrca			;5d65   ; entre 4
	rrca			;5d66
	and 003h		;5d67   ; de 0 a 3
	ld d,a			;5d69
	ld a,h			;5d6a
	rlca			;5d6b
	rlca			;5d6c
	and 003h		;5d6d   ; de 0 a 3
	ld c,0fch		;5d6f
	and a			;5d71
	jr z,L_5D83		;5d72
L_5D74:
	rlc d		;5d74   ; dos bits por pagina
	rlc d		;5d76
	rlc e		;5d78
	rlc e		;5d7a
	rlc c		;5d7c
	rlc c		;5d7e
	dec a			;5d80
	jr nz,L_5D74		;5d81
L_5D83:
	di			;5d83   ; pagina 3: esa ranura
	in a,(0a8h)		;5d84   ; el reparto de ranuras
	ld l,a			;5d86
	and 03fh		;5d87   ; de 0 a 63
	or b			;5d89
	out (0a8h),a		;5d8a   ; el reparto de ranuras
	ld a,(0ffffh)		;5d8c
	cpl			;5d8f   ; del reves
	ld h,a			;5d90
	and c			;5d91
	or d			;5d92
	ld (0ffffh),a		;5d93
	ld a,l			;5d96   ; y la pagina de HL
	and c			;5d97
	or e			;5d98
	out (0a8h),a		;5d99   ; lee
	exx			;5d9b   ; los registros de reserva
	ld a,(hl)			;5d9c
	ex af,af'			;5d9d
	exx			;5d9e   ; los registros de reserva
	in a,(0a8h)		;5d9f   ; el reparto de ranuras
	and 03fh		;5da1   ; y deja todo como estaba
	or b			;5da3
	out (0a8h),a		;5da4   ; el reparto de ranuras
	ld a,h			;5da6
	ld (0ffffh),a		;5da7
	ld a,l			;5daa
	out (0a8h),a		;5dab   ; el reparto de ranuras
	exx			;5dad   ; los registros de reserva
	ex af,af'			;5dae
	ret			;5daf

; ----------------------------------------------------------------------
; ===== LA CARTA DE NAVEGACION (F2) =====
; ----------------------------------------------------------------------
carta:
	call pinta_carta		;5db0   ; -> dibuja la carta
	call flechas		;5db3   ; las 16 flechas de los aviones
	call pinta_barco_carta		;5db6   ; el barco
	call pinta_islas_carta		;5db9   ; las islas, en pequenio
	xor a			;5dbc   ; boton suelto y ningun avion elegido
	ld (0e5d9h),a		;5dbd   ; 0xE5D9: el boton estaba apretado
	ld (0e5dah),a		;5dc0   ; 0xE5DA: el avion elegido, en numero de sprite
	ld a,003h		;5dc3   ; una de cada tres vueltas mueve el barco
	ld (0dfb1h),a		;5dc5   ; 0xDFB1: de tres en tres
bucle_carta:
	ld a,001h		;5dc8   ; la palanca mueve el cursor
	call direccion		;5dca   ; -> A <> 0
	call mueve_cursor		;5dcd   ; -> A, los bits de la palanca
	call pausa		;5dd0   ; P: pausa
	call da_rumbo		;5dd3   ; elegir un avion y darle rumbo
	call mira_final		;5dd6   ; -> quedan aviones, bombarderos y bombas?
	call pinta_danio		;5dd9   ; -> La barra DAMAGE
	call mira_hora_limite		;5ddc   ; -> 1 y 2 en las horas
	ld hl,0db97h		;5ddf   ; el marcador
	ld de,00202h		;5de2   ; fila 2, columna 2
	call marcador		;5de5   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	call pinta_reloj		;5de8   ; el reloj
	call enemigo		;5deb   ; -> Uno cada vez, solo sobre las islas
	call dispara_el_enemigo		;5dee   ; -> el disparo del enemigo
	call busca_presa		;5df1   ; -> Cada 56 vueltas elige a cual de los aviones va a por el
	call enemigo_gira		;5df4   ; -> Cada 32 vueltas, 22,5 grados hacia su presa
	call enemigo_en_carta		;5df7   ; el enemigo, tambien aqui
	call pinta_combustible		;5dfa   ; el combustible de cada uno
	call mira_stop		;5dfd   ; -> STOP abandona la partida
	call mira_f1		;5e00   ; F1: la cubierta
	jr z,L_5E2F		;5e03
	call mira_f3		;5e05   ; F3: las islas
	jr z,L_5E4A		;5e08
	ld a,(0dfb1h)		;5e0a   ; las cuentas
	dec a			;5e0d
	ld (0dfb1h),a		;5e0e   ; 0xDFB1: de tres en tres
	push af			;5e11
	bit 0,a		;5e12
	call nz,vuelan		;5e14   ; los aviones
	pop af			;5e17
	push af			;5e18
	call nz,misiles_enemigos		;5e19   ; los misiles contra el barco
	pop af			;5e1c
	jr nz,bucle_carta		;5e1d
	ld a,003h		;5e1f   ; una de cada tres
	ld (0dfb1h),a		;5e21   ; 0xDFB1: de tres en tres
	call gobierna		;5e24   ; el timon
	call avanza		;5e27   ; el barco
	call pinta_barco_carta		;5e2a   ; y su dibujo
	jr bucle_carta		;5e2d
L_5E2F:
	call quita_parpadeo		;5e2f   ; vuelve a la cubierta
	call pon_camion		;5e32   ; -> El camion, en su sitio y con sus limites
	call pinta_cubierta		;5e35   ; -> La pantalla del portaaviones, entera
	call pinta_cola		;5e38   ; -> Los aviones que hay abajo, en orden de subida
	call repone_sprites		;5e3b   ; -> Al reves
	xor a			;5e3e
	ld (0dcb9h),a		;5e3f   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld a,001h		;5e42   ; la voz 1
	call voz		;5e44   ; -> Dice la grabacion A
	jp cubierta		;5e47
L_5E4A:
	call quita_parpadeo		;5e4a   ; pasa a las islas
	ld a,002h		;5e4d
	ld (0dcb9h),a		;5e4f   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	xor a			;5e52   ; la voz 0: "objetivo", segun donde suena
	call voz		;5e53   ; la voz 0
	jp islas		;5e56

; ----------------------------------------------------------------------
; ===== UN SPRITE LLEVADO CON LA PALANCA =====
; ----------------------------------------------------------------------
prepara_cursor:		; BC y DE, limites en X e Y; HL, sitio; IX, pasos y color; IYL, sprite, y el bit 7 de IYH, quieto o animado
	call guarda_todo		;5e59   ; -> que los registros, salvo A, vuelvan como estaban
	ld (0dfb2h),bc		;5e5c   ; 0xDFB2: los limites en X
	ld (0dfb4h),de		;5e60   ; 0xDFB4: los limites en Y
	ld (0dfb6h),hl		;5e64   ; 0xDFB6: la Y del principio
	push ix		;5e67
	pop hl			;5e69
	ld a,l			;5e6a
	and 00fh		;5e6b   ; el paso en X
	ld (0dfb8h),a		;5e6d   ; 0xDFB8: el paso en X
	ld a,l			;5e70
	and 0f0h		;5e71   ; fuera los 4 bits de abajo
	srl a		;5e73   ; el paso en Y
	srl a		;5e75
	srl a		;5e77
	srl a		;5e79
	ld (0dfb9h),a		;5e7b   ; 0xDFB9: el paso en Y
	ld a,h			;5e7e
	and 00fh		;5e7f   ; de 0 a 15
	ld (0dfbah),a		;5e81   ; el color
	ld a,h			;5e84
	and 0f0h		;5e85   ; fuera los 4 bits de abajo
	srl a		;5e87   ; entre 16
	srl a		;5e89
	srl a		;5e8b
	srl a		;5e8d
	ld (0dfbbh),a		;5e8f   ; 0xDFBB: el color
	push iy		;5e92   ; el sprite
	pop de			;5e94
	ld h,000h		;5e95
	ld l,e			;5e97
	add hl,hl			;5e98   ; por 4
	add hl,hl			;5e99
	ld bc,01b00h		;5e9a   ; el sprite 0: la Y
	add hl,bc			;5e9d
	ld (0dfbdh),hl		;5e9e   ; 0xDFBD: su sprite en la VRAM
	ld a,(0dfb6h)		;5ea1   ; Y
	call escribe		;5ea4   ; -> WRTVRM
	inc hl			;5ea7
	ld a,(0dfb7h)		;5ea8   ; X
	call escribe		;5eab   ; -> WRTVRM
	inc hl			;5eae
	ld a,d			;5eaf   ; patron
	and 07fh		;5eb0   ; de 0 a 127
	sla a		;5eb2   ; por 4
	sla a		;5eb4
	call escribe		;5eb6   ; -> WRTVRM
	inc hl			;5eb9
	ld a,(0dfbbh)		;5eba   ; color
	call escribe		;5ebd   ; -> WRTVRM
	ld a,d			;5ec0   ; cambia de color al moverse?
	and 080h		;5ec1
	ld (0dfbch),a		;5ec3   ; 0xDFBC: si es fijo
	ld hl,(0dfbdh)		;5ec6   ; 0xDFBD: su sprite en la VRAM
	ld (0defch),hl		;5ec9   ; tambien para la interrupcion que lo hace parpadear
	ld a,(0dfb6h)		;5ecc   ; 0xDFB6: la Y del principio
	ld (0defeh),a		;5ecf   ; 0xDEFE: la Y del cursor
	ld a,001h		;5ed2
	ld (0dfbfh),a		;5ed4   ; 0xDFBF: una vuelta si y otra no
	ret			;5ed7
mueve_cursor:		; A, los bits de la palanca
	call guarda_todo		;5ed8   ; -> que los registros, salvo A, vuelvan como estaban
	push af			;5edb   ; lo guarda para luego
	push af			;5edc
	ld a,(0dfbch)		;5edd   ; 0xDFBC: si es fijo
	and a			;5ee0   ; 0?
	jr nz,L_5EF3		;5ee1
	ld hl,(0dfbdh)		;5ee3   ; si no es fijo, el color va cambiando
	ld de,00003h		;5ee6
	add hl,de			;5ee9
	call lee		;5eea   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	inc a			;5eed
	and 00fh		;5eee   ; de 0 a 15
	call escribe		;5ef0   ; -> WRTVRM
L_5EF3:
	ld a,(0dfbfh)		;5ef3   ; una vuelta si y otra no
	xor 001h		;5ef6
	ld (0dfbfh),a		;5ef8   ; 0xDFBF: una vuelta si y otra no
	jr z,L_5F1A		;5efb
	pop af			;5efd
	bit 0,a		;5efe   ; izquierda
	push af			;5f00
	call nz,cursor_izquierda		;5f01   ; -> a la izquierda
	pop af			;5f04
	push af			;5f05
	bit 1,a		;5f06   ; derecha
	call nz,cursor_derecha		;5f08   ; -> a la derecha
	pop af			;5f0b
	push af			;5f0c
	bit 2,a		;5f0d   ; arriba
	call nz,cursor_arriba		;5f0f   ; -> arriba
	pop af			;5f12
	bit 3,a		;5f13   ; abajo
	call nz,cursor_abajo		;5f15   ; -> abajo
	pop af			;5f18
	ret			;5f19
L_5F1A:
	pop af			;5f1a   ; lo que se guardo
	pop af			;5f1b
	ret			;5f1c
cursor_izquierda:		; a la izquierda
	ld hl,(0dfbdh)		;5f1d   ; 0xDFBD: su sprite en la VRAM
	inc hl			;5f20
	call lee		;5f21   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld de,0dfb8h		;5f24   ; un paso
	ex de,hl			;5f27
	sub (hl)			;5f28
	ex de,hl			;5f29
	ret c			;5f2a
	ld de,0dfb2h		;5f2b   ; hasta el limite
	ex de,hl			;5f2e
	cp (hl)			;5f2f
	ex de,hl			;5f30
	ret c			;5f31
	call escribe		;5f32   ; -> WRTVRM
	ret			;5f35
cursor_derecha:		; a la derecha
	ld hl,(0dfbdh)		;5f36   ; 0xDFBD: su sprite en la VRAM
	inc hl			;5f39
	call lee		;5f3a   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld de,0dfb8h		;5f3d   ; 0xDFB8: el paso en X
	ex de,hl			;5f40
	add a,(hl)			;5f41
	ex de,hl			;5f42
	ret c			;5f43
	ld de,0dfb3h		;5f44   ; 0xDFB3: el limite derecho
	ex de,hl			;5f47
	cp (hl)			;5f48
	ex de,hl			;5f49
	ret nc			;5f4a
	call escribe		;5f4b   ; -> WRTVRM
	ret			;5f4e
cursor_arriba:		; arriba
	ld hl,(0dfbdh)		;5f4f   ; 0xDFBD: su sprite en la VRAM
	call y_del_cursor		;5f52   ; -> Mientras parpadea, la buena es la de la RAM
	ld de,0dfb9h		;5f55   ; 0xDFB9: el paso en Y
	ex de,hl			;5f58
	sub (hl)			;5f59
	ex de,hl			;5f5a
	ret c			;5f5b
	ld de,0dfb4h		;5f5c   ; 0xDFB4: los limites en Y
	ex de,hl			;5f5f
	cp (hl)			;5f60
	ex de,hl			;5f61
	ret c			;5f62
	ld (0defeh),a		;5f63   ; la interrupcion pinta esta Y
	call escribe		;5f66   ; -> WRTVRM
	ret			;5f69
cursor_abajo:		; abajo
	ld hl,(0dfbdh)		;5f6a   ; 0xDFBD: su sprite en la VRAM
	call y_del_cursor		;5f6d   ; -> Mientras parpadea, la buena es la de la RAM
	ld de,0dfb9h		;5f70   ; 0xDFB9: el paso en Y
	ex de,hl			;5f73
	add a,(hl)			;5f74
	ex de,hl			;5f75
	ret c			;5f76
	ld de,0dfb5h		;5f77   ; 0xDFB5: el limite de abajo
	ex de,hl			;5f7a
	cp (hl)			;5f7b
	ex de,hl			;5f7c
	ret nc			;5f7d
	ld (0defeh),a		;5f7e   ; 0xDEFE: la Y del cursor
	call escribe		;5f81   ; -> WRTVRM
	ret			;5f84
y_del_cursor:		; Mientras parpadea, la buena es la de la RAM: la VRAM puede tener D2
	ld a,(0def5h)		;5f85   ; 0xDEF5: 1: hay sprites que parpadean
	and a			;5f88
	ld a,(0defeh)		;5f89   ; 0xDEFE: la Y del cursor
	ret nz			;5f8c
	call lee		;5f8d   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ret			;5f90

; ----------------------------------------------------------------------
; ===== DIBUJAR LA CARTA =====
; ----------------------------------------------------------------------
pinta_carta:		; dibuja la carta
	call apaga_pantalla		;5f91   ; -> sin imagen mientras se dibuja
	ld a,0ffh		;5f94   ; que el reloj se vuelva a pintar
	ld (0de7dh),a		;5f96   ; 0xDE7D: el segundo pintado
	call 0006fh		;5f99   ; BIOS INIT32 - Switches to SCREEN 1 (text screen with 32*24 characters) | INIT32: SCREEN 1
	call esconde_sprites		;5f9c   ; -> Los 32, fuera
	ld a,00fh		;5f9f   ; tinta 15, fondo 1, borde 10
	ld bc,0010ah		;5fa1
	call colores		;5fa4   ; -> A tinta, B fondo, C borde
	call caracteres_carta		;5fa7   ; -> Los de las dos cartas
	ld hl,0e5b9h		;5faa   ; 0xE5B9: el cursor, una mira
	ld de,03fc0h		;5fad   ; los patrones F8 a FB
	ld bc,00020h		;5fb0   ; 32 bytes
	call ldirvm		;5fb3   ; -> BC bytes de
	ld bc,0b44eh		;5fb6   ; limites del cursor en la carta
	ld de,08b25h		;5fb9
	ld hl,0785dh		;5fbc
	ld ix,0f011h		;5fbf   ; un pixel cada vez, color 15
	ld iy,03e00h		;5fc3   ; sprite 0, patron F8
	call prepara_cursor		;5fc7   ; -> BC y DE, limites en X e Y
	call pon_parpadeo		;5fca   ; -> Cambia el gancho H
	ret			;5fcd
caracteres_carta:		; Los de las dos cartas
	ld hl,0d912h		;5fce   ; 0xD912: las letras
	ld de,00000h		;5fd1   ; las letras
	ld bc,00128h		;5fd4   ; 296 bytes
	call ldirvm		;5fd7   ; -> BC bytes de
	ld hl,0dfe0h		;5fda   ; 0xDFE0: caracteres 0x25 en adelante
	ld de,00128h		;5fdd   ; a la VRAM, 0x0128
	ld bc,00618h		;5fe0   ; 1560 bytes
	call ldirvm		;5fe3   ; -> BC bytes de
	ld hl,0dff8h		;5fe6   ; los de 0x92 en adelante, la costa
	ld de,00490h		;5fe9   ; a la VRAM, 0x0490
	ld bc,00070h		;5fec   ; 112 bytes
	call ldirvm		;5fef   ; -> BC bytes de
	ld hl,0e068h		;5ff2   ; y los de 0xE8 en adelante
	ld de,00740h		;5ff5   ; a la VRAM, 0x0740
	ld bc,000c0h		;5ff8   ; 192 bytes
	call ldirvm		;5ffb   ; -> BC bytes de
	ld hl,0dfc0h		;5ffe   ; los colores de SCREEN 1: uno por cada 8 caracteres
	ld de,02000h		;6001   ; la tabla de colores
	ld bc,00020h		;6004   ; 32 bytes
	call ldirvm		;6007   ; -> BC bytes de
	ld hl,0b034h		;600a   ; 0xB034: la pantalla de la carta
	ld de,01800h		;600d   ; la tabla de nombres
	ld bc,00300h		;6010   ; 768 bytes
	call ldirvm		;6013   ; -> BC bytes de
	ld hl,0a834h		;6016   ; los sprites
	ld de,03800h		;6019   ; los patrones de los sprites
	ld bc,00800h		;601c   ; 2048 bytes
	call ldirvm		;601f   ; -> BC bytes de
	ld a,025h		;6022   ; los dos puntos del reloj son otro caracter
	ld (0dba8h),a		;6024   ; 0xDBA8: los dos puntos
	ld (0dbabh),a		;6027   ; 0xDBAB: los otros dos puntos
	ret			;602a
pinta_barco_carta:		; el barco, en la carta
	ld a,(0dd6dh)		;602b   ; su dibujo segun el rumbo
	srl a		;602e   ; entre 4
	srl a		;6030
	and 0fch		;6032   ; fuera los 2 bits de abajo
	add a,060h		;6034
	ld hl,01b16h		;6036   ; patron
	call escribe		;6039   ; -> WRTVRM
	inc hl			;603c
	ld a,00fh		;603d   ; blanco
	call escribe		;603f   ; -> WRTVRM
	ld a,(0dd66h)		;6042   ; X: un pixel por cada 256, mas 64
	add a,040h		;6045
	ld hl,01b15h		;6047
	call escribe		;604a   ; -> WRTVRM
	dec hl			;604d
	ld a,(0dd68h)		;604e   ; la Y la pinta la interrupcion
	add a,020h		;6051
	ld (0deffh),hl		;6053   ; 0xDEFF: el sprite del blanco o del barco
	ld (0df01h),a		;6056   ; 0xDF01: su Y
	ret			;6059
pinta_islas_carta:		; Los 16 caracteres 0xD0 a 0xDF, en 4 x 4
	ld a,(0dbb0h)		;605a   ; columna de las islas
	srl a		;605d   ; entre 8
	srl a		;605f
	srl a		;6061
	add a,009h		;6063
	ld e,a			;6065
	ld a,(0dbb2h)		;6066   ; fila
	srl a		;6069   ; entre 8
	srl a		;606b
	srl a		;606d
	add a,004h		;606f
	ld d,a			;6071
	ld b,004h		;6072   ; cuatro columnas
	ld a,0d0h		;6074   ; el caracter 0xD0
L_6076:
	push bc			;6076   ; de cuatro filas
	push de			;6077
	ld b,004h		;6078
L_607A:
	call letra		;607a   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc a			;607d
	inc d			;607e
	djnz L_607A		;607f
	pop de			;6081   ; lo que se guardo
	pop bc			;6082
	inc e			;6083
	djnz L_6076		;6084   ; hasta acabar
	ret			;6086

; ----------------------------------------------------------------------
; ===== DAR RUMBO A UN AVION =====
; ----------------------------------------------------------------------
da_rumbo:		; Se aprieta encima del avion, se arrastra y se suelta: el angulo es su nuevo rumbo
	ld a,(0e5d9h)		;6087   ; el boton, la vuelta anterior
	and a			;608a   ; 0?
	jr z,L_60C9		;608b
	ld a,001h		;608d   ; sigue apretado?
	call boton		;608f   ; -> A <> 0
	and a			;6092
	jr nz,L_6099		;6093
	ld (0e5d9h),a		;6095   ; 0xE5D9: el boton estaba apretado
	ret			;6098
L_6099:
	ld a,(0e5dah)		;6099   ; hay avion elegido?
	and a			;609c   ; 0?
	ret z			;609d
	ld hl,(0e5dbh)		;609e   ; la marca del avion sigue con el
	ld de,01b7ch		;60a1   ; sprite 31
	call lee		;60a4   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;60a7
	sub 004h		;60a8
	cp 0ceh		;60aa   ; el avion ya no esta en la carta
	jr nz,L_60B8		;60ac
	xor a			;60ae   ; se olvida
	ld (0e5dah),a		;60af   ; 0xE5DA: el avion elegido, en numero de sprite
	ld a,0d2h		;60b2   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;60b4   ; -> WRTVRM
	ret			;60b7
L_60B8:
	call escribe		;60b8   ; -> WRTVRM
	ex de,hl			;60bb
	inc de			;60bc
	inc hl			;60bd
	call lee		;60be   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 004h		;60c1
	ex de,hl			;60c3
	call escribe		;60c4   ; -> WRTVRM
	ex de,hl			;60c7
	ret			;60c8
L_60C9:
	ld a,001h		;60c9   ; acaba de apretar
	call boton		;60cb   ; -> A <> 0
	and a			;60ce
	jr z,L_6099		;60cf
	ld (0e5d9h),a		;60d1   ; 0xE5D9: el boton estaba apretado
	ld a,(0e5dah)		;60d4   ; ya habia uno elegido?
	and a			;60d7   ; 0?
	jr nz,rumbo_nuevo		;60d8
	ld bc,0000ah		;60da   ; busca el avion mas cercano al cursor
	ld de,00808h		;60dd   ; los sprites 10 a 19, a menos de 8
	ld hl,0ffffh		;60e0
L_60E3:
	call cerca_del_cursor		;60e3   ; -> A = distancia mayor entre los sprites B y C, mas 1, si es menor que D y E
	and a			;60e6   ; este no
	jr z,L_60EE		;60e7
	cp h			;60e9   ; mas lejos que otro
	jr nc,L_60EE		;60ea
	ld h,a			;60ec   ; de momento, este
	ld l,c			;60ed
L_60EE:
	inc c			;60ee
	ld a,c			;60ef
	cp 014h		;60f0   ; es distinto de 20
	jr nz,L_60E3		;60f2
	ld c,l			;60f4   ; ninguno
	inc l			;60f5
	ret z			;60f6
	ld a,c			;60f7   ; lo apunta
	ld (0e5dah),a		;60f8   ; 0xE5DA: el avion elegido, en numero de sprite
	sla a		;60fb   ; por 4
	sla a		;60fd
	ld e,a			;60ff
	ld d,000h		;6100
	ld hl,01b00h		;6102   ; el sprite 0: la Y
	add hl,de			;6105
	ld (0e5dbh),hl		;6106   ; donde esta su sprite
	ld b,003h		;6109   ; y lo marca en blanco con el sprite 31
	ld hl,01b00h		;610b   ; el sprite 0: la Y
	ld de,01b7ch		;610e   ; el sprite 31
L_6111:
	call lee		;6111   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;6114
	call escribe		;6115   ; -> WRTVRM
	ex de,hl			;6118
	inc de			;6119
	inc hl			;611a
	djnz L_6111		;611b
	ex de,hl			;611d
	ld a,00fh		;611e   ; el valor que va a la VRAM: 15
	call escribe		;6120   ; -> WRTVRM
	ret			;6123
rumbo_nuevo:		; El segundo apreton: hacia donde esta el cursor
	ld hl,01b7ch		;6124   ; el avion
	call lee		;6127   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;612a
	inc hl			;612b
	call lee		;612c   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld b,a			;612f
	ld hl,01b00h		;6130   ; el cursor
	ld a,(0defeh)		;6133   ; 0xDEFE: la Y del cursor
	ld e,a			;6136
	inc hl			;6137
	call lee		;6138   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld d,a			;613b
	ld a,d			;613c
	sub b			;613d
	ld h,000h		;613e
	jr nc,L_6146		;6140
	ld h,001h		;6142
	neg		;6144
L_6146:
	ld (0e5dfh),a		;6146   ; cuanto en X
	ld a,h			;6149
	ld (0e5ddh),a		;614a   ; y hacia que lado
	ld a,e			;614d
	sub c			;614e
	ld h,000h		;614f
	jr nc,L_6157		;6151
	ld h,001h		;6153
	neg		;6155
L_6157:
	ld (0e5e0h),a		;6157   ; cuanto en Y
	ld a,h			;615a
	ld (0e5deh),a		;615b   ; 0xE5DE: a que lado en Y
	ld h,000h		;615e
	ld ix,0e5dfh		;6160   ; 0xE5DF: la distancia en X
	ld iy,0e5e0h		;6164   ; 0xE5E0: la distancia en Y
	ld a,(0e5ddh)		;6168   ; los cuatro cuadrantes
	and a			;616b   ; 0?
	jp nz,L_61C3		;616c

; ----------------------------------------------------------------------
; En cada cuadrante hay cuatro rumbos de 22,5 grados: se compara el doble del lado menor con el mayor.
; ----------------------------------------------------------------------
	ld a,(0e5deh)		;616f   ; 0xE5DE: a que lado en Y
	and a			;6172   ; 0?
	jp nz,L_619C		;6173
	ld a,(ix+000h)		;6176   ; mas ancho que alto
	sub (iy+000h)		;6179
	jr c,L_618A		;617c
	sub (iy+000h)		;617e
	ld h,004h		;6181
	jp nc,L_6215		;6183
	inc h			;6186
	jp L_6215		;6187
L_618A:
	ld a,(iy+000h)		;618a   ; mas alto que ancho
	sub (ix+000h)		;618d
	sub (ix+000h)		;6190
	ld h,007h		;6193
	jp nc,L_6215		;6195
	dec h			;6198
	jp L_6215		;6199
L_619C:
	ld a,(ix+000h)		;619c   ; el cursor, por encima
	sub (iy+000h)		;619f
	jp c,L_61B1		;61a2
	sub (iy+000h)		;61a5   ; el doble del menor
	ld h,003h		;61a8
	jp nc,L_6215		;61aa
	dec h			;61ad
	jp L_6215		;61ae
L_61B1:
	ld a,(iy+000h)		;61b1   ; y al reves
	sub (ix+000h)		;61b4
	sub (ix+000h)		;61b7
	ld h,000h		;61ba
	jp nc,L_6215		;61bc
	inc h			;61bf
	jp L_6215		;61c0
L_61C3:
	ld a,(0e5deh)		;61c3   ; el avion, a la izquierda
	and a			;61c6   ; 0?
	jp nz,L_61F1		;61c7
	ld a,(ix+000h)		;61ca
	sub (iy+000h)		;61cd
	jp c,L_61DF		;61d0
	sub (iy+000h)		;61d3
	ld h,00bh		;61d6
	jp nc,L_6215		;61d8
	dec h			;61db
	jp L_6215		;61dc
L_61DF:
	ld a,(iy+000h)		;61df   ; mas alto que ancho
	sub (ix+000h)		;61e2
	sub (ix+000h)		;61e5
	ld h,008h		;61e8
	jp nc,L_6215		;61ea
	inc h			;61ed
	jp L_6215		;61ee
L_61F1:
	ld a,(ix+000h)		;61f1   ; arriba y a la izquierda
	sub (iy+000h)		;61f4
	jp c,L_6206		;61f7
	sub (iy+000h)		;61fa   ; el doble del menor
	ld h,00ch		;61fd
	jp nc,L_6215		;61ff
	inc h			;6202
	jp L_6215		;6203
L_6206:
	ld a,(iy+000h)		;6206   ; y al reves
	sub (ix+000h)		;6209
	sub (ix+000h)		;620c
	ld h,00fh		;620f
	jp nc,L_6215		;6211
	dec h			;6214
L_6215:
	ld a,h			;6215   ; H, de 0 a 15
	ld hl,(0e5dbh)		;6216   ; 0xE5DB: donde esta su sprite
	sla a		;6219   ; x 4: el patron de la flecha
	sla a		;621b
	inc hl			;621d   ; 2 bytes mas alla
	inc hl			;621e
	call escribe		;621f   ; -> WRTVRM
	sla a		;6222   ; x 16: el rumbo
	sla a		;6224
	push af			;6226
	ld a,(0e5dah)		;6227   ; de numero de sprite a numero de avion
	neg		;622a
	add a,013h		;622c
	ld e,a			;622e
	ld d,000h		;622f
	ld hl,0dcd8h		;6231   ; 0xDCD8: los rumbos
	add hl,de			;6234
	pop af			;6235
	ld (hl),a			;6236
	push hl			;6237   ; su rumbo
	ld hl,0dd28h		;6238   ; y avisa de que ha cambiado
	ld de,0dcd8h		;623b   ; 0xDCD8: los rumbos
	and a			;623e   ; sin acarreo, para restar
	sbc hl,de		;623f
	pop de			;6241   ; bit 1...
	add hl,de			;6242
	ld a,(hl)			;6243
	bit 1,a		;6244
	jr z,L_624B		;6246
	ld a,001h		;6248   ; lo apunta en 0xDD28, junto al bit de cerca del barco
	ld (hl),a			;624a
L_624B:
	xor a			;624b   ; ya no hay avion elegido
	ld (0e5dah),a		;624c   ; 0xE5DA: el avion elegido, en numero de sprite
	add a,0d2h		;624f
	ld hl,01b7ch		;6251   ; el sprite 31
	call escribe		;6254   ; -> WRTVRM
	ret			;6257
cerca_del_cursor:		; A = distancia mayor entre los sprites B y C, mas 1, si es menor que D y E; 0 si no
	call guarda_todo		;6258   ; -> que los registros, salvo A, vuelvan como estaban
	ld l,b			;625b
	ld h,000h		;625c
	add hl,hl			;625e   ; por 4
	add hl,hl			;625f
	push de			;6260
	ld de,01b00h		;6261   ; el sprite 0: la Y
	add hl,de			;6264
	push hl			;6265
	ld l,c			;6266
	ld h,000h		;6267
	add hl,hl			;6269   ; por 4
	add hl,hl			;626a
	add hl,de			;626b
	pop de			;626c   ; la Y
	call lee		;626d   ; la marca va 4 pixeles corrida
	sub 004h		;6270
	ld c,a			;6272
	ex de,hl			;6273
	call lee		;6274   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub c			;6277   ; sin signo
	jr nc,L_627C		;6278
	neg		;627a   ; sin signo
L_627C:
	pop bc			;627c
	cp c			;627d
	ld (0e5e2h),a		;627e   ; 0xE5E2: y la otra
	ld a,000h		;6281
	ret nc			;6283
	inc de			;6284
	inc hl			;6285
	call lee		;6286   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;6289   ; la X
	ex de,hl			;628a
	call lee		;628b   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 004h		;628e   ; la marca va corrida
	sub c			;6290
	jr nc,L_6295		;6291
	neg		;6293   ; sin signo
L_6295:
	cp b			;6295
	ld (0e5e1h),a		;6296   ; 0xE5E1: una distancia
	ld a,000h		;6299
	ret nc			;629b
	ld a,(0e5e1h)		;629c   ; la mayor de las dos
	inc a			;629f
	ld b,a			;62a0
	ld a,(0e5e2h)		;62a1   ; 0xE5E2: y la otra
	inc a			;62a4
	cp b			;62a5
	ret c			;62a6
	ld a,b			;62a7
	ret			;62a8
flechas:		; Los 16 dibujos de 8 x 8 para los rumbos, en los patrones de los aviones
	ld b,010h		;62a9
	ld hl,0e5e3h		;62ab   ; 0xE5E3
	ld de,03800h		;62ae   ; los patrones de los sprites
L_62B1:
	push bc			;62b1
	ld bc,00008h		;62b2   ; ocho bytes en el primer cuarto
	call ldirvm		;62b5   ; -> BC bytes de
	add hl,bc			;62b8
	ex de,hl			;62b9
	add hl,bc			;62ba
	xor a			;62bb   ; y los otros tres, vacios
	ld c,018h		;62bc
	call filvrm		;62be   ; -> Llena de A BC bytes desde HL
	add hl,bc			;62c1
	ex de,hl			;62c2
	pop bc			;62c3
	djnz L_62B1		;62c4   ; hasta acabar
	ret			;62c6
enemigo_en_carta:		; el enemigo
	ld a,(0e6c2h)		;62c7   ; bit 7: hay enemigo
	bit 7,a		;62ca
	ret z			;62cc
	ld a,(0e6c4h)		;62cd   ; D2: no se ve
	cp 0d2h		;62d0   ; D2: ese sprite no se ve
	jr z,L_62DF		;62d2
	srl a		;62d4   ; cuatro veces mas pequenio que en las islas
	srl a		;62d6
	ld c,a			;62d8
	ld a,(0dbb2h)		;62d9   ; 0xDBB2: el byte alto de esa Y
	add a,c			;62dc
	add a,018h		;62dd
L_62DF:
	ld hl,01b24h		;62df   ; el sprite 9
	call escribe		;62e2   ; sprite 9
	ld a,(0e6c5h)		;62e5   ; 0xE6C5: la X del enemigo
	srl a		;62e8   ; entre 4
	srl a		;62ea
	ld c,a			;62ec
	ld a,(0dbb0h)		;62ed   ; 0xDBB0: el byte alto de esa X
	add a,c			;62f0
	add a,034h		;62f1
	inc hl			;62f3
	call escribe		;62f4   ; -> WRTVRM
	ld a,(0e6c2h)		;62f7   ; 0xE6C2: el enemigo
	and 00fh		;62fa   ; de 0 a 15
	sla a		;62fc   ; por 4
	sla a		;62fe
	inc hl			;6300
	call escribe		;6301   ; rojo oscuro
	ld a,006h		;6304   ; el valor que va a la VRAM: 6
	inc hl			;6306
	call escribe		;6307   ; -> WRTVRM
	ret			;630a

; ----------------------------------------------------------------------
; ===== COMBUSTIBLE =====
; ----------------------------------------------------------------------
pinta_combustible:		; Una barra de dos caracteres de alto por avion
	ld hl,0e677h		;630b   ; una de cada 64 vueltas
	inc (hl)			;630e
	ret nz			;630f
	ld (hl),0c0h		;6310
	ld b,00ah		;6312   ; diez aviones
	ld ix,0dcc4h		;6314   ; 0xDCC4: los estados de los diez aviones
	ld iy,0e663h		;6318   ; 0xE663: el sitio de las barras
L_631C:
	bit 5,(ix+000h)		;631c   ; en vuelo?
	jr z,L_635D		;6320
	ld a,(ix+000h)		;6322   ; perdido?
	inc a			;6325
	jr z,L_635D		;6326
	ld h,(iy+001h)		;6328   ; su sitio en la pantalla: 0xE663
	ld l,(iy+000h)		;632b
	ld a,(ix+028h)		;632e   ; 255 a 0
	ld e,024h		;6331
	bit 7,a		;6333   ; mas de la mitad
	jr z,L_633C		;6335
	res 7,a		;6337   ; llena la de abajo y mide la de arriba
	call caracter_de_barra		;6339   ; -> De 0 a 127, a los caracteres B0 a B7
L_633C:
	ld a,e			;633c   ; el de arriba
	call wrtvrm		;633d   ; -> A en HL
	ld de,00020h		;6340   ; el de abajo, en la fila siguiente
	add hl,de			;6343
	ld a,(ix+028h)		;6344   ; su combustible
	bit 7,a		;6347
	ld e,0b7h		;6349
	jr nz,L_6350		;634b
	call caracter_de_barra		;634d   ; -> De 0 a 127, a los caracteres B0 a B7
L_6350:
	ld a,e			;6350
	call wrtvrm		;6351   ; -> A en HL
L_6354:
	inc ix		;6354
	inc iy		;6356   ; 2 bytes mas alla
	inc iy		;6358
	djnz L_631C		;635a   ; hasta acabar
	ret			;635c
L_635D:
	ld h,(iy+001h)		;635d   ; no vuela: las dos vacias
	ld l,(iy+000h)		;6360
	ld de,00020h		;6363
	ld a,024h		;6366   ; el valor que va a la VRAM: 36
	call wrtvrm		;6368   ; -> A en HL
	add hl,de			;636b
	call wrtvrm		;636c   ; -> A en HL
	jr L_6354		;636f
caracter_de_barra:		; De 0 a 127, a los caracteres B0 a B7
	srl a		;6371   ; 32 valores por dibujo
	srl a		;6373
	srl a		;6375
	srl a		;6377
	add a,0b0h		;6379
	ld e,a			;637b   ; del B0 en adelante
	ret			;637c

; ----------------------------------------------------------------------
; ===== EL MAPA DE LAS ISLAS (F3) =====
; ----------------------------------------------------------------------
islas:
	call pinta_islas		;637d   ; -> dibuja el mapa de las islas
bucle_islas:
	call pinta_reloj		;6380   ; el reloj
	ld hl,0db97h		;6383   ; el marcador
	ld de,00202h		;6386   ; fila 2, columna 2
	call marcador		;6389   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	call vuelan		;638c   ; los aviones
	call misiles_enemigos		;638f   ; los misiles contra el barco
	call pinta_danio		;6392   ; danios
	call pausa		;6395   ; pausa
	call pilota		;6398   ; el cursor, o el avion elegido
	call avanza		;639b   ; el barco sigue su camino
	call coge_avion		;639e   ; elegir y soltar avion
	call mira_final		;63a1   ; -> quedan aviones, bombarderos y bombas?
	call mira_hora_limite		;63a4   ; -> 1 y 2 en las horas
	call dispara		;63a7   ; disparo, foto o bomba
	call mueve_misiles		;63aa   ; los disparos propios
	call caen_bombas		;63ad   ; las bombas que caen
	call enemigo		;63b0   ; -> Uno cada vez, solo sobre las islas
	call dispara_el_enemigo		;63b3   ; -> el disparo del enemigo
	call busca_presa		;63b6   ; -> Cada 56 vueltas elige a cual de los aviones va a por el
	call enemigo_gira		;63b9   ; -> Cada 32 vueltas, 22,5 grados hacia su presa
	call pinta_enemigo		;63bc   ; el enemigo, a sus dos sprites
	call pinta_combustible		;63bf   ; combustible
	call mira_stop		;63c2   ; STOP
	call gira_blanco		;63c5   ; el blanco parpadea
	call mira_f1		;63c8   ; -> Z si F1 esta apretada
	jp z,L_647D		;63cb   ; F1: la cubierta
	call mira_f2		;63ce   ; F2: la carta
	jp z,L_64A5		;63d1
	jr bucle_islas		;63d4
pinta_islas:		; dibuja el mapa de las islas
	call apaga_pantalla		;63d6   ; -> sin imagen mientras se dibuja
	call 0006fh		;63d9   ; BIOS INIT32 - Switches to SCREEN 1 (text screen with 32*24 characters) | SCREEN 1
	call esconde_sprites		;63dc   ; -> Los 32, fuera
	xor a			;63df   ; ningun avion elegido
	ld (0e699h),a		;63e0   ; 0xE699: el avion cogido, de 1 a 10
	ld (0e6a1h),a		;63e3   ; las bombas no siguen cayendo si se cambia de pantalla
	ld (0e6a2h),a		;63e6   ; 0xE6A2: la bomba del 10 esta cayendo
	dec a			;63e9
	ld (0de7dh),a		;63ea   ; que se repinte el reloj
	ld (0e6c3h),a		;63ed   ; 0xE6C3: su cuenta
	ld hl,0ba00h		;63f0   ; 0xBA00: 768 bytes de una foto. Es un resto: 0x640C los tapa enseguida con la pantalla buena, y la pantalla esta apagada
	ld de,01800h		;63f3   ; la tabla de nombres
	ld bc,00300h		;63f6   ; 768 bytes
	call ldirvm		;63f9   ; -> BC bytes de
	ld bc,00007h		;63fc   ; los ocho disparos, ninguno
	ld hl,0e6a5h		;63ff   ; 0xE6A5: los ocho misiles
	ld de,0e6a6h		;6402   ; 0xE6A6: el segundo misil
	ld (hl),000h		;6405
	ldir		;6407   ; copia
	call caracteres_carta		;6409   ; -> Los de las dos cartas
	ld hl,0e678h		;640c   ; 0xE678: el cursor, un punto
	ld de,03fc0h		;640f   ; los patrones F8 a FB
	ld bc,00020h		;6412   ; 32 bytes
	call ldirvm		;6415   ; -> BC bytes de
	ld hl,0e71ch		;6418   ; 0xE71C: las dos caras del blanco
	ld de,03a00h		;641b   ; a la VRAM, 0x3A00: el patron de sprite 0x40
	ld bc,00040h		;641e   ; 64 bytes
	call ldirvm		;6421   ; -> BC bytes de
	ld bc,0c042h		;6424   ; limites del cursor en las islas
	ld de,09719h		;6427
	ld hl,0785dh		;642a
	ld ix,0f011h		;642d
	ld iy,03e00h		;6431
	call prepara_cursor		;6435   ; -> BC y DE, limites en X e Y
	call pon_parpadeo		;6438   ; -> Cambia el gancho H
	ld hl,0dbb3h		;643b   ; las 256 casillas del mapa
	ld de,01889h		;643e   ; fila 4, columna 9
	ld b,010h		;6441
	ex de,hl			;6443
L_6444:
	ld c,b			;6444   ; 16 filas
	ld b,010h		;6445
L_6447:
	ld a,(de)			;6447   ; 16 columnas
	bit 7,a		;6448
	jr nz,casilla_vista		;644a
	cp 068h		;644c   ; ya fotografiada: se ve tal cual
	jr nc,casilla_vista		;644e
	cp 028h		;6450   ; 0x68 o mas: agua, tal cual
	jr nc,tierra_desconocida		;6452
	add a,092h		;6454   ; de 0x28 a 0x67: tierra sin fotografiar
	cp 0a0h		;6456   ; menos de 0x28: costa
	jr c,L_6466		;6458
	add a,048h		;645a
	jr L_6466		;645c
tierra_desconocida:		; Un cuadro liso, el 0x91: hay que ir a verla
	ld a,091h		;645e
	jr L_6466		;6460
casilla_vista:		; El caracter 0x28 + la casilla
	and 07fh		;6462   ; de 0 a 127
	add a,028h		;6464
L_6466:
	call wrtvrm		;6466   ; -> A en HL
	inc de			;6469
	inc hl			;646a
	djnz L_6447		;646b
	push bc			;646d   ; baja una fila
	ld bc,00010h		;646e
	add hl,bc			;6471
	pop bc			;6472
	ld b,c			;6473
	djnz L_6444		;6474
	call enciende_pantalla		;6476   ; -> ya se puede ver
	call mira_mapa_completo		;6479   ; -> Aparece cuando no queda ni una casilla de tierra o de costa sin fotografiar
	ret			;647c
L_647D:
	call quita_parpadeo		;647d   ; vuelve a la cubierta
	call pon_camion		;6480   ; -> El camion, en su sitio y con sus limites
	call pinta_cubierta		;6483   ; -> La pantalla del portaaviones, entera
	call pinta_cola		;6486   ; -> Los aviones que hay abajo, en orden de subida
	call repone_sprites		;6489   ; -> Al reves
	xor a			;648c
	ld (0dcb9h),a		;648d   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld a,001h		;6490   ; la voz 1: "cubierta de vuelo", segun donde suena
	call voz		;6492   ; la voz 1
	ld hl,0dd3ch		;6495   ; los aceleradores, a cero
	ld de,0dd3dh		;6498   ; 0xDD3D: el del segundo avion
	ld bc,00009h		;649b
	ld (hl),000h		;649e
	ldir		;64a0   ; copia
	jp cubierta		;64a2
L_64A5:
	call quita_parpadeo		;64a5   ; pasa a la carta
	ld a,001h		;64a8
	ld (0dcb9h),a		;64aa   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld a,002h		;64ad   ; la voz 2: "radar", segun donde suena
	call voz		;64af   ; la voz 2
	ld hl,0dd3ch		;64b2   ; 0xDD3C: los aceleradores
	ld de,0dd3dh		;64b5   ; 0xDD3D: el del segundo avion
	ld bc,00009h		;64b8
	ld (hl),000h		;64bb
	ldir		;64bd   ; copia
	jp carta		;64bf

; ----------------------------------------------------------------------
; ===== FOTOGRAFIAR =====
; ----------------------------------------------------------------------
foto:		; Los exploradores: la casilla que tienen debajo
	ld b,000h		;64c2   ; donde esta el avion
	call casilla_de_sprite		;64c4   ; -> D y E, fila y columna del sprite B, en casillas de 8
	ld iy,00000h		;64c7
	inc d			;64cb
	inc e			;64cc
	push de			;64cd
	ld a,d			;64ce   ; fila del mapa
	sub 004h		;64cf
	ld d,a			;64d1
	sla d		;64d2   ; por 16
	sla d		;64d4
	sla d		;64d6
	sla d		;64d8
	ld a,e			;64da   ; columna
	sub 009h		;64db
	or d			;64dd
	ld e,a			;64de
	ld d,000h		;64df   ; su casilla
	ld hl,0dbb3h		;64e1   ; 0xDBB3: el mapa
	add hl,de			;64e4
	ld b,(hl)			;64e5
	ld a,b			;64e6
	cp 068h		;64e7   ; llega a 104
	jr nc,L_64FA		;64e9   ; agua: nada
	bit 7,a		;64eb   ; ya hecha: nada
	jr nz,L_64FA		;64ed
	set 7,a		;64ef   ; bit 7: vista
	ld (hl),a			;64f1
	push hl			;64f2
	ld hl,0db9dh		;64f3   ; 10 puntos
	inc (hl)			;64f6
	pop hl			;64f7
	inc iy		;64f8   ; IY: era nueva
L_64FA:
	push iy		;64fa
	pop de			;64fc
	ld a,e			;64fd   ; si era nueva, mira si ya estan todas
	and a			;64fe
	push bc			;64ff
	call nz,mira_mapa_completo		;6500   ; -> Aparece cuando no queda ni una casilla de tierra o de costa sin fotografiar
	pop bc			;6503   ; lo que se guardo
	pop de			;6504
	ld l,e			;6505   ; su sitio en la tabla de nombres
	ld e,000h		;6506
	srl d		;6508   ; el par, entre 2
	rr e		;650a
	srl d		;650c   ; el par, entre 2
	rr e		;650e
	srl d		;6510   ; el par, entre 2
	rr e		;6512
	ld h,018h		;6514
	add hl,de			;6516
	ld a,b			;6517   ; y la pinta como es
	res 7,a		;6518
	add a,028h		;651a
	call wrtvrm		;651c   ; -> A en HL
	call prepara_mapa		;651f   ; y actualiza la carta pequenia
	ret			;6522

; ----------------------------------------------------------------------
; ===== COGER UN AVION EN LAS ISLAS =====
; ----------------------------------------------------------------------
coge_avion:		; El boton coge el avion que haya bajo el cursor; el segundo (M o N) lo suelta
	ld a,(0e699h)		;6523   ; hay uno cogido?
	and a			;6526   ; 0?
	jr z,L_6547		;6527
	ld a,(0e69ah)		;6529   ; el segundo boton, la vuelta anterior
	and a			;652c   ; 0?
	jr z,L_6539		;652d
	xor a			;652f   ; el del barco o el segundo boton
	call boton		;6530   ; -> A <> 0
	and a			;6533
	ret nz			;6534
	ld (0e69ah),a		;6535   ; 0xE69A: el segundo boton estaba apretado
	ret			;6538
L_6539:
	xor a			;6539   ; acaba de apretarlo
	call boton		;653a   ; -> A <> 0
	and a			;653d
	ret z			;653e
	ld (0e69ah),a		;653f   ; suelta el avion
	xor a			;6542
	ld (0e699h),a		;6543   ; 0xE699: el avion cogido, de 1 a 10
	ret			;6546
L_6547:
	ld a,(0e69ah)		;6547   ; no hay ninguno
	and a			;654a   ; 0?
	jr z,L_6558		;654b
	ld a,001h		;654d   ; el del jugador
	call boton		;654f   ; -> A <> 0
	and a			;6552
	ret nz			;6553
	ld (0e69ah),a		;6554   ; 0xE69A: el segundo boton estaba apretado
	ret			;6557
L_6558:
	ld a,001h		;6558   ; el boton
	call boton		;655a   ; -> A <> 0
	and a			;655d
	ret z			;655e
	ld (0e69ah),a		;655f   ; 0xE69A: el segundo boton estaba apretado
	ld bc,0000ah		;6562   ; busca el mas cercano a menos de 16
	ld de,01010h		;6565   ; a menos de 16 pixeles en X y de 16 en Y
	ld hl,0ffffh		;6568
L_656B:
	call cerca_del_cursor		;656b   ; -> A = distancia mayor entre los sprites B y C, mas 1, si es menor que D y E
	and a			;656e
	jr z,L_6576		;656f
	cp h			;6571
	jr nc,L_6576		;6572
	ld h,a			;6574
	ld l,c			;6575
L_6576:
	inc c			;6576
	ld a,c			;6577
	cp 014h		;6578   ; es distinto de 20
	jr nz,L_656B		;657a
	ld c,l			;657c
	inc l			;657d
	ret z			;657e
	ld a,c			;657f   ; 1 a 10
	sub 009h		;6580
	ld (0e699h),a		;6582   ; 0xE699: el avion cogido, de 1 a 10
	ld a,013h		;6585   ; donde esta su rumbo
	sub c			;6587
	ld e,a			;6588
	ld d,000h		;6589
	ld hl,0dcd8h		;658b   ; 0xDCD8: los rumbos
	add hl,de			;658e
	ld (0e69bh),hl		;658f   ; 0xE69B: donde esta su rumbo
	ld a,001h		;6592   ; espera a que se suelte el boton antes de disparar
	ld (0e69eh),a		;6594   ; 0xE69E: el boton estaba apretado
	ld (0e69dh),a		;6597   ; 0xE69D: la cuenta del acelerador
	ld hl,01b03h		;659a   ; el cursor deja de verse: color 1, negro
	ld a,001h		;659d   ; el valor que va a la VRAM: 1
	call escribe		;659f   ; -> WRTVRM
	ret			;65a2
pilota:		; El cursor, o el avion cogido
	ld a,(0e699h)		;65a3   ; ninguno cogido
	and a			;65a6   ; 0?
	jr nz,L_65B1		;65a7
	inc a			;65a9   ; la palanca mueve el cursor
	call direccion		;65aa   ; -> A <> 0
	call mueve_cursor		;65ad   ; -> A, los bits de la palanca
	ret			;65b0
L_65B1:
	sla a		;65b1   ; el cursor va encima del avion
	sla a		;65b3
	ld e,a			;65b5
	ld d,000h		;65b6
	ld hl,01b24h		;65b8   ; el sprite 9
	add hl,de			;65bb
	ld de,01b00h		;65bc   ; el sprite 0: la Y
	call lee		;65bf   ; su Y
	ex de,hl			;65c2
	cp 0d2h		;65c3   ; D2: ese sprite no se ve
	jr nz,L_65CC		;65c5   ; el avion ya no esta
	xor a			;65c7
	ld (0e699h),a		;65c8   ; 0xE699: el avion cogido, de 1 a 10
	ret			;65cb
L_65CC:
	ld (0defeh),a		;65cc   ; la interrupcion la pinta
	ex de,hl			;65cf
	inc de			;65d0
	inc hl			;65d1
	call lee		;65d2   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;65d5
	call escribe		;65d6   ; -> WRTVRM
	ld a,001h		;65d9   ; la palanca
	call direccion		;65db   ; izquierda
	bit 0,a		;65de
	jr nz,gira_izquierda		;65e0   ; derecha
	bit 1,a		;65e2
	jr nz,gira_derecha		;65e4   ; abajo
	bit 3,a		;65e6
	jr nz,L_660D		;65e8   ; arriba
	bit 2,a		;65ea
	ret z			;65ec
	ld a,(0e69dh)		;65ed   ; cada 64 vueltas
	dec a			;65f0
	ld (0e69dh),a		;65f1   ; 0xE69D: la cuenta del acelerador
	ret nz			;65f4
	ld a,040h		;65f5   ; vuelve a contar
	ld (0e69dh),a		;65f7   ; 0xE69D: la cuenta del acelerador
	ld hl,(0e69bh)		;65fa   ; su acelerador
	ld de,0dcd8h		;65fd   ; 0xDCD8: los rumbos
	and a			;6600   ; sin acarreo, para restar
	sbc hl,de		;6601
	ld de,0dd3ch		;6603   ; 0xDD3C: los aceleradores
	add hl,de			;6606
	ld a,(hl)			;6607
	cp 003h		;6608   ; hasta 3
	ret z			;660a
	inc (hl)			;660b
	ret			;660c
L_660D:
	ld a,(0e69dh)		;660d   ; frenar
	dec a			;6610
	ld (0e69dh),a		;6611   ; 0xE69D: la cuenta del acelerador
	ret nz			;6614
	ld a,040h		;6615
	ld (0e69dh),a		;6617   ; 0xE69D: la cuenta del acelerador
	ld hl,(0e69bh)		;661a   ; 0xE69B: donde esta su rumbo
	ld de,0dcd8h		;661d   ; 0xDCD8: los rumbos
	and a			;6620   ; sin acarreo, para restar
	sbc hl,de		;6621
	ld de,0dd3ch		;6623   ; 0xDD3C: los aceleradores
	add hl,de			;6626
	ld a,(hl)			;6627
	cp 0feh		;6628   ; hasta -2
	ret z			;662a
	dec (hl)			;662b
	ret			;662c
gira_derecha:		; Un paso de 256
	ld hl,(0e69bh)		;662d   ; 0xE69B: donde esta su rumbo
	ld a,(hl)			;6630
	inc a			;6631
	ld (hl),a			;6632
	ret			;6633
gira_izquierda:
	ld hl,(0e69bh)		;6634   ; 0xE69B: donde esta su rumbo
	ld a,(hl)			;6637
	dec a			;6638
	ld (hl),a			;6639
	ret			;663a

; ----------------------------------------------------------------------
; ===== DISPARAR, FOTOGRAFIAR Y BOMBARDEAR =====
; ----------------------------------------------------------------------
dispara:
	ld a,(0e699h)		;663b   ; hace falta un avion cogido
	and a			;663e   ; 0?
	ret z			;663f
	ld a,(0e69eh)		;6640   ; el boton, la vuelta anterior
	and a			;6643   ; 0?
	jr z,L_6651		;6644
	ld a,001h		;6646   ; el del jugador
	call boton		;6648   ; -> A <> 0
	and a			;664b
	ret nz			;664c
	ld (0e69eh),a		;664d   ; 0xE69E: el boton estaba apretado
	ret			;6650
L_6651:
	ld a,001h		;6651   ; lo acaba de apretar
	call boton		;6653   ; -> A <> 0
	and a			;6656
	ret z			;6657
	ld (0e69eh),a		;6658   ; 0xE69E: el boton estaba apretado
	ld de,0dcd8h		;665b   ; que avion es
	ld hl,(0e69bh)		;665e   ; 0xE69B: donde esta su rumbo
	and a			;6661   ; sin acarreo, para restar
	sbc hl,de		;6662
	ld a,l			;6664   ; cazas: del 1 al 4
	cp 004h		;6665   ; es menor que 4
	jp c,misil		;6667
	cp 008h		;666a   ; bombarderos: 9 y 10
	jp nc,bomba		;666c
	push af			;666f   ; exploradores: del 5 al 8
	ld a,(0e716h)		;6670   ; si un enemigo ha disparado, un misil...
	and a			;6673   ; 0?
	jr z,L_667A		;6674
	pop af			;6676
	jp misil		;6677
L_667A:
	pop af			;667a   ; ...y si no, una foto
	jp foto		;667b
bomba:
	sub 008h		;667e
	ld e,a			;6680
	ld d,000h		;6681
	ld iy,0e69fh		;6683   ; las que ha tirado: dos por avion
	add iy,de		;6687
	ld a,(iy+000h)		;6689
	cp 002h		;668c   ; llega a 2
	ret nc			;668e
	inc (iy+000h)		;668f   ; una mas
	ld (iy+002h),001h		;6692   ; y cayendo
	sla e		;6696   ; por 4
	sla e		;6698
	ld hl,01b08h		;669a   ; sus sprites: 2 y 3
	add hl,de			;669d
	ld de,01b00h		;669e   ; desde donde esta el avion
	ex de,hl			;66a1
	call lee		;66a2   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;66a5
	call escribe		;66a6   ; -> WRTVRM
	ex de,hl			;66a9
	inc de			;66aa
	inc hl			;66ab
	call lee		;66ac   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;66af
	call escribe		;66b0   ; -> WRTVRM
	inc hl			;66b3
	ld a,0f4h		;66b4   ; patron F4: el circulo grande
	call escribe		;66b6   ; -> WRTVRM
	inc hl			;66b9
	ld a,005h		;66ba   ; azul claro
	call escribe		;66bc   ; -> WRTVRM
	ret			;66bf
caen_bombas:		; Las dos que puede haber en el aire
	ld hl,0e6a3h		;66c0   ; 144 vueltas entre dibujos
	inc (hl)			;66c3
	ret nz			;66c4
	ld (hl),070h		;66c5
	ld iy,0e69fh		;66c7   ; 0xE69F: las bombas del avion 9
	ld hl,01b0ah		;66cb   ; el patron del sprite 2
	ld bc,00202h		;66ce
L_66D1:
	ld a,(iy+002h)		;66d1   ; esta cayendo?
	and a			;66d4
	call nz,bomba_cae		;66d5   ; -> Una de las que caen
	inc iy		;66d8
	inc hl			;66da   ; 4 bytes mas alla
	inc hl			;66db
	inc hl			;66dc
	inc hl			;66dd
	inc c			;66de
	djnz L_66D1		;66df   ; hasta acabar
	ret			;66e1
bomba_cae:		; Una de las que caen
	call lee		;66e2   ; el patron: cada vez mas pequenia
	cp 0fch		;66e5   ; FC, el ultimo: ha llegado abajo
	jr nz,L_6711		;66e7
	ld de,00808h		;66e9   ; a menos de 8 pixeles del blanco?
	call cerca_del_blanco		;66ec   ; -> A = 0 si el sprite C esta a menos de D y E del blanco de 0xDEFF
	and a			;66ef
	jr z,blanco_destruido		;66f0
bomba_fallada:		; explota sin dar en el blanco
	xor a			;66f2
	ld (iy+002h),a		;66f3
	dec hl			;66f6   ; 2 bytes mas atras
	dec hl			;66f7
	push hl			;66f8
	ld c,002h		;66f9
	call explota		;66fb   ; explota
	ld a,(0dd70h)		;66fe   ; la explosion le ha sumado dos puntos de danio al barco: se los quita
	sub 002h		;6701
	ld (0dd70h),a		;6703   ; 0xDD70: los danios
	xor a			;6706
	ld (0dd79h),a		;6707   ; 0xDD79: 1: hay que repintar la barra
	pop hl			;670a
	ld a,0d2h		;670b   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;670d   ; -> WRTVRM
	ret			;6710
L_6711:
	add a,004h		;6711   ; el circulo siguiente
	call escribe		;6713   ; -> WRTVRM
	ret			;6716
blanco_destruido:		; HAS GANADO
	call bomba_fallada		;6717   ; -> explota sin dar en el blanco
	call quita_parpadeo		;671a   ; -> Lo repone, y deja los dos sprites escritos
	jp final_bueno		;671d   ; al final bueno
cerca_del_blanco:		; A = 0 si el sprite C esta a menos de D y E del blanco de 0xDEFF
	call guarda_todo		;6720   ; -> que los registros, salvo A, vuelvan como estaban
	push de			;6723
	ld l,c			;6724
	ld h,000h		;6725
	add hl,hl			;6727   ; por 4
	add hl,hl			;6728
	ld de,01b00h		;6729   ; el sprite 0: la Y
	add hl,de			;672c
	ld de,(0deffh)		;672d   ; el blanco
	call lee		;6731   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;6734   ; su Y no se lee de la VRAM: parpadea
	ld a,(0df01h)		;6735   ; la Y del sprite C
	sub c			;6738   ; la del blanco
	jr nc,L_673D		;6739
	neg		;673b   ; sin signo
L_673D:
	pop bc			;673d
	cp c			;673e
	ld a,001h		;673f
	ret nc			;6741
	inc hl			;6742   ; y la X
	inc de			;6743
	call lee		;6744   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld c,a			;6747
	ex de,hl			;6748
	call lee		;6749   ; la X
	sub c			;674c   ; sin signo
	jr nc,L_6751		;674d
	neg		;674f   ; sin signo
L_6751:
	cp b			;6751
	ld a,000h		;6752
	ret c			;6754
	inc a			;6755
	ret			;6756
misil:		; Sale un disparo del avion cogido, con su rumbo
	ld h,000h		;6757
	ld l,a			;6759
	push hl			;675a
	pop bc			;675b
	ld de,0e6a5h		;675c   ; uno por avion
	add hl,de			;675f
	bit 7,(hl)		;6760   ; ya hay uno en el aire
	ret nz			;6762
	ld d,b			;6763   ; su rumbo de ahora
	ld e,c			;6764
	ld bc,(0e69bh)		;6765   ; 0xE69B: donde esta su rumbo
	ld a,(bc)			;6769
	srl a		;676a   ; entre 16
	srl a		;676c
	srl a		;676e   ; en 16 partes
	srl a		;6770
	set 7,a		;6772
	ld (hl),a			;6774   ; bit 7: en marcha
	ex de,hl			;6775
	sla l		;6776   ; su sprite: del 20 en adelante
	sla l		;6778
	ld de,01b50h		;677a   ; el sprite 20
	add hl,de			;677d
	ex de,hl			;677e
	ld hl,01b00h		;677f   ; el sprite 0: la Y
	call lee		;6782   ; desde donde esta el avion
	ex de,hl			;6785
	call escribe		;6786   ; -> WRTVRM
	ex de,hl			;6789
	inc de			;678a
	inc hl			;678b
	call lee		;678c   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ex de,hl			;678f
	call escribe		;6790   ; -> WRTVRM
	inc hl			;6793
	ld a,0b8h		;6794   ; un punto
	call escribe		;6796   ; -> WRTVRM
	inc hl			;6799
	ld a,001h		;679a   ; negro
	call escribe		;679c   ; -> WRTVRM
	ret			;679f
mueve_misiles:		; Los ocho
	ld hl,0e6a4h		;67a0   ; cada dos vueltas
	inc (hl)			;67a3
	ret nz			;67a4
	ld (hl),0feh		;67a5
	ld b,008h		;67a7   ; ocho, sprites 20 a 27
	ld c,014h		;67a9
	ld hl,0e6a5h		;67ab   ; 0xE6A5: los ocho misiles
	ld de,01b50h		;67ae   ; el sprite 20
L_67B1:
	ld a,008h		;67b1
	sub b			;67b3
	ld (0e6c1h),a		;67b4   ; 0xE6C1: cual de los ocho es
	bit 7,(hl)		;67b7   ; en marcha?
	call nz,un_misil		;67b9   ; -> ese
	inc hl			;67bc
	inc de			;67bd   ; 4 bytes mas alla
	inc de			;67be
	inc de			;67bf
	inc de			;67c0
	inc c			;67c1
	djnz L_67B1		;67c2   ; hasta acabar
	ret			;67c4
un_misil:		; ese
	push hl			;67c5   ; los registros, a la pila
	push de			;67c6
	push bc			;67c7
	ld a,(hl)			;67c8
	ex de,hl			;67c9   ; su rumbo
	and 00fh		;67ca   ; de 0 a 15
	ld c,a			;67cc
	ld b,000h		;67cd
	call lee		;67cf   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld iy,0e6adh		;67d2   ; los pasos, en 0xE6AD
	add iy,bc		;67d6
	add a,(iy+000h)		;67d8   ; Y
	cp 020h		;67db   ; por arriba
	jr nc,L_67EC		;67dd
misil_fuera:		; Se ha salido
	inc hl			;67df
L_67E0:
	dec hl			;67e0
	ld a,0d2h		;67e1   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;67e3   ; -> WRTVRM
	pop bc			;67e6   ; y de vuelta
	pop de			;67e7
	pop hl			;67e8
	ld (hl),000h		;67e9
	ret			;67eb
L_67EC:
	cp 0a0h		;67ec   ; por abajo
	jr nc,misil_fuera		;67ee
	call escribe		;67f0   ; -> WRTVRM
	inc hl			;67f3
	call lee		;67f4   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	add a,(iy+004h)		;67f7   ; X
	cp 040h		;67fa   ; por la izquierda
	jr c,L_67E0		;67fc
	cp 0c0h		;67fe   ; por la derecha
	jr nc,L_67E0		;6800
	call escribe		;6802   ; -> WRTVRM
	inc hl			;6805
	ld a,0b8h		;6806   ; el valor que va a la VRAM: 184
	call escribe		;6808   ; -> WRTVRM
	inc hl			;680b
	ld a,001h		;680c   ; el valor que va a la VRAM: 1
	call escribe		;680e   ; -> WRTVRM
	pop bc			;6811
	push bc			;6812   ; contra el enemigo, el sprite 30
	ld b,01eh		;6813
	ld de,00808h		;6815   ; los de los cazas dan a 8 pixeles...
	ld a,(0e6c1h)		;6818   ; 0xE6C1: cual de los ocho es
	cp 004h		;681b   ; es menor que 4
	jr c,L_6822		;681d
	ld de,00202h		;681f   ; ...y los de los exploradores, a 2
L_6822:
	call se_tocan		;6822   ; -> A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	and a			;6825   ; le ha dado?
	jr nz,L_6854		;6826
	push hl			;6828
	ld c,01eh		;6829   ; revienta
	call revienta_en_islas		;682b   ; -> Solo se ve si se mira esa pantalla
	ld a,0d2h		;682e   ; el enemigo, fuera
	ld (0e6c4h),a		;6830   ; 0xE6C4: la Y del enemigo
	ld (0e6c8h),a		;6833   ; y tambien su disparo
	xor a			;6836   ; se acabo la alarma
	ld (0e716h),a		;6837   ; 0xE716: 1: el enemigo ha disparado
	call pinta_enemigo		;683a   ; -> Sprites 30 y 31
	ld a,07fh		;683d   ; el siguiente tarda 127 vueltas
	ld (0e6c2h),a		;683f   ; 0xE6C2: el enemigo
	ld a,(0e718h)		;6842   ; su disparo, parado
	res 7,a		;6845
	ld (0e718h),a		;6847   ; 0xE718: su disparo
	ld hl,0db9ch		;684a   ; 200 puntos
	inc (hl)			;684d
	inc (hl)			;684e
	pop hl			;684f
	dec hl			;6850   ; 2 bytes mas atras
	dec hl			;6851
	jr L_67E0		;6852
L_6854:
	pop bc			;6854   ; y de vuelta
	pop de			;6855
	pop hl			;6856
	ret			;6857

; ----------------------------------------------------------------------
; ===== EL AVION ENEMIGO =====
; ----------------------------------------------------------------------
enemigo:		; Uno cada vez, solo sobre las islas
	ld hl,0e6c3h		;6858   ; una de cada 32 vueltas
	inc (hl)			;685b
	ret nz			;685c
	ld (hl),0e0h		;685d
	ld hl,0e6c2h		;685f   ; 0xE6C2: bit 7, esta; el resto, el rumbo o lo que falta para que salga
	bit 7,(hl)		;6862
	jp nz,enemigo_vuela		;6864
	dec (hl)			;6867   ; falta menos
	ret nz			;6868
	ld a,r		;6869   ; sale por uno de los cuatro lados, al azar
	and 003h		;686b   ; de 0 a 3
	bit 1,a		;686d
	jr z,L_6881		;686f
	bit 0,a		;6871   ; por arriba...
	jr z,L_687B		;6873
	ld c,019h		;6875   ; Y 25, rumbo 8: hacia abajo
	ld e,008h		;6877
	jr L_689C		;6879
L_687B:
	ld c,097h		;687b   ; ...o por abajo: Y 151, rumbo 0
	ld e,000h		;687d
	jr L_689C		;687f
L_6881:
	bit 0,a		;6881
	jr z,L_688B		;6883
	ld b,042h		;6885   ; por la izquierda: X 66, rumbo 4
	ld e,004h		;6887
	jr L_688F		;6889
L_688B:
	ld b,0c0h		;688b   ; o por la derecha: X 192, rumbo 12
	ld e,00ch		;688d
L_688F:
	call azar_124		;688f   ; y la otra coordenada, al azar
	add a,019h		;6892
	ld c,a			;6894
	jr L_68A2		;6895
azar_124:		; De 0 a 124, de cuatro en cuatro
	ld a,r		;6897   ; al azar: el registro de refresco
	and 07ch		;6899
	ret			;689b
L_689C:
	call azar_124		;689c   ; -> De 0 a 124, de cuatro en cuatro
	add a,042h		;689f
	ld b,a			;68a1
L_68A2:
	ld hl,0e6c4h		;68a2   ; 0xE6C4: Y, X, patron y color
	ld (hl),c			;68a5
	inc hl			;68a6
	ld (hl),b			;68a7
	ld a,e			;68a8
	set 7,a		;68a9
	ld (0e6c2h),a		;68ab   ; ya esta aqui
	ld a,e			;68ae
	sla a		;68af   ; por 4
	sla a		;68b1   ; su patron
	inc hl			;68b3
	ld (hl),a			;68b4
	inc hl			;68b5   ; negro
	ld (hl),001h		;68b6
	call busca_presa_ya		;68b8   ; y busca a quien perseguir
	ret			;68bb
enemigo_vuela:		; sigue su camino
	ld a,(hl)			;68bc
	and 07fh		;68bd   ; de 0 a 127
	ld e,a			;68bf
	ld d,000h		;68c0
	ld ix,0e6cch		;68c2   ; 0xE6CC: el paso en Y; cuatro bytes mas alla, en X
	add ix,de		;68c6
	ld hl,0e6c4h		;68c8   ; Y
	ld a,(hl)			;68cb
	add a,(ix+000h)		;68cc
	ld c,a			;68cf
	inc hl			;68d0
	ld a,(hl)			;68d1   ; X
	add a,(ix+004h)		;68d2
	ld b,a			;68d5
	sub 042h		;68d6
	jr c,L_68E7		;68d8   ; sigue sobre las islas?
	cp 07eh		;68da   ; llega a 126
	jr nc,L_68E7		;68dc
	ld a,c			;68de
	sub 019h		;68df
	jr c,L_68E7		;68e1
	cp 07eh		;68e3   ; es menor que 126
	jr c,L_6909		;68e5
L_68E7:
	ld a,0d2h		;68e7   ; se ha ido
	dec hl			;68e9
	ld (hl),a			;68ea
	xor a			;68eb   ; se acabo la alarma
	ld (0e716h),a		;68ec   ; 0xE716: 1: el enemigo ha disparado
	ld a,(0dcb9h)		;68ef   ; lo quita de las islas
	cp 002h		;68f2   ; es igual a 2
	call z,pinta_enemigo		;68f4   ; -> Sprites 30 y 31
	ld a,(0dcb9h)		;68f7   ; y de la carta
	cp 001h		;68fa   ; es igual a 1
	call z,enemigo_en_carta		;68fc   ; -> el enemigo
	ld a,r		;68ff   ; el siguiente tarda entre 64 y 127
	and 07fh		;6901   ; de 0 a 127
	or 040h		;6903
	ld (0e6c2h),a		;6905   ; 0xE6C2: el enemigo
	ret			;6908
L_6909:
	dec hl			;6909   ; su sitio nuevo
	ld (hl),c			;690a
	inc hl			;690b
	ld (hl),b			;690c
	ret			;690d
busca_presa:		; Cada 56 vueltas elige a cual de los aviones va a por el
	ld hl,0e715h		;690e   ; 0xE715: la cuenta de la busqueda
	inc (hl)			;6911
	ret z			;6912
	ld (hl),0c8h		;6913
busca_presa_ya:		; a por cual va
	ld a,(0e6c2h)		;6915   ; no hay enemigo
	bit 7,a		;6918
	ret z			;691a
	call sitios_de_los_aviones		;691b   ; donde esta cada avion
	ld b,00ah		;691e   ; IX, las diez distancias
	ld ix,0e708h		;6920   ; 0xE708: lo lejos que esta cada uno
	ld iy,00000h		;6924   ; IY contara los que hay
	ld hl,0e6c4h		;6928   ; 0xE6C4: la Y del enemigo
	ld d,(hl)			;692b
	inc hl			;692c
	ld e,(hl)			;692d
	ld (0e712h),de		;692e   ; 0xE712: donde esta el enemigo
	ld hl,0e6e0h		;6932   ; 0xE6E0: donde esta cada avion
L_6935:
	ld a,(hl)			;6935   ; D2: no vuela sobre las islas
	cp 0d2h		;6936   ; D2: ese sprite no se ve
	jr nz,L_6957		;6938
	ld a,0ffh		;693a   ; tan lejos como se pueda
	inc hl			;693c
L_693D:
	ld (ix+000h),a		;693d
	inc ix		;6940
	inc hl			;6942   ; 3 bytes mas alla
	inc hl			;6943
	inc hl			;6944
	djnz L_6935		;6945
	push iy		;6947   ; ninguno
	pop bc			;6949
	ld a,b			;694a   ; queda algo?
	or c			;694b
	jr nz,L_696D		;694c
	ld a,(0e6c2h)		;694e   ; sigue recto
	and 07fh		;6951   ; de 0 a 127
	ld (0e714h),a		;6953   ; 0xE714: el rumbo que quiere
	ret			;6956
L_6957:
	inc iy		;6957   ; distancia en Y
	ld a,d			;6959
	sub (hl)			;695a
	jr nc,L_695F		;695b
	neg		;695d   ; sin signo
L_695F:
	ld c,a			;695f   ; y en X
	ld a,e			;6960
	inc hl			;6961
	sub (hl)			;6962
	jr nc,L_6967		;6963
	neg		;6965   ; sin signo
L_6967:
	cp c			;6967   ; la mayor de las dos
	jr c,L_693D		;6968
	ld a,c			;696a
	jr L_693D		;696b
L_696D:
	ld ix,0e708h		;696d   ; 0xE708: lo lejos que esta cada uno
	ld hl,0e6e0h		;6971   ; 0xE6E0: donde esta cada avion
	ld d,h			;6974   ; busca la mas pequenia
	ld e,l			;6975
	ld b,00ah		;6976
	ld c,0ffh		;6978
L_697A:
	ld a,(ix+000h)		;697a   ; mas lejos que el de antes?
	cp c			;697d
	jr nc,L_6983		;697e
	ld c,a			;6980   ; este, de momento
	ld h,d			;6981
	ld l,e			;6982
L_6983:
	inc ix		;6983
	inc de			;6985   ; 4 bytes mas alla
	inc de			;6986   ; cuatro bytes por avion
	inc de			;6987
	inc de			;6988
	djnz L_697A		;6989
	ld de,(0e712h)		;698b   ; compara los dos lados: gira hacia el mayor
	ld a,(hl)			;698f   ; a que distancia en Y
	sub d			;6990
	jr nc,L_6995		;6991
	neg		;6993   ; sin signo
L_6995:
	ld b,a			;6995
	inc hl			;6996
	ld a,(hl)			;6997
	sub e			;6998   ; y en X
	jr nc,L_699D		;6999
	neg		;699b   ; sin signo
L_699D:
	ld c,a			;699d
	cp b			;699e
	jr c,L_69AB		;699f
	ld a,e			;69a1   ; al este (4) o al oeste (12)
	sub (hl)			;69a2
	ld a,004h		;69a3
	jr c,L_69B3		;69a5
	ld a,00ch		;69a7
	jr L_69B3		;69a9
L_69AB:
	ld a,d			;69ab   ; al sur (8) o al norte (0)
	dec hl			;69ac
	sub (hl)			;69ad
	ld a,008h		;69ae
	jr c,L_69B3		;69b0
	xor a			;69b2
L_69B3:
	ld (0e714h),a		;69b3   ; 0xE714: el rumbo que quiere
	ret			;69b6
sitios_de_los_aviones:		; Diez grupos (Y, X, patron, color) en 0xE6E0
	ld a,(0dcb9h)		;69b7   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	cp 002h		;69ba   ; es distinto de 2
	jr nz,L_69CB		;69bc
	ld hl,0e6e0h		;69be   ; en las islas basta con leer los sprites 10 a 19
	ld a,00ah		;69c1   ; el sprite 10
	ld b,00ah		;69c3
L_69C5:
	call sprite_a_ram		;69c5   ; -> Los 4 bytes del sprite A, a HL
	djnz L_69C5		;69c8   ; hasta acabar
	ret			;69ca
L_69CB:
	ld ix,0dccdh		;69cb   ; en las otras pantallas se calculan
	ld iy,0e6e0h		;69cf   ; 0xE6E0: donde esta cada avion
	ld b,00ah		;69d3
L_69D5:
	ld a,(ix+000h)		;69d5   ; perdido
	cp 0ffh		;69d8   ; FF: perdido, o nada
	jr z,L_69F4		;69da
	bit 5,a		;69dc   ; en tierra
	jr z,L_69F4		;69de
	ld l,(ix+032h)		;69e0   ; su X desde la esquina de las islas
	ld h,(ix+03ch)		;69e3   ; su X, el byte alto
	ld de,(0dbafh)		;69e6   ; 0xDBAF: la X de la esquina de las islas
	and a			;69ea   ; sin acarreo, para restar
	sbc hl,de		;69eb
	jr c,L_69F4		;69ed
	ld a,h			;69ef
	cp 020h		;69f0   ; es menor que 32
	jr c,L_6A05		;69f2
L_69F4:
	ld (iy+000h),0d2h		;69f4   ; fuera: D2
L_69F8:
	inc iy		;69f8   ; los cuatro bytes de otro avion
	inc iy		;69fa
	inc iy		;69fc
	inc iy		;69fe
	dec ix		;6a00
	djnz L_69D5		;6a02   ; hasta acabar
	ret			;6a04
L_6A05:
	call entre_64		;6a05   ; entre 64, y al borde de la pantalla
	ld a,l			;6a08
	add a,041h		;6a09
	ld (iy+001h),a		;6a0b
	ld l,(ix+046h)		;6a0e   ; su Y, el byte bajo
	ld h,(ix+050h)		;6a11   ; su Y, el byte alto
	ld de,(0dbb1h)		;6a14   ; 0xDBB1: la Y de la esquina de las islas
	and a			;6a18   ; sin acarreo, para restar
	sbc hl,de		;6a19
	jr c,L_69F4		;6a1b
	ld a,h			;6a1d
	cp 020h		;6a1e   ; llega a 32
	jr nc,L_69F4		;6a20
	call entre_64		;6a22   ; -> HL / 64
	ld a,l			;6a25
	add a,019h		;6a26
	ld (iy+000h),a		;6a28
	jr L_69F8		;6a2b
entre_64:		; HL / 64
	push bc			;6a2d
	ld b,006h		;6a2e
L_6A30:
	srl h		;6a30   ; seis veces entre dos
	rr l		;6a32
	djnz L_6A30		;6a34
	pop bc			;6a36
	ret			;6a37
da_la_alarma:		; El enemigo ha disparado: las voces 6, 8 y 9, y solo una vez
	push af			;6a38
	ld a,(0e716h)		;6a39   ; 0xE716: 1: el enemigo ha disparado
	and a			;6a3c   ; 0?
	jr nz,L_6A5A		;6a3d
	ld a,001h		;6a3f   ; los exploradores ya no fotografian: disparan
	ld (0e716h),a		;6a41   ; 0xE716: 1: el enemigo ha disparado
	ld a,(0dcb9h)		;6a44   ; en las islas se ve, no hace falta decirlo
	cp 002h		;6a47   ; es igual a 2
	jr z,L_6A5A		;6a49
	ld a,006h		;6a4b   ; la voz 6: "avion", segun donde suena
	call voz		;6a4d   ; -> Dice la grabacion A
	ld a,008h		;6a50   ; la voz 8: "bajo", segun donde suena
	call voz		;6a52   ; -> Dice la grabacion A
	ld a,009h		;6a55   ; la voz 9: "ataque", segun donde suena
	call voz		;6a57   ; -> Dice la grabacion A
L_6A5A:
	pop af			;6a5a
	ret			;6a5b
revienta_en_islas:		; Solo se ve si se mira esa pantalla
	push hl			;6a5c
	ld a,(0dcb9h)		;6a5d   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	cp 002h		;6a60   ; es distinto de 2
	jr nz,L_6A74		;6a62
	ld a,0b8h		;6a64   ; un punto de momento
	ld hl,01b02h		;6a66   ; el patron del sprite 0
	call escribe		;6a69   ; -> WRTVRM
	call explota		;6a6c   ; -> El sprite C revienta
	ld a,0f8h		;6a6f   ; y el patron, de vuelta
	call escribe		;6a71   ; -> WRTVRM
L_6A74:
	pop hl			;6a74
	ret			;6a75
enemigo_gira:		; Cada 32 vueltas, 22,5 grados hacia su presa
	ld hl,0e717h		;6a76   ; 0xE717: la cuenta del giro
	inc (hl)			;6a79
	ret nz			;6a7a
	ld (hl),0e0h		;6a7b
	ld a,(0e6c2h)		;6a7d   ; 0xE6C2: el enemigo
	bit 7,a		;6a80
	ret z			;6a82
	and 07fh		;6a83   ; de 0 a 127
	ld hl,0e714h		;6a85   ; 0xE714: el rumbo que quiere
	cp (hl)			;6a88
	ret z			;6a89
	ld a,(hl)			;6a8a
	ld hl,0e6c2h		;6a8b   ; 0xE6C2: el enemigo
	sub (hl)			;6a8e   ; que lado queda mas cerca
	push af			;6a8f
	ld a,(hl)			;6a90
	and 00fh		;6a91   ; de 0 a 15
	ld d,a			;6a93
	pop af			;6a94
	bit 3,a		;6a95
	jr z,L_6A9D		;6a97
	ld a,d			;6a99   ; a la izquierda
	dec a			;6a9a
	jr L_6A9F		;6a9b
L_6A9D:
	ld a,d			;6a9d   ; a la derecha
	inc a			;6a9e
L_6A9F:
	and 00fh		;6a9f   ; de 0 a 15
	set 7,a		;6aa1
	ld (hl),a			;6aa3
	res 7,a		;6aa4
	add a,a			;6aa6   ; y su patron
	add a,a			;6aa7
	ld hl,0e6c6h		;6aa8   ; 0xE6C6: el patron del enemigo
	ld (hl),a			;6aab
	ret			;6aac
dispara_el_enemigo:		; el disparo del enemigo
	ld a,(0e718h)		;6aad   ; ya tiene un disparo en el aire?
	bit 7,a		;6ab0
	jr nz,vuela_su_disparo		;6ab2
	ld a,(0e6c2h)		;6ab4   ; 0xE6C2: el enemigo
	bit 7,a		;6ab7
	ret z			;6ab9
	ld a,(0e71ah)		;6aba   ; 0xE71A: la cuenta para disparar
	inc a			;6abd
	ld (0e71ah),a		;6abe   ; 0xE71A: la cuenta para disparar
	ret nz			;6ac1
	ld a,0fch		;6ac2
	ld (0e71ah),a		;6ac4   ; 0xE71A: la cuenta para disparar
	ld a,r		;6ac7   ; la mitad de las veces no
	bit 0,a		;6ac9
	ret nz			;6acb
	ld b,00ah		;6acc   ; algun avion a menos de 32?
	ld hl,0e708h		;6ace   ; 0xE708: lo lejos que esta cada uno
L_6AD1:
	ld a,(hl)			;6ad1
	cp 020h		;6ad2   ; es menor que 32
	jr c,L_6ADA		;6ad4
	inc hl			;6ad6
	djnz L_6AD1		;6ad7   ; hasta acabar
	ret			;6ad9
L_6ADA:
	ld a,(0e6c2h)		;6ada   ; sale con el rumbo que lleva
	ld (0e718h),a		;6add   ; 0xE718: su disparo
	call da_la_alarma		;6ae0   ; y avisa
	ld hl,0e6c4h		;6ae3   ; desde donde esta el
	ld de,0e6c8h		;6ae6   ; 0xE6C8: la Y de su disparo
	ld bc,00002h		;6ae9
	ldir		;6aec   ; copia
	ex de,hl			;6aee
	ld (hl),0b8h		;6aef   ; un punto negro
	inc hl			;6af1
	ld (hl),00fh		;6af2
	ret			;6af4
vuela_su_disparo:
	ld hl,0e719h		;6af5   ; una de cada dos vueltas
	inc (hl)			;6af8
	ret nz			;6af9
	ld (hl),0feh		;6afa
	ld ix,0e6adh		;6afc   ; los mismos pasos que los de los aviones
	ld a,(0e718h)		;6b00   ; 0xE718: su disparo
	and 00fh		;6b03   ; de 0 a 15
	ld e,a			;6b05
	ld d,000h		;6b06
	add ix,de		;6b08
	ld hl,0e6c8h		;6b0a   ; 0xE6C8: la Y de su disparo
	ld a,(hl)			;6b0d
	add a,(ix+000h)		;6b0e
	ld b,a			;6b11
	inc hl			;6b12
	ld a,(hl)			;6b13
	add a,(ix+004h)		;6b14
	ld c,a			;6b17
	ld a,c			;6b18
	cp 042h		;6b19   ; es menor que 66
	jr c,L_6B2A		;6b1b   ; si se sale de las islas, se pierde
	cp 0c0h		;6b1d   ; llega a 192
	jr nc,L_6B2A		;6b1f
	ld a,b			;6b21
	cp 019h		;6b22   ; es menor que 25
	jr c,L_6B2A		;6b24
	cp 097h		;6b26   ; es menor que 151
	jr c,L_6B3E		;6b28
L_6B2A:
	dec hl			;6b2a
	ld (hl),0d2h		;6b2b
	ld a,(0dcb9h)		;6b2d   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	cp 002h		;6b30   ; es igual a 2
	call z,pinta_enemigo		;6b32   ; -> Sprites 30 y 31
	ld a,(0e718h)		;6b35   ; 0xE718: su disparo
	res 7,a		;6b38
	ld (0e718h),a		;6b3a   ; 0xE718: su disparo
	ret			;6b3d
L_6B3E:
	ld (hl),c			;6b3e   ; su sitio
	dec hl			;6b3f
	ld (hl),b			;6b40
	call alcanza_a_alguien		;6b41   ; da a alguno?
	ret			;6b44
pinta_enemigo:		; Sprites 30 y 31
	ld a,(0e6c2h)		;6b45   ; 0xE6C2: el enemigo
	bit 7,a		;6b48
	ret z			;6b4a
	ld b,001h		;6b4b
	ld a,(0e718h)		;6b4d   ; 0xE718: su disparo
	bit 7,a		;6b50
	jr z,L_6B56		;6b52
	ld b,002h		;6b54   ; con su disparo, dos
L_6B56:
	ld hl,0e6c4h		;6b56   ; 0xE6C4 y 0xE6C8, seguidos
	ld a,01eh		;6b59   ; el sprite 30
L_6B5B:
	call sprite_a_vram		;6b5b   ; -> Al reves
	djnz L_6B5B		;6b5e   ; hasta acabar
	ret			;6b60
le_ha_dado:		; En las islas se comparan los sprites; fuera, las posiciones calculadas
	call guarda_todo		;6b61   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0dcb9h)		;6b64   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	cp 002h		;6b67   ; es igual a 2
	jp z,se_tocan		;6b69
	ld iy,0e6c8h		;6b6c   ; 0xE6C8: la Y de su disparo
	ld b,(iy+000h)		;6b70
	ld c,(iy+001h)		;6b73   ; la Y del avion
	ld h,(ix+000h)		;6b76
	ld l,(ix+001h)		;6b79   ; la X
	ld a,b			;6b7c
	sub h			;6b7d
	jr nc,L_6B82		;6b7e
	neg		;6b80   ; sin signo
L_6B82:
	cp d			;6b82   ; lejos
	ld a,001h		;6b83
	ret nc			;6b85
	ld a,c			;6b86
	sub l			;6b87
	jr nc,L_6B8C		;6b88
	neg		;6b8a   ; sin signo
L_6B8C:
	cp e			;6b8c   ; lejos
	ld a,001h		;6b8d
	ret nc			;6b8f
	dec a			;6b90   ; a tiro
	ret			;6b91
alcanza_a_alguien:		; El disparo enemigo contra los diez aviones
	ld bc,01f0ah		;6b92   ; sprites 10 a 19
	ld de,00707h		;6b95   ; a menos de 7 pixeles
	ld ix,0e6e0h		;6b98   ; 0xE6E0: donde esta cada avion
L_6B9C:
	call le_ha_dado		;6b9c   ; -> En las islas se comparan los sprites
	and a			;6b9f
	jr z,derribado		;6ba0
	inc ix		;6ba2   ; 4 bytes mas alla
	inc ix		;6ba4
	inc ix		;6ba6
	inc ix		;6ba8
	inc c			;6baa
	ld a,c			;6bab
	cp 014h		;6bac   ; es distinto de 20
	jr nz,L_6B9C		;6bae
	ret			;6bb0
derribado:
	ld a,(0de0ah)		;6bb1   ; LA TRAMPA: con 0xDE0A distinto de 0 no pasa nada
	and a			;6bb4   ; 0?
	ret nz			;6bb5
	ld a,013h		;6bb6   ; de sprite a avion
	sub c			;6bb8
	ld e,a			;6bb9
	ld d,000h		;6bba
	ld hl,0dcc4h		;6bbc   ; 0xDCC4: los estados de los diez aviones
	add hl,de			;6bbf
	ld (hl),0ffh		;6bc0   ; perdido
	call revienta_en_islas		;6bc2   ; -> Solo se ve si se mira esa pantalla
	ld a,c			;6bc5   ; y un sprite menos
	sla a		;6bc6   ; por 4
	sla a		;6bc8
	ld e,a			;6bca
	ld hl,01b00h		;6bcb   ; el sprite 0: la Y
	add hl,de			;6bce
	ld a,0d2h		;6bcf   ; 0xD2: el sprite, fuera de la pantalla
	ld (0e6c8h),a		;6bd1   ; 0xE6C8: la Y de su disparo
	call escribe		;6bd4   ; -> WRTVRM
	call busca_presa_ya		;6bd7   ; -> a por cual va
	ld a,(0dcb9h)		;6bda   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	cp 002h		;6bdd   ; es igual a 2
	call z,pinta_enemigo		;6bdf   ; -> Sprites 30 y 31
	xor a			;6be2   ; se acabo la alarma
	ld (0e716h),a		;6be3   ; 0xE716: 1: el enemigo ha disparado
	ld a,(0e718h)		;6be6   ; 0xE718: su disparo
	res 7,a		;6be9
	ld (0e718h),a		;6beb   ; 0xE718: su disparo
	ret			;6bee

; ----------------------------------------------------------------------
; ===== EL BLANCO =====
; ----------------------------------------------------------------------
mira_mapa_completo:		; Aparece cuando no queda ni una casilla de tierra o de costa sin fotografiar
	ld a,(0e71bh)		;6bef   ; ya ha salido
	and a			;6bf2   ; 0?
	jr nz,pinta_blanco		;6bf3
	ld b,000h		;6bf5   ; las 256 casillas
	ld hl,0dbb3h		;6bf7   ; 0xDBB3: el mapa
L_6BFA:
	ld a,(hl)			;6bfa   ; por debajo de 0x68: tierra sin fotografiar
	cp 068h		;6bfb   ; es menor que 104
	ret c			;6bfd
	inc hl			;6bfe
	djnz L_6BFA		;6bff
	ld a,001h		;6c01   ; completo
	ld (0e71bh),a		;6c03   ; 0xE71B: 1: ya ha salido el blanco
	ld a,009h		;6c06   ; lo dicen: voces 9 y 0
	call voz		;6c08   ; -> Dice la grabacion A
	ld a,000h		;6c0b   ; la voz 0: "objetivo", segun donde suena
	call voz		;6c0d   ; -> Dice la grabacion A
pinta_blanco:		; Sprite 1, en la casilla que se sorteo en 0x44D8
	ld a,(0de29h)		;6c10   ; 0xDE29: la Y del blanco
	ld hl,01b04h		;6c13
	ld (0deffh),hl		;6c16   ; la interrupcion lo hace parpadear, y las bombas se miden con el
	ld (0df01h),a		;6c19   ; 0xDF01: su Y
	call escribe		;6c1c   ; -> WRTVRM
	ld a,(0de28h)		;6c1f   ; 0xDE28: la X del blanco
	inc hl			;6c22
	call escribe		;6c23   ; -> WRTVRM
	ld a,040h		;6c26   ; el valor que va a la VRAM: 64
	inc hl			;6c28
	call escribe		;6c29   ; -> WRTVRM
	ld a,006h		;6c2c   ; el valor que va a la VRAM: 6
	inc hl			;6c2e
	call escribe		;6c2f   ; -> WRTVRM
	ret			;6c32
gira_blanco:		; Dos dibujos que se turnan
	ld a,(0e71bh)		;6c33   ; 0xE71B: 1: ya ha salido el blanco
	and a			;6c36   ; 0?
	ret z			;6c37
	ld hl,0e75ch		;6c38   ; 0xE75C: la cuenta del blanco
	inc (hl)			;6c3b
	ret nz			;6c3c
	ld (hl),0c0h		;6c3d
	ld hl,01b06h		;6c3f
	call lee		;6c42   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	xor 004h		;6c45
	call escribe		;6c47   ; -> WRTVRM
	ret			;6c4a
esconde_sprites:		; Los 32, fuera
	ld hl,01b00h		;6c4b   ; el sprite 0: la Y
	ld de,00004h		;6c4e
	ld b,020h		;6c51
L_6C53:
	call rdvrm		;6c53   ; -> A = lo que hay en HL
	cp 0d1h		;6c56   ; es distinto de 209
	jr nz,L_6C5F		;6c58
	ld a,0d2h		;6c5a   ; 0xD2: el sprite, fuera de la pantalla
	call wrtvrm		;6c5c   ; -> A en HL
L_6C5F:
	add hl,de			;6c5f
	djnz L_6C53		;6c60   ; hasta acabar
	ret			;6c62

; ----------------------------------------------------------------------
; ===== EL FINAL BUENO =====
; ----------------------------------------------------------------------
final_bueno:
	call pantalla_final		;6c63   ; la pantalla de la presentacion
	ld hl,00400h		;6c66   ; el cuadro de Nueva York entera
	call cuadro		;6c69   ; -> HL, el dibujo
	call fuegos		;6c6c   ; fuegos artificiales
	call cuadro_verde		;6c6f   ; -> El cuadro vacio, verde
	ld c,01ch		;6c72   ; cuadro de resultados, en azul sobre verde
	ld de,00f0ah		;6c74   ; fila 15, columna 10
	ld hl,0e7e4h		;6c77   ; "BONUS"
	call texto_en_marco		;6c7a   ; -> HL, un texto acabado en $
	ld de,0110ah		;6c7d   ; fila 17, columna 10
	ld hl,0e7eeh		;6c80   ; "PLANES..200X"
	call texto_en_marco		;6c83   ; -> HL, un texto acabado en $
	call aviones_que_quedan		;6c86   ; los aviones que quedan
	ld hl,00205h		;6c89   ; 2 centenas por cada uno
	call suma_bonus		;6c8c   ; -> A unidades
	ld de,0120ah		;6c8f   ; fila 18, columna 10
	ld hl,0e7fbh		;6c92   ; "HOURS...100X"
	call texto_en_marco		;6c95   ; -> HL, un texto acabado en $
	call horas_que_faltan		;6c98   ; las horas que faltaban para las doce
	ld hl,00105h		;6c9b   ; 1 centena
	call suma_bonus		;6c9e   ; -> A unidades
	ld de,0130ah		;6ca1   ; fila 19, columna 10
	ld hl,0e808h		;6ca4   ; "DAMAGE...20X"
	call texto_en_marco		;6ca7   ; -> HL, un texto acabado en $
	call danio_que_falta		;6caa   ; la mitad de lo que le quedaba al barco
	ld hl,00206h		;6cad   ; 2 decenas
	call suma_bonus		;6cb0   ; -> A unidades
	ei			;6cb3
	ld b,000h		;6cb4
L_6CB6:
	halt			;6cb6   ; 256 cuadros
	djnz L_6CB6		;6cb7
	jp mira_marca		;6cb9   ; y a ver si es la mejor marca
aviones_que_quedan:
	push de			;6cbc   ; lo guarda para luego
	push bc			;6cbd
	ld bc,00a0ah		;6cbe
	ld hl,0dcc4h		;6cc1   ; 0xDCC4: los estados de los diez aviones
L_6CC4:
	ld a,(hl)			;6cc4   ; diez estados
	inc a			;6cc5
	jr nz,L_6CC9		;6cc6
	dec c			;6cc8   ; uno menos
L_6CC9:
	inc hl			;6cc9
	djnz L_6CC4		;6cca
	ld a,c			;6ccc
	pop bc			;6ccd   ; lo que se guardo
	pop de			;6cce
	ret			;6ccf
horas_que_faltan:		; 12 menos la hora
	push bc			;6cd0   ; las decenas de la hora
	ld hl,0dba6h		;6cd1   ; 0xDBA6: el reloj con sus dos puntos
	ld a,(hl)			;6cd4
	sla a		;6cd5   ; por 4
	sla a		;6cd7   ; por diez
	add a,(hl)			;6cd9
	sla a		;6cda   ; por 2
	inc hl			;6cdc   ; y las unidades
	add a,(hl)			;6cdd
	ld b,a			;6cde
	ld a,00ch		;6cdf   ; de doce
	sub b			;6ce1
	pop bc			;6ce2
	ret			;6ce3
danio_que_falta:		; (32 - danio) / 2
	push bc			;6ce4   ; los danios
	ld a,(0dd70h)		;6ce5   ; 0xDD70: los danios
	ld b,a			;6ce8
	ld a,020h		;6ce9   ; de 32
	sub b			;6ceb
	jr c,L_6CF2		;6cec
	srl a		;6cee   ; entre 2
	pop bc			;6cf0   ; la mitad
	ret			;6cf1
L_6CF2:
	pop bc			;6cf2   ; nada
	xor a			;6cf3
	ret			;6cf4
suma_bonus:		; A unidades; H puntos en la cifra L del marcador, por cada una
	push bc			;6cf5   ; los registros, a la pila
	push de			;6cf6
	push hl			;6cf7
	push af			;6cf8
	ld c,000h		;6cf9
L_6CFB:
	cp 00ah		;6cfb   ; en decimal
	jr c,L_6D04		;6cfd
	inc c			;6cff
	sub 00ah		;6d00
	jr L_6CFB		;6d02
L_6D04:
	push af			;6d04
	ld a,c			;6d05
	ld hl,0d912h		;6d06   ; 0xD912: las letras
	ld c,0fch		;6d09   ; blanco sobre verde oscuro
	call letra		;6d0b   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc e			;6d0e
	pop af			;6d0f
	call letra		;6d10   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop af			;6d13
	ld c,a			;6d14
	pop hl			;6d15
	push hl			;6d16
	ld e,l			;6d17
	ld d,000h		;6d18
	ld b,h			;6d1a
	xor a			;6d1b   ; A x H
L_6D1C:
	add a,c			;6d1c
	djnz L_6D1C		;6d1d
	and a			;6d1f
	jr z,L_6D41		;6d20
	ld b,a			;6d22
	ld hl,0db97h		;6d23   ; 0xDB97: el marcador
	add hl,de			;6d26
L_6D27:
	push hl			;6d27   ; de una en una, con su pitido
	push bc			;6d28
	inc (hl)			;6d29
	ld de,00202h		;6d2a   ; fila 2, columna 2
	ld hl,0db97h		;6d2d   ; 0xDB97: el marcador
	call marcador		;6d30   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	ei			;6d33
	ld hl,0e75dh		;6d34   ; 0xE75D: el pitido de la prima
	call pon_psg		;6d37   ; -> Los 14 registros desde HL
	call cuatro_cuadros		;6d3a   ; -> cuatro cuadros
	pop bc			;6d3d   ; lo que se guardo
	pop hl			;6d3e
	djnz L_6D27		;6d3f
L_6D41:
	pop hl			;6d41   ; y de vuelta
	pop de			;6d42
	pop bc			;6d43
	ret			;6d44
cuatro_cuadros:		; cuatro cuadros
	push bc			;6d45
	ld b,004h		;6d46
	ei			;6d48
L_6D49:
	halt			;6d49   ; un cuadro
	djnz L_6D49		;6d4a
	pop bc			;6d4c
	ret			;6d4d
fuegos:		; Tres cohetes a la vez, 16 y pico en total
	ld hl,0d25bh		;6d4e   ; sus dibujos, encima de los de los aviones
	ld de,03800h		;6d51   ; los patrones de los sprites
	ld bc,00200h		;6d54   ; 512 bytes
	call ldirvm		;6d57   ; -> BC bytes de
	ld hl,00010h		;6d5a
	ld (0e784h),hl		;6d5d   ; 0xE784: lo que dura el cuadro
	call azar		;6d60   ; -> A, un numero al azar
	and 00fh		;6d63   ; entre 16 y 31 cohetes
	add a,010h		;6d65
	ld b,a			;6d67
	ld a,0ffh		;6d68
	ld (0e76bh),a		;6d6a   ; los tres, libres
	ld (0e76ch),a		;6d6d   ; 0xE76C: el segundo
	ld (0e76dh),a		;6d70   ; 0xE76D: el tercero
L_6D73:
	ld hl,0e76bh		;6d73   ; los tres, por turno
	xor a			;6d76
L_6D77:
	push hl			;6d77   ; lo guarda para luego
	push af			;6d78
	ld c,a			;6d79
	ld a,(hl)			;6d7a   ; FF: libre
	inc a			;6d7b
	push af			;6d7c
	call nz,cohete		;6d7d   ; -> Un paso
	pop af			;6d80
	call z,otro_cohete		;6d81   ; -> quiza sale otro
	ei			;6d84   ; tres cuadros
	halt			;6d85   ; un cuadro
	halt			;6d86   ; un cuadro
	halt			;6d87   ; un cuadro
	pop af			;6d88   ; lo que se guardo
	pop hl			;6d89
	inc hl			;6d8a
	inc a			;6d8b
	cp 004h		;6d8c   ; es menor que 4
	jr c,L_6D77		;6d8e
	ld a,0ffh		;6d90   ; y al final, que acaben los que hay
	ld hl,0e76bh		;6d92   ; 0xE76B: el primer cohete
	cp (hl)			;6d95
	jr nz,L_6D73		;6d96
	inc hl			;6d98
	cp (hl)			;6d99
	jr nz,L_6D73		;6d9a
	inc hl			;6d9c
	cp (hl)			;6d9d
	jr nz,L_6D73		;6d9e
	ld a,b			;6da0
	and a			;6da1
	jr nz,L_6D73		;6da2
	ret			;6da4
cohete:		; Un paso
	push bc			;6da5
	ld b,000h		;6da6
	ld de,01b00h		;6da8   ; el sprite 0: la Y
	ld e,c			;6dab
	sla e		;6dac   ; por 4
	sla e		;6dae
	ld a,(hl)			;6db0
	and 007h		;6db1   ; de 0 a 7
	cp 007h		;6db3   ; los ocho dibujos, vistos
	jr nz,L_6DC1		;6db5
	ld (hl),0ffh		;6db7
	ex de,hl			;6db9
	ld a,0d2h		;6dba   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;6dbc   ; -> WRTVRM
	pop bc			;6dbf
	ret			;6dc0
L_6DC1:
	inc (hl)			;6dc1
	ex de,hl			;6dc2
	call lee		;6dc3   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	dec a			;6dc6   ; sube un pixel
	call escribe		;6dc7   ; -> WRTVRM
	inc hl			;6dca   ; 2 bytes mas alla
	inc hl			;6dcb
	ld a,(de)			;6dcc   ; el dibujo
	sla a		;6dcd   ; por 4
	sla a		;6dcf
	call escribe		;6dd1   ; -> WRTVRM
	pop bc			;6dd4
	ret			;6dd5
otro_cohete:		; quiza sale otro
	ld a,b			;6dd6   ; no quedan
	and a			;6dd7
	ret z			;6dd8
	call azar		;6dd9   ; y a veces, ni aun asi
	bit 0,a		;6ddc
	ret z			;6dde
	dec b			;6ddf
	push bc			;6de0   ; lo guarda para luego
	push hl			;6de1
	ld hl,01b00h		;6de2   ; el sprite 0: la Y
	ld l,c			;6de5
	sla l		;6de6   ; Y
	sla l		;6de8
	call azar		;6dea   ; -> A, un numero al azar
	and 01fh		;6ded   ; de 0 a 31
	add a,074h		;6def
	call escribe		;6df1   ; -> WRTVRM
	inc hl			;6df4
	call azar		;6df5   ; X
	and 07fh		;6df8   ; de 0 a 127
	add a,048h		;6dfa
	call escribe		;6dfc   ; -> WRTVRM
	inc hl			;6dff
	call azar		;6e00   ; una de las dos clases
	and 008h		;6e03
	push af			;6e05
	sla a		;6e06   ; por 4
	sla a		;6e08
	call escribe		;6e0a   ; -> WRTVRM
	inc hl			;6e0d
	call azar		;6e0e   ; color al azar
	and 00fh		;6e11   ; de 0 a 15
	call escribe		;6e13   ; -> WRTVRM
	pop af			;6e16   ; lo que se guardo
	pop hl			;6e17
	ld (hl),a			;6e18   ; suena la explosion
	ld hl,0e76fh		;6e19   ; 0xE76F: el sonido del cohete
	call pon_psg		;6e1c   ; -> Los 14 registros desde HL
	pop bc			;6e1f
	ret			;6e20

; ----------------------------------------------------------------------
; ===== EL FINAL MALO =====
; ----------------------------------------------------------------------
final_malo_2:		; HL, el letrero
	push hl			;6e21
	call pantalla_final		;6e22   ; -> la pantalla de la presentacion, con los puntos
	ld hl,00400h		;6e25   ; el cuadro de Nueva York
	call cuadro		;6e28   ; -> HL, el dibujo
	pop hl			;6e2b
	ld de,00701h		;6e2c   ; fila 7: por que se ha perdido
	ld c,016h		;6e2f   ; negro sobre rojo oscuro
	call texto_en_marco		;6e31   ; -> HL, un texto acabado en $
	ei			;6e34   ; 50 cuadros
	ld b,032h		;6e35
L_6E37:
	halt			;6e37   ; un cuadro
	djnz L_6E37		;6e38
	ld b,050h		;6e3a   ; 80 destellos: solo cambian los colores
L_6E3C:
	ld a,005h		;6e3c   ; azul claro sobre negro...
	call colorea_cuadro		;6e3e   ; -> Todo el cuadro del color A
	ld a,06eh		;6e41   ; ...rojo oscuro y gris...
	call colorea_cuadro		;6e43   ; -> Todo el cuadro del color A
	ld a,09fh		;6e46   ; ...rojo claro y blanco
	call colorea_cuadro		;6e48   ; -> Todo el cuadro del color A
	djnz L_6E3C		;6e4b
	ld hl,0e815h		;6e4d   ; "NEW YORK  LOST"
	ld de,0130ah		;6e50   ; fila 19, columna 10
	ld c,0f4h		;6e53   ; blanco sobre azul
	call texto_en_marco		;6e55   ; -> HL, un texto acabado en $
	ld hl,0e824h		;6e58   ; "MISSION FAILED"
	ld de,0140ah		;6e5b   ; fila 20, columna 10
	call texto_en_marco		;6e5e   ; -> HL, un texto acabado en $
	ei			;6e61
	ld b,000h		;6e62
L_6E64:
	halt			;6e64   ; 256 cuadros
	djnz L_6E64		;6e65
	call fondo_y_firma		;6e67   ; el fondo, limpio
	ld hl,0db97h		;6e6a   ; 0xDB97: el marcador
	ld de,00202h		;6e6d   ; fila 2, columna 2
	call marcador		;6e70   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	jp mira_marca		;6e73

; ----------------------------------------------------------------------
; ===== LA MEJOR MARCA =====
; ----------------------------------------------------------------------
mira_marca:
	ld hl,0db97h		;6e76   ; 0xDB97: el marcador
	ld de,0e7cch		;6e79   ; 0xE7CC: la mejor marca
	ld b,008h		;6e7c
L_6E7E:
	ld a,(de)			;6e7e   ; cifra a cifra, desde la primera
	cp (hl)			;6e7f
	jr c,L_6E8C		;6e80
	jp nz,presentacion_sola		;6e82   ; menor: a la presentacion
	inc hl			;6e85
	inc de			;6e86
	djnz L_6E7E		;6e87
	jp presentacion_sola		;6e89   ; iguales: tampoco
L_6E8C:
	ld hl,0db97h		;6e8c   ; mejor: la nueva marca
	ld de,0e7cch		;6e8f   ; 0xE7CC: la mejor marca
	ld bc,00008h		;6e92
	ldir		;6e95   ; copia
	call pon_musica		;6e97   ; la musica, desde el principio
	call cuadro_azul		;6e9a   ; -> El cuadro vacio, azul oscuro
	xor a			;6e9d   ; el caracter 0
	ld (0e7e3h),a		;6e9e   ; 0xE7E3: el parpadeo del letrero
	ld c,0f4h		;6ea1   ; blanco sobre azul
	ld de,0120ah		;6ea3   ; fila 18, columna 10
	ld hl,0e7bdh		;6ea6   ; 0xE7BD: el hueco del nombre
	call texto_en_marco		;6ea9   ; -> HL, un texto acabado en $
	ld hl,0e7d4h		;6eac   ; 14 espacios
	ld de,0e7d5h		;6eaf   ; 0xE7D5: la segunda letra
	ld bc,0000dh		;6eb2
	ld (hl),05bh		;6eb5
	ldir		;6eb7   ; copia
	call 00156h		;6eb9   ; BIOS KILBUF - Clears keyboard buffer | vacia el teclado
	ld b,00eh		;6ebc
	ld de,0120ah		;6ebe
	ld c,0f4h		;6ec1
	ld hl,0e7d4h		;6ec3   ; 0xE7D4: el nombre
lee_letra:
	call espera_letra		;6ec6   ; -> Con el letrero NEW HIGH SCORE parpadeando
	cp 008h		;6ec9   ; borrar
	jr z,L_6F18		;6ecb
	cp 00dh		;6ecd   ; RETURN
	jp z,L_6F77		;6ecf
	cp 020h		;6ed2   ; espacio
	jr z,L_6EEE		;6ed4
	cp 02eh		;6ed6   ; el punto, que sale como un hueco
	jr z,L_6EF0		;6ed8
	cp 030h		;6eda   ; las cifras
	jr c,lee_letra		;6edc
	cp 03ah		;6ede   ; es menor que 58
	jr c,L_6EF0		;6ee0
	res 5,a		;6ee2   ; a mayusculas
	cp 041h		;6ee4   ; es menor que 65
	jr c,lee_letra		;6ee6
	cp 05bh		;6ee8   ; y las letras
	jr nc,lee_letra		;6eea
	jr L_6EF0		;6eec
L_6EEE:
	ld a,05bh		;6eee
L_6EF0:
	push af			;6ef0   ; cabe?
	ld a,b			;6ef1
	and a			;6ef2
	jr z,L_6F12		;6ef3
	pop af			;6ef5
	ld (hl),a			;6ef6   ; al nombre
	push hl			;6ef7
	cp 02eh		;6ef8   ; es igual a 46
	jr z,L_6F15		;6efa   ; el codigo en la fuente
	sub 030h		;6efc
	cp 00ah		;6efe   ; es menor que 10
	jr c,L_6F04		;6f00
	sub 007h		;6f02
L_6F04:
	add a,002h		;6f04
L_6F06:
	ld hl,0d902h		;6f06   ; 0xD902: las letras, con el hueco delante
	call letra		;6f09   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;6f0c
	inc hl			;6f0d
	inc e			;6f0e
	dec b			;6f0f
	jr lee_letra		;6f10
L_6F12:
	pop af			;6f12
	jr lee_letra		;6f13
L_6F15:
	xor a			;6f15
	jr L_6F06		;6f16
L_6F18:
	ld a,b			;6f18   ; nada que borrar
	cp 00eh		;6f19   ; es igual a 14
	jr z,lee_letra		;6f1b
	dec e			;6f1d   ; una a la izquierda
	dec hl			;6f1e
	inc b			;6f1f
	ld (hl),05bh		;6f20
	xor a			;6f22   ; el caracter 0
	push hl			;6f23
	ld hl,0d902h		;6f24   ; 0xD902: las letras, con el hueco delante
	call letra		;6f27   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;6f2a
	jr lee_letra		;6f2b
espera_letra:		; Con el letrero NEW HIGH SCORE parpadeando
	push hl			;6f2d   ; los registros, a la pila
	push de			;6f2e
	push bc			;6f2f
L_6F30:
	ld a,(0ed2ch)		;6f30   ; si la musica ha acabado, otra vez
	ld hl,0e787h		;6f33   ; 0xE787: los trozos de la musica
	and a			;6f36
	call z,empieza_musica		;6f37   ; -> HL, la lista de trozos
	ld a,(0e7e3h)		;6f3a   ; 32 lecturas si y 32 no
	inc a			;6f3d
	ld (0e7e3h),a		;6f3e   ; 0xE7E3: el parpadeo del letrero
	bit 5,a		;6f41
	jr nz,L_6F4A		;6f43
	ld hl,0e79fh		;6f45   ; 0xE79F: NEW HIGH SCORE
	jr L_6F4D		;6f48
L_6F4A:
	ld hl,0e7aeh		;6f4a   ; 0xE7AE: el hueco del letrero
L_6F4D:
	ld de,00f0ah		;6f4d   ; fila 15, columna 10
	ld c,014h		;6f50   ; negro sobre azul
	call texto_en_marco		;6f52   ; -> HL, un texto acabado en $
	call 0009ch		;6f55   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS: hay tecla?
	jr z,L_6F30		;6f58
	call 0009fh		;6f5a   ; BIOS CHGET - One character input (waiting) | CHGET
	pop bc			;6f5d   ; y de vuelta
	pop de			;6f5e
	pop hl			;6f5f
	ret			;6f60

; ----------------------------------------------------------------------
; ===== LA PRESENTACION =====
; ----------------------------------------------------------------------
presentacion:
	ld (0e77dh),sp		;6f61   ; la pila de aqui, para volver a ella desde donde sea
	call nada2		;6f65   ; -> Un ret al que llaman dos sitios
	call lee_puertos		;6f68   ; los puertos del VDP
otra_vez:		; La pantalla, limpia
	call limpia_todo		;6f6b   ; -> La pantalla de la presentacion, sin nada en marcha
presentacion_sola:
	ei			;6f6e   ; 16 cuadros
	ld b,010h		;6f6f
L_6F71:
	halt			;6f71   ; un cuadro
	djnz L_6F71		;6f72
	call pon_musica		;6f74   ; -> La unica que tiene el juego
L_6F77:
	call cuadro_rotulo		;6f77   ; -> el rotulo FLIGHT DECK
	jp bucle_presentacion		;6f7a
pon_musica:		; La unica que tiene el juego
	ld a,005h		;6f7d   ; cuadros por paso
	ld (0f1a6h),a		;6f7f   ; 0xF1A6: cuadros por paso
	ld a,004h		;6f82
	ld (0ed26h),a		;6f84   ; 0xED26: cuadros por bajada de volumen
	ld a,001h		;6f87
	ld (0ed27h),a		;6f89   ; 0xED27: cuanto baja
	ld a,00ch		;6f8c
	ld (0ed28h),a		;6f8e   ; 0xC834: la tabla de frases
	ld hl,0c834h		;6f91
	ld (0eccch),hl		;6f94   ; 0xECCC: la tabla de frases
	call tabla_de_frases		;6f97   ; -> 0xC834, para el motor de la musica
	ld hl,0e787h		;6f9a   ; 0xE787: los trozos de la musica
	ld a,001h		;6f9d
	ld (hl),a			;6f9f
	call empieza_musica		;6fa0   ; en marcha
	ret			;6fa3
bucle_presentacion:
	ld sp,(0e77dh)		;6fa4   ; si la musica ha acabado, otra vez
	ld a,(0ed2ch)		;6fa8   ; 0xED2C: FF: suena
	and a			;6fab
	ld hl,0e787h		;6fac   ; 0xE787: los trozos de la musica
	call z,empieza_musica		;6faf   ; -> HL, la lista de trozos
	ld hl,(0e784h)		;6fb2   ; lo que falta para cambiar de cuadro
	dec hl			;6fb5
	ld (0e784h),hl		;6fb6   ; 0xE784: lo que dura el cuadro
	ld a,h			;6fb9   ; queda algo?
	or l			;6fba
	jr nz,L_6FE8		;6fbb
	ld a,(0e786h)		;6fbd   ; el siguiente
	inc a			;6fc0
	ld (0e786h),a		;6fc1   ; 0xE786: el cuadro
	ld hl,bucle_presentacion		;6fc4   ; al acabar vuelve al principio del bucle
	push hl			;6fc7
	cp 001h		;6fc8   ; 1: Nueva York
	jp z,cuadro_nueva_york		;6fca
	cp 002h		;6fcd   ; 2: el caza
	jp z,cuadro_caza		;6fcf
	cp 003h		;6fd2   ; 3: el explorador
	jp z,cuadro_explorador		;6fd4
	cp 004h		;6fd7   ; 4: el bombardero
	jp z,cuadro_bombardero		;6fd9
	cp 005h		;6fdc   ; 5: la mejor marca
	jp z,cuadro_marca		;6fde
	xor a			;6fe1   ; 0: el rotulo FLIGHT DECK
	ld (0e786h),a		;6fe2   ; 0xE786: el cuadro
	jp cuadro_rotulo		;6fe5
L_6FE8:
	call empieza		;6fe8   ; la barra o un boton: a jugar
	ld a,(0e780h)		;6feb   ; 0xE780: la cuenta de las olas
	inc a			;6fee
	ld (0e780h),a		;6fef   ; 0xE780: la cuenta de las olas
	cp 038h		;6ff2   ; cada 56 vueltas
	jr c,bucle_presentacion		;6ff4
	xor a			;6ff6
	ld (0e780h),a		;6ff7   ; 0xE780: la cuenta de las olas
	ld a,(0e77fh)		;6ffa   ; durante la primera presentacion la interrupcion no mueve la antena: lo hace esta linea
	and a			;6ffd   ; 0?
	call z,gira_radar		;6ffe   ; -> Desde la interrupcion
	call pinta_radar		;7001   ; -> Fuera de la interrupcion
	call olas		;7004   ; -> Quince rizos de espuma alrededor del barco
	jr bucle_presentacion		;7007
empieza:
	call mira_boton_principal		;7009   ; algun boton?
	and a			;700c
	ret z			;700d
	pop af			;700e   ; deja la direccion de vuelta
	call para_musica		;700f   ; calla la musica
	call apaga_radar		;7012   ; -> La quita y repone los sprites de siempre
	ld a,0ffh		;7015   ; desde ahora la mueve la interrupcion
	ld (0e77fh),a		;7017   ; 0xE77F: 0: primera presentacion
	jp partida_nueva		;701a   ; y a jugar
cuadro_rotulo:		; el rotulo FLIGHT DECK
	call cuadro_azul		;701d   ; azul oscuro
	ld hl,03000h		;7020   ; lo que dura
	ld (0e784h),hl		;7023   ; 0xE784: lo que dura el cuadro
	ld de,00c00h		;7026   ; 0x0C00
	ld hl,00e48h		;7029   ; fila 14, columna 9 de la pantalla
	jp copia_cuadro		;702c
cuadro_nueva_york:
	ld hl,00400h		;702f
	ld bc,01800h		;7032   ; la tabla de nombres
	jp cuadro		;7035
cuadro_caza:
	ld hl,03800h		;7038   ; los patrones de los sprites
	ld bc,00c00h		;703b
	jp cuadro		;703e
cuadro_explorador:
	ld hl,0b834h		;7041
	ld bc,00c00h		;7044
	jp cuadro		;7047
cuadro_bombardero:
	ld hl,0c034h		;704a
	ld bc,00c00h		;704d
	jp cuadro		;7050
cuadro_marca:
	call cuadro_azul		;7053   ; -> El cuadro vacio, azul oscuro
	ld hl,0e7a3h		;7056   ; "HIGH SCORE"
	ld de,00f0ch		;7059   ; fila 15, columna 12
	ld c,014h		;705c   ; negro sobre azul
	call texto_en_marco		;705e   ; -> HL, un texto acabado en $
	ld hl,0e7cch		;7061   ; la marca
	ld de,0110dh		;7064   ; fila 17, columna 13
	call marcador		;7067   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	ld hl,0e7d4h		;706a   ; y de quien
	ld de,0130ah		;706d   ; fila 19, columna 10
	ld c,0f4h		;7070   ; blanco sobre azul
	call texto_en_marco		;7072   ; -> HL, un texto acabado en $
	ld bc,01800h		;7075   ; la tabla de nombres
	ld (0e784h),bc		;7078   ; 0xE784: lo que dura el cuadro
	ret			;707c
cuadro:		; HL, el dibujo; BC, lo que dura
	push hl			;707d   ; lo guarda para luego
	push hl			;707e
	ld (0e784h),bc		;707f   ; 0xE784: lo que dura el cuadro
	pop de			;7083
	ld hl,00e48h		;7084   ; 0x0E48: fila 14, columna 9
	call copia_cuadro		;7087   ; -> De DE a la VRAM en HL
	pop de			;708a
	ld hl,00400h		;708b   ; y 0x400 mas alla, los colores
	add hl,de			;708e
	ex de,hl			;708f
	ld hl,02e48h		;7090   ; fila 14, columna 9 de la pantalla
	call copia_cuadro		;7093   ; -> De DE a la VRAM en HL
	ret			;7096
fondo_presentacion:		; el fondo
	call 00072h		;7097   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2
	ld a,0e2h		;709a
	ld (0f3e0h),a		;709c   ; 0xF3E0: copia del registro 1
	call 00069h		;709f   ; BIOS CLRSPR - Initialises all sprites
	ld a,001h		;70a2
	ld b,001h		;70a4
	ld c,00ah		;70a6
	call colores		;70a8   ; -> A tinta, B fondo, C borde
	call fondo_y_firma		;70ab   ; -> El mismo fondo de la partida
	call enciende_radar		;70ae   ; -> Los ocho dibujos de la antena de la torre, y a girar
	ret			;70b1
fondo_y_firma:		; El mismo fondo de la partida
	ld hl,09bc9h		;70b2
	ld de,00000h		;70b5
	ld bc,01800h		;70b8   ; la tabla de nombres
	call desempaqueta		;70bb   ; -> HL, parejas
	ld hl,09800h		;70be
	ld de,02000h		;70c1   ; la tabla de colores
	ld bc,01800h		;70c4   ; la tabla de nombres
	call desempaqueta		;70c7   ; -> HL, parejas
	ld hl,0e833h		;70ca   ; "BY D.ARON AND B.KOKX", en la fila 23
	ld de,01707h		;70cd   ; fila 23, columna 7
	ld c,0f8h		;70d0   ; blanco sobre rojo
	call texto_en_marco		;70d2   ; -> HL, un texto acabado en $
	ret			;70d5
copia_cuadro:		; De DE a la VRAM en HL: 8 filas de 16 caracteres
	xor a			;70d6
	ld (0e781h),a		;70d7   ; 0xE781: FF: la foto esta en la pagina 0
	ld a,d			;70da   ; por debajo de 0x4000 esta en la pagina 0 del cartucho
	cp 040h		;70db   ; llega a 64
	jr nc,L_70E8		;70dd
	ld a,0ffh		;70df
	ld (0e781h),a		;70e1   ; 0xE781: FF: la foto esta en la pagina 0
	call pon_cartucho		;70e4   ; cambia de ranura
	di			;70e7
L_70E8:
	ld a,008h		;70e8   ; ocho filas
	ld b,a			;70ea
	ex de,hl			;70eb
L_70EC:
	push bc			;70ec
	ld bc,00080h		;70ed   ; 128 bytes
	call ldirvm_di		;70f0   ; -> Igual, y deja las interrupciones cerradas
	add hl,bc			;70f3   ; la fila siguiente del dibujo...
	ex de,hl			;70f4
	add hl,bc			;70f5   ; ...y 256 mas alla en la VRAM
	ld bc,00080h		;70f6
	add hl,bc			;70f9
	ex de,hl			;70fa
	pop bc			;70fb
	djnz L_70EC		;70fc
	ld a,(0e781h)		;70fe   ; 0xE781: FF: la foto esta en la pagina 0
	and a			;7101   ; 0?
	jr z,L_7107		;7102
	call pon_bios		;7104   ; la BIOS, a su sitio
L_7107:
	call marco_cuadro		;7107   ; y el marco
	ret			;710a
texto_en_marco:		; HL, un texto acabado en $; (D, E), fila y columna; C, color
	ld a,(hl)			;710b
	cp 024h		;710c   ; acaba en $
	ret z			;710e
	cp 02eh		;710f   ; el punto es la letra 0 de 0xD902: un hueco del color de la tinta
	jr z,L_7135		;7111
	sub 030h		;7113   ; de ASCII al numero de letra
	cp 00ah		;7115   ; es menor que 10
	jr c,L_711B		;7117
	sub 007h		;7119
L_711B:
	push af			;711b
	ld a,(0fcafh)		;711c   ; en SCREEN 1, dos mas alla
	cp 002h		;711f   ; es distinto de 2
	jr nz,L_7128		;7121
	pop af			;7123
	add a,002h		;7124
	jr L_7129		;7126
L_7128:
	pop af			;7128
L_7129:
	push hl			;7129
	ld hl,0d902h		;712a   ; 0xD902: las letras, con el hueco delante
	call letra		;712d   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;7130
	inc e			;7131
	inc hl			;7132
	jr texto_en_marco		;7133
L_7135:
	xor a			;7135
	jr L_7129		;7136
colorea_cuadro:		; Todo el cuadro del color A
	push bc			;7138
	ld b,008h		;7139
	ld hl,02e48h		;713b   ; desde 0x2E48 de la VRAM
L_713E:
	push bc			;713e
	ld bc,00080h		;713f   ; 128 bytes
	call filvrm		;7142   ; -> Llena de A BC bytes desde HL
	add hl,bc			;7145
	add hl,bc			;7146
	pop bc			;7147
	djnz L_713E		;7148
	pop bc			;714a
	ret			;714b
pantalla_final:		; la pantalla de la presentacion, con los puntos
	call limpia_todo		;714c   ; -> La pantalla de la presentacion, sin nada en marcha
	ld hl,0db97h		;714f   ; 0xDB97: el marcador
	ld de,00202h		;7152   ; fila 2, columna 2
	call marcador		;7155   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	ret			;7158
limpia_todo:		; La pantalla de la presentacion, sin nada en marcha
	call calla		;7159   ; -> Todos los registros a 0 y los tres canales cerrados
	call apaga_radar		;715c   ; sin antena
	call fondo_presentacion		;715f   ; -> el fondo
	xor a			;7162
	ld (0e786h),a		;7163   ; 0xE786: el cuadro
	ld (0ded5h),a		;7166   ; empieza por el rotulo
	ld (0ec1bh),a		;7169   ; 0xEC1B: 1: no hay mar
	ld (0dcb9h),a		;716c   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	ld a,020h		;716f
	ld (0dd6eh),a		;7171   ; el barco del fondo, a 32: las olas se mueven
	ret			;7174

; ----------------------------------------------------------------------
; ===== EL DESPEGUE =====
; El avion se ve por detras y hay que llevar dos cosas: la palanca a izquierda y derecha contra el viento de costado, y hacia abajo para levantar el morro al ritmo de la carrera. 0xE86D es la desviacion (0x64 es el centro), 0xE86E el morro y 0xE86F lo que lleva de carrera.
; ----------------------------------------------------------------------
despegue:		; HL, el sprite del avion en la catapulta
	ld (0e9b0h),sp		;7175   ; para volver de golpe
	pop de			;7179   ; deja HL como estaba
	push de			;717a   ; los registros, a la pila
	push de			;717b
	push de			;717c
	push de			;717d
	inc hl			;717e
	call lee		;717f   ; el color del avion
	ld (0e883h),a		;7182   ; 0xE883: el color
	dec hl			;7185   ; 3 bytes mas atras
	dec hl			;7186
	dec hl			;7187
	call lee		;7188   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld (0e84bh),a		;718b   ; su X
	ld (0e849h),hl		;718e   ; 0xE849: el sprite del avion en la cubierta
	xor a			;7191
	ld (0e848h),a		;7192   ; 0xE848: una de cada 16
	call estado_del_avion		;7195   ; que avion es
	ld a,(hl)			;7198
	and 00fh		;7199   ; de 0 a 15
	ld (0e84ch),a		;719b   ; 0xE84C: su estado
	call motor_a_tope		;719e   ; el motor coge fuerza
	call empieza_despegue		;71a1   ; la pantalla
	call indicadores		;71a4   ; los dos indicadores
bucle_despegue:
	call carrera		;71a7   ; la carrera
	call empuja_viento		;71aa   ; el viento
	call palanca_despegue		;71ad   ; la palanca
	call ruido_al_azar		;71b0   ; ruido
	ld a,(0e848h)		;71b3   ; una de cada 16 vueltas, el resto del juego
	inc a			;71b6
	ld (0e848h),a		;71b7   ; 0xE848: una de cada 16
	and 00fh		;71ba   ; de 0 a 15
	push af			;71bc
	call nz,espera_corta		;71bd   ; -> un respiro
	pop af			;71c0
	jr nz,bucle_despegue		;71c1
	call pinta_reloj		;71c3   ; -> HH
	call gira_viento		;71c6   ; -> la direccion del viento
	call cambia_fuerza		;71c9   ; -> Cuanto mas tarde es, mas a menudo cambia
	jr bucle_despegue		;71cc
espera_corta:		; un respiro
	ld b,030h		;71ce
L_71D0:
	djnz L_71D0		;71d0   ; hasta acabar
	ret			;71d2

; ----------------------------------------------------------------------
; DATOS letrero_vista: ENHANCED VIEW
;   0x71d3..0x71e2  (15 bytes)
DATA_letrero_vista:
	defb 045h,04eh,048h,041h,04eh,043h,045h,044h,05bh,05bh,056h,049h,045h,057h,024h	; 71d3  ENHANCED[[VIEW$

; ======================================================================
; CODIGO 0x71e2..0x84f4  (4882 bytes)
; ======================================================================


pinta_vista:		; El rotulo y la pista en perspectiva
	ld hl,071d3h		;71e2
	ld c,071h		;71e5   ; azul claro sobre negro
	ld de,00e0ah		;71e7   ; fila 14, columna 10
L_71EA:
	ld a,(hl)			;71ea   ; de ASCII a la fuente de 0xD912
	sub 037h		;71eb
	push hl			;71ed
	ld hl,0d912h		;71ee   ; 0xD912: las letras
	call letra		;71f1   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop hl			;71f4
	inc de			;71f5
	inc hl			;71f6
	ld a,(hl)			;71f7
	cp 024h		;71f8   ; es distinto de 36
	jr nz,L_71EA		;71fa
	ld e,000h		;71fc   ; ocho lineas a un lado...
	ld b,008h		;71fe
	call abanico		;7200   ; -> Cuatro rectas que se van abriendo
	ld e,001h		;7203   ; ...y siete al otro
	ld b,007h		;7205
abanico:		; Cuatro rectas que se van abriendo
	push bc			;7207   ; los registros, a la pila
	push de			;7208
	push hl			;7209
	push ix		;720a   ; el reloj, entre recta y recta
	call pinta_reloj		;720c   ; -> HH
	pop ix		;720f   ; lo que se guardo
	pop hl			;7211
	ld hl,0e84dh		;7212   ; los cuatro extremos del principio
	ld de,0e85dh		;7215   ; 0xE85D: las que se van abriendo
	ld bc,00010h		;7218
	ldir		;721b   ; copia
	pop de			;721d   ; lo que se guardo
	pop bc			;721e
L_721F:
	push bc			;721f
	call cuatro_rectas		;7220   ; -> las pinta
	ld ix,0e85dh		;7223   ; las separa
	dec (ix+003h)		;7227
	inc (ix+007h)		;722a
	dec (ix+00bh)		;722d
	inc (ix+00fh)		;7230
	pop bc			;7233
	djnz L_721F		;7234   ; hasta acabar
	ret			;7236
cuatro_rectas:		; las pinta
	ld ix,0e85dh		;7237   ; 0xE85D: las que se van abriendo
	ld d,004h		;723b
L_723D:
	ld c,(ix+000h)		;723d   ; X e Y de una punta
	ld b,(ix+001h)		;7240
	ld l,(ix+002h)		;7243   ; y las de la otra
	ld h,(ix+003h)		;7246
	call recta		;7249   ; -> De
	inc ix		;724c   ; la recta siguiente
	inc ix		;724e
	inc ix		;7250
	inc ix		;7252
	dec d			;7254
	ld a,d			;7255
	and a			;7256
	jr nz,L_723D		;7257
	ret			;7259
marco_cuadro:		; Los bordes redondeados del cuadro del centro
	call guarda_todo		;725a   ; -> que los registros, salvo A, vuelvan como estaban
	ld hl,02d4dh		;725d
	ld b,010h		;7260
L_7262:
	push bc			;7262
	ld b,000h		;7263
	ld a,0ffh		;7265   ; el valor que va a la VRAM: 255
	call wrtvrm		;7267   ; -> A en HL
	inc hl			;726a
	ld a,011h		;726b   ; el valor que va a la VRAM: 17
	call wrtvrm		;726d   ; -> A en HL
	inc hl			;7270
	call wrtvrm		;7271   ; -> A en HL
	ld bc,00006h		;7274
	add hl,bc			;7277
	pop bc			;7278
	djnz L_7262		;7279
	ld hl,0354dh		;727b
	ld b,010h		;727e
L_7280:
	push bc			;7280
	ld a,011h		;7281   ; el valor que va a la VRAM: 17
	call wrtvrm		;7283   ; -> A en HL
	inc hl			;7286
	call wrtvrm		;7287   ; -> A en HL
	inc hl			;728a
	ld a,0ffh		;728b   ; el valor que va a la VRAM: 255
	call wrtvrm		;728d   ; -> A en HL
	ld bc,00006h		;7290
	add hl,bc			;7293
	pop bc			;7294
	djnz L_7280		;7295   ; hasta acabar
	ret			;7297
cuadro_azul:		; El cuadro vacio, azul oscuro
	ld a,014h		;7298
	jr L_72A2		;729a
cuadro_verde:		; El cuadro vacio, verde: el radar
	ld a,01ch		;729c
	jr L_72A2		;729e
cuadro_blanco:		; Vacio y en blanco
	ld a,0f1h		;72a0
L_72A2:
	ld c,a			;72a2   ; filas 14 a 21
	ld d,00eh		;72a3
L_72A5:
	push bc			;72a5   ; el borde izquierdo
	ld e,009h		;72a6
	ld a,c			;72a8
	and 00fh		;72a9   ; de 0 a 15
	or 010h		;72ab
	ld c,a			;72ad
	xor a			;72ae   ; el caracter 0
	ld hl,0e870h		;72af   ; 0xE870: el borde izquierdo
	call letra		;72b2   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop bc			;72b5   ; columnas 10 a 23
	inc e			;72b6
L_72B7:
	ld a,024h		;72b7   ; el caracter vacio
	ld hl,0d912h		;72b9   ; 0xD912: las letras
	call letra		;72bc   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	inc e			;72bf
	ld a,e			;72c0
	cp 018h		;72c1   ; es distinto de 24
	jr nz,L_72B7		;72c3
	push bc			;72c5   ; y el derecho
	ld a,c			;72c6
	and 00fh		;72c7   ; de 0 a 15
	or 010h		;72c9
	ld c,a			;72cb
	xor a			;72cc   ; el caracter 0
	ld hl,0e878h		;72cd   ; 0xE878: el borde derecho
	call letra		;72d0   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop bc			;72d3
	inc d			;72d4
	ld a,d			;72d5
	cp 016h		;72d6   ; es distinto de 22
	jr nz,L_72A5		;72d8
	call marco_cuadro		;72da   ; los bordes
	ld hl,01b00h		;72dd   ; los sprites que caian dentro, fuera
	ld de,00004h		;72e0
	ld b,020h		;72e3
	ld a,084h		;72e5
	sub 01dh		;72e7
	ld c,a			;72e9
L_72EA:
	call lee		;72ea   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp c			;72ed
	jr c,L_72F5		;72ee
	ld a,0d2h		;72f0   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;72f2   ; -> WRTVRM
L_72F5:
	add hl,de			;72f5
	djnz L_72EA		;72f6   ; hasta acabar
	ret			;72f8
empieza_despegue:
	call guarda_sprites		;72f9   ; los sprites, guardados
	call cuadro_blanco		;72fc   ; -> Vacio y en blanco
	call pinta_vista		;72ff   ; -> El rotulo y la pista en perspectiva
	ld hl,0e880h		;7302   ; el avion visto por detras: sprites 5, 6 y 7
	ld b,003h		;7305
	ld a,006h		;7307   ; el sprite 6
L_7309:
	call sprite_a_vram		;7309   ; -> Al reves
	djnz L_7309		;730c
	xor a			;730e   ; sin desviacion, sin morro y sin carrera
	ld (0e88ch),a		;730f   ; 0xE88C: a cero, y nadie lo lee
	xor a			;7312
	ld (0e86eh),a		;7313   ; 0xE86E: el morro
	ld (0e86fh),a		;7316   ; 0xE86F: la carrera
	ld a,060h		;7319
	ld (0e86dh),a		;731b   ; 0xE86D: la desviacion
	ld hl,0ffffh		;731e
	ld (0e88dh),hl		;7321   ; 0xE88D: la espera de la carrera
	ld (0e9b4h),hl		;7324   ; 0xE9B4: la espera de la palanca
	ret			;7327
carrera:
	ld hl,(0e88dh)		;7328   ; a cada paso, menos espera: acelera
	inc hl			;732b
	ld (0e88dh),hl		;732c   ; 0xE88D: la espera de la carrera
	ld a,h			;732f   ; queda algo?
	or l			;7330
	ret nz			;7331
	ld a,(0e86fh)		;7332   ; 0xE86F: la carrera
	srl a		;7335   ; entre 4
	srl a		;7337
	ld l,a			;7339
	ld h,000h		;733a
	ld de,0ffc0h		;733c
	add hl,de			;733f
	ld (0e88dh),hl		;7340   ; 0xE88D: la espera de la carrera
	call resto_de_cifras		;7343   ; -> Prepara la fila, el color y el numero para unas cifras que nadie pinta
	call mira_desvio		;7346   ; comprueba si se ha estrellado
	call pinta_avion_de_atras		;7349   ; -> el avion, en su sitio y con sus avisos
	call indicadores		;734c   ; -> Dos columnas que se pintan con el color de cada linea
	ld hl,0e86fh		;734f   ; un paso mas; al pasar de 255, en el aire
	inc (hl)			;7352
	jp z,despega		;7353
	ld a,(hl)			;7356   ; uno de cada ocho
	ld e,a			;7357
	and 007h		;7358   ; de 0 a 7
	jr nz,L_7378		;735a
	ld hl,(0e849h)		;735c   ; se ve tambien arriba, en la cubierta
	ld a,(0e86dh)		;735f   ; si va torcido, arriba se nota
	sub 060h		;7362
	sra a		;7364
	sra a		;7366
	ld b,a			;7368
	ld a,(0e84bh)		;7369   ; 0xE84B: su X
	add a,b			;736c
	call escribe		;736d   ; -> WRTVRM
	inc hl			;7370   ; un pixel a la derecha
	call lee		;7371   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	inc a			;7374
	call escribe		;7375   ; -> WRTVRM
L_7378:
	ld a,e			;7378   ; uno de cada 32: el avion se ve mas pequenio
	and 01fh		;7379   ; de 0 a 31
	cp 001h		;737b   ; es igual a 1
	call z,encoge_avion		;737d   ; -> el tamanio que toca
	ret			;7380
pon_psg:		; Los 14 registros desde HL
	call guarda_todo		;7381   ; -> que los registros, salvo A, vuelvan como estaban
	xor a			;7384   ; registro 0: tono de A, byte bajo
	ld b,00eh		;7385
L_7387:
	ld e,(hl)			;7387
	call 00093h		;7388   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;738b
	inc a			;738c
	djnz L_7387		;738d   ; hasta acabar
	ret			;738f
sonido_catapulta:		; el silbido de la catapulta
	call guarda_todo		;7390   ; -> que los registros, salvo A, vuelvan como estaban
	ld hl,0e9a2h		;7393   ; 0xE9A2: el sonido de la catapulta
	call pon_psg		;7396   ; -> Los 14 registros desde HL
	ld a,060h		;7399   ; y 96 pasos para subir el tono
	ld hl,00200h		;739b
	ld (0e98fh),a		;739e   ; 0xE98F: los pasos que quedan
	ld (0e990h),hl		;73a1   ; 0xE990: la espera entre pasos
	ld hl,00000h		;73a4
	ld (0e992h),hl		;73a7   ; 0xE992: la cuenta del vuelo
	ret			;73aa
sube_tono:		; Un paso
	call guarda_todo		;73ab   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0e98fh)		;73ae   ; 0xE98F: los pasos que quedan
	ld c,a			;73b1
	ld hl,(0e990h)		;73b2   ; 0xE990: la espera entre pasos
	ld a,c			;73b5   ; los tres canales, algo separados
	add a,03eh		;73b6
	ld e,a			;73b8
	ld a,000h		;73b9   ; registro 0: tono de A, byte bajo
	call 00093h		;73bb   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;73be
	add a,e			;73c0
	ld e,a			;73c1
	ld a,002h		;73c2   ; registro 2: tono de B
	call 00093h		;73c4   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,0fbh		;73c7
	add a,e			;73c9
	ld e,a			;73ca
	ld a,004h		;73cb   ; registro 4: tono de C
	call 00093h		;73cd   ; BIOS WRTPSG - Writes data to PSG-register
pausa_de_tono:		; la espera, sin parar el juego
	call gasta_tiempo		;73d0   ; -> HL vueltas
	ld de,00018h		;73d3
	add hl,de			;73d6
	dec c			;73d7
	ld a,c			;73d8
	ld (0e98fh),a		;73d9   ; 0xE98F: los pasos que quedan
	ld (0e990h),hl		;73dc   ; 0xE990: la espera entre pasos
	ret			;73df
motor_a_tope:
	call sube_tono		;73e0   ; -> Un paso
	ld a,(0e98fh)		;73e3   ; 0xE98F: los pasos que quedan
	and a			;73e6   ; 0?
	jr nz,motor_a_tope		;73e7
	ld e,00eh		;73e9   ; envolvente en los canales A y C
	ld a,008h		;73eb   ; registro 8: volumen de A
	call 00093h		;73ed   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;73f0   ; registro 10: volumen de C
	call 00093h		;73f2   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,090h		;73f5   ; el valor: 0x90
	ld a,007h		;73f7   ; registro 7: mezclador
	call 00093h		;73f9   ; BIOS WRTPSG - Writes data to PSG-register | ruido en el canal B
	ld hl,0003eh		;73fc
	ld (0e9bbh),hl		;73ff   ; 0xE9BB: el tono del motor
	ld a,001h		;7402
	ld (0e9bdh),a		;7404   ; 0xE9BD: la cuenta del tono
	ret			;7407
motor_de_aterrizaje:		; el motor
	call sonido_catapulta		;7408   ; -> el silbido de la catapulta
	ld e,00eh		;740b   ; el valor: 0x0E
	ld a,008h		;740d   ; registro 8: volumen de A
	call 00093h		;740f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;7412   ; registro 10: volumen de C
	call 00093h		;7414   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,090h		;7417   ; el valor: 0x90
	ld a,007h		;7419   ; registro 7: mezclador
	call 00093h		;741b   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,00060h		;741e
	ld (0e9bbh),hl		;7421   ; 0xE9BB: el tono del motor
	ld a,001h		;7424
	ld (0e9bdh),a		;7426   ; 0xE9BD: la cuenta del tono
	ret			;7429
ruido_frenada:
	ld hl,0e994h		;742a   ; 0xE994: el sonido de la frenada
	call pon_psg		;742d   ; -> Los 14 registros desde HL
	ret			;7430
ruido_al_azar:		; El registro 6, entre 16 y 31
	ld a,r		;7431   ; al azar: el registro de refresco
	and 01fh		;7433   ; de 0 a 31
	or 010h		;7435
	ld e,a			;7437
	ld a,006h		;7438   ; registro 6: periodo del ruido
	call 00093h		;743a   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;743d
tono_arriba:		; el motor, mas agudo
	ld hl,(0e9bbh)		;743e   ; 0xE9BB: el tono del motor
	dec hl			;7441
	jp pon_tono		;7442
tono_abajo:		; el motor, mas grave
	ld hl,(0e9bbh)		;7445   ; 0xE9BB: el tono del motor
	inc hl			;7448
	jp pon_tono		;7449
motor_se_va:		; El ultimo rugido, con envolvente
	push af			;744c   ; lo guarda para luego
	push de			;744d
	ld hl,(0e9bbh)		;744e   ; 0xE9BB: el tono del motor
	ld de,00014h		;7451
	add hl,de			;7454
	call pon_tono		;7455   ; -> HL en los tres canales, algo desafinados
	ld e,010h		;7458   ; el valor: 0x10
	ld a,00ah		;745a   ; registro 10: volumen de C
	call 00093h		;745c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;745f   ; registro 8: volumen de A
	call 00093h		;7461   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;7464   ; registro 9: volumen de B
	call 00093h		;7466   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,0ffh		;7469   ; el valor: 0xFF
	ld a,00ch		;746b   ; registro 12: periodo de la envolvente, byte alto
	call 00093h		;746d   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,009h		;7470   ; el valor: 0x09
	ld a,00dh		;7472   ; registro 13: forma de la envolvente
	call 00093h		;7474   ; BIOS WRTPSG - Writes data to PSG-register
	ld de,00000h		;7477
L_747A:
	dec de			;747a   ; dieciseis mil vueltas... y otras cuantas
	ld a,d			;747b   ; queda algo?
	or e			;747c
	jr nz,L_747A		;747d
	pop de			;747f   ; lo que se guardo
	pop af			;7480
	ret			;7481
gasta_tiempo:		; HL vueltas; cada 320 mueve los aviones
	push hl			;7482   ; los registros, a la pila
	push de			;7483
	push bc			;7484
	push af			;7485
	xor a			;7486
L_7487:
	dec hl			;7487
	push hl			;7488
	ld hl,(0e992h)		;7489   ; 0xE992: la cuenta del vuelo
	inc hl			;748c
	ld (0e992h),hl		;748d   ; 0xE992: la cuenta del vuelo
	ld de,00140h		;7490
	and a			;7493   ; sin acarreo, para restar
	sbc hl,de		;7494
	jr nz,L_74AE		;7496
	ld (0e992h),hl		;7498   ; 0xE992: la cuenta del vuelo
	call estado_del_avion		;749b   ; -> HL, el estado del avion a remolque
	res 4,(hl)		;749e   ; el que esta en la catapulta no se toca mientras tanto
	call vuelan		;74a0   ; los demas aviones siguen volando
	call misiles_enemigos		;74a3   ; -> los misiles contra el barco
	call estado_del_avion		;74a6   ; -> HL, el estado del avion a remolque
	set 4,(hl)		;74a9   ; a remolque
	call pinta_reloj		;74ab   ; -> HH
L_74AE:
	pop hl			;74ae   ; una vuelta menos
	ld a,h			;74af   ; queda algo?
	or l			;74b0
	jr nz,L_7487		;74b1
	pop af			;74b3   ; y de vuelta
	pop bc			;74b4
	pop de			;74b5
	pop hl			;74b6
	ret			;74b7
despega:		; Lo ha conseguido
	pop af			;74b8
	call motor_se_va		;74b9   ; -> El ultimo rugido, con envolvente
	call estado_del_avion		;74bc   ; -> HL, el estado del avion a remolque
	push hl			;74bf   ; su columna
	pop ix		;74c0
	ld a,(ix+000h)		;74c2   ; el estado del avion
	ld c,a			;74c5
	and 00fh		;74c6   ; de 0 a 15
	set 5,a		;74c8   ; en el aire (bit 5)
	ld (ix+000h),a		;74ca   ; el estado del avion
	call pon_en_el_aire		;74cd   ; sale desde el barco
	ld (ix+01eh),0ffh		;74d0   ; el deposito, lleno
	ld (ix+028h),0ffh		;74d4   ; su combustible
	ld hl,0db9ch		;74d8   ; 100 puntos
	inc (hl)			;74db
	jr acaba_despegue		;74dc
se_estrella:		; Se estrella al despegar: el avion y 3 puntos de danio
	ld hl,(0e849h)		;74de   ; 0xE849: el sprite del avion en la cubierta
	push de			;74e1
	ld de,01b00h		;74e2   ; el sprite 0: la Y
	and a			;74e5   ; sin acarreo, para restar
	sbc hl,de		;74e6
	ld a,l			;74e8
	srl a		;74e9   ; entre 4
	srl a		;74eb
	ld c,a			;74ed
	ld b,006h		;74ee
	call explota_en_cubierta		;74f0   ; -> Igual, para el despegue que acaba mal
	pop de			;74f3
acaba_despegue:
	ld hl,(0e849h)		;74f4   ; 0xE849: el sprite del avion en la cubierta
	push hl			;74f7
	ld a,(0e84ch)		;74f8   ; la plaza de su sprite, libre
	and 00fh		;74fb   ; de 0 a 15
	srl a		;74fd   ; entre 4
	srl a		;74ff
	ld c,a			;7501
	ld b,000h		;7502
	ld hl,0db94h		;7504   ; 0xDB94: los tres sprites de cubierta
	add hl,bc			;7507
	xor a			;7508
	ld (hl),a			;7509
	ld (0dcb5h),a		;750a   ; 0xDCB5: el avion a remolque
	call cuadro_verde		;750d   ; repone los sprites
	call repone_sprites		;7510   ; -> Al reves
	pop hl			;7513   ; el avion ya no esta en la cubierta
	ld a,0d2h		;7514   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;7516   ; -> WRTVRM
	call nada		;7519   ; -> Un ret
	ld sp,(0e9b0h)		;751c   ; y vuelve de golpe a 0x4FD6
	ret			;7520
pon_en_el_aire:		; El avion IX, a un paso del barco y con su rumbo
	ld hl,0de56h		;7521   ; los 16 pasos del barco
	ld d,000h		;7524
	ld a,(0dd6dh)		;7526   ; 0xDD6D: el rumbo del barco
	srl a		;7529   ; entre 8
	srl a		;752b
	srl a		;752d
	and 0feh		;752f   ; fuera los 1 bits de abajo
	ld e,a			;7531
	push de			;7532
	add a,008h		;7533
	and 01fh		;7535   ; de 0 a 31
	ld e,a			;7537
	add hl,de			;7538
	ld h,(hl)			;7539
	ld l,000h		;753a   ; X
	ld de,(0dd65h)		;753c   ; 0xDD65: la X del barco
	add hl,de			;7540
	ld (ix+032h),l		;7541   ; su X, el byte bajo
	ld (ix+03ch),h		;7544   ; su X, el byte alto
	ld hl,0de56h		;7547   ; 0xDE56: los pasos del barco
	pop de			;754a
	add hl,de			;754b
	ld h,(hl)			;754c
	ld l,000h		;754d
	ld de,(0dd67h)		;754f   ; Y
	add hl,de			;7553
	ld (ix+046h),l		;7554   ; su Y, el byte bajo
	ld (ix+050h),h		;7557   ; su Y, el byte alto
	ld (ix+05ah),0ffh		;755a   ; se mueve ya
	ld (ix+064h),001h		;755e   ; acaba de salir: aun no puede aterrizar
	ld (ix+078h),000h		;7562   ; sin acelerador
	ld (ix-00ah),000h		;7566   ; ya avisado del borde
	ld a,(0dd6dh)		;756a   ; y con el rumbo del barco
	ld (ix+014h),a		;756d   ; su rumbo
	ret			;7570
resto_de_cifras:		; Prepara la fila, el color y el numero para unas cifras que nadie pinta: acaba en un ret
	ld a,(0e86fh)		;7571   ; 0xE86F: la carrera
	sub 030h		;7574
	jr nc,L_7579		;7576
	xor a			;7578
L_7579:
	srl a		;7579   ; entre 2
	ld de,00f1ch		;757b
	ld c,071h		;757e
	ld de,0111ch		;7580
	ld c,081h		;7583
	ld a,(0e86eh)		;7585   ; 0xE86E: el morro
	ret			;7588
palanca_despegue:
	ld hl,(0e9b4h)		;7589   ; una de cada 32 vueltas
	inc hl			;758c
	ld (0e9b4h),hl		;758d   ; 0xE9B4: la espera de la palanca
	ld a,h			;7590   ; queda algo?
	or l			;7591
	ret nz			;7592
	ld hl,0ffe0h		;7593
	ld (0e9b4h),hl		;7596   ; 0xE9B4: la espera de la palanca
	ld a,(0e86dh)		;7599   ; 0xE86D: la desviacion
	ld e,a			;759c
	ld a,(0e86eh)		;759d   ; 0xE86E: el morro
	ld d,a			;75a0   ; como estaban
	push de			;75a1
	ld a,001h		;75a2   ; el del jugador
	call direccion		;75a4   ; -> A <> 0
	bit 0,a		;75a7   ; izquierda
	push af			;75a9
	call nz,a_la_izquierda		;75aa   ; -> menos desviacion
	pop af			;75ad   ; derecha
	push af			;75ae
	bit 1,a		;75af
	call nz,a_la_derecha		;75b1   ; -> Hasta 224
	pop af			;75b4   ; arriba: baja el morro
	push af			;75b5
	bit 2,a		;75b6
	call nz,morro_abajo		;75b8   ; -> el morro baja
	pop af			;75bb   ; abajo: lo sube
	bit 3,a		;75bc
	call nz,morro_arriba		;75be   ; -> el morro sube
	pop de			;75c1   ; algo ha cambiado?
	ld a,(0e86eh)		;75c2   ; 0xE86E: el morro
	sub d			;75c5
	jr nz,pinta_avion_de_atras		;75c6
	ld a,(0e86dh)		;75c8   ; 0xE86D: la desviacion
	sub e			;75cb
	ret z			;75cc
	jr pinta_avion_de_atras		;75cd
a_la_izquierda:		; menos desviacion
	ld a,(0e86dh)		;75cf   ; 0xE86D: la desviacion
	and a			;75d2   ; 0?
	ret z			;75d3
	dec a			;75d4
	ld (0e86dh),a		;75d5   ; 0xE86D: la desviacion
	ret			;75d8
a_la_derecha:		; Hasta 224
	ld a,(0e86dh)		;75d9   ; 0xE86D: la desviacion
	inc a			;75dc
	cp 0e0h		;75dd   ; llega a 224
	ret nc			;75df
	ld (0e86dh),a		;75e0   ; 0xE86D: la desviacion
	ret			;75e3
morro_arriba:		; el morro sube
	ld a,(0e86fh)		;75e4   ; no antes de 32 de carrera
	cp 020h		;75e7   ; es menor que 32
	ret c			;75e9
	ld a,(0e86eh)		;75ea   ; 0xE86E: el morro
	inc a			;75ed
	ret z			;75ee
	ld (0e86eh),a		;75ef   ; 0xE86E: el morro
	call indicadores		;75f2   ; -> Dos columnas que se pintan con el color de cada linea
	ld a,(0e9bdh)		;75f5   ; y el motor cambia de tono
	dec a			;75f8
	ld (0e9bdh),a		;75f9   ; 0xE9BD: la cuenta del tono
	push hl			;75fc
	call z,tono_arriba		;75fd   ; -> el motor, mas agudo
	pop hl			;7600
	ret			;7601
morro_abajo:		; el morro baja
	ld a,(0e86eh)		;7602   ; 0xE86E: el morro
	and a			;7605   ; 0?
	ret z			;7606
	dec a			;7607
	ret z			;7608
	ld (0e86eh),a		;7609   ; 0xE86E: el morro
	call indicadores		;760c   ; -> Dos columnas que se pintan con el color de cada linea
	ld a,(0e9bdh)		;760f   ; 0xE9BD: la cuenta del tono
	dec a			;7612
	ld (0e9bdh),a		;7613   ; 0xE9BD: la cuenta del tono
	push hl			;7616
	call z,tono_abajo		;7617   ; -> el motor, mas grave
	pop hl			;761a
	ret			;761b
pinta_avion_de_atras:		; el avion, en su sitio y con sus avisos
	ld a,(0e86dh)		;761c   ; la mitad de la desviacion, mas 80
	srl a		;761f   ; entre 2
	add a,050h		;7621
	ld hl,01b19h		;7623
	ld de,00004h		;7626
	call escribe		;7629   ; -> WRTVRM
	ld a,(0e86fh)		;762c   ; se va alejando: sube un pixel cada ocho pasos
	srl a		;762f   ; entre 8
	srl a		;7631
	srl a		;7633
	ld b,a			;7635
	ld a,08fh		;7636   ; el valor que va a la VRAM: 143
	sub b			;7638
	dec hl			;7639
	call escribe		;763a   ; -> WRTVRM
	add hl,de			;763d   ; los tres sprites, a la misma altura
	call escribe		;763e   ; -> WRTVRM
	add hl,de			;7641
	call escribe		;7642   ; -> WRTVRM
mira_desvio:		; Los dos avisos, y si pasa de 24, al suelo
	ld b,0a4h		;7645   ; A4 y AC: las rayas
	ld c,0ach		;7647
	ld a,(0e86dh)		;7649   ; cuanto se aparta de 0x64
	sub 064h		;764c
	jr z,L_7664		;764e
	jr nc,L_7656		;7650   ; a que lado
	neg		;7652   ; sin signo
	ld b,0a8h		;7654
L_7656:
	cp 008h		;7656   ; menos de 8: bien
	push af			;7658
	cp 018h		;7659   ; es menor que 24
	jr c,L_7661		;765b   ; 24 o mas
	pop af			;765d
	jp cae		;765e   ; se estrella
L_7661:
	pop af			;7661
	jr nc,L_7666		;7662
L_7664:
	ld b,0a0h		;7664   ; A0: centrado
L_7666:
	ld a,(0e86fh)		;7666   ; EL MORRO: cuenta desde 32 de carrera
	cp 020h		;7669   ; es menor que 32
	jr c,L_769B		;766b
	sub 030h		;766d   ; hasta 48, basta con 8
	jr nc,L_767C		;766f
	ld a,(0e86eh)		;7671   ; 0xE86E: el morro
	cp 008h		;7674   ; es menor que 8
	jr c,L_769B		;7676
	ld c,0b0h		;7678
	jr L_769B		;767a
L_767C:
	srl a		;767c   ; despues, la mitad de lo que pasa de 48
	ld e,a			;767e
	ld a,(0e86eh)		;767f   ; por debajo o por encima
	sub e			;7682
	ld c,0b0h		;7683
	jr nc,L_768B		;7685
	ld c,0b4h		;7687   ; por encima: el aviso contrario
	neg		;7689
L_768B:
	cp 008h		;768b   ; menos de 8: bien
	push af			;768d
	cp 018h		;768e   ; es menor que 24
	jr c,L_7696		;7690   ; 24 o mas
	pop af			;7692
	jp cae		;7693   ; se estrella
L_7696:
	pop af			;7696
	jr nc,L_769B		;7697
	ld c,0ach		;7699
L_769B:
	ld a,b			;769b   ; el aviso de lado
	ld hl,01b1eh		;769c
	call escribe		;769f   ; -> WRTVRM
	ld a,c			;76a2   ; y el de altura
	ld hl,01b22h		;76a3
	call escribe		;76a6   ; -> WRTVRM
	ret			;76a9
encoge_avion:		; el tamanio que toca
	ld a,(0e86fh)		;76aa   ; 0xE86F: la carrera
dibujo_de_atras:		; 32 bytes por tamanio, ocho tamanios en 0xE88F
	and 0e0h		;76ad   ; 32 bytes por dibujo
	ld h,000h		;76af
	ld l,a			;76b1
	ld de,0e88fh		;76b2   ; 0xE88F: los ocho tamanios
	add hl,de			;76b5
	ld de,03de0h		;76b6   ; los patrones BC a BF
	ld bc,00020h		;76b9   ; 32 bytes
	call ldirvm		;76bc   ; -> BC bytes de
	ret			;76bf
estado_del_avion:		; HL, el estado del avion a remolque (0xDCB5)
	ld a,(0dcb5h)		;76c0   ; 0xDCB5: el avion a remolque
	dec a			;76c3
	ld e,a			;76c4   ; de 1-10 a 0-9
	ld d,000h		;76c5
	ld hl,0dcc4h		;76c7   ; 0xDCC4: los estados de los diez aviones
	add hl,de			;76ca
	ret			;76cb
sprite_del_avion:		; HL, su sprite en la VRAM
	call estado_del_avion		;76cc   ; -> HL, el estado del avion a remolque
	ld a,(hl)			;76cf   ; los bits 2 y 3: cuatro bytes por sprite
	and 00ch		;76d0   ; bits 2 y 3: el sprite
	ld e,a			;76d2
	ld d,000h		;76d3
	ld hl,01b08h		;76d5   ; el sprite 2, el primero de cubierta
	add hl,de			;76d8
	ret			;76d9
indicadores:		; Dos columnas que se pintan con el color de cada linea: a la izquierda, el morro que lleva; a la derecha, el que hace falta
	ld hl,03360h		;76da
	ld a,(0e86eh)		;76dd   ; 32 lineas: una por cada 8
	srl a		;76e0   ; entre 8
	srl a		;76e2   ; el morro, entre 8
	srl a		;76e4
	ld b,a			;76e6
	ld a,020h		;76e7
	sub b			;76e9
	ld e,a			;76ea
	ld d,000h		;76eb
	ld a,(0e86fh)		;76ed   ; la carrera, desde 32, entre 16
	sub 020h		;76f0
	jr c,L_7701		;76f2
	srl a		;76f4   ; la carrera, entre 16
	srl a		;76f6
	srl a		;76f8
	srl a		;76fa
	ld b,a			;76fc
	ld a,020h		;76fd
	sub b			;76ff
	ld d,a			;7700
L_7701:
	ld a,046h		;7701   ; azul y rojo oscuros
	ld (0e9b6h),a		;7703   ; 0xE9B6: el color de los indicadores
	ld b,020h		;7706
L_7708:
	ld a,(0e9b6h)		;7708   ; esa linea
	call escribe		;770b   ; -> WRTVRM
	ld a,h			;770e   ; la otra columna
	push hl			;770f
	sub 020h		;7710
	ld h,a			;7712   ; su color, no su dibujo: 0x2000 mas alla...
	ld a,00fh		;7713   ; el valor que va a la VRAM: 15
	call escribe		;7715   ; ...y el dibujo, medio byte
	pop hl			;7718   ; de abajo arriba
	dec hl			;7719
	ld a,l			;771a
	and 007h		;771b   ; de 0 a 7
	cp 007h		;771d   ; es distinto de 7
	jr nz,L_7729		;771f
	push de			;7721   ; salta a la fila de caracteres de encima
	ld de,000f8h		;7722
	and a			;7725   ; sin acarreo, para restar
	sbc hl,de		;7726
	pop de			;7728
L_7729:
	ld a,b			;7729   ; el de la derecha
	cp d			;772a
	ld c,000h		;772b
	jr nc,L_7739		;772d
	ld a,(0e9b6h)		;772f   ; 0xE9B6: el color de los indicadores
	and 0f0h		;7732   ; fuera los 4 bits de abajo
	or 00bh		;7734
	ld (0e9b6h),a		;7736   ; 0xE9B6: el color de los indicadores
L_7739:
	ld a,b			;7739   ; y el de la izquierda
	cp e			;773a
	jr nc,L_7747		;773b
	ld a,(0e9b6h)		;773d   ; 0xE9B6: el color de los indicadores
	and 00fh		;7740   ; de 0 a 15
	or 0f0h		;7742
	ld (0e9b6h),a		;7744   ; 0xE9B6: el color de los indicadores
L_7747:
	djnz L_7708		;7747   ; hasta acabar
	ret			;7749
empuja_viento:		; El viento de costado aparta el avion
	ld hl,(0e9b7h)		;774a   ; cuanto mas viento de frente, menos espera
	dec hl			;774d   ; espera
	ld (0e9b7h),hl		;774e   ; 0xE9B7: la espera del viento
	ld a,h			;7751   ; queda algo?
	or l			;7752
	ret nz			;7753
	ld a,(0de42h)		;7754   ; 0xDE42: el viento de frente
	sub 01ah		;7757
	jr nc,L_775F		;7759
	neg		;775b   ; sin signo
	add a,a			;775d   ; por 4
	add a,a			;775e
L_775F:
	ld l,a			;775f
	ld a,069h		;7760
	sub l			;7762
	ld l,a			;7763
	ld h,000h		;7764
	add hl,hl			;7766   ; por 8
	add hl,hl			;7767
	add hl,hl			;7768
	inc hl			;7769
	ld (0e9b7h),hl		;776a   ; 0xE9B7: la espera del viento
	ld a,(0de3fh)		;776d   ; la fuerza, entre 32
	srl a		;7770   ; entre 32
	srl a		;7772
	srl a		;7774
	srl a		;7776
	srl a		;7778
	ld b,a			;777a
	ld a,(0de3eh)		;777b   ; de que lado sopla
	bit 7,a		;777e
	jr nz,L_7790		;7780
	ld a,(0e86dh)		;7782   ; a la derecha
	add a,b			;7785
	cp 0e0h		;7786   ; llega a 224
	ret nc			;7788
	ld (0e86dh),a		;7789   ; 0xE86D: la desviacion
	call pinta_avion_de_atras		;778c   ; -> el avion, en su sitio y con sus avisos
	ret			;778f
L_7790:
	ld a,(0e86dh)		;7790   ; a la izquierda
	sub b			;7793
	ret c			;7794
	ld (0e86dh),a		;7795   ; 0xE86D: la desviacion
	call pinta_avion_de_atras		;7798   ; -> el avion, en su sitio y con sus avisos
	ret			;779b
cae:		; Se ha torcido demasiado: cae al mar o al suelo
	pop af			;779c
	push de			;779d
	ld e,0b0h		;779e   ; solo ruido
	ld a,007h		;77a0   ; registro 7: mezclador
	call 00093h		;77a2   ; BIOS WRTPSG - Writes data to PSG-register
	ld de,0003eh		;77a5   ; el motor, a tope
	ld (0e9bbh),de		;77a8   ; 0xE9BB: el tono del motor
	ld de,00000h		;77ac
	ld (0e9bdh),de		;77af   ; 0xE9BD: la cuenta del tono
	ld e,010h		;77b3   ; el valor: 0x10
	ld a,008h		;77b5   ; registro 8: volumen de A
	call 00093h		;77b7   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;77ba   ; volumen con envolvente
	call 00093h		;77bb   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;77be
	call 00093h		;77bf   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;77c2
	ld e,0ffh		;77c3   ; el valor: 0xFF
	call 00093h		;77c5   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;77c8
	call 00093h		;77c9   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,009h		;77cc   ; el valor: 0x09
	inc a			;77ce   ; una vez
	call 00093h		;77cf   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;77d2   ; lo que se guardo
	pop af			;77d3
	call estado_del_avion		;77d4   ; -> HL, el estado del avion a remolque
	ld c,(hl)			;77d7   ; perdido
	ld (hl),0ffh		;77d8
	ld hl,01b18h		;77da   ; baja hasta la linea 159
	call lee		;77dd   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	push af			;77e0   ; lo guarda para luego
	push bc			;77e1
	ld b,a			;77e2
	ld a,09fh		;77e3
	sub b			;77e5
	ld b,a			;77e6
	ld a,01fh		;77e7
	sub b			;77e9
	ld (0e9bfh),a		;77ea   ; 0xE9BF: el ruido
	pop bc			;77ed   ; lo que se guardo
	pop af			;77ee
L_77EF:
	cp 09fh		;77ef   ; ya
	jr nc,L_782C		;77f1
	inc a			;77f3   ; un pixel
	call escribe		;77f4   ; -> WRTVRM
	push bc			;77f7   ; los registros, a la pila
	push af			;77f8
	push de			;77f9
	push hl			;77fa
	push af			;77fb
	call pinta_reloj		;77fc   ; -> HH
	pop af			;77ff   ; y se hace mas grande: se nos viene encima
	ld b,a			;7800
	ld a,09fh		;7801
	sub b			;7803
	sla a		;7804   ; por 4
	sla a		;7806
	call dibujo_de_atras		;7808   ; -> 32 bytes por tamanio, ocho tamanios en 0xE88F
	ld a,(0e9bfh)		;780b   ; el ruido, cada vez mas grave
	ld e,a			;780e
	ld a,006h		;780f   ; registro 6: periodo del ruido
	call 00093h		;7811   ; BIOS WRTPSG - Writes data to PSG-register
	inc e			;7814
	ld a,e			;7815
	ld (0e9bfh),a		;7816   ; 0xE9BF: el ruido
	call rato_de_caida		;7819   ; -> mas ruido y mas prisa
	ld ix,(0e9b9h)		;781c   ; 0xE9B9: la espera de la caida
	add ix,bc		;7820   ; cada vez mas deprisa
	ld (0e9b9h),ix		;7822   ; 0xE9B9: la espera de la caida
	pop hl			;7826   ; y de vuelta
	pop de			;7827
	pop af			;7828
	pop bc			;7829
	jr L_77EF		;782a
L_782C:
	ld de,00800h		;782c
	ld (0e9b9h),de		;782f   ; 0xE9B9: la espera de la caida
	jp se_estrella		;7833
rato_de_caida:		; mas ruido y mas prisa
	ld bc,(0e9b9h)		;7836   ; 0xE9B9: la espera de la caida
L_783A:
	djnz L_783A		;783a   ; ocho vueltas por paso
	call sirena		;783c   ; -> El tono sube y baja 17 pasos
	dec c			;783f
	jr nz,L_783A		;7840
	ld bc,0fffah		;7842
	ret			;7845
sirena:		; El tono sube y baja 17 pasos
	push hl			;7846   ; los registros, a la pila
	push de			;7847
	push bc			;7848
	push af			;7849
	ld hl,(0e9bbh)		;784a   ; 0xE9BB: el tono del motor
	ld a,(0e9beh)		;784d   ; 0xE9BE: sube o baja
	and a			;7850
	ld a,(0e9bdh)		;7851   ; 0xE9BD: la cuenta del tono
	jr nz,L_7862		;7854   ; al reves
	inc hl			;7856
	inc a			;7857
	cp 012h		;7858   ; es menor que 18
	jr c,L_786C		;785a
	ld (0e9beh),a		;785c   ; 0xE9BE: sube o baja
	xor a			;785f
	jr L_786C		;7860
L_7862:
	dec hl			;7862   ; baja
	inc a			;7863
	cp 011h		;7864   ; es menor que 17
	jr c,L_786C		;7866
	xor a			;7868
	ld (0e9beh),a		;7869   ; 0xE9BE: sube o baja
L_786C:
	ld (0e9bbh),hl		;786c   ; 0xE9BB: el tono del motor
	ld (0e9bdh),a		;786f   ; 0xE9BD: la cuenta del tono
	jr L_7880		;7872
pon_tono:		; HL en los tres canales, algo desafinados
	push hl			;7874   ; los registros, a la pila
	push de			;7875
	push bc			;7876
	push af			;7877
	ld (0e9bbh),hl		;7878   ; 0xE9BB: el tono del motor
	ld a,004h		;787b
	ld (0e9bdh),a		;787d   ; 0xE9BD: la cuenta del tono
L_7880:
	xor a			;7880
	call un_canal		;7881   ; -> un canal
	push hl			;7884   ; dos menos
	dec hl			;7885   ; 2 bytes mas atras
	dec hl			;7886
	call un_canal		;7887   ; -> un canal
	pop hl			;788a
	inc hl			;788b   ; y uno mas
	inc hl			;788c
	inc hl			;788d
	call un_canal		;788e   ; -> un canal
	pop af			;7891   ; y de vuelta
	pop bc			;7892
	pop de			;7893
	pop hl			;7894
	ret			;7895
un_canal:		; un canal
	ld e,l			;7896
	call 00093h		;7897   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;789a
	ld e,h			;789b
	call 00093h		;789c   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;789f
	ret			;78a0

; ----------------------------------------------------------------------
; ===== EL ATERRIZAJE =====
; La pantalla se ve desde la popa: luces que dicen si se va alto o bajo y a un lado o a otro. 0xE9C4 es lo recorrido (0 a 255), 0xE9C6 la altura -mas numero, mas abajo-, 0xE9C5 lo que se aparta de la linea y 0xE9C7 lo deprisa que sube o baja.
; ----------------------------------------------------------------------
aterriza:		; El avion IX quiere bajar. C si no puede
	call guarda_todo		;78a1   ; -> que los registros, salvo A, vuelvan como estaban
	ld a,(0decch)		;78a4   ; con algo entre manos en la cubierta, no
	and a			;78a7   ; 0?
	jr nz,L_78C3		;78a8
	ld (0e9c1h),ix		;78aa   ; quien es
	ld b,003h		;78ae   ; hace falta una de las tres plazas de cubierta
	ld hl,0db94h		;78b0   ; 0xDB94: los tres sprites de cubierta
L_78B3:
	ld a,003h		;78b3
	sub b			;78b5
	ld (0e9cfh),a		;78b6   ; 0xE9CF: su plaza
	ld (0e9d0h),hl		;78b9   ; 0xE9D0: donde se apunta
	ld a,(hl)			;78bc
	and a			;78bd
	jr z,L_78E5		;78be
	inc hl			;78c0
	djnz L_78B3		;78c1
L_78C3:
	scf			;78c3   ; que siga esperando
	ret			;78c4
resta_uno:		; En la VRAM
	call lee		;78c5   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	dec a			;78c8
	call escribe		;78c9   ; -> WRTVRM
	ret			;78cc
suma_uno:
	call lee		;78cd   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	inc a			;78d0
	call escribe		;78d1   ; -> WRTVRM
	ret			;78d4
espera_aterrizaje:		; 768 vueltas
	ld de,002ffh		;78d5
espera_de:		; DE vueltas, sin parar el reloj
	dec de			;78d8
	push de			;78d9
	ld a,e			;78da
	and a			;78db
	call z,pinta_reloj		;78dc   ; -> HH
	pop de			;78df
	ld a,d			;78e0   ; queda algo?
	or e			;78e1
	jr nz,espera_de		;78e2
	ret			;78e4
L_78E5:
	ld a,(0dcb5h)		;78e5   ; ni con un avion a remolque
	and a			;78e8
	scf			;78e9
	ret nz			;78ea
	ld (0e9d4h),sp		;78eb   ; para volver de golpe
	ld a,(0e9cfh)		;78ef   ; 0xE9CF: su plaza
	ld hl,(0e9d0h)		;78f2   ; 0xE9D0: donde se apunta
	add a,a			;78f5   ; su sprite en la cubierta
	add a,a			;78f6
	ld e,a			;78f7
	ld d,000h		;78f8
	ld hl,01b08h		;78fa   ; el sprite 2, el primero de cubierta
	add hl,de			;78fd
	ld (0e9d2h),hl		;78fe   ; 0xE9D2: su sprite en la cubierta
	push ix		;7901
	pop hl			;7903   ; que avion es
	ld de,0dcc4h		;7904   ; 0xDCC4: los estados de los diez aviones
	and a			;7907   ; sin acarreo, para restar
	sbc hl,de		;7908
	ld de,0dd5ah		;790a   ; 0xDD5A: el color de cada clase
	add hl,de			;790d
	ld a,(hl)			;790e   ; y su color
	srl a		;790f   ; entre 16
	srl a		;7911
	srl a		;7913
	srl a		;7915
	ld (0e9c3h),a		;7917   ; 0xE9C3: el color de su clase
	call pinta_aproximacion		;791a   ; la pantalla
	call motor_de_aterrizaje		;791d   ; -> el motor
	xor a			;7920   ; sin apartarse, sin subir ni bajar
	ld (0e9c5h),a		;7921   ; 0xE9C5: lo que se aparta
	ld (0e9c4h),a		;7924   ; 0xE9C4: lo recorrido
	ld (0e9c7h),a		;7927   ; 0xE9C7: lo deprisa que sube o baja
	ld (0e9cdh),a		;792a   ; 0xE9CD: las vueltas en la linea buena
	ld a,(0ea80h)		;792d   ; y a la altura justa
	ld (0e9c6h),a		;7930   ; 0xE9C6: la altura
	ld hl,00001h		;7933
	ld (0e9cbh),hl		;7936   ; 0xE9CB: la espera del viento
bucle_aterrizaje:
	ld hl,01b00h		;7939   ; no sube de la linea 34
	ld a,(0e9c6h)		;793c   ; 0xE9C6: la altura
	cp 022h		;793f   ; llega a 34
	jr nc,L_7948		;7941
	ld a,022h		;7943   ; el valor que va a la VRAM: 34
	ld (0e9c6h),a		;7945   ; 0xE9C6: la altura
L_7948:
	sub 009h		;7948   ; su sitio en la pantalla
	call escribe		;794a   ; -> WRTVRM
	inc hl			;794d
	ld a,(0e9c4h)		;794e   ; 0xE9C4: lo recorrido
	call escribe		;7951   ; -> WRTVRM
	call espera_aterrizaje		;7954   ; 768 vueltas
	call ruido_al_azar		;7957   ; -> El registro 6, entre 16 y 31
	call viento_de_lado		;795a   ; el viento de costado
	call palanca_aterrizaje		;795d   ; la palanca
	call luces		;7960   ; las luces
	call mira_cubierta		;7963   ; ha llegado a la cubierta?
	jp c,estrellado		;7966   ; mal: se estrella
	jp z,aterrizado		;7969   ; bien: aterrizado
	call mira_popa		;796c   ; se ha dado contra la popa o el agua?
	jp c,estrellado		;796f
	call se_ha_pasado		;7972   ; se ha pasado?
	jp c,se_va		;7975
	ld a,(0e9d6h)		;7978   ; 0xE9D6: la cuenta del avance
	dec a			;797b   ; una de cada cuatro
	ld (0e9d6h),a		;797c   ; 0xE9D6: la cuenta del avance
	and 003h		;797f   ; de 0 a 3
	jr nz,bucle_aterrizaje		;7981
	ld a,(0e9c4h)		;7983   ; avanza
	inc a			;7986
	ld (0e9c4h),a		;7987   ; 0xE9C4: lo recorrido
	ld a,(0e9d6h)		;798a   ; una de cada ocho
	and 007h		;798d   ; de 0 a 7
	jr nz,bucle_aterrizaje		;798f
	call gira_viento		;7991   ; -> la direccion del viento
	call cambia_fuerza		;7994   ; -> Cuanto mas tarde es, mas a menudo cambia
	jr bucle_aterrizaje		;7997
viento_de_lado:
	ld hl,(0e9cbh)		;7999   ; lo que tarda depende del viento de frente
	dec hl			;799c
	ld (0e9cbh),hl		;799d   ; 0xE9CB: la espera del viento
	ld a,h			;79a0   ; queda algo?
	or l			;79a1
	ret nz			;79a2
	ld a,(0de42h)		;79a3   ; 0xDE42: el viento de frente
	sub 01ah		;79a6
	jr nc,L_79AE		;79a8
	neg		;79aa   ; sin signo
	add a,a			;79ac   ; por 4
	add a,a			;79ad
L_79AE:
	ld l,a			;79ae
	ld a,069h		;79af
	sub l			;79b1
	ld l,a			;79b2
	ld h,000h		;79b3
	add hl,hl			;79b5   ; por 8
	add hl,hl			;79b6
	add hl,hl			;79b7
	inc hl			;79b8
	ld (0e9cbh),hl		;79b9   ; 0xE9CB: la espera del viento
	ld a,(0de3fh)		;79bc   ; la fuerza, entre 8
	srl a		;79bf   ; entre 8
	srl a		;79c1
	srl a		;79c3
	ld b,a			;79c5
	ld a,(0de3eh)		;79c6   ; de donde sopla
	bit 7,a		;79c9
	jr nz,L_79D7		;79cb
	ld a,(0e9c5h)		;79cd   ; aparta el avion
	add a,b			;79d0
	ld (0e9c5h),a		;79d1   ; 0xE9C5: lo que se aparta
	jr c,L_79DF		;79d4
	ret			;79d6
L_79D7:
	ld a,(0e9c5h)		;79d7   ; 0xE9C5: lo que se aparta
	sub b			;79da
	ld (0e9c5h),a		;79db   ; 0xE9C5: lo que se aparta
	ret nc			;79de
L_79DF:
	push af			;79df   ; al pasar por 0 la palanca vuelve a llevarlo por el centro
	xor a			;79e0
	ld (0e9c5h),a		;79e1   ; 0xE9C5: lo que se aparta
	call luces		;79e4   ; -> las lamparas
	pop af			;79e7
	ld (0e9c5h),a		;79e8   ; 0xE9C5: lo que se aparta
	ret			;79eb
palanca_aterrizaje:
	ld a,(0e9d7h)		;79ec   ; una de cada cinco vueltas
	and a			;79ef   ; 0?
	jr z,L_79F7		;79f0
	dec a			;79f2
	ld (0e9d7h),a		;79f3   ; 0xE9D7: la cuenta de la palanca
	ret			;79f6
L_79F7:
	ld a,004h		;79f7
	ld (0e9d7h),a		;79f9   ; 0xE9D7: la cuenta de la palanca
	ld a,(0e9c8h)		;79fc   ; 0xE9C8: la cuenta de la caida
	inc a			;79ff
	ld (0e9c8h),a		;7a00   ; 0xE9C8: la cuenta de la caida
	and 00fh		;7a03   ; de 0 a 15
	jr nz,L_7A18		;7a05
	ld hl,0e9c7h		;7a07   ; si nadie lo aguanta, el avion acaba cayendo
	bit 7,(hl)		;7a0a
	call nz,uno_mas		;7a0c   ; -> un paso a la derecha
	ld a,(hl)			;7a0f
	and a			;7a10
	jr z,L_7A18		;7a11
	bit 7,a		;7a13
	call z,uno_menos		;7a15   ; -> un paso a la izquierda
L_7A18:
	ld a,001h		;7a18   ; la palanca
	call direccion		;7a1a   ; -> A <> 0
	ld c,011h		;7a1d
	and a			;7a1f   ; patron 0x11 x 4: el avion recto
	jr z,L_7A58		;7a20
	ld hl,0e9c5h		;7a22   ; izquierda
	bit 0,a		;7a25
	jr z,L_7A2F		;7a27
	call uno_menos		;7a29   ; -> un paso a la izquierda
	inc c			;7a2c   ; el patron con el morro a un lado
	jr L_7A37		;7a2d
L_7A2F:
	bit 1,a		;7a2f
	jr z,L_7A37		;7a31
	call uno_mas		;7a33   ; derecha
	dec c			;7a36
L_7A37:
	ld b,a			;7a37
	ld a,(0e9cah)		;7a38   ; arriba y abajo, una vez si y otra no
	inc a			;7a3b
	ld (0e9cah),a		;7a3c   ; 0xE9CA: una vez si y otra no
	bit 0,a		;7a3f
	ld a,b			;7a41
	ld hl,0e9ceh		;7a42   ; 0xE9CE: la altura, de repuesto
	jr z,L_7A4A		;7a45
	ld hl,0e9c6h		;7a47   ; 0xE9C6: la altura
L_7A4A:
	bit 2,a		;7a4a   ; arriba
	jr nz,pica		;7a4c
	bit 3,a		;7a4e   ; abajo
	jr nz,tira		;7a50
	jr L_7A58		;7a52
L_7A54:
	xor a			;7a54
	ld (0e9c8h),a		;7a55   ; 0xE9C8: la cuenta de la caida
L_7A58:
	ld a,c			;7a58   ; su patron
	add a,a			;7a59   ; por 4
	add a,a			;7a5a
	ld hl,01b02h		;7a5b   ; el patron del sprite 0
	call wrtvrm		;7a5e   ; -> A en HL
	ld a,(0e9c7h)		;7a61   ; la altura cambia con lo deprisa que sube o baja
	sra a		;7a64
	sra a		;7a66
	ld b,a			;7a68
	ld a,(0e9c6h)		;7a69   ; 0xE9C6: la altura
	add a,b			;7a6c
	ld (0e9c6h),a		;7a6d   ; 0xE9C6: la altura
	ret			;7a70
uno_menos:		; un paso a la izquierda
	dec (hl)			;7a71
	ret			;7a72
uno_mas:		; un paso a la derecha
	inc (hl)			;7a73
	ret			;7a74
pica:		; Arriba: baja
	ld a,c			;7a75
	add a,006h		;7a76
	ld c,a			;7a78
	push bc			;7a79   ; mas deprisa
	call uno_mas		;7a7a   ; -> un paso a la derecha
	bit 0,(hl)		;7a7d
	call z,tono_abajo		;7a7f   ; -> el motor, mas grave
	ld a,(0e9c7h)		;7a82   ; 0xE9C7: lo deprisa que sube o baja
	inc a			;7a85
	ld (0e9c7h),a		;7a86   ; 0xE9C7: lo deprisa que sube o baja
	pop bc			;7a89
	jr L_7A54		;7a8a
tira:		; Abajo: sube
	ld a,c			;7a8c
	add a,003h		;7a8d
	ld c,a			;7a8f
	push bc			;7a90
	call uno_menos		;7a91   ; -> un paso a la izquierda
	bit 0,(hl)		;7a94
	call z,tono_arriba		;7a96   ; -> el motor, mas agudo
	ld a,(0e9c7h)		;7a99   ; 0xE9C7: lo deprisa que sube o baja
	dec a			;7a9c
	ld (0e9c7h),a		;7a9d   ; 0xE9C7: lo deprisa que sube o baja
	pop bc			;7aa0
	jr L_7A54		;7aa1
mira_popa:		; C: se ha dado; A = 1 el agua, 2 la popa
	ld a,(0e9c4h)		;7aa3   ; a partir de 0xCA esta la popa
	cp 0cah		;7aa6   ; es menor que 202
	jr c,L_7AB7		;7aa8
	ld a,(0e9c6h)		;7aaa   ; la altura de la cubierta
	ld b,a			;7aad
	ld a,(0eb66h)		;7aae   ; 0xEB66: la altura de la cubierta
	add a,001h		;7ab1
	cp b			;7ab3
	ld a,002h		;7ab4
	ret			;7ab6
L_7AB7:
	ld a,(0e9c6h)		;7ab7   ; antes, el agua: linea 0x66
	cp 066h		;7aba
	ld a,001h		;7abc
	ccf			;7abe
	ret			;7abf
mira_cubierta:		; Z: ha tocado bien; C: mal
	ld a,(0e9c4h)		;7ac0   ; a partir de 0xDA hay cubierta debajo
	cp 0dah		;7ac3   ; es menor que 218
	jr c,L_7AE1		;7ac5
	ld a,(0eb66h)		;7ac7   ; 0xEB66: la altura de la cubierta
	ld b,a			;7aca
	ld a,(0e9c6h)		;7acb   ; a que altura esta de ella
	sub b			;7ace
	jr nc,L_7AD3		;7acf
	neg		;7ad1   ; sin signo
L_7AD3:
	ld b,a			;7ad3   ; menos de 2: la toca
	cp 002h		;7ad4   ; es menor que 2
	jr c,L_7AE5		;7ad6
	ld a,b			;7ad8
	bit 7,a		;7ad9
	jr z,L_7AE1		;7adb
	ld a,003h		;7add
	scf			;7adf   ; C: si
	ret			;7ae0
L_7AE1:
	ld a,001h		;7ae1   ; todavia vuela
	and a			;7ae3
	ret			;7ae4
L_7AE5:
	ld a,(0e9c7h)		;7ae5   ; sube o baja?
	bit 7,a		;7ae8
	jr nz,L_7B00		;7aea
	cp 00ch		;7aec   ; bajando a 12 o mas, se parte
	jr nc,L_7B06		;7aee
L_7AF0:
	ld a,(0e9c5h)		;7af0   ; y tiene que ir por la linea
	bit 7,a		;7af3
	jr z,L_7AF9		;7af5
	neg		;7af7
L_7AF9:
	cp 002h		;7af9   ; a menos de 2
	jr nc,L_7B06		;7afb
	xor a			;7afd   ; aterrizado
	and a			;7afe
	ret			;7aff
L_7B00:
	neg		;7b00   ; subiendo, igual
	cp 00ch		;7b02   ; es menor que 12
	jr c,L_7AF0		;7b04
L_7B06:
	ld a,003h		;7b06   ; A = 3: estrellado en la cubierta
	scf			;7b08   ; C: si
	ret			;7b09
se_ha_pasado:		; C si hay que dar otra vuelta
	ld a,(0e9c4h)		;7b0a   ; a la 0xF1 se acaba el barco
	cp 0f1h		;7b0d
	ccf			;7b0f
	ret c			;7b10
	ld a,(0e9c5h)		;7b11   ; 0xE9C5: lo que se aparta
	bit 7,a		;7b14
	jr z,L_7B1A		;7b16   ; o se ha apartado 16 o mas
	neg		;7b18
L_7B1A:
	cp 010h		;7b1a
	ccf			;7b1c
	ret			;7b1d
luces:		; las lamparas
	ld de,00e06h		;7b1e   ; 14, gris: bien; 6, rojo oscuro: mal
	ld a,(0e9c5h)		;7b21   ; 0xE9C5: lo que se aparta
	bit 7,a		;7b24
	jr z,L_7B2C		;7b26
	neg		;7b28
	ld e,00ah		;7b2a
L_7B2C:
	cp 002h		;7b2c   ; menos de 2: centrado
	jr c,L_7B32		;7b2e
	ld d,00ah		;7b30   ; amarillo: corrige hacia ahi
L_7B32:
	ld a,d			;7b32   ; los colores de cuatro sprites
	ld d,000h		;7b33
	ex de,hl			;7b35
	add hl,hl			;7b36   ; por 4
	add hl,hl			;7b37
	ld de,01b03h		;7b38   ; el color del sprite 0
	add hl,de			;7b3b
	ld b,004h		;7b3c
	ld de,00004h		;7b3e
L_7B41:
	call wrtvrm		;7b41   ; el color esta en el cuarto byte
	add hl,de			;7b44
	djnz L_7B41		;7b45
	ld de,00e02h		;7b47   ; las de altura, apagadas
	ld b,004h		;7b4a
	call color_de_sprites		;7b4c   ; -> B sprites desde el E, del color D
	ld a,(0e9c4h)		;7b4f   ; la altura buena para este punto: 0xEA80
	ld e,a			;7b52
	ld d,000h		;7b53
	ld hl,0ea80h		;7b55   ; 0xEA80: la linea de bajada
	add hl,de			;7b58   ; y la que lleva
	ld a,(0e9c6h)		;7b59   ; 0xE9C6: la altura
	ld c,a			;7b5c
	ld a,(hl)			;7b5d
	sub c			;7b5e
	ld de,00e02h		;7b5f
	ld b,002h		;7b62
	bit 7,a		;7b64   ; alto o bajo
	jr z,L_7B6C		;7b66
	neg		;7b68
	ld e,004h		;7b6a
L_7B6C:
	cp 002h		;7b6c   ; bien?
	call c,cuenta_bien		;7b6e   ; -> Cada vez que va por la linea buena, un punto mas en la prima
	jr c,color_de_sprites		;7b71
	ld d,00ah		;7b73   ; un poco
	ld b,001h		;7b75
	cp 004h		;7b77   ; es menor que 4
	jr c,color_de_sprites		;7b79
	inc b			;7b7b   ; mas
	cp 006h		;7b7c   ; es menor que 6
	jr c,color_de_sprites		;7b7e
	inc e			;7b80   ; mucho
	dec b			;7b81
color_de_sprites:		; B sprites desde el E, del color D
	ld a,d			;7b82
	ld d,000h		;7b83
	ex de,hl			;7b85
	add hl,hl			;7b86   ; por 4
	add hl,hl			;7b87
	ld de,01b03h		;7b88   ; el color del sprite 0
	add hl,de			;7b8b
	ld de,00004h		;7b8c
L_7B8F:
	call wrtvrm		;7b8f   ; -> A en HL
	add hl,de			;7b92
	djnz L_7B8F		;7b93   ; hasta acabar
	ret			;7b95
cuenta_bien:		; Cada vez que va por la linea buena, un punto mas en la prima
	push af			;7b96
	ld a,(0e9cdh)		;7b97   ; 0xE9CD: las vueltas en la linea buena
	inc a			;7b9a
	ld (0e9cdh),a		;7b9b   ; 0xE9CD: las vueltas en la linea buena
	pop af			;7b9e
	ret			;7b9f

; ----------------------------------------------------------------------
; ===== HA ATERRIZADO =====
; ----------------------------------------------------------------------
aterrizado:
	ld hl,0db9ch		;7ba0   ; 100 puntos
	inc (hl)			;7ba3
	call vuelve_a_cubierta		;7ba4   ; vuelve la cubierta
	ld de,00200h		;7ba7   ; frena: cada paso, mas espera
frena_en_cubierta:
	push de			;7baa
	call rueda		;7bab   ; -> Un pixel a la derecha, y uno arriba de cada ocho
	pop hl			;7bae
	ld a,h			;7baf
	and a			;7bb0
	jr z,L_7BBE		;7bb1
	ld bc,00002h		;7bb3   ; el tono baja
	add hl,bc			;7bb6
	push hl			;7bb7   ; lo guarda para luego
	push de			;7bb8
	call tono_abajo		;7bb9   ; -> el motor, mas grave
	pop de			;7bbc   ; lo que se guardo
	pop hl			;7bbd
L_7BBE:
	ex de,hl			;7bbe
	push de			;7bbf
	call espera_de		;7bc0   ; -> DE vueltas, sin parar el reloj
	pop de			;7bc3
	ld hl,(0e9d2h)		;7bc4   ; 0xE9D2: su sprite en la cubierta
	inc hl			;7bc7   ; hasta la X 160
	call lee		;7bc8   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp 0a0h		;7bcb   ; es menor que 160
	jr c,frena_en_cubierta		;7bcd
	call ruido_frenada		;7bcf   ; la frenada
	ld hl,(0e9d2h)		;7bd2   ; 0xE9D2: su sprite en la cubierta
	inc hl			;7bd5   ; 3 bytes mas alla
	inc hl			;7bd6
	inc hl			;7bd7
	ld a,006h		;7bd8   ; el valor que va a la VRAM: 6
	call escribe		;7bda   ; -> WRTVRM
	ld ix,(0e9c1h)		;7bdd   ; su estado: a remolque (bit 4) y al taller (bit 7)
	ld a,(0e9cfh)		;7be1   ; 0xE9CF: su plaza
	sla a		;7be4   ; por 4
	sla a		;7be6
	or 090h		;7be8
	ld (ix+000h),a		;7bea   ; el estado del avion
	ld a,r		;7bed   ; al azar: el registro de refresco
	and 03fh		;7bef   ; lo que tardara el taller: de 16 a 79...
	add a,010h		;7bf1
	ld d,a			;7bf3
	ld a,(0e9c3h)		;7bf4   ; ...mas el doble del color de su clase
	sla a		;7bf7   ; por 2
	add a,d			;7bf9
	ld (ix+00ah),a		;7bfa   ; lo que le queda de taller
	ld de,0dcc4h		;7bfd   ; el camion viene a por el
	push ix		;7c00
	pop hl			;7c02
	and a			;7c03   ; sin acarreo, para restar
	sbc hl,de		;7c04
	ld a,l			;7c06
	inc a			;7c07
	ld (0dcb5h),a		;7c08   ; 0xDCB5: el avion a remolque
	ld hl,(0e9d0h)		;7c0b   ; y ocupa una plaza
	ld (hl),a			;7c0e
	ld sp,(0e9d4h)		;7c0f   ; la pila de antes
	xor a			;7c13
	ld (0de8ch),a		;7c14   ; 0xDE8C: 1: el motor suena
	call motor_suena		;7c17   ; -> el motor del camion, en marcha
camion_en_x:		; Va a la X 168. Se mete a si misma en la pila: cada ret vuelve aqui
	ld hl,camion_en_x		;7c1a
	push hl			;7c1d
	call espera_aterrizaje		;7c1e   ; -> 768 vueltas
	ld hl,01b01h		;7c21   ; su X
	call lee		;7c24   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp 0a8h		;7c27   ; le falta
	jr c,L_7C8A		;7c29
	jr nz,L_7C80		;7c2b   ; le sobra
	pop hl			;7c2d   ; ya: fuera esa vuelta
camion_en_y:		; Y ahora a la Y 39, igual
	ld hl,camion_en_y		;7c2e
	push hl			;7c31
	call espera_aterrizaje		;7c32   ; -> 768 vueltas
	ld hl,01b00h		;7c35   ; el sprite 0: la Y
	call lee		;7c38   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp 027h		;7c3b   ; es menor que 39
	jr c,L_7C94		;7c3d
	jr nz,L_7C9F		;7c3f
	pop hl			;7c41   ; llego
	call espera_aterrizaje		;7c42   ; -> 768 vueltas
	ld hl,01b02h		;7c45   ; mirando arriba
	ld a,040h		;7c48   ; el valor que va a la VRAM: 64
	call escribe		;7c4a   ; -> WRTVRM
	ld a,(0e9cdh)		;7c4d   ; LA PRIMA: medio punto por cada vuelta en la linea buena
	srl a		;7c50   ; entre 2
	ld (0e9cdh),a		;7c52   ; 0xE9CD: las vueltas en la linea buena
	and a			;7c55
	jr z,L_7C77		;7c56
L_7C58:
	ld hl,0db9eh		;7c58   ; de uno en uno, con pitido
	inc (hl)			;7c5b
	ld de,00202h		;7c5c   ; fila 2, columna 2
	ld hl,0db97h		;7c5f   ; 0xDB97: el marcador
	call marcador		;7c62   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	ld hl,0e75dh		;7c65   ; 0xE75D: el pitido de la prima
	call pon_psg		;7c68   ; -> Los 14 registros desde HL
	call espera_aterrizaje		;7c6b   ; -> 768 vueltas
	ld a,(0e9cdh)		;7c6e   ; 0xE9CD: las vueltas en la linea buena
	dec a			;7c71
	ld (0e9cdh),a		;7c72   ; 0xE9CD: las vueltas en la linea buena
	jr nz,L_7C58		;7c75
L_7C77:
	call calla		;7c77   ; silencio
	ld sp,(0e9d4h)		;7c7a   ; y sigue la partida
	and a			;7c7e
	ret			;7c7f
L_7C80:
	call resta_uno		;7c80   ; a la izquierda
	inc hl			;7c83
	ld a,048h		;7c84   ; el valor que va a la VRAM: 72
	call escribe		;7c86   ; -> WRTVRM
	ret			;7c89
L_7C8A:
	call suma_uno		;7c8a   ; a la derecha
	inc hl			;7c8d
	ld a,058h		;7c8e   ; el valor que va a la VRAM: 88
	call escribe		;7c90   ; -> WRTVRM
	ret			;7c93
L_7C94:
	call suma_uno		;7c94   ; hacia abajo
	inc hl			;7c97   ; 2 bytes mas alla
	inc hl			;7c98
	ld a,040h		;7c99   ; el valor que va a la VRAM: 64
	call escribe		;7c9b   ; mirando abajo
	ret			;7c9e
L_7C9F:
	call resta_uno		;7c9f   ; hacia arriba
	inc hl			;7ca2   ; 2 bytes mas alla
	inc hl			;7ca3
	ld a,050h		;7ca4   ; el valor que va a la VRAM: 80
	call escribe		;7ca6   ; -> WRTVRM
	ret			;7ca9

; ----------------------------------------------------------------------
; ===== NO HA ATERRIZADO =====
; ----------------------------------------------------------------------
estrellado:		; A = 1 en el agua, 2 contra la popa, 3 en la cubierta
	cp 001h		;7caa   ; es igual a 1
	jr z,L_7CB4		;7cac
	cp 002h		;7cae   ; es igual a 2
	jr z,L_7CCD		;7cb0
	jr L_7CE6		;7cb2
L_7CB4:
	ld hl,01b00h		;7cb4   ; al agua
	call lee		;7cb7   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	sub 005h		;7cba
	call escribe		;7cbc   ; -> WRTVRM
	ld c,000h		;7cbf
	ld hl,0d25bh		;7cc1   ; los dibujos del chapuzon
	ld de,00360h		;7cc4
	add hl,de			;7cc7
	call explota		;7cc8   ; explota
	jr L_7CF4		;7ccb
L_7CCD:
	ld c,000h		;7ccd   ; contra la popa
	ld hl,0d25bh		;7ccf   ; los dibujos de los restos
	ld de,00460h		;7cd2
	add hl,de			;7cd5
	call explota		;7cd6   ; -> El sprite C revienta
	ld a,(0dd70h)		;7cd9   ; tres puntos de danio
	add a,003h		;7cdc
	ld (0dd70h),a		;7cde   ; 0xDD70: los danios
	ld (0dd79h),a		;7ce1   ; 0xDD79: 1: hay que repintar la barra
	jr L_7CF4		;7ce4
L_7CE6:
	call vuelve_a_cubierta		;7ce6   ; en la cubierta: explota alli mismo, con 2 puntos de danio
	ld a,(0e9cfh)		;7ce9   ; 0xE9CF: su plaza
	add a,002h		;7cec
	ld c,a			;7cee
	call explota		;7cef   ; -> El sprite C revienta
	jr L_7CF7		;7cf2
L_7CF4:
	call vuelve_a_cubierta		;7cf4   ; vuelve la cubierta
L_7CF7:
	ld hl,(0e9d2h)		;7cf7   ; sin avion
	ld a,0d2h		;7cfa   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;7cfc   ; -> WRTVRM
	ld ix,(0e9c1h)		;7cff   ; 0xE9C1: el avion que aterriza
	ld (ix+000h),0ffh		;7d03   ; perdido
	ld sp,(0e9d4h)		;7d07   ; 0xE9D4: la pila, para volver de golpe
	and a			;7d0b
	ret			;7d0c
se_va:		; Se ha pasado: otra vuelta
	call vuelve_a_cubierta		;7d0d   ; -> La pantalla del portaaviones, como estaba
	ld de,00200h		;7d10
L_7D13:
	push de			;7d13
	call rueda		;7d14   ; -> Un pixel a la derecha, y uno arriba de cada ocho
	pop hl			;7d17
	ld a,h			;7d18
	and a			;7d19
	jr z,L_7D29		;7d1a
	ld bc,0000dh		;7d1c   ; el motor sube de tono
	and a			;7d1f   ; sin acarreo, para restar
	sbc hl,bc		;7d20
	push hl			;7d22   ; lo guarda para luego
	push de			;7d23
	call tono_arriba		;7d24   ; -> el motor, mas agudo
	pop de			;7d27   ; lo que se guardo
	pop hl			;7d28
L_7D29:
	ex de,hl			;7d29
	push de			;7d2a
	call espera_de		;7d2b   ; -> DE vueltas, sin parar el reloj
	pop de			;7d2e
	ld hl,(0e9d2h)		;7d2f   ; hasta que sale por arriba o por la derecha
	call lee		;7d32   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp 01bh		;7d35   ; es menor que 27
	jr c,L_7D41		;7d37
	inc hl			;7d39
	call lee		;7d3a   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	cp 0f0h		;7d3d   ; es menor que 240
	jr c,L_7D13		;7d3f
L_7D41:
	ld hl,(0e9d2h)		;7d41   ; ya no se ve
	ld a,0d2h		;7d44   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;7d46   ; -> WRTVRM
	call motor_se_va		;7d49   ; el rugido
	ld ix,(0e9c1h)		;7d4c   ; 0xE9C1: el avion que aterriza
	call pon_en_el_aire		;7d50   ; y vuela otra vez, a un paso del barco; el deposito sigue como estaba
	ld sp,(0e9d4h)		;7d53   ; 0xE9D4: la pila, para volver de golpe
	scf			;7d57   ; C: si
	ret			;7d58
rueda:		; Un pixel a la derecha, y uno arriba de cada ocho
	ld hl,0e9c9h		;7d59   ; 0xE9C9: la cuenta del rodaje
	inc (hl)			;7d5c
	ret nz			;7d5d
	ld (hl),0fch		;7d5e
	ld hl,(0e9d2h)		;7d60   ; 0xE9D2: su sprite en la cubierta
	inc hl			;7d63
	call lee		;7d64   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	inc a			;7d67
	call escribe		;7d68   ; -> WRTVRM
	and 007h		;7d6b   ; de 0 a 7
	ret nz			;7d6d
	dec hl			;7d6e
	call lee		;7d6f   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	dec a			;7d72
	call escribe		;7d73   ; -> WRTVRM
	ret			;7d76
vuelve_a_cubierta:		; La pantalla del portaaviones, como estaba
	call pon_camion		;7d77   ; -> El camion, en su sitio y con sus limites
	call pinta_cubierta		;7d7a   ; -> La pantalla del portaaviones, entera
	ld hl,0e9d8h		;7d7d   ; los sprites guardados
	ld de,01b00h		;7d80   ; el sprite 0: la Y
	ld bc,00080h		;7d83   ; 128 bytes
	call ldirvm		;7d86   ; -> BC bytes de
	ld hl,0a834h		;7d89
	ld de,03800h		;7d8c   ; los patrones de los sprites
	ld bc,00800h		;7d8f   ; 2048 bytes
	call ldirvm		;7d92   ; -> BC bytes de
	call pinta_cola		;7d95   ; la cola
	call enciende_radar		;7d98   ; -> Los ocho dibujos de la antena de la torre, y a girar
	xor a			;7d9b
	ld (0ec1bh),a		;7d9c   ; 0xEC1B: 1: no hay mar
	ld (0decch),a		;7d9f   ; 0xDECC: 1: hay una foto en el cuadro verde
	ld hl,0db97h		;7da2   ; 0xDB97: el marcador
	ld de,00202h		;7da5   ; fila 2, columna 2
	call marcador		;7da8   ; -> Lleva las decenas y pinta las ocho cifras de 0xDB97
	ld hl,(0e9d2h)		;7dab   ; el avion, al principio de la pista
	ld a,(0e9c5h)		;7dae   ; tanto como se haya apartado
	sra a		;7db1
	add a,02eh		;7db3
	call escribe		;7db5   ; -> WRTVRM
	inc hl			;7db8
	ld a,030h		;7db9   ; el valor que va a la VRAM: 48
	call escribe		;7dbb   ; X
	inc hl			;7dbe
	ld a,010h		;7dbf   ; el valor que va a la VRAM: 16
	call escribe		;7dc1   ; mirando a la derecha
	inc hl			;7dc4
	ld a,(0e9c3h)		;7dc5   ; su color
	call escribe		;7dc8   ; -> WRTVRM
	ld de,0dcc4h		;7dcb   ; y su punto del radar, fuera
	ld hl,(0e9c1h)		;7dce   ; 0xE9C1: el avion que aterriza
	and a			;7dd1   ; sin acarreo, para restar
	sbc hl,de		;7dd2
	add hl,hl			;7dd4   ; por 4
	add hl,hl			;7dd5
	ex de,hl			;7dd6
	ld hl,01b4ch		;7dd7
	and a			;7dda   ; sin acarreo, para restar
	sbc hl,de		;7ddb
	ld a,0d2h		;7ddd   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;7ddf   ; -> WRTVRM
	ret			;7de2
pinta_aproximacion:		; El lateral del barco, las luces y la linea de bajada
	call apaga_radar		;7de3   ; sin antena
	ld a,001h		;7de6
	ld (0ec1bh),a		;7de8   ; 0xEC1B: 1: no hay mar
	ld (0decch),a		;7deb   ; 0xDECC: 1: hay una foto en el cuadro verde
	ld hl,01b00h		;7dee   ; guarda los 32 sprites
	ld de,0e9d8h		;7df1   ; 0xE9D8: los sprites de la cubierta
	ld bc,00080h		;7df4
	call ldirmv		;7df7   ; -> BC bytes de la VRAM
	ld hl,01b00h		;7dfa   ; y los esconde
	ld bc,00080h		;7dfd   ; 128 bytes
	ld a,0d2h		;7e00   ; todo a 0xD2
	call filvrm		;7e02   ; -> Llena de A BC bytes desde HL
	ld hl,0d25bh		;7e05   ; 0xD25B: aviones de lado, luces, chapuzon y la popa
	ld de,03800h		;7e08   ; los patrones de los sprites
	ld bc,00800h		;7e0b   ; 2048 bytes
	call ldirvm		;7e0e   ; -> BC bytes de
	ld hl,00400h		;7e11   ; borra de la fila 4 a la 12
	ld bc,00900h		;7e14   ; 2304 bytes
	xor a			;7e17   ; todo a 0x00
	call filvrm		;7e18   ; -> Llena de A BC bytes desde HL
	ld hl,02400h		;7e1b   ; desde 0x2400 de la VRAM
	ld bc,00900h		;7e1e   ; azul claro para el cielo
	ld a,0f5h		;7e21   ; todo a 0xF5
	call filvrm		;7e23   ; -> Llena de A BC bytes desde HL
	ld hl,02305h		;7e26   ; a la derecha, el costado del cuadro
	ld de,00006h		;7e29
	ld b,020h		;7e2c
	ld a,0f5h		;7e2e   ; el valor que va a la VRAM: 245
L_7E30:
	call wrtvrm		;7e30   ; -> A en HL
	inc hl			;7e33
	call wrtvrm		;7e34   ; -> A en HL
	inc hl			;7e37
	call wrtvrm		;7e38   ; -> A en HL
	add hl,de			;7e3b
	djnz L_7E30		;7e3c
	ld hl,02358h		;7e3e   ; desde 0x2358 de la VRAM
	ld bc,00050h		;7e41   ; 80 bytes
	ld a,0f5h		;7e44   ; todo a 0xF5
	call filvrm		;7e46   ; -> Llena de A BC bytes desde HL
	ld hl,0ea58h		;7e49   ; estrellas o destellos: puntos sueltos
L_7E4C:
	ld e,(hl)			;7e4c
	inc hl			;7e4d
	ld d,(hl)			;7e4e
	inc hl			;7e4f
	ld a,d			;7e50   ; queda algo?
	or e			;7e51
	jr z,L_7E71		;7e52
	ex de,hl			;7e54   ; cada uno en su byte
	xor a			;7e55   ; el valor que va a la VRAM: 0
	call wrtvrm		;7e56   ; -> A en HL
	push hl			;7e59
	ld bc,00d00h		;7e5a   ; los de abajo, sobre el agua
	and a			;7e5d   ; sin acarreo, para restar
	sbc hl,bc		;7e5e
	pop hl			;7e60
	ex de,hl			;7e61
	jr c,L_7E4C		;7e62
	ex de,hl			;7e64
	ld bc,02000h		;7e65   ; la tabla de colores
	add hl,bc			;7e68
	ld a,0f4h		;7e69   ; el valor que va a la VRAM: 244
	call wrtvrm		;7e6b   ; -> A en HL
	ex de,hl			;7e6e
	jr L_7E4C		;7e6f
L_7E71:
	call cuadro_blanco		;7e71   ; el cuadro del centro, para las luces
	ld de,0110ch		;7e74   ; las siete lamparas apagadas
	ld c,071h		;7e77   ; celeste sobre negro
	ld hl,0ea78h		;7e79   ; 0xEA78: la lampara
L_7E7C:
	push de			;7e7c
	xor a			;7e7d   ; el caracter 0
	call letra		;7e7e   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
	pop de			;7e81
	inc e			;7e82
	ld a,e			;7e83
	cp 010h		;7e84   ; es distinto de 16
	jr nz,L_7E8A		;7e86
	ld e,012h		;7e88
L_7E8A:
	cp 016h		;7e8a   ; es distinto de 22
	jr nz,L_7E7C		;7e8c
	ld hl,0eb80h		;7e8e   ; 0xEB80: 16 sprites, 15 luces... y la popa, los tres ultimos
	ld de,01b04h		;7e91   ; a la VRAM, 0x1B04
	ld bc,00040h		;7e94   ; 64 bytes
	call ldirvm		;7e97   ; -> BC bytes de
	ld hl,01b00h		;7e9a   ; el avion, todavia no
	ld a,0d2h		;7e9d   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;7e9f   ; -> WRTVRM
	inc hl			;7ea2
	xor a			;7ea3   ; el valor que va a la VRAM: 0
	call escribe		;7ea4   ; -> WRTVRM
	inc hl			;7ea7
	ld a,044h		;7ea8   ; el valor que va a la VRAM: 68
	call escribe		;7eaa   ; -> WRTVRM
	inc hl			;7ead   ; algunos colores no se ven sobre el cielo: 5 pasa a 7...
	ld a,(0e9c3h)		;7eae   ; 0xE9C3: el color de su clase
	cp 005h		;7eb1   ; es distinto de 5
	jr nz,L_7EB7		;7eb3
	ld a,007h		;7eb5
L_7EB7:
	cp 00ch		;7eb7   ; ...12 a 3...
	jr nz,L_7EBD		;7eb9
	ld a,003h		;7ebb
L_7EBD:
	cp 00dh		;7ebd   ; ...y 13 a 9
	jr nz,L_7EC3		;7ebf
	ld a,009h		;7ec1   ; el valor que va a la VRAM: 9
L_7EC3:
	call escribe		;7ec3   ; -> WRTVRM
	ld de,0000ah		;7ec6   ; la linea buena, punto a punto
L_7EC9:
	push de			;7ec9
	ld hl,0ea80h		;7eca   ; su altura
	add hl,de			;7ecd
	ld d,e			;7ece
	ld e,(hl)			;7ecf
	inc e			;7ed0
	ld c,000h		;7ed1
	call punto		;7ed3   ; -> Un punto en X = D, Y = E
	pop de			;7ed6
	ld a,e			;7ed7   ; de 16 en 16
	add a,010h		;7ed8
	ld e,a			;7eda
	jr nc,L_7EC9		;7edb
	ret			;7edd

; ----------------------------------------------------------------------
; ===== LA VRAM =====
; Copias de las rutinas de la BIOS (SETRD, SETWRT, FILVRM, WRTVRM, RDVRM, CHGCLR, WRTVDP, LDIRMV, LDIRVM, CALPAT y CALATR), para no depender de que la pagina 0 sea la BIOS. Los puertos salen de 0x0006 y 0x0007.
; Resto: un `call` a 0xEBC2, que cerraria las interrupciones mientras durase la rutina de quien llama. Hay otro delante de 0x7EF6. Todos entran tres bytes mas alla.
; ----------------------------------------------------------------------
muerta_di1:
	call muerta_con_di		;7ede
setrd:		; Prepara la VRAM para leer desde HL
	push af			;7ee1   ; lo guarda para luego
	push bc			;7ee2
	ld a,(0ebc1h)		;7ee3   ; 0xEBC1: el puerto para escribir
	ld c,a			;7ee6   ; el puerto de datos
	inc c			;7ee7
	ld a,l			;7ee8   ; y el siguiente: el de ordenes
	out (c),a		;7ee9   ; al VDP
	ld a,h			;7eeb
	and 03fh		;7eec   ; bits 6 y 7 a 0: leer
	out (c),a		;7eee   ; al VDP
	pop bc			;7ef0   ; lo que se guardo
	pop af			;7ef1
	ret			;7ef2
muerta_di2:
	call muerta_con_di		;7ef3
setwrt:		; Prepara la VRAM para escribir desde HL
	push af			;7ef6   ; lo guarda para luego
	push bc			;7ef7
	ld a,(0ebc1h)		;7ef8   ; 0xEBC1: el puerto para escribir
	ld c,a			;7efb
	inc c			;7efc
	ld a,l			;7efd
	out (c),a		;7efe   ; al VDP
	ld a,h			;7f00
	and 03fh		;7f01   ; de 0 a 63
	or 040h		;7f03
	out (c),a		;7f05   ; bit 6: escribir
	pop bc			;7f07   ; lo que se guardo
	pop af			;7f08
	ret			;7f09
filvrm:		; Llena de A BC bytes desde HL
	di			;7f0a
L_7F0B:
	call setwrt		;7f0b   ; -> Prepara la VRAM para escribir desde HL
	push de			;7f0e   ; lo que falta
	push bc			;7f0f
	push af			;7f10
	ld d,b			;7f11
	ld e,c			;7f12
	ld a,(0ebc1h)		;7f13   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f16
L_7F17:
	pop af			;7f17   ; uno a uno
	out (c),a		;7f18   ; al VDP
	push af			;7f1a   ; DE cuenta hacia atras
	dec de			;7f1b
	ld a,d			;7f1c   ; queda algo?
	or e			;7f1d
	jr nz,L_7F17		;7f1e
	pop af			;7f20   ; y de vuelta
	pop bc			;7f21
	pop de			;7f22
	ei			;7f23
	ret			;7f24
wrtvrm:		; A en HL
	di			;7f25
wrtvrm_di:
	push bc			;7f26   ; lo guarda para luego
	push af			;7f27
	ld a,(0ebc1h)		;7f28   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f2b
	inc c			;7f2c
	ld a,l			;7f2d
	out (c),a		;7f2e   ; al VDP
	ld a,h			;7f30
	and 03fh		;7f31   ; de 0 a 63
	or 040h		;7f33   ; bit 6: escribir
	out (c),a		;7f35   ; al VDP
	ld a,(0ebc1h)		;7f37   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f3a
	pop af			;7f3b
	out (c),a		;7f3c   ; al VDP
	pop bc			;7f3e
	ei			;7f3f
	ret			;7f40
rdvrm:		; A = lo que hay en HL
	di			;7f41
rdvrm_di:
	push bc			;7f42   ; lo mismo que RDVRM
	ld a,(0ebc1h)		;7f43   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f46
	inc c			;7f47
	ld a,l			;7f48
	out (c),a		;7f49   ; al VDP
	ld a,h			;7f4b
	and 03fh		;7f4c   ; de 0 a 63
	out (c),a		;7f4e   ; al VDP
	ld a,(0ebc0h)		;7f50   ; 0xEBC0: el puerto para leer
	ld c,a			;7f53
	in a,(c)		;7f54
	pop bc			;7f56
	ei			;7f57
	ret			;7f58

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: las dos rutinas anteriores otra vez, sin di ni ei.
; ----------------------------------------------------------------------
muerta_wrtvrm:
	push bc			;7f59   ; lo guarda para luego
	push af			;7f5a
	ld a,(0ebc1h)		;7f5b   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f5e
	inc c			;7f5f
	ld a,l			;7f60
	out (c),a		;7f61   ; al VDP
	ld a,h			;7f63
	and 03fh		;7f64   ; de 0 a 63
	or 040h		;7f66
	out (c),a		;7f68   ; al VDP
	ld a,(0ebc1h)		;7f6a   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f6d
	pop af			;7f6e
	out (c),a		;7f6f   ; al VDP
	pop bc			;7f71
	ret			;7f72
muerta_rdvrm:
	push bc			;7f73
	ld a,(0ebc1h)		;7f74   ; 0xEBC1: el puerto para escribir
	ld c,a			;7f77
	inc c			;7f78
	ld a,l			;7f79
	out (c),a		;7f7a   ; al VDP
	ld a,h			;7f7c
	and 03fh		;7f7d   ; de 0 a 63
	out (c),a		;7f7f   ; al VDP
	ld a,(0ebc0h)		;7f81   ; 0xEBC0: el puerto para leer
	ld c,a			;7f84
	in a,(c)		;7f85
	pop bc			;7f87
	ret			;7f88
chgclr:		; Tinta, fondo y borde, de 0xF3E9 a 0xF3EB
	di			;7f89
	ld a,(0fcafh)		;7f8a   ; 0xFCAF: el modo de pantalla
	dec a			;7f8d   ; SCREEN 0: tinta y fondo van al registro 7
	jp m,L_7FAB		;7f8e
	push af			;7f91   ; los demas: el borde
	call solo_borde		;7f92   ; -> el borde
	pop af			;7f95
	ret nz			;7f96   ; y si es SCREEN 1, ademas la tabla de colores
	ld a,(0f3e9h)		;7f97   ; los colores de SCREEN 1
	add a,a			;7f9a   ; por 16
	add a,a			;7f9b
	add a,a			;7f9c
	add a,a			;7f9d
	ld hl,0f3eah		;7f9e   ; tinta x 16 + fondo
	or (hl)			;7fa1
	ld hl,(0f3bfh)		;7fa2
	ld bc,00020h		;7fa5   ; 32 bytes
	jp L_7F0B		;7fa8
L_7FAB:
	ld a,(0f3e9h)		;7fab   ; 0xF3E9: tinta
	add a,a			;7fae   ; por 16
	add a,a			;7faf
	add a,a			;7fb0
	add a,a			;7fb1
	ld hl,0f3eah		;7fb2   ; 0xF3EA: fondo
	or (hl)			;7fb5
	ld b,a			;7fb6
	jr L_7FBC		;7fb7
solo_borde:		; el borde
	ld a,(0f3ebh)		;7fb9   ; 0xF3EB: borde
L_7FBC:
	ld b,a			;7fbc
	ld c,007h		;7fbd   ; registro 7
	jp wrtvdp_di		;7fbf
wrtvdp:		; B en el registro C
	di			;7fc2
wrtvdp_di:
	push de			;7fc3   ; lo guarda para luego
	push bc			;7fc4
	ld d,b			;7fc5
	ld e,c			;7fc6
	ld a,(0ebc1h)		;7fc7   ; 0xEBC1: el puerto para escribir
	inc a			;7fca
	ld c,a			;7fcb
	out (c),d		;7fcc   ; al VDP
	ld a,e			;7fce
	or 080h		;7fcf   ; bit 7: es un registro
	out (c),a		;7fd1   ; al VDP
	push hl			;7fd3
	ld a,d			;7fd4
	ld d,000h		;7fd5
	ld hl,0f3dfh		;7fd7   ; y su copia, desde 0xF3DF
	add hl,de			;7fda
	ld (hl),a			;7fdb
	pop hl			;7fdc   ; y de vuelta
	pop bc			;7fdd
	pop de			;7fde
	ei			;7fdf
	ret			;7fe0

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: jp a RDVDP de la BIOS.
; ----------------------------------------------------------------------
muerta_rdvdp:
	jp 0013eh		;7fe1   ; BIOS RDVDP - Reads VDP status register
ldirmv:		; BC bytes de la VRAM (HL) a la RAM (DE)
	di			;7fe4
	push af			;7fe5   ; los registros, a la pila
	push hl			;7fe6
	push de			;7fe7
	push bc			;7fe8
	push de			;7fe9
	push bc			;7fea
	call setrd		;7feb   ; -> Prepara la VRAM para leer desde HL
	ld a,(0ebc0h)		;7fee   ; 0xEBC0: el puerto para leer
	ld c,a			;7ff1
	pop de			;7ff2   ; lo que se guardo
	pop hl			;7ff3
L_7FF4:
	ini		;7ff4   ; uno a uno
	dec de			;7ff6   ; DE cuenta
	ld a,d			;7ff7   ; queda algo?
	or e			;7ff8
	jr nz,L_7FF4		;7ff9
	pop bc			;7ffb   ; y de vuelta
	pop de			;7ffc
	pop hl			;7ffd
	pop af			;7ffe
	ei			;7fff
	ret			;8000
ldirvm:		; BC bytes de (HL) a la VRAM (DE)
	di			;8001
	push af			;8002   ; los registros, a la pila
	push hl			;8003
	push de			;8004
	push bc			;8005
	push hl			;8006
	push bc			;8007
	ex de,hl			;8008
	call setwrt		;8009   ; -> Prepara la VRAM para escribir desde HL
	ld a,(0ebc1h)		;800c   ; 0xEBC1: el puerto para escribir
	ld c,a			;800f
	pop de			;8010   ; lo que se guardo
	pop hl			;8011
L_8012:
	outi		;8012   ; uno a uno
	dec de			;8014   ; DE cuenta
	ld a,d			;8015   ; queda algo?
	or e			;8016
	jr nz,L_8012		;8017
	pop bc			;8019   ; y de vuelta
	pop de			;801a
	pop hl			;801b
	pop af			;801c
	ei			;801d
	ret			;801e
ldirvm_di:		; Igual, y deja las interrupciones cerradas: para copiar desde la pagina 0 del cartucho
	di			;801f
	push af			;8020   ; los registros, a la pila
	push hl			;8021
	push de			;8022
	push bc			;8023
	push hl			;8024
	push bc			;8025
	ex de,hl			;8026
	call setwrt		;8027   ; -> Prepara la VRAM para escribir desde HL
	ld a,(0ebc1h)		;802a   ; 0xEBC1: el puerto para escribir
	ld c,a			;802d
	pop de			;802e   ; lo que se guardo
	pop hl			;802f
L_8030:
	outi		;8030   ; escribe uno
	dec de			;8032   ; DE cuenta
	ld a,d			;8033   ; queda algo?
	or e			;8034
	jr nz,L_8030		;8035
	pop bc			;8037   ; y de vuelta
	pop de			;8038
	pop hl			;8039
	pop af			;803a
	ret			;803b
lee_puertos:		; Los puertos del VDP, de 0x0006 y 0x0007 a 0xEBC0
	ld hl,(00006h)		;803c
	ld (0ebc0h),hl		;803f   ; 0xEBC0: el puerto para leer
	ret			;8042
escribe:		; WRTVRM
	di			;8043
	jp wrtvrm_di		;8044
lee:		; RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	di			;8047
	ld a,l			;8048
	and a			;8049
	jp nz,rdvrm_di		;804a
	ld a,h			;804d   ; 0x1B00?
	cp 01bh		;804e   ; es distinto de 27
	jp nz,rdvrm_di		;8050
	ld a,(0def5h)		;8053   ; parpadea?
	and a			;8056   ; 0?
	jp z,rdvrm_di		;8057
	ld a,(0defeh)		;805a   ; la buena esta en 0xDEFE
	ei			;805d
	ret			;805e
sprite_a_ram:		; Los 4 bytes del sprite A, a HL; A y HL pasan al siguiente
	di			;805f
	inc a			;8060
	push af			;8061   ; los registros, a la pila
	push bc			;8062
	push de			;8063
	push hl			;8064
	dec a			;8065
	call calatr		;8066   ; -> HL, el sitio del sprite A en la VRAM
	pop de			;8069   ; la Y, que puede estar parpadeando
	call lee		;806a   ; -> RDVRM, salvo si se pide la Y del sprite 0 mientras parpadea
	ld (de),a			;806d
	inc hl			;806e
	inc de			;806f
	ld b,003h		;8070   ; y los otros tres
L_8072:
	call rdvrm		;8072   ; los otros tres bytes
	ld (de),a			;8075
	inc de			;8076
	inc hl			;8077
	djnz L_8072		;8078
	ex de,hl			;807a
	pop de			;807b   ; y de vuelta
	pop bc			;807c
	pop af			;807d
	ei			;807e
	ret			;807f
sprite_a_vram:		; Al reves
	di			;8080
	inc a			;8081
	push af			;8082   ; los registros, a la pila
	push bc			;8083
	push de			;8084
	push hl			;8085
	dec a			;8086
	call calatr		;8087   ; -> HL, el sitio del sprite A en la VRAM
	pop de			;808a
	ld a,(de)			;808b
	call escribe		;808c   ; -> WRTVRM
	inc de			;808f
	inc hl			;8090
	ld b,003h		;8091
L_8093:
	ld a,(de)			;8093   ; los otros tres bytes
	call wrtvrm		;8094   ; -> A en HL
	inc de			;8097
	inc hl			;8098
	djnz L_8093		;8099
	ex de,hl			;809b
	pop de			;809c   ; y de vuelta
	pop bc			;809d
	pop af			;809e
	ei			;809f
	ret			;80a0
muerta_ret:		; Dos ret sueltos
	ret			;80a1
L_80A2:
	ret			;80a2

; ----------------------------------------------------------------------
; Codigo que no se ejecuta: de una direccion de la tabla de patrones al numero de sprite.
; ----------------------------------------------------------------------
muerta_numero_de_patron:
	push de			;80a3   ; la direccion menos el principio de la tabla...
	push hl			;80a4
	ld hl,0f3e4h		;80a5   ; 0xF3E4: el byte alto de la tabla de atributos
	ld d,(hl)			;80a8
	ld e,000h		;80a9
	srl d		;80ab   ; el par, entre 2
	rr e		;80ad
	pop hl			;80af
	push hl			;80b0
	sbc hl,de		;80b1
	srl h		;80b3   ; ...entre 32
	rr l		;80b5
	srl h		;80b7   ; el par, entre 2
	rr l		;80b9
	ld a,l			;80bb
	pop hl			;80bc   ; lo que se guardo
	pop de			;80bd
	ret			;80be
calatr:		; HL, el sitio del sprite A en la VRAM
	push de			;80bf   ; lo guarda para luego
	push af			;80c0
	ld hl,0f3e4h		;80c1   ; MSB de la tabla de atributos
	ld d,(hl)			;80c4
	ld e,000h		;80c5
	srl d		;80c7   ; el par, entre 2
	rr e		;80c9
	pop af			;80cb
	push af			;80cc
	ld l,a			;80cd
	ld h,000h		;80ce   ; x 4
	sla l		;80d0   ; por 2
	rl h		;80d2
	sla l		;80d4   ; por 2
	rl h		;80d6
	add hl,de			;80d8
	pop af			;80d9   ; lo que se guardo
	pop de			;80da
	ret			;80db
desempaqueta:		; HL, parejas (veces, byte), a la VRAM en DE, hasta BC bytes
	di			;80dc
	ex de,hl			;80dd
	ld (0ebd6h),bc		;80de   ; BC, lo que falta
	ld a,(00007h)		;80e2
	inc a			;80e5
	ld c,a			;80e6
	ld a,l			;80e7
	out (c),a		;80e8   ; al VDP
	ld a,h			;80ea
	and 03fh		;80eb   ; de 0 a 63
	or 040h		;80ed
	out (c),a		;80ef   ; al VDP
	ld a,(00007h)		;80f1
	ld c,a			;80f4
L_80F5:
	ld a,(de)			;80f5   ; las veces
	ld b,a			;80f6
	inc de			;80f7
L_80F8:
	push bc			;80f8   ; el byte
	ld a,(de)			;80f9
	out (c),a		;80fa   ; al VDP
	ld bc,(0ebd6h)		;80fc   ; uno menos
	dec bc			;8100
	ld (0ebd6h),bc		;8101   ; 0xEBD6: lo que falta por desempaquetar
	ld a,b			;8105   ; queda algo?
	or c			;8106
	pop bc			;8107
	jr z,L_8110		;8108
	inc hl			;810a
	djnz L_80F8		;810b
	inc de			;810d
	jr L_80F5		;810e
L_8110:
	ei			;8110   ; fin
	ret			;8111

; ----------------------------------------------------------------------
; ===== LOS MISILES CONTRA EL BARCO =====
; Si el barco se acerca a las islas (0xDD6F) le disparan. Son tres como mucho; cada uno, tres bytes en 0xEBD8: por que lados le falta llegar, y a que distancia esta en X y en Y.
; ----------------------------------------------------------------------
misiles_enemigos:		; los misiles contra el barco
	ld a,(0ebe3h)		;8112   ; una de cada 16 vueltas
	dec a			;8115
	ld (0ebe3h),a		;8116   ; 0xEBE3: una de cada 16
	ret nz			;8119
	ld a,010h		;811a
	ld (0ebe3h),a		;811c   ; 0xEBE3: una de cada 16
	ld a,(0dd6fh)		;811f   ; fuera de la zona, la cadencia vuelve a empezar
	and a			;8122   ; 0?
	jr nz,L_812F		;8123
	ld a,025h		;8125   ; 37 vueltas entre disparos
	ld (0ebe2h),a		;8127   ; 0xEBE2: la cadencia
	ld a,001h		;812a
	ld (0ebe1h),a		;812c   ; 0xEBE1: lo que falta para el siguiente
L_812F:
	ld hl,0ebd8h		;812f   ; los tres
	ld b,003h		;8132
L_8134:
	ld a,(hl)			;8134   ; en marcha?
	and a			;8135
	jr z,L_8145		;8136
	push bc			;8138   ; lo guarda para luego
	push hl			;8139
	call acerca_misil		;813a   ; -> Dos pixeles por vuelta, o uno
	pop hl			;813d   ; lo que se guardo
	pop bc			;813e
L_813F:
	inc hl			;813f   ; 3 bytes mas alla
	inc hl			;8140
	inc hl			;8141
	djnz L_8134		;8142   ; hasta acabar
	ret			;8144
L_8145:
	ld a,(0dd6fh)		;8145   ; hueco: si esta en la zona...
	and a			;8148   ; 0?
	jr z,L_813F		;8149
	ld a,(0ebe1h)		;814b   ; ...y ya toca...
	dec a			;814e
	ld (0ebe1h),a		;814f   ; 0xEBE1: lo que falta para el siguiente
	jr nz,L_813F		;8152
	ld a,(0ebe2h)		;8154   ; cada vez disparan antes: 6 vueltas menos
	cp 007h		;8157   ; es menor que 7
	jr c,L_8160		;8159
	sub 006h		;815b   ; hasta 7
	ld (0ebe2h),a		;815d   ; 0xEBE2: la cadencia
L_8160:
	ld (0ebe1h),a		;8160   ; 0xEBE1: lo que falta para el siguiente
sale_misil:		; De que lados viene
	ld a,(0dd6fh)		;8163   ; 0xDD6F: si esta en la zona de las islas, y por que lados
	ld (hl),a			;8166   ; 61 pixeles a la derecha
	ld de,00000h		;8167
	bit 0,a		;816a
	jr z,L_8170		;816c
	ld e,03dh		;816e
L_8170:
	bit 1,a		;8170   ; o a la izquierda
	jr z,L_8176		;8172
	ld e,0c3h		;8174
L_8176:
	bit 2,a		;8176   ; 32 por debajo
	jr z,L_817C		;8178
	ld d,020h		;817a
L_817C:
	bit 3,a		;817c   ; o 28 por encima
	jr z,L_8182		;817e
	ld d,0e4h		;8180
L_8182:
	push bc			;8182   ; los registros, a la pila
	push de			;8183
	push hl			;8184
	ld a,(hl)			;8185   ; en que lado esta mas lejos
	bit 0,a		;8186
	jr z,L_8193		;8188
	ld hl,(0dd65h)		;818a   ; 0xDD65: la X del barco
	ld de,01000h		;818d
	add hl,de			;8190
	jr L_8196		;8191
L_8193:
	ld hl,(0dd65h)		;8193   ; 0xDD65: la X del barco
L_8196:
	ld de,(0dbafh)		;8196   ; respecto al centro de las islas
	and a			;819a   ; sin acarreo, para restar
	sbc hl,de		;819b
	ld de,01000h		;819d
	and a			;81a0   ; sin acarreo, para restar
	sbc hl,de		;81a1
	call sin_signo		;81a3   ; el valor absoluto
	ld b,h			;81a6
	ld c,l			;81a7
	bit 2,a		;81a8
	jr z,L_81B5		;81aa
	ld hl,(0dd67h)		;81ac   ; 0xDD67: la Y del barco
	ld de,01000h		;81af
	add hl,de			;81b2
	jr L_81B8		;81b3
L_81B5:
	ld hl,(0dd67h)		;81b5   ; 0xDD67: la Y del barco
L_81B8:
	ld de,(0dbb1h)		;81b8   ; 0xDBB1: la Y de la esquina de las islas
	and a			;81bc   ; sin acarreo, para restar
	sbc hl,de		;81bd
	ld de,01000h		;81bf
	and a			;81c2   ; sin acarreo, para restar
	sbc hl,de		;81c3
	call sin_signo		;81c5   ; y en Y
	and a			;81c8   ; la mayor de las dos distancias llega entera; la otra, al azar
	sbc hl,bc		;81c9
	jr nc,L_81E7		;81cb
	pop hl			;81cd   ; y de vuelta
	pop de			;81ce   ; manda la X
	pop bc			;81cf
	bit 7,d		;81d0
	jr nz,L_81DE		;81d2
	ld a,020h		;81d4   ; hasta 32
	call azar_hasta_32		;81d6   ; -> De 0 a A - 1
	cpl			;81d9   ; del reves
	add a,d			;81da
	ld d,a			;81db
	jr L_81FF		;81dc
L_81DE:
	ld a,01ch		;81de   ; hasta 28
	call azar_hasta_32		;81e0   ; -> De 0 a A - 1
	add a,d			;81e3
	ld d,a			;81e4
	jr L_81FF		;81e5
L_81E7:
	pop hl			;81e7   ; manda la Y
	pop de			;81e8
	pop bc			;81e9
	bit 7,e		;81ea
	jr nz,L_81F8		;81ec
	ld a,03dh		;81ee   ; hasta 61
	call azar_hasta_64		;81f0   ; -> un numero al azar que no llegue a A
	cpl			;81f3   ; del reves
	add a,e			;81f4
	ld e,a			;81f5
	jr L_81FF		;81f6
L_81F8:
	ld a,03dh		;81f8
	call azar_hasta_64		;81fa   ; -> un numero al azar que no llegue a A
	add a,e			;81fd
	ld e,a			;81fe
L_81FF:
	inc hl			;81ff   ; lo apunta
	ld (hl),e			;8200
	inc hl			;8201
	ld (hl),d			;8202
	dec hl			;8203   ; 2 bytes mas atras
	dec hl			;8204
	jp L_8134		;8205
acerca_misil:		; Dos pixeles por vuelta, o uno
	inc hl			;8208
	ld e,(hl)			;8209
	inc hl			;820a
	ld d,(hl)			;820b
	dec hl			;820c   ; 2 bytes mas atras
	dec hl			;820d   ; donde estaba
	call quita_misil		;820e   ; borra el punto
	bit 0,(hl)		;8211   ; ha llegado por la derecha?
	jr z,L_821D		;8213
	dec e			;8215
	jr z,L_821B		;8216
	dec e			;8218
	jr nz,L_821D		;8219
L_821B:
	res 0,(hl)		;821b
L_821D:
	bit 1,(hl)		;821d   ; por la izquierda?
	jr z,L_8229		;821f
	inc e			;8221
	jr z,L_8227		;8222
	inc e			;8224
	jr nz,L_8229		;8225
L_8227:
	res 1,(hl)		;8227
L_8229:
	bit 2,(hl)		;8229   ; por abajo?
	jr z,L_8232		;822b
	dec d			;822d
	jr nz,L_8232		;822e
	res 2,(hl)		;8230
L_8232:
	bit 3,(hl)		;8232   ; por arriba?
	jr z,L_823B		;8234
	inc d			;8236
	jr nz,L_823B		;8237
	res 3,(hl)		;8239
L_823B:
	ld a,d			;823b   ; ha llegado al centro?
	or e			;823c
	jr z,L_8247		;823d
	inc hl			;823f   ; no: el punto nuevo
	ld (hl),e			;8240
	inc hl			;8241
	ld (hl),d			;8242
	call pon_misil		;8243   ; -> su punto
	ret			;8246
L_8247:
	ld (hl),000h		;8247   ; SI: dos puntos de danio
	ld a,(0dd70h)		;8249   ; 0xDD70: los danios
	add a,002h		;824c
	ld (0dd70h),a		;824e   ; 0xDD70: los danios
	ld (0dd79h),a		;8251   ; 0xDD79: 1: hay que repintar la barra
	call guarda_psg		;8254   ; -> Los 14 registros, a 0xDF9C
	call ruido_si_se_puede		;8257   ; la explosion
	ld a,r		;825a   ; en un sitio al azar de la cubierta
	ld d,a			;825c
	ld a,(0fc9eh)		;825d   ; 0xFC9E: JIFFY
	add a,d			;8260
	and 07fh		;8261   ; de 0 a 127
	add a,048h		;8263
L_8265:
	cp 0a8h		;8265   ; X
	jr c,L_826C		;8267
	dec a			;8269   ; hasta 168
	jr L_8265		;826a
L_826C:
	ld e,a			;826c   ; Y
	ld a,d			;826d
	and 03fh		;826e   ; de 0 a 63
	add a,020h		;8270
L_8272:
	cp 050h		;8272   ; es menor que 80
	jr c,L_8279		;8274
	dec a			;8276   ; hasta 80
	jr L_8272		;8277
L_8279:
	ld d,a			;8279   ; se ve en la cubierta?
	ld a,(0dcb9h)		;827a   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;827d   ; 0?
	jp nz,L_8328		;827e
	push hl			;8281   ; sprite 28
	push de			;8282
	push bc			;8283
	ld hl,01b73h		;8284
	ld a,001h		;8287   ; el valor que va a la VRAM: 1
	call escribe		;8289   ; -> WRTVRM
	dec hl			;828c
	ld a,0bch		;828d   ; el valor que va a la VRAM: 188
	call escribe		;828f   ; su sitio
	dec hl			;8292
	ld a,e			;8293
	call escribe		;8294   ; -> WRTVRM
	dec hl			;8297
	ld a,d			;8298
	call escribe		;8299   ; -> WRTVRM
	ld hl,0ae34h		;829c   ; 0xAE34: los ocho dibujos
	ld de,03de0h		;829f   ; los patrones BC a BF
	ld bc,00020h		;82a2   ; 32 bytes
	call ldirvm		;82a5   ; -> BC bytes de
	add hl,bc			;82a8
	ei			;82a9   ; cuatro cuadros cada uno
	ld b,007h		;82aa
L_82AC:
	halt			;82ac   ; un cuadro
	halt			;82ad   ; un cuadro
	halt			;82ae   ; un cuadro
	halt			;82af   ; un cuadro
	push bc			;82b0   ; los registros, a la pila
	push de			;82b1
	push hl			;82b2
	call pinta_reloj		;82b3   ; -> HH
	pop hl			;82b6   ; lo que se guardo
	pop de			;82b7
	ld bc,00020h		;82b8   ; 32 bytes
	call ldirvm		;82bb   ; -> BC bytes de
	add hl,bc			;82be
	pop bc			;82bf
	djnz L_82AC		;82c0
	ld a,(0dcb5h)		;82c2   ; llevaba un avion a remolque?
	and a			;82c5   ; 0?
	jr z,L_831B		;82c6
	call estado_del_avion		;82c8   ; su sprite
	ld a,(hl)			;82cb
	and 00ch		;82cc   ; bits 2 y 3: el sprite
	srl a		;82ce   ; entre 4
	srl a		;82d0
	add a,002h		;82d2
	ld c,a			;82d4
	ld b,01ch		;82d5   ; a menos de 10
	ld de,00a0ah		;82d7   ; a menos de 10 pixeles en X y de 10 en Y
	call se_tocan		;82da   ; -> A = 0 si los sprites B y C estan a menos de E en Y y de D en X
	and a			;82dd
	jr nz,L_831B		;82de
	push bc			;82e0   ; lo ha alcanzado
	call ruido_si_se_puede		;82e1   ; -> En el despegue no
	ei			;82e4
	ld b,00ch		;82e5
L_82E7:
	halt			;82e7   ; un cuadro
	push bc			;82e8
	call pinta_reloj		;82e9   ; -> HH
	pop bc			;82ec
	djnz L_82E7		;82ed
	pop bc			;82ef   ; fuera
	ld b,000h		;82f0
	ld h,b			;82f2
	ld l,c			;82f3
	add hl,hl			;82f4   ; por 4
	add hl,hl			;82f5
	ld de,01b00h		;82f6   ; el sprite 0: la Y
	add hl,de			;82f9
	ld a,0d2h		;82fa   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;82fc   ; -> WRTVRM
	ld a,c			;82ff   ; su plaza, libre
	sub 002h		;8300
	ld c,a			;8302
	ld hl,0db94h		;8303   ; 0xDB94: los tres sprites de cubierta
	add hl,bc			;8306
	ld (hl),000h		;8307
	call estado_del_avion		;8309   ; perdido
	ld (hl),0ffh		;830c
	xor a			;830e
	ld (0dcb5h),a		;830f   ; 0xDCB5: el avion a remolque
	ld (0decch),a		;8312   ; 0xDECC: 1: hay una foto en el cuadro verde
	call cuadro_verde		;8315   ; -> El cuadro vacio, verde
	call pinta_rumbo		;8318   ; -> El barquito del centro del cuadro verde, en 16 rumbos
L_831B:
	ld hl,01b70h		;831b   ; y la explosion, fuera
	ld a,0d2h		;831e   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;8320   ; -> WRTVRM
	pop bc			;8323   ; y de vuelta
	pop de			;8324
	pop hl			;8325
	jr L_8328		;8326
L_8328:
	ld hl,0dcb8h		;8328   ; y los que estaban aparcados?
	ld b,003h		;832b
L_832D:
	ld a,(hl)			;832d
	and a			;832e
	call nz,alcanza_aparcado		;832f   ; -> El de la plaza B
	dec hl			;8332
	djnz L_832D		;8333
	ld a,(0dd64h)		;8335   ; el sonido que habia
	and a			;8338   ; 0?
	jr z,L_833F		;8339
	call repone_psg		;833b   ; -> los registros del PSG, como estaban
	ret			;833e
L_833F:
	ld a,(0de8ch)		;833f   ; 0xDE8C: 1: el motor suena
	and a			;8342   ; 0?
	jr z,L_834D		;8343
	xor a			;8345
	ld (0de8ch),a		;8346   ; 0xDE8C: 1: el motor suena
	call motor_suena		;8349   ; -> el motor del camion, en marcha
	ret			;834c
L_834D:
	call calla		;834d   ; -> Todos los registros a 0 y los tres canales cerrados
	ret			;8350
alcanza_aparcado:		; El de la plaza B
	push hl			;8351   ; lo guarda para luego
	push bc			;8352
	dec b			;8353
	ld c,b			;8354
	ld b,000h		;8355
	ld hl,0ebe4h		;8357   ; 0xEBE4: Y y X de las tres plazas
	add hl,bc			;835a
	add hl,bc			;835b
	ld c,(hl)			;835c
	inc hl			;835d
	ld b,(hl)			;835e
	ld a,b			;835f   ; a menos de 10 en Y
	sub d			;8360
	jr nc,L_8365		;8361
	neg		;8363   ; sin signo
L_8365:
	cp 00ah		;8365   ; llega a 10
	jr nc,L_8373		;8367
	ld a,c			;8369   ; y en X
	sub e			;836a
	jr nc,L_836F		;836b
	neg		;836d   ; sin signo
L_836F:
	cp 00ah		;836f   ; es menor que 10
	jr c,L_8376		;8371
L_8373:
	pop bc			;8373   ; lo que se guardo
	pop hl			;8374
	ret			;8375
L_8376:
	call ruido_si_se_puede		;8376   ; lo ha alcanzado
	ei			;8379   ; 12 cuadros de ruido
	ld b,00ch		;837a
L_837C:
	halt			;837c   ; un cuadro
	push bc			;837d
	call pinta_reloj		;837e   ; -> HH
	pop bc			;8381
	djnz L_837C		;8382
	pop bc			;8384   ; que avion era
	pop hl			;8385
	push hl			;8386   ; lo guarda para luego
	push bc			;8387
	ld a,(hl)			;8388
	ld c,a			;8389
	ld b,000h		;838a
	push bc			;838c   ; lo guarda para luego
	push hl			;838d
	ld b,003h		;838e
	ld hl,0db94h		;8390   ; su sprite
L_8393:
	ld a,(hl)			;8393   ; de cual de los tres sprites
	cp c			;8394
	jr z,L_839E		;8395
	inc hl			;8397   ; el siguiente
	djnz L_8393		;8398
	pop hl			;839a   ; lo que se guardo
	pop bc			;839b
	jr L_8373		;839c
L_839E:
	ld (hl),000h		;839e   ; su plaza y su sprite, libres
	ld a,003h		;83a0
	sub b			;83a2
	pop hl			;83a3
	ld (hl),000h		;83a4
	pop bc			;83a6   ; perdido
	ld hl,0dcc3h		;83a7   ; 0xDCC3: uno antes de los estados
	add hl,bc			;83aa
	ld (hl),0ffh		;83ab
	ld l,a			;83ad   ; fuera el sprite
	ld h,000h		;83ae
	add hl,hl			;83b0   ; por 4
	add hl,hl			;83b1
	ld a,(0dcb9h)		;83b2   ; 0xDCB9: la pantalla: 0 cubierta, 1 carta, 2 islas
	and a			;83b5   ; 0?
	jr nz,L_83C3		;83b6
	ld bc,01b08h		;83b8   ; el sprite 2, el primero de cubierta
	add hl,bc			;83bb
	ld a,0d2h		;83bc   ; 0xD2: el sprite, fuera de la pantalla
	call escribe		;83be   ; -> WRTVRM
	jr L_83C9		;83c1
L_83C3:
	ld bc,0dd92h		;83c3   ; si no se ve la cubierta, en la copia
	add hl,bc			;83c6
	ld (hl),0d2h		;83c7
L_83C9:
	pop bc			;83c9   ; lo que se guardo
	pop hl			;83ca
	ret			;83cb
pon_misil:		; su punto
	ld c,000h		;83cc
	jr punto_del_misil		;83ce
quita_misil:
	ld c,001h		;83d0
punto_del_misil:		; En el cuadro verde, alrededor de (136, 140)
	ld a,(0decch)		;83d2   ; si hay una foto, no
	and a			;83d5   ; 0?
	ret nz			;83d6
	ld a,(0dcb9h)		;83d7   ; ni en las cartas
	and a			;83da   ; 0?
	ret nz			;83db
	push de			;83dc
	ld a,08ch		;83dd
	add a,d			;83df
	ld d,a			;83e0
	ld a,088h		;83e1
	add a,e			;83e3
	ld e,d			;83e4
	ld d,a			;83e5
	call punto		;83e6   ; -> Un punto en X = D, Y = E
	pop de			;83e9
	ret			;83ea
sin_signo:		; HL = |HL|
	push af			;83eb   ; lo guarda para luego
	push de			;83ec
	bit 7,h		;83ed   ; negativo?
	jr z,L_83F8		;83ef
	ld de,00000h		;83f1   ; 0 menos HL
	ex de,hl			;83f4
	and a			;83f5   ; sin acarreo, para restar
	sbc hl,de		;83f6
L_83F8:
	pop de			;83f8   ; lo que se guardo
	pop af			;83f9
	ret			;83fa
azar_hasta_32:		; De 0 a A - 1
	push bc			;83fb
	dec a			;83fc   ; el tope
	ld c,a			;83fd
	ld a,r		;83fe   ; al azar, 0 a 31
	and 01fh		;8400   ; baja hasta que quepa
	jr L_840B		;8402
azar_hasta_64:		; un numero al azar que no llegue a A
	push bc			;8404
	dec a			;8405
	ld c,a			;8406
	ld a,r		;8407   ; al azar: el registro de refresco
	and 03fh		;8409   ; de 0 a 63
L_840B:
	cp c			;840b   ; hasta que quepa
	jr c,L_8411		;840c
	dec a			;840e
	jr L_840B		;840f
L_8411:
	pop bc			;8411
	ret			;8412
ruido_si_se_puede:		; En el despegue no
	ld a,(0dd64h)		;8413   ; 0xDD64: 1: nadie puede aterrizar
	and a			;8416   ; 0?
	ret nz			;8417
	call ruido_explosion		;8418   ; -> el ruido
	ret			;841b

; ----------------------------------------------------------------------
; ===== LAS OLAS =====
; ----------------------------------------------------------------------
olas:		; Quince rizos de espuma alrededor del barco
	ld a,(0dcb9h)		;841c   ; solo en la cubierta
	and a			;841f   ; 0?
	ret nz			;8420
	ld a,(0ec1bh)		;8421   ; ni en el aterrizaje
	and a			;8424   ; 0?
	ret nz			;8425
	ld a,(0ec18h)		;8426   ; cada cuanto
	ld b,a			;8429
	ld a,(0ec17h)		;842a   ; 0xEC17: la cuenta de las olas
	inc a			;842d
	ld (0ec17h),a		;842e   ; 0xEC17: la cuenta de las olas
	cp b			;8431
	ret c			;8432
	xor a			;8433   ; los que hay, un dibujo mas
	ld (0ec17h),a		;8434   ; 0xEC17: la cuenta de las olas
	call encoge_olas		;8437   ; -> los rizos, un dibujo mas pequenios
	ld a,(0ded5h)		;843a   ; la hora...
	srl a		;843d   ; entre 2
	ld c,a			;843f
	ld a,(0dd6eh)		;8440   ; ...y la velocidad...
	srl a		;8443   ; entre 16
	srl a		;8445
	srl a		;8447
	srl a		;8449
	add a,c			;844b
	inc a			;844c   ; ...hacen que nazcan antes
	inc a			;844d
	inc a			;844e
	and 00fh		;844f   ; de 0 a 15
	ld c,a			;8451
	ld a,010h		;8452
	sub c			;8454
	ld (0ec18h),a		;8455   ; 0xEC18: cada cuanto
	call azar		;8458   ; y en que orden
	and 00fh		;845b   ; de 0 a 15
L_845D:
	cp c			;845d
	jr c,L_8463		;845e
	dec a			;8460
	jr L_845D		;8461
L_8463:
	inc a			;8463
	ld b,a			;8464
	ld hl,0ebech		;8465   ; un hueco
L_8468:
	ld a,(hl)			;8468
	ld (0ec19h),hl		;8469   ; 0xEC19: la ola libre
	and a			;846c
	jr z,L_8475		;846d
	inc hl			;846f   ; 3 bytes mas alla
	inc hl			;8470
	inc hl			;8471
	djnz L_8468		;8472   ; hasta acabar
	ret			;8474
L_8475:
	call azar		;8475   ; una fila, de 4 a 12
	and 00fh		;8478   ; de 0 a 15
	cp 009h		;847a   ; llega a 9
	jr nc,L_8475		;847c
	ld b,a			;847e
	add a,004h		;847f
	ld d,a			;8481
	ld hl,0ec64h		;8482   ; las columnas de mar de cada fila, en 0xEC64: 1F acaba cada una
L_8485:
	ld a,b			;8485   ; cada lista acaba en 1F
	and a			;8486
	jr z,L_8492		;8487
	push bc			;8489
	ld a,01fh		;848a
	cpir		;848c
	pop bc			;848e   ; salta la lista entera
	dec b			;848f
	jr L_8485		;8490
L_8492:
	call azar		;8492   ; una al azar
	and 01fh		;8495   ; de 0 a 31
	ld b,a			;8497
	ld e,000h		;8498
	push hl			;849a
L_849B:
	ld a,b			;849b   ; avanza B columnas
	and a			;849c
	jr z,L_84AC		;849d
	ld a,(hl)			;849f
	ld e,a			;84a0
	cp 01fh		;84a1   ; es distinto de 31
	jr nz,L_84A8		;84a3
	pop hl			;84a5   ; vuelta a empezar la lista
	push hl			;84a6
	dec hl			;84a7
L_84A8:
	dec b			;84a8
	inc hl			;84a9
	jr L_849B		;84aa
L_84AC:
	pop hl			;84ac   ; nueve dibujos por delante: del 8 al 0
	ld hl,(0ec19h)		;84ad   ; 0xEC19: la ola libre
	ld (hl),009h		;84b0
	dec hl			;84b2   ; fila y columna
	ld (hl),d			;84b3
	dec hl			;84b4
	ld (hl),e			;84b5
	ret			;84b6
encoge_olas:		; los rizos, un dibujo mas pequenios
	ld b,00fh		;84b7
	ld c,0f4h		;84b9
	ld hl,0ebech		;84bb   ; quince
L_84BE:
	push hl			;84be
	ld a,(hl)			;84bf
	and a			;84c0
	jr z,L_84CF		;84c1
	dec a			;84c3   ; un dibujo menos
	ld (hl),a			;84c4
	dec hl			;84c5
	ld d,(hl)			;84c6
	dec hl			;84c7
	ld e,(hl)			;84c8
	ld hl,0ec1ch		;84c9   ; 0xEC1C: nueve dibujos, el 0 vacio
	call letra		;84cc   ; -> El caracter A de la fuente HL, en la columna E y la fila D, de color C
L_84CF:
	pop hl			;84cf   ; la ola siguiente
	inc hl			;84d0   ; 3 bytes mas alla
	inc hl			;84d1
	inc hl			;84d2
	djnz L_84BE		;84d3   ; hasta acabar
	ret			;84d5
azar:		; A, un numero al azar: el registro R, JIFFY y lo que salio antes
	push bc			;84d6
	ld a,r		;84d7   ; al azar: el registro de refresco
	ld b,a			;84d9   ; mezcla con JIFFY
	ld a,(0fc9eh)		;84da   ; 0xFC9E: JIFFY
	add a,b			;84dd
	ld (0fc9eh),a		;84de   ; 0xFC9E: JIFFY
	ld c,a			;84e1
	ld a,(0eccbh)		;84e2   ; y con lo que salio la vez anterior
	add a,c			;84e5
	ld (0eccbh),a		;84e6   ; 0xECCB: el azar de antes
	and c			;84e9
	xor b			;84ea
	pop bc			;84eb
	ret			;84ec   ; A, el resultado
tabla_de_frases:		; 0xC834, para el motor de la musica
	ld hl,(0eccch)		;84ed   ; 0xECCC: la tabla de frases
	ld (0ed3ch),hl		;84f0   ; 0xED3C: la tabla de frases
	ret			;84f3

; ----------------------------------------------------------------------
; DATOS relleno_1: Doce ceros
;   0x84f4..0x8500  (12 bytes)
DATA_relleno_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84f4  ............

; ----------------------------------------------------------------------
; DATOS voz_4: Grabacion 4
;   0x8500..0x8698  (408 bytes)
DATA_voz_4:
	defb 03bh,029h,002h,023h,032h,023h,02fh,020h,03ch,04fh,033h,023h,02fh,020h,043h,04ah	; 8500  ;).#2#/ <O3#/ CJ
	defb 033h,023h,02fh,020h,043h,04bh,033h,023h,030h,01fh,043h,028h,001h,020h,033h,024h	; 8510  3#/ CK3#0.C(. 3$
	defb 02fh,020h,043h,04ch,033h,023h,02eh,020h,045h,027h,005h,01fh,032h,023h,02fh,020h	; 8520  / CL3#. E'..2#/ 
	defb 048h,02bh,004h,01dh,032h,023h,02fh,020h,047h,026h,00bh,01bh,033h,022h,030h,01fh	; 8530  H+..2#/ G&..3"0.
	defb 049h,028h,00ah,01bh,032h,022h,030h,01fh,04bh,027h,00ah,01bh,033h,022h,030h,01dh	; 8540  I(..2"0.K'..3"0.
	defb 04dh,02bh,008h,01bh,032h,023h,02fh,01fh,04ch,02ah,009h,01ah,033h,022h,030h,01fh	; 8550  M+..2#/.L*..3"0.
	defb 04eh,028h,00dh,01ah,032h,022h,030h,01fh,04fh,026h,00eh,01bh,032h,022h,030h,01eh	; 8560  N(..2"0.O&..2"0.
	defb 051h,025h,013h,016h,033h,023h,031h,01dh,052h,027h,00bh,001h,002h,017h,034h,023h	; 8570  Q%..3#1.R'....4#
	defb 034h,01ah,051h,04fh,034h,025h,035h,018h,052h,04fh,034h,025h,037h,014h,053h,02fh	; 8580  4.QO4%5.RO4%7.S/
	defb 004h,019h,03bh,021h,03fh,009h,052h,006h,001h,00dh,008h,008h,001h,027h,03dh,01dh	; 8590  ..;!?.R......'=.
	defb 0c8h,02bh,04bh,00eh,0dbh,026h,000h,038h,026h,000h,047h,018h,000h,000h,000h,000h	; 85a0  .+K..&.8&.G.....
	defb 000h,0efh,001h,00bh,001h,006h,001h,000h,000h,000h,085h,001h,016h,002h,000h,063h	; 85b0  ...............c
	defb 001h,014h,001h,049h,001h,000h,000h,00eh,001h,0c9h,002h,02fh,001h,004h,001h,006h	; 85c0  ...I......./....
	defb 001h,08ch,001h,00fh,001h,063h,001h,0c2h,001h,074h,001h,006h,001h,014h,001h,000h	; 85d0  .....c...t......
	defb 067h,001h,006h,001h,016h,001h,008h,001h,036h,001h,051h,002h,014h,001h,008h,001h	; 85e0  g.......6.Q.....
	defb 048h,002h,000h,008h,001h,00ah,001h,01ah,001h,0d6h,001h,00fh,002h,056h,002h,000h	; 85f0  H............V..
	defb 086h,001h,024h,001h,012h,001h,019h,001h,04eh,001h,01eh,001h,04ah,001h,01ch,001h	; 8600  ..$.....N...J...
	defb 06ah,001h,011h,001h,054h,001h,003h,001h,019h,001h,018h,001h,071h,001h,036h,001h	; 8610  j...T.......q.6.
	defb 032h,001h,01dh,001h,03dh,001h,019h,001h,000h,073h,001h,052h,001h,010h,001h,0bbh	; 8620  2...=....s.R....
	defb 001h,004h,001h,07eh,001h,038h,001h,056h,001h,019h,001h,016h,001h,004h,001h,02ah	; 8630  ...~.8.V.......*
	defb 001h,02ch,002h,009h,001h,034h,002h,009h,001h,01ah,001h,004h,001h,016h,001h,012h	; 8640  .,...4..........
	defb 001h,007h,001h,026h,001h,004h,001h,031h,001h,028h,001h,0a6h,001h,037h,001h,01fh	; 8650  ...&...1.(...7..
	defb 001h,014h,002h,013h,003h,031h,003h,001h,001h,01dh,001h,02dh,001h,01ah,002h,0adh	; 8660  .....1.....-....
	defb 004h,02bh,001h,04ch,001h,003h,002h,017h,002h,05eh,001h,044h,001h,02eh,001h,005h	; 8670  .+.L.....^.D....
	defb 001h,010h,001h,028h,001h,006h,001h,019h,001h,025h,001h,03fh,001h,025h,001h,026h	; 8680  ...(.....%.?.%.&
	defb 001h,01eh,001h,02fh,001h,04dh,001h,00ah	; 8690  .../.M..

; ----------------------------------------------------------------------
; DATOS voz_6: Grabacion 6
;   0x8698..0x8bb1  (1305 bytes)
DATA_voz_6:
	defb 000h,000h,000h,0c9h,0cch,000h,000h,007h,00ah,005h,017h,001h,0b2h,003h,00ah,001h	; 8698  ................
	defb 00ch,004h,006h,02ch,001h,0dah,006h,00fh,007h,003h,001h,00eh,001h,00ah,006h,017h	; 86a8  ...,............
	defb 005h,00eh,008h,011h,005h,060h,002h,01bh,001h,028h,002h,02dh,009h,00ch,008h,005h	; 86b8  .....`...(.-....
	defb 002h,007h,007h,00ah,005h,014h,006h,0b8h,004h,008h,003h,00ch,006h,001h,005h,00ch	; 86c8  ................
	defb 008h,006h,00ah,00ah,001h,003h,008h,002h,004h,00ah,005h,006h,005h,008h,001h,0b0h	; 86d8  ................
	defb 006h,006h,00dh,006h,00ah,006h,00bh,005h,001h,005h,00bh,00ah,009h,009h,00ch,008h	; 86e8  ................
	defb 006h,07bh,005h,00ch,00ch,00ah,00ah,00eh,007h,008h,00ah,007h,00dh,00bh,008h,00ch	; 86f8  .{..............
	defb 007h,00eh,003h,091h,009h,008h,006h,00ch,002h,004h,002h,009h,001h,006h,005h,007h	; 8708  ................
	defb 00ah,005h,005h,003h,005h,00bh,004h,094h,00ah,002h,029h,001h,007h,005h,026h,001h	; 8718  ..........)...&.
	defb 00ch,09ah,00bh,001h,060h,005h,001h,001h,001h,098h,006h,009h,01dh,007h,00fh,007h	; 8728  ....`...........
	defb 028h,004h,005h,092h,001h,001h,00eh,001h,05fh,095h,005h,009h,063h,077h,001h,030h	; 8738  (......._...cw.0
	defb 05dh,075h,007h,00ah,002h,029h,052h,075h,00ah,018h,003h,00fh,002h,001h,03fh,002h	; 8748  ]u...)Ru......?.
	defb 00bh,063h,003h,00ch,009h,006h,005h,00bh,003h,00ah,004h,009h,038h,005h,009h,00bh	; 8758  .c..........8...
	defb 004h,065h,009h,008h,006h,00ah,004h,009h,008h,003h,032h,006h,009h,00ah,006h,049h	; 8768  .e........2....I
	defb 004h,00bh,003h,009h,007h,00bh,003h,00ah,004h,008h,00ah,003h,02ah,009h,008h,008h	; 8778  ............*...
	defb 006h,03fh,004h,017h,006h,009h,007h,011h,001h,016h,034h,00dh,003h,02eh,008h,00bh	; 8788  .?........4.....
	defb 015h,00ch,004h,02dh,006h,008h,03fh,014h,002h,019h,01fh,005h,012h,00eh,002h,019h	; 8798  ...-..?.........
	defb 002h,00ah,010h,004h,03bh,012h,006h,016h,01dh,00ah,00ch,014h,005h,014h,01ch,009h	; 87a8  ....;...........
	defb 037h,011h,008h,014h,01dh,00ah,00ah,015h,007h,013h,018h,00fh,00ah,003h,025h,012h	; 87b8  7.............%.
	defb 007h,014h,01eh,00ah,009h,019h,006h,011h,011h,019h,031h,011h,007h,014h,01dh,00bh	; 87c8  ..........1.....
	defb 009h,017h,007h,011h,012h,018h,031h,011h,008h,013h,01eh,00bh,008h,019h,007h,010h	; 87d8  ......1.........
	defb 012h,01ah,02fh,011h,007h,014h,01dh,00ah,008h,017h,008h,00fh,014h,018h,004h,007h	; 87e8  ../.............
	defb 025h,010h,008h,013h,01eh,00ah,008h,01bh,008h,00eh,011h,01dh,02bh,011h,007h,014h	; 87f8  %...........+...
	defb 01dh,00ah,008h,017h,008h,00eh,013h,027h,024h,010h,008h,013h,01eh,00bh,007h,018h	; 8808  .......'$.......
	defb 008h,00dh,013h,027h,023h,011h,007h,013h,01fh,00bh,007h,017h,008h,00dh,013h,027h	; 8818  ...'#..........'
	defb 023h,010h,008h,012h,010h,001h,00dh,00bh,006h,019h,007h,00dh,012h,011h,001h,013h	; 8828  #...............
	defb 023h,011h,007h,012h,00fh,004h,00bh,00bh,006h,01ah,006h,00eh,010h,012h,001h,013h	; 8838  #...............
	defb 024h,010h,008h,011h,00fh,007h,007h,00eh,004h,018h,009h,00dh,00fh,027h,026h,011h	; 8848  $............'&.
	defb 008h,011h,00fh,007h,006h,00dh,005h,017h,00ah,00bh,011h,029h,025h,010h,008h,011h	; 8858  ...........)%...
	defb 00fh,007h,008h,00ch,005h,016h,009h,00dh,010h,02ah,025h,00fh,008h,011h,00fh,007h	; 8868  .........*%.....
	defb 008h,00ch,005h,018h,008h,00ch,011h,029h,026h,00fh,009h,010h,00fh,007h,009h,00bh	; 8878  .......)&.......
	defb 005h,016h,009h,00ch,011h,02ah,027h,00fh,008h,011h,00fh,007h,008h,00bh,006h,017h	; 8888  .....*'.........
	defb 009h,00bh,011h,02ah,027h,010h,008h,011h,00eh,008h,008h,00ah,006h,017h,008h,00ch	; 8898  ...*'...........
	defb 011h,02ah,027h,010h,008h,011h,00eh,008h,008h,00bh,005h,02eh,011h,029h,010h,001h	; 88a8  .*'..........)..
	defb 016h,010h,007h,012h,00eh,009h,006h,00ah,005h,019h,007h,00ch,012h,02ah,00eh,003h	; 88b8  .............*..
	defb 015h,00fh,008h,011h,00eh,008h,009h,00ah,004h,02eh,013h,029h,011h,001h,015h,00fh	; 88c8  ...........)....
	defb 008h,012h,00eh,009h,009h,03dh,013h,02ah,010h,001h,016h,00fh,008h,011h,00eh,009h	; 88d8  .....=.*........
	defb 00ah,02fh,002h,00ch,012h,00fh,001h,016h,028h,00fh,008h,011h,00eh,009h,00bh,005h	; 88e8  ./......(.......
	defb 004h,029h,006h,006h,010h,027h,029h,00fh,008h,011h,00dh,00ah,00eh,003h,002h,027h	; 88f8  .)...')........'
	defb 007h,007h,006h,002h,008h,027h,028h,00fh,008h,011h,00dh,00ah,00eh,004h,001h,018h	; 8908  .....'(.........
	defb 001h,00fh,008h,012h,006h,01fh,02dh,010h,008h,011h,00ch,00bh,00eh,02fh,006h,008h	; 8918  ......-....../..
	defb 005h,003h,007h,02bh,027h,00fh,008h,010h,00ch,00bh,00eh,01ah,003h,010h,008h,011h	; 8928  ...+'...........
	defb 008h,02bh,025h,00fh,008h,010h,00ch,00bh,00dh,01bh,006h,00fh,009h,00eh,00ch,019h	; 8938  .+%.............
	defb 006h,00bh,021h,00eh,009h,00fh,00bh,00ch,00dh,01dh,005h,00eh,008h,011h,00ah,019h	; 8948  ..!.............
	defb 006h,00ah,025h,00eh,008h,00fh,00bh,00ch,00dh,033h,009h,00ch,00eh,01ah,004h,00bh	; 8958  ..%......3......
	defb 024h,00eh,009h,00fh,00bh,00ch,00dh,009h,001h,00fh,005h,010h,009h,00dh,00dh,019h	; 8968  $...............
	defb 005h,00ch,024h,00fh,008h,00eh,00bh,00dh,00dh,009h,001h,028h,008h,00dh,00dh,01bh	; 8978  ..$........(....
	defb 003h,00bh,025h,00fh,008h,00eh,00ah,00eh,00dh,01bh,005h,010h,008h,00eh,00ch,019h	; 8988  ..%.............
	defb 005h,00ch,00dh,004h,013h,00fh,008h,010h,009h,00eh,00dh,017h,005h,015h,007h,00ch	; 8998  ................
	defb 00eh,00fh,002h,019h,00bh,006h,014h,00eh,008h,010h,009h,00eh,00dh,018h,007h,012h	; 89a8  ................
	defb 008h,00ch,00ch,01dh,001h,00eh,00ch,007h,012h,00fh,009h,010h,009h,00fh,00ch,016h	; 89b8  ................
	defb 007h,013h,008h,00eh,00ah,011h,008h,013h,00ch,007h,012h,00fh,009h,00fh,00ah,00fh	; 89c8  ................
	defb 00ch,016h,007h,011h,008h,00fh,00ah,012h,006h,015h,00ch,008h,012h,010h,00ah,00fh	; 89d8  ................
	defb 00ah,00fh,00bh,015h,008h,013h,009h,00eh,009h,011h,008h,015h,00bh,009h,012h,010h	; 89e8  ................
	defb 009h,00fh,00ah,00fh,00ch,014h,008h,012h,007h,011h,009h,011h,009h,013h,00ch,008h	; 89f8  ................
	defb 014h,010h,009h,00eh,00ah,00fh,00bh,00dh,002h,006h,007h,013h,008h,00eh,009h,010h	; 8a08  ................
	defb 00ah,014h,00bh,00ah,012h,012h,009h,00eh,00ah,00fh,00bh,00dh,00fh,018h,007h,00dh	; 8a18  ................
	defb 009h,010h,009h,015h,00ch,008h,014h,010h,00ah,00dh,00ah,00fh,00bh,00dh,010h,013h	; 8a28  ................
	defb 004h,015h,008h,011h,008h,011h,011h,008h,016h,011h,008h,00eh,009h,010h,00ah,00dh	; 8a38  ................
	defb 008h,001h,005h,012h,007h,015h,006h,014h,004h,011h,007h,006h,005h,007h,019h,00fh	; 8a48  ................
	defb 008h,00dh,009h,010h,00ah,00dh,006h,01dh,006h,016h,007h,00dh,007h,013h,006h,009h	; 8a58  ................
	defb 006h,006h,01eh,00bh,009h,00dh,009h,010h,009h,00dh,006h,020h,003h,018h,005h,00eh	; 8a68  ........... ....
	defb 002h,018h,005h,00ch,006h,004h,01fh,00ch,009h,00ch,008h,011h,008h,00fh,006h,01eh	; 8a78  ................
	defb 003h,01ah,005h,02ah,005h,00bh,008h,003h,021h,00bh,009h,00dh,007h,011h,008h,00fh	; 8a88  ...*....!.......
	defb 007h,02fh,005h,00bh,001h,03dh,008h,007h,01dh,00bh,009h,00dh,008h,011h,008h,00eh	; 8a98  ./...=..........
	defb 007h,019h,005h,00fh,007h,04bh,008h,00ah,01fh,009h,009h,00ch,008h,011h,008h,00eh	; 8aa8  .....K..........
	defb 008h,016h,006h,013h,006h,04bh,007h,009h,021h,009h,008h,00dh,007h,011h,008h,00fh	; 8ab8  .....K..!.......
	defb 007h,017h,003h,016h,006h,014h,001h,034h,006h,00bh,011h,003h,00ch,009h,008h,00ch	; 8ac8  .......4........
	defb 007h,012h,006h,010h,007h,018h,001h,016h,007h,00ch,003h,018h,001h,021h,004h,00ch	; 8ad8  .............!..
	defb 011h,001h,00eh,009h,009h,00ch,007h,012h,006h,010h,006h,01ah,001h,017h,006h,00ch	; 8ae8  ................
	defb 006h,039h,005h,00ah,023h,00ah,009h,00ch,007h,012h,005h,011h,006h,032h,007h,00ch	; 8af8  .9..#........2..
	defb 003h,01ah,001h,01eh,004h,00dh,024h,009h,00ah,00bh,008h,012h,005h,012h,004h,035h	; 8b08  ......$........5
	defb 008h,00ah,006h,016h,001h,022h,003h,00ch,024h,00ah,00ah,00bh,007h,013h,005h,012h	; 8b18  ....."..$.......
	defb 004h,032h,007h,014h,001h,04ch,024h,00ah,00ah,00ch,007h,012h,005h,013h,003h,037h	; 8b28  .2...L$........7
	defb 007h,00fh,004h,039h,001h,00eh,025h,009h,009h,00dh,005h,015h,003h,015h,001h,035h	; 8b38  ...9..%........5
	defb 005h,066h,025h,009h,00ah,00dh,006h,014h,004h,051h,003h,052h,002h,00eh,026h,00ah	; 8b48  .f%......Q.R..&.
	defb 009h,00ch,005h,0c6h,003h,00dh,025h,00ah,009h,00eh,001h,0ddh,024h,00ch,008h,0ffh	; 8b58  ......%.....$...
	defb 02ah,000h,003h,029h,000h,005h,029h,000h,00ah,028h,000h,00bh,02ah,000h,009h,02ah	; 8b68  *..)..)..(..*..*
	defb 000h,00bh,02bh,000h,00ch,029h,000h,00dh,028h,000h,010h,029h,000h,00eh,029h,000h	; 8b78  ..+..)..(..)..).
	defb 00dh,029h,000h,00eh,026h,000h,011h,024h,000h,016h,018h,001h,004h,000h,018h,016h	; 8b88  .)..&..$........
	defb 000h,020h,012h,000h,02ah,00dh,000h,000h,063h,009h,008h,009h,012h,004h,086h,003h	; 8b98  . ..*...c.......
	defb 070h,002h,027h,00ch,003h,00eh,00dh,007h,017h	; 8ba8  p.'......

; ----------------------------------------------------------------------
; DATOS voz_10: Grabacion 10
;   0x8bb1..0x908f  (1246 bytes)
DATA_voz_10:
	defb 001h,010h,001h,012h,002h,007h,002h,024h,002h,005h,001h,007h,001h,007h,002h,00eh	; 8bb1  .......$........
	defb 002h,008h,001h,01bh,001h,00fh,001h,014h,004h,015h,001h,010h,002h,005h,004h,008h	; 8bc1  ................
	defb 002h,00ch,001h,00bh,004h,007h,003h,006h,003h,00dh,003h,007h,002h,00dh,003h,007h	; 8bd1  ................
	defb 003h,009h,001h,006h,003h,005h,001h,010h,001h,006h,002h,00ch,004h,004h,003h,007h	; 8be1  ................
	defb 001h,006h,003h,012h,002h,006h,001h,037h,002h,015h,003h,008h,001h,00ah,005h,011h	; 8bf1  .......7........
	defb 001h,00dh,004h,007h,002h,009h,009h,006h,002h,006h,003h,003h,003h,004h,004h,007h	; 8c01  ................
	defb 006h,007h,001h,00ah,004h,001h,001h,013h,005h,017h,004h,007h,004h,00ch,001h,007h	; 8c11  ................
	defb 005h,00ah,004h,012h,006h,00ch,004h,005h,003h,00bh,003h,008h,007h,00ch,001h,004h	; 8c21  ................
	defb 004h,011h,001h,001h,003h,00bh,003h,005h,001h,01ah,002h,005h,003h,006h,001h,007h	; 8c31  ................
	defb 002h,012h,001h,004h,004h,00ch,002h,01ch,001h,006h,002h,004h,002h,005h,001h,005h	; 8c41  ................
	defb 005h,015h,004h,005h,002h,006h,001h,005h,004h,005h,001h,00dh,001h,00ah,001h,006h	; 8c51  ................
	defb 002h,00bh,005h,006h,002h,007h,008h,006h,004h,003h,004h,00fh,004h,011h,003h,012h	; 8c61  ................
	defb 003h,00bh,003h,005h,003h,00ch,005h,00ch,002h,00eh,004h,005h,001h,009h,005h,006h	; 8c71  ................
	defb 003h,009h,005h,009h,004h,006h,002h,00eh,003h,007h,003h,006h,004h,005h,001h,008h	; 8c81  ................
	defb 008h,007h,001h,007h,002h,006h,001h,017h,003h,012h,004h,007h,001h,015h,002h,007h	; 8c91  ................
	defb 003h,00dh,003h,004h,004h,005h,002h,003h,003h,006h,002h,006h,005h,00eh,003h,005h	; 8ca1  ................
	defb 004h,007h,003h,005h,002h,00ch,004h,019h,004h,006h,003h,004h,003h,007h,003h,00ch	; 8cb1  ................
	defb 006h,018h,005h,010h,004h,00bh,002h,00eh,004h,006h,009h,00ah,004h,006h,002h,00bh	; 8cc1  ................
	defb 002h,016h,004h,017h,002h,00eh,004h,011h,004h,00eh,004h,00fh,005h,00eh,004h,015h	; 8cd1  ................
	defb 007h,007h,006h,015h,001h,017h,004h,008h,006h,00ch,003h,014h,003h,00ch,001h,006h	; 8ce1  ................
	defb 008h,009h,007h,008h,002h,005h,005h,005h,003h,008h,007h,00bh,004h,008h,008h,007h	; 8cf1  ................
	defb 008h,006h,008h,005h,001h,006h,005h,007h,005h,006h,006h,00dh,004h,005h,004h,013h	; 8d01  ................
	defb 005h,00ah,004h,007h,002h,00fh,003h,010h,001h,013h,001h,024h,003h,011h,001h,013h	; 8d11  ...........$....
	defb 001h,010h,003h,032h,003h,027h,004h,008h,001h,006h,005h,00eh,001h,015h,001h,03eh	; 8d21  ...2.'.........>
	defb 001h,02bh,002h,009h,001h,027h,002h,00ah,004h,009h,003h,00bh,003h,008h,001h,007h	; 8d31  .+...'..........
	defb 003h,00eh,001h,009h,002h,012h,001h,00ch,005h,00bh,001h,022h,002h,019h,001h,055h	; 8d41  ..........."...U
	defb 002h,015h,003h,008h,004h,009h,004h,00ah,008h,006h,001h,009h,006h,014h,005h,009h	; 8d51  ................
	defb 001h,098h,001h,00eh,005h,00ch,007h,002h,001h,007h,00bh,00ah,006h,00ah,004h,004h	; 8d61  ................
	defb 005h,00ah,005h,080h,002h,009h,001h,006h,003h,006h,001h,009h,005h,001h,002h,005h	; 8d71  ................
	defb 005h,006h,00ah,004h,009h,003h,004h,005h,00eh,006h,005h,008h,003h,045h,001h,050h	; 8d81  .............E.P
	defb 006h,008h,005h,006h,006h,006h,00dh,001h,001h,001h,014h,005h,009h,008h,005h,008h	; 8d91  ................
	defb 001h,09fh,006h,009h,006h,005h,00ah,003h,007h,003h,00ah,003h,007h,007h,007h,009h	; 8da1  ................
	defb 005h,00ah,002h,094h,002h,00dh,005h,002h,009h,004h,00ah,006h,007h,004h,00dh,002h	; 8db1  ................
	defb 005h,003h,006h,006h,004h,00ch,004h,093h,003h,00bh,00bh,004h,008h,001h,005h,003h	; 8dc1  ................
	defb 00ah,001h,00fh,005h,00ch,009h,005h,09ah,005h,008h,025h,002h,023h,004h,009h,09eh	; 8dd1  ..........%.#...
	defb 002h,00ah,004h,006h,009h,004h,038h,006h,009h,00ah,004h,091h,001h,012h,04ah,004h	; 8de1  ......8.......J.
	defb 00bh,009h,006h,089h,005h,001h,001h,001h,001h,009h,045h,001h,012h,00ah,005h,08ah	; 8df1  ..........E.....
	defb 009h,00eh,010h,002h,044h,00ah,007h,088h,00fh,008h,03fh,007h,00dh,00bh,007h,05ch	; 8e01  ....D.....?....\
	defb 001h,015h,006h,00bh,00fh,007h,03eh,008h,00dh,00bh,009h,070h,008h,00bh,00fh,009h	; 8e11  ......>....p....
	defb 00eh,005h,027h,008h,00ch,00dh,00ah,013h,001h,057h,008h,00bh,00eh,009h,013h,005h	; 8e21  ..'......W......
	defb 022h,007h,00ch,00fh,009h,013h,003h,037h,004h,014h,00bh,00ch,00eh,00ah,011h,007h	; 8e31  "......7........
	defb 019h,00bh,00dh,010h,009h,014h,005h,033h,007h,012h,00ch,00ch,00fh,00bh,010h,008h	; 8e41  .......3........
	defb 015h,00bh,00dh,00fh,00ah,014h,005h,033h,008h,013h,00bh,00eh,00eh,00ch,011h,001h	; 8e51  .......3........
	defb 001h,001h,013h,00bh,00ch,010h,00ah,012h,007h,017h,001h,018h,007h,015h,00fh,00ch	; 8e61  ................
	defb 011h,009h,014h,001h,012h,00ah,00ch,010h,00ah,012h,008h,014h,006h,014h,009h,014h	; 8e71  ................
	defb 011h,00fh,00eh,00ch,022h,00ah,00bh,012h,009h,013h,008h,014h,007h,014h,011h,00eh	; 8e81  ...."...........
	defb 011h,010h,00dh,00eh,01bh,00ch,00bh,013h,009h,013h,007h,017h,005h,01eh,00ch,010h	; 8e91  ................
	defb 00ch,010h,00eh,00ch,019h,00ch,00ch,013h,008h,016h,002h,026h,005h,015h,00dh,011h	; 8ea1  ...........&....
	defb 00ch,010h,031h,00ah,00bh,014h,006h,042h,008h,004h,003h,00ah,00fh,02bh,003h,00ah	; 8eb1  ..1....B.....+..
	defb 024h,00ah,00bh,015h,005h,043h,011h,00bh,011h,01ah,002h,006h,005h,00dh,022h,00bh	; 8ec1  $....C........".
	defb 00ch,015h,004h,044h,012h,00ch,010h,020h,00bh,00dh,020h,00ah,00eh,04ah,006h,00ch	; 8ed1  ...D... .. ..J..
	defb 013h,016h,003h,007h,005h,017h,009h,00ah,001h,004h,01bh,00bh,010h,047h,008h,013h	; 8ee1  .............G..
	defb 018h,016h,005h,018h,006h,004h,02ah,00ah,00ah,04eh,008h,008h,015h,004h,00ah,034h	; 8ef1  ......*..N.....4
	defb 004h,008h,027h,00ah,00eh,04ah,008h,007h,016h,004h,009h,034h,004h,009h,028h,009h	; 8f01  ..'..J.....4..(.
	defb 00bh,04dh,009h,005h,017h,004h,00ah,033h,004h,00ah,02ah,00bh,008h,04eh,025h,006h	; 8f11  .M.....3..*..N%.
	defb 008h,033h,006h,00ah,029h,00ch,006h,051h,023h,043h,009h,004h,02eh,064h,006h,003h	; 8f21  .3..)..Q#C...d..
	defb 01ah,043h,03dh,061h,00ah,002h,01ah,043h,03ch,00bh,001h,048h,003h,005h,00ah,003h	; 8f31  .C=a...C<..H....
	defb 01ah,006h,001h,039h,005h,005h,033h,055h,036h,04ch,033h,055h,03bh,049h,034h,055h	; 8f41  ...9..3U6L3U;I4U
	defb 018h,001h,01fh,040h,001h,008h,034h,054h,03dh,03dh,001h,005h,03bh,053h,03eh,035h	; 8f51  ...@..4T==..;S>5
	defb 04ch,053h,03eh,035h,04fh,053h,031h,003h,007h,036h,052h,053h,022h,002h,009h,044h	; 8f61  LS>5OS1..6RS"..D
	defb 054h,055h,02bh,048h,056h,056h,028h,04eh,057h,056h,028h,051h,056h,057h,028h,053h	; 8f71  TU+HVV(NWV(QVW(S
	defb 056h,058h,02ah,053h,057h,059h,02eh,057h,052h,05bh,001h,002h,028h,057h,053h,05ah	; 8f81  VX*SWY.WR[..(WSZ
	defb 030h,057h,054h,05ch,02fh,059h,056h,059h,008h,003h,01eh,001h,005h,058h,056h,05ah	; 8f91  0WT\/YVY.....XVZ
	defb 006h,007h,027h,057h,058h,05ch,003h,009h,022h,05ch,05bh,05ch,003h,00ah,023h,063h	; 8fa1  ..'WX\.."\[\..#c
	defb 058h,059h,004h,009h,025h,066h,054h,05ah,005h,008h,00ch,001h,016h,067h,056h,05ch	; 8fb1  XY..%fTZ.....gV\
	defb 004h,009h,008h,007h,014h,067h,059h,05eh,005h,007h,009h,006h,00ch,001h,003h,069h	; 8fc1  .....gY^.......i
	defb 059h,001h,001h,05ah,006h,009h,006h,00bh,004h,074h,05eh,05eh,002h,00ah,005h,00ch	; 8fd1  Y..Z.....t^^....
	defb 004h,081h,056h,05ch,005h,006h,009h,00ah,006h,077h,05fh,05fh,014h,00ch,004h,07bh	; 8fe1  ..V\.....w__...{
	defb 060h,05bh,017h,00bh,002h,07ah,065h,05ah,016h,00ch,002h,07bh,064h,05bh,018h,08dh	; 8ff1  `[...zeZ...{d[..
	defb 02ah,003h,037h,058h,016h,08dh,02eh,005h,003h,001h,02eh,058h,016h,08fh,02eh,004h	; 9001  *.7X.......X....
	defb 035h,059h,017h,08dh,025h,003h,00ch,002h,02fh,05ah,016h,08dh,02fh,008h,003h,001h	; 9011  5Y..%.../Z../...
	defb 02bh,059h,01ah,08ah,004h,004h,01ch,002h,009h,007h,02fh,05ah,01ah,08ah,001h,008h	; 9021  +Y......../Z....
	defb 021h,00ah,001h,007h,02ah,059h,018h,08ch,003h,003h,01ch,003h,008h,006h,001h,004h	; 9031  !...*Y..........
	defb 02fh,057h,018h,098h,01dh,001h,001h,009h,001h,00ah,02ch,059h,00eh,001h,005h,09ah	; 9041  /W........,Y....
	defb 00ch,004h,009h,00fh,001h,007h,030h,059h,00dh,0a5h,01eh,005h,001h,001h,001h,005h	; 9051  ......0Y........
	defb 033h,05ah,006h,001h,005h,0a0h,00ah,005h,00ah,008h,006h,009h,032h,000h,00eh,007h	; 9061  3Z..........2...
	defb 006h,00ch,004h,007h,005h,009h,001h,02bh,000h,012h,005h,005h,00ch,003h,00ah,009h	; 9071  .......+........
	defb 003h,001h,02ah,000h,034h,006h,006h,03ch,000h,03dh,006h,001h,001h,001h	; 9081  ..*.4..<.=....

; ----------------------------------------------------------------------
; DATOS voz_8: Grabacion 8
;   0x908f..0x948f  (1024 bytes)
DATA_voz_8:
	defb 010h,017h,022h,01fh,018h,01eh,01ch,038h,00ah,002h,006h,00eh,022h,01fh,018h,01eh	; 908f  .."....8...."...
	defb 01ch,02ch,001h,00ah,008h,002h,007h,00ch,00bh,002h,014h,020h,017h,01eh,01ch,028h	; 909f  .,......... ...(
	defb 005h,00ah,006h,004h,007h,009h,027h,01fh,018h,01eh,01bh,01ah,004h,008h,004h,013h	; 90af  ......'.........
	defb 00bh,00ch,024h,020h,018h,01dh,01ah,019h,004h,009h,003h,010h,013h,007h,00bh,005h	; 90bf  ..$ ............
	defb 015h,01fh,017h,01dh,01ah,018h,005h,01eh,014h,007h,00bh,004h,015h,01fh,016h,01dh	; 90cf  ................
	defb 019h,018h,007h,01eh,014h,007h,00bh,004h,014h,01fh,016h,01dh,018h,019h,007h,01dh	; 90df  ................
	defb 013h,008h,00ch,004h,013h,016h,001h,006h,015h,01dh,00eh,023h,007h,01eh,012h,006h	; 90ef  ...........#....
	defb 00fh,002h,013h,016h,002h,005h,014h,01eh,00dh,022h,008h,01dh,013h,007h,00ch,005h	; 90ff  ........."......
	defb 012h,015h,003h,004h,014h,01eh,00ch,021h,009h,01eh,013h,006h,00bh,006h,012h,015h	; 910f  .......!........
	defb 003h,004h,012h,020h,00bh,01bh,00fh,01eh,013h,004h,00dh,007h,011h,014h,003h,005h	; 911f  ... ............
	defb 011h,020h,00ah,01ah,010h,01fh,013h,004h,00ch,007h,011h,014h,004h,004h,010h,020h	; 912f  . ............. 
	defb 00ah,019h,011h,01fh,012h,004h,00eh,005h,011h,014h,004h,005h,00fh,020h,009h,01ch	; 913f  ............. ..
	defb 00ah,023h,00ah,001h,01ah,005h,011h,014h,004h,004h,00fh,021h,007h,01dh,00ah,024h	; 914f  .#.........!...$
	defb 006h,00ch,013h,004h,011h,013h,005h,004h,00fh,023h,001h,021h,008h,026h,005h,00ch	; 915f  .........#.!.&..
	defb 013h,003h,012h,013h,004h,005h,00eh,047h,009h,024h,006h,00ah,015h,004h,013h,013h	; 916f  .......G.$......
	defb 003h,006h,00dh,015h,002h,02eh,008h,027h,001h,00ch,015h,004h,013h,014h,003h,005h	; 917f  .......'........
	defb 00ch,016h,002h,02dh,009h,027h,001h,00bh,015h,005h,014h,014h,004h,005h,00bh,016h	; 918f  ...-.'..........
	defb 003h,02bh,009h,036h,016h,004h,015h,014h,003h,007h,009h,017h,002h,02dh,009h,037h	; 919f  .+.6.........-.7
	defb 015h,003h,016h,014h,002h,008h,008h,018h,001h,02eh,008h,03dh,02ah,021h,008h,04bh	; 91af  ...........=*!.K
	defb 007h,03dh,02bh,022h,006h,04ch,005h,040h,02ch,022h,003h,0abh,022h,014h,007h,0a5h	; 91bf  .=+".L.@,".."...
	defb 029h,011h,009h,0ach,02ah,00bh,00ah,0aeh,02dh,008h,00ah,0b0h,02ch,009h,00ah,0b1h	; 91cf  )...*...-...,...
	defb 02bh,009h,00bh,0b2h,02dh,009h,009h,0b3h,02ch,00bh,009h,0b2h,031h,007h,009h,0b3h	; 91df  +...-...,...1...
	defb 032h,007h,008h,0b3h,033h,008h,007h,0b2h,035h,008h,007h,0b3h,035h,008h,008h,0b2h	; 91ef  2...3...5...5...
	defb 036h,008h,008h,0b2h,038h,006h,009h,0b3h,039h,005h,009h,0b4h,03ch,004h,007h,0b4h	; 91ff  6...8...9...<...
	defb 03eh,003h,007h,0b6h,03eh,004h,007h,0b6h,040h,003h,007h,0b6h,041h,007h,002h,0beh	; 920f  >...>...@...A...
	defb 001h,001h,001h,005h,031h,0d9h,02fh,0e5h,001h,001h,01ch,0fch,001h,001h,001h,001h	; 921f  ....1./.........
	defb 001h,001h,001h,000h,000h,0e9h,003h,01bh,002h,006h,003h,00dh,004h,008h,005h,016h	; 922f  ................
	defb 003h,007h,004h,0a7h,001h,010h,001h,016h,005h,005h,004h,00ah,004h,006h,004h,004h	; 923f  ................
	defb 004h,004h,004h,003h,004h,005h,003h,010h,001h,096h,001h,02ch,001h,005h,005h,003h	; 924f  ...........,....
	defb 006h,001h,025h,07ah,002h,009h,005h,049h,003h,003h,008h,003h,028h,00dh,002h,04bh	; 925f  ..%z...I....(..K
	defb 001h,00ch,006h,010h,005h,03fh,013h,002h,026h,010h,003h,048h,007h,006h,009h,00eh	; 926f  .....?..&..H....
	defb 006h,03ch,03eh,010h,004h,02ch,003h,00dh,012h,004h,009h,00fh,004h,03ah,03eh,013h	; 927f  .<>..,.......:>.
	defb 003h,02bh,007h,00ah,014h,005h,007h,04eh,03ch,016h,003h,029h,009h,00bh,012h,008h	; 928f  .+.....N<..)....
	defb 005h,03fh,004h,009h,01bh,001h,01eh,016h,003h,027h,00ch,00bh,010h,00dh,001h,02fh	; 929f  .?.......'...../
	defb 003h,00bh,009h,002h,01fh,001h,01ah,019h,002h,028h,00ch,00ch,00eh,041h,005h,008h	; 92af  .........(...A..
	defb 00eh,003h,019h,004h,018h,019h,001h,028h,00eh,00ch,00ch,041h,007h,009h,00ah,008h	; 92bf  .......(...A....
	defb 016h,005h,018h,043h,010h,00bh,00ch,041h,008h,009h,008h,00bh,011h,006h,01eh,015h	; 92cf  ...C...A........
	defb 002h,027h,010h,00bh,00ch,040h,00ah,009h,005h,00eh,012h,007h,018h,001h,001h,03eh	; 92df  .'...@.........>
	defb 012h,00bh,00bh,042h,00ah,009h,003h,010h,010h,006h,01fh,03eh,012h,00bh,00bh,029h	; 92ef  ...B.......>...)
	defb 006h,010h,00ah,020h,00dh,007h,020h,03dh,013h,00dh,007h,02ah,008h,00eh,009h,024h	; 92ff  ... .. =...*...$
	defb 00dh,006h,021h,03eh,012h,00eh,005h,02bh,00ah,00dh,009h,024h,00dh,006h,022h,03dh	; 930f  ..!>...+...$.."=
	defb 013h,00fh,002h,02ch,00dh,00ch,007h,025h,00eh,005h,022h,03dh,014h,03eh,00fh,00ch	; 931f  ...,...%.."=.>..
	defb 005h,027h,00dh,005h,023h,03ch,015h,03dh,011h,039h,011h,004h,021h,032h,001h,008h	; 932f  .'..#<.=.9..!2..
	defb 015h,03ch,015h,037h,011h,005h,021h,02fh,005h,006h,015h,03dh,014h,037h,015h,003h	; 933f  .<.7..!/...=.7..
	defb 020h,02fh,007h,005h,015h,03ch,016h,034h,01ah,004h,01eh,019h,003h,002h,004h,00bh	; 934f   /...<.4........
	defb 007h,005h,015h,032h,001h,007h,015h,032h,01dh,006h,01bh,01ah,004h,002h,007h,009h	; 935f  ...2...2........
	defb 007h,004h,015h,033h,005h,003h,013h,02dh,028h,007h,016h,01dh,004h,004h,005h,00ah	; 936f  ...3...-(.......
	defb 007h,002h,015h,037h,019h,02dh,029h,007h,018h,01dh,002h,007h,005h,008h,007h,004h	; 937f  ...7.-).........
	defb 014h,02ah,004h,00ah,015h,030h,02bh,008h,015h,01fh,002h,006h,006h,008h,007h,006h	; 938f  .*...0+.........
	defb 012h,022h,010h,00ah,010h,02fh,01bh,009h,008h,00dh,014h,028h,005h,007h,007h,009h	; 939f  .".../.....(....
	defb 010h,024h,011h,00bh,00ah,030h,018h,014h,004h,00bh,017h,028h,005h,004h,009h,00bh	; 93af  .$...0.....(....
	defb 00fh,026h,010h,00dh,007h,031h,00ch,001h,001h,001h,001h,016h,008h,009h,017h,027h	; 93bf  .&...1.........'
	defb 015h,012h,007h,025h,012h,00dh,006h,02ch,006h,001h,008h,022h,007h,008h,01ah,025h	; 93cf  ...%...,..."...%
	defb 015h,013h,006h,025h,014h,041h,00ah,02ah,008h,006h,01ch,024h,016h,013h,006h,024h	; 93df  ...%.A.*...$...$
	defb 015h,041h,009h,02dh,00ah,002h,01dh,025h,015h,015h,004h,024h,013h,03fh,00ch,024h	; 93ef  .A.-...%...$.?.$
	defb 006h,007h,02ah,025h,015h,016h,003h,024h,014h,041h,00dh,020h,008h,005h,00ah,003h	; 93ff  ..*%...$.A. ....
	defb 01ch,024h,016h,016h,004h,022h,016h,03eh,00eh,021h,01dh,004h,01dh,023h,016h,016h	; 940f  .$...".>.!...#..
	defb 004h,022h,016h,03dh,00fh,020h,01fh,006h,01ch,01bh,001h,006h,016h,016h,004h,022h	; 941f  .".=. ........."
	defb 015h,03eh,00dh,022h,022h,005h,01dh,01ah,001h,005h,016h,017h,004h,022h,014h,040h	; 942f  .>.""........".@
	defb 009h,025h,021h,007h,01bh,01ah,002h,004h,017h,016h,005h,022h,013h,03dh,00eh,024h	; 943f  .%!........".=.$
	defb 021h,00fh,013h,01ah,003h,002h,017h,017h,004h,022h,013h,03eh,010h,024h,022h,00dh	; 944f  !........".>.$".
	defb 010h,01bh,002h,004h,017h,016h,005h,021h,013h,03eh,014h,01eh,026h,006h,010h,01fh	; 945f  .......!.>..&...
	defb 001h,003h,017h,017h,002h,023h,014h,03fh,013h,020h,03bh,024h,016h,03dh,015h,03ch	; 946f  .....#.?. ;$.=.<
	defb 016h,025h,002h,001h,01ah,003h,006h,001h,008h,025h,016h,03dh,015h,03bh,017h,001h	; 947f  .%.......%.=.;..

; ----------------------------------------------------------------------
; DATOS voz_3: Grabacion 3
;   0x948f..0x977f  (752 bytes)
DATA_voz_3:
	defb 01bh,016h,02bh,01ah,00fh,020h,015h,021h,00fh,005h,015h,007h,004h,012h,021h,010h	; 948f  ..+.. .!......!.
	defb 02bh,01ah,00dh,022h,014h,021h,010h,003h,017h,004h,007h,012h,021h,010h,02dh,019h	; 949f  +..".!......!.-.
	defb 00bh,024h,014h,020h,010h,006h,001h,002h,010h,002h,008h,012h,020h,011h,031h,014h	; 94af  .$. ........ .1.
	defb 00bh,00ch,001h,016h,014h,020h,010h,005h,001h,003h,01ch,012h,01fh,011h,030h,014h	; 94bf  ..... ........0.
	defb 00ah,00bh,003h,015h,014h,01fh,011h,00ch,01ch,011h,01fh,012h,02eh,015h,009h,00dh	; 94cf  ................
	defb 002h,015h,013h,01fh,011h,00ch,011h,001h,008h,011h,021h,010h,02ch,015h,009h,025h	; 94df  ..........!.,..%
	defb 012h,020h,011h,00ch,010h,001h,009h,011h,021h,010h,029h,019h,009h,024h,013h,020h	; 94ef  . ......!.)..$. 
	defb 010h,00ch,011h,001h,008h,011h,022h,00fh,027h,01ah,00bh,024h,013h,020h,010h,00dh	; 94ff  ......".'..$. ..
	defb 00fh,002h,009h,011h,021h,010h,027h,019h,00bh,023h,013h,020h,010h,00dh,00fh,002h	; 950f  ....!.'..#. ....
	defb 009h,011h,022h,010h,026h,017h,00bh,025h,013h,020h,011h,00ch,01dh,010h,023h,011h	; 951f  ..".&..%. ....#.
	defb 024h,011h,010h,00ch,001h,015h,014h,020h,011h,00dh,01ch,011h,022h,011h,025h,012h	; 952f  $...... ....".%.
	defb 005h,001h,007h,008h,005h,015h,013h,020h,011h,00ch,01dh,011h,023h,00fh,024h,011h	; 953f  ....... ....#.$.
	defb 013h,024h,013h,020h,012h,00bh,01dh,012h,023h,00eh,025h,012h,007h,011h,005h,015h	; 954f  .$. ....#.%.....
	defb 014h,020h,013h,00ah,01dh,012h,023h,00fh,028h,00ah,006h,016h,005h,014h,014h,020h	; 955f  . ....#.(...... 
	defb 016h,006h,01eh,012h,023h,00fh,029h,00bh,003h,016h,006h,014h,014h,020h,019h,002h	; 956f  ....#.)...... ..
	defb 01fh,012h,023h,010h,02ch,006h,005h,016h,005h,013h,015h,002h,002h,01ah,03ch,012h	; 957f  ..#.,.........<.
	defb 023h,012h,02eh,002h,004h,017h,002h,015h,015h,001h,005h,018h,03ch,012h,024h,00fh	; 958f  #...........<.$.
	defb 00ah,003h,029h,02fh,01eh,018h,03bh,016h,024h,00dh,006h,008h,028h,02ch,020h,017h	; 959f  ..)/..;.$...(, .
	defb 03ch,01bh,031h,00dh,027h,02ah,022h,017h,009h,002h,02fh,01dh,031h,01ch,018h,028h	; 95af  <.1.'*".../.1..(
	defb 022h,016h,006h,009h,02eh,021h,031h,019h,019h,024h,023h,015h,006h,00ah,02fh,022h	; 95bf  "....!1..$#.../"
	defb 035h,01eh,00eh,023h,023h,015h,007h,008h,03ch,018h,037h,01eh,008h,004h,006h,01ah	; 95cf  5..##...<.7.....
	defb 022h,015h,007h,005h,013h,005h,026h,018h,03eh,026h,006h,019h,023h,015h,004h,008h	; 95df  ".....&.>&..#...
	defb 011h,008h,026h,01bh,03fh,040h,029h,01eh,00dh,00ah,02ah,01eh,03dh,03ah,02ch,006h	; 95ef  ..&.?@)...*.=:,.
	defb 005h,028h,039h,00eh,00ch,002h,030h,032h,03eh,027h,051h,006h,010h,002h,017h,02fh	; 95ff  .(9...02>'Q..../
	defb 043h,001h,006h,01eh,050h,001h,02fh,034h,04eh,01eh,06fh,006h,005h,034h,051h,01eh	; 960f  C...P./4N.o..4Q.
	defb 076h,03fh,051h,027h,06dh,042h,04fh,02ah,06bh,045h,050h,03bh,05bh,047h,058h,006h	; 961f  v?Q'mBO*kEP;[GX.
	defb 005h,028h,066h,03eh,06ah,025h,070h,03bh,072h,009h,000h,000h,000h,000h,000h,000h	; 962f  .(f>j%p;r.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,047h,005h,007h,007h	; 963f  ............G...
	defb 012h,003h,038h,002h,00bh,001h,07ch,001h,01ch,001h,024h,001h,007h,003h,00dh,003h	; 964f  ..8...|...$.....
	defb 007h,001h,006h,001h,007h,003h,018h,001h,010h,003h,00ch,002h,020h,001h,006h,002h	; 965f  ............ ...
	defb 005h,003h,007h,001h,00eh,002h,008h,003h,00ah,003h,01bh,004h,007h,005h,004h,004h	; 966f  ................
	defb 004h,004h,004h,003h,005h,004h,002h,005h,006h,005h,005h,004h,004h,003h,006h,004h	; 967f  ................
	defb 005h,001h,004h,004h,005h,003h,005h,001h,006h,005h,009h,005h,005h,004h,006h,001h	; 968f  ................
	defb 007h,005h,005h,004h,005h,002h,005h,004h,005h,001h,005h,005h,006h,006h,007h,004h	; 969f  ................
	defb 005h,002h,004h,004h,005h,004h,00ch,003h,005h,004h,005h,004h,005h,004h,00ah,005h	; 96af  ................
	defb 006h,004h,004h,002h,005h,003h,004h,002h,006h,005h,005h,004h,014h,004h,005h,005h	; 96bf  ................
	defb 003h,003h,005h,004h,004h,003h,004h,004h,005h,003h,002h,003h,006h,003h,004h,003h	; 96cf  ................
	defb 007h,003h,005h,004h,004h,003h,006h,004h,004h,003h,003h,003h,006h,004h,00bh,003h	; 96df  ................
	defb 006h,002h,004h,004h,004h,003h,004h,003h,005h,004h,005h,003h,005h,004h,00bh,001h	; 96ef  ................
	defb 006h,004h,004h,004h,005h,002h,005h,004h,005h,004h,004h,004h,005h,004h,005h,004h	; 96ff  ................
	defb 004h,004h,006h,003h,005h,003h,005h,003h,006h,004h,007h,004h,006h,002h,005h,002h	; 970f  ................
	defb 005h,005h,005h,002h,003h,003h,005h,005h,005h,004h,005h,003h,005h,005h,007h,006h	; 971f  ................
	defb 009h,005h,006h,004h,009h,001h,006h,003h,00eh,004h,005h,003h,006h,003h,006h,004h	; 972f  ................
	defb 002h,002h,006h,005h,006h,005h,00ch,001h,00eh,003h,005h,002h,011h,002h,007h,003h	; 973f  ................
	defb 00eh,003h,006h,004h,017h,003h,008h,003h,00ch,003h,008h,001h,011h,003h,012h,001h	; 974f  ................
	defb 018h,003h,008h,001h,00bh,003h,009h,001h,01ah,002h,03bh,002h,011h,003h,007h,002h	; 975f  ..........;.....
	defb 00fh,003h,007h,004h,013h,002h,011h,001h,01ah,002h,01ch,001h,013h,001h,029h,00ch	; 976f  ..............).

; ----------------------------------------------------------------------
; DATOS relleno_2: 129 ceros
;   0x977f..0x9800  (129 bytes)
DATA_relleno_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 977f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 978f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 979f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97ef  ................
	defb 000h	; 97ff

; ----------------------------------------------------------------------
; DATOS fondo_color: Los colores del fondo, 6.144 bytes empaquetados en
;   parejas (veces, byte) (0x4688)
;   0x9800..0x9bc9  (969 bytes)
DATA_fondo_color:
	defb 012h,0f6h,006h,0a6h,002h,0f6h,006h,0a6h,002h,0f6h,006h,0a6h,002h,0f6h,006h,0a6h	; 9800  ................
	defb 002h,0f6h,006h,0a6h,0a2h,0f6h,006h,0a6h,002h,0f6h,006h,0a6h,002h,0f6h,006h,0a6h	; 9810  ................
	defb 002h,0f6h,006h,0a6h,00ch,0f6h,004h,0f1h,004h,0f6h,004h,0f1h,003h,0a6h,001h,0f6h	; 9820  ................
	defb 004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,003h,0a6h	; 9830  ................
	defb 001h,0f6h,004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,004h,0f6h,004h,0f1h,004h,0f6h	; 9840  ................
	defb 004h,0f1h,004h,0f6h,004h,0f1h,004h,0f6h,004h,0f1h,054h,0f6h,004h,0f1h,004h,0f6h	; 9850  ..........T.....
	defb 004h,0f1h,004h,0f6h,004h,0f1h,004h,0f6h,004h,0f1h,004h,0f6h,004h,0f1h,004h,0f6h	; 9860  ................
	defb 004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,003h,0a6h	; 9870  ................
	defb 001h,0f6h,004h,0f1h,003h,0a6h,001h,0f6h,004h,0f1h,004h,0f6h,05ch,0f1h,050h,0f6h	; 9880  ............\.P.
	defb 05dh,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h	; 9890  ]...............
	defb 005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h	; 98a0  ................
	defb 005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,017h,0f4h,004h,0e4h,027h,0f4h	; 98b0  ..............'.
	defb 001h,0e1h,007h,0f4h,001h,0e1h,007h,0f4h,001h,0e1h,005h,0f1h,002h,0f4h,001h,0e4h	; 98c0  ................
	defb 005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h	; 98d0  ................
	defb 005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h,005h,0f1h,003h,0f4h	; 98e0  ................
	defb 005h,0f1h,003h,0f4h,005h,0f1h,046h,0f4h,005h,0e4h,003h,0f4h,005h,0e1h,002h,0f4h	; 98f0  ......F.........
	defb 006h,0e1h,002h,0f4h,006h,0e1h,001h,0f4h,001h,0e4h,006h,0e1h,001h,0e4h,007h,0e1h	; 9900  ................
	defb 001h,0f4h,037h,0e1h,001h,0e4h,007h,0e1h,010h,0e4h,06ah,0f4h,006h,0e4h,002h,0f4h	; 9910  ..7.......j.....
	defb 002h,0e4h,004h,0e1h,002h,0f4h,001h,0e4h,005h,0e1h,003h,0e4h,06dh,0e1h,001h,0e4h	; 9920  ............m...
	defb 00fh,0e1h,002h,0f4h,006h,0e4h,060h,0f4h,008h,0e4h,090h,0e1h,002h,0e4h,006h,0e1h	; 9930  ......`.........
	defb 001h,0f4h,007h,0e4h,003h,0f4h,005h,0e4h,005h,0f4h,003h,0e4h,006h,0f4h,002h,0e4h	; 9940  ................
	defb 040h,0f4h,008h,0e4h,0b0h,0e1h,005h,0e4h,003h,0e1h,005h,0e4h,003h,0e1h,004h,0f4h	; 9950  @...............
	defb 004h,0e4h,030h,0f4h,008h,0e4h,0c0h,0e1h,008h,0e4h,030h,0f4h,008h,0e4h,09fh,0e1h	; 9960  ..0.......0.....
	defb 001h,0e4h,006h,0e1h,002h,0e4h,006h,0e1h,001h,0e4h,001h,0f4h,004h,0e1h,002h,0e4h	; 9970  ................
	defb 002h,0f4h,004h,0e1h,002h,0e4h,002h,0f4h,005h,0e4h,033h,0f4h,004h,0e4h,004h,0f4h	; 9980  ..........3.....
	defb 002h,0e1h,002h,0e4h,004h,0f4h,002h,0e1h,006h,0e4h,078h,0e1h,00ah,0e4h,006h,0f4h	; 9990  ..........x.....
	defb 001h,0e4h,06fh,0f4h,005h,0e4h,003h,0f4h,005h,0e1h,003h,0f4h,005h,0e1h,003h,0f4h	; 99a0  ..o.............
	defb 005h,0e1h,003h,0f4h,005h,0e1h,003h,0f4h,005h,0e1h,003h,0f4h,005h,0e1h,003h,01eh	; 99b0  ................
	defb 005h,0e1h,003h,01eh,005h,0e1h,003h,01eh,005h,0e1h,003h,01eh,005h,0e1h,003h,01eh	; 99c0  ................
	defb 005h,0e1h,003h,01eh,005h,0e1h,003h,01eh,005h,0e1h,003h,0e4h,005h,0e1h,003h,0f4h	; 99d0  ................
	defb 004h,0e1h,001h,0e4h,003h,0f4h,005h,0e4h,0abh,0f4h,038h,01eh,003h,0e4h,062h,0f4h	; 99e0  ..........8...b.
	defb 003h,0f1h,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h	; 99f0  ................
	defb 003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h	; 9a00  ................
	defb 003h,0fdh,005h,0f4h,001h,0ffh,002h,011h,005h,0f4h,001h,0ffh,002h,011h,005h,0f4h	; 9a10  ................
	defb 001h,0ffh,002h,011h,005h,0f4h,001h,0ffh,002h,011h,001h,01eh,004h,0f4h,001h,0ffh	; 9a20  ................
	defb 002h,011h,001h,01eh,004h,0f4h,001h,0ffh,002h,011h,001h,01eh,004h,0f4h,001h,0ffh	; 9a30  ................
	defb 002h,011h,001h,01eh,004h,0f4h,001h,0ffh,002h,011h,001h,01eh,004h,0f4h,001h,0ffh	; 9a40  ................
	defb 002h,011h,001h,01eh,004h,0f4h,001h,0ffh,002h,011h,001h,01eh,004h,0f4h,001h,0ffh	; 9a50  ................
	defb 002h,011h,005h,0f4h,001h,0ffh,002h,011h,005h,0f4h,001h,0ffh,002h,011h,005h,0f4h	; 9a60  ................
	defb 001h,0ffh,002h,011h,005h,0f4h,001h,0ffh,002h,011h,005h,0f4h,001h,0ffh,002h,011h	; 9a70  ................
	defb 005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh	; 9a80  ................
	defb 005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,005h,0f4h,003h,0fdh,008h,0f1h,040h,0fdh	; 9a90  ..............@.
	defb 080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh,080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh	; 9aa0  ..8...@...8...@.
	defb 080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh,080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh	; 9ab0  ..8...@...8...@.
	defb 080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh,080h,01ch,038h,0fdh,008h,0f1h,040h,0fdh	; 9ac0  ..8...@...8...@.
	defb 080h,01ch,038h,0fdh,008h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh	; 9ad0  ..8.............
	defb 004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh	; 9ae0  ................
	defb 004h,0f7h,004h,0fdh,004h,0f7h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch	; 9af0  ................
	defb 001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch	; 9b00  ................
	defb 001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch	; 9b10  ................
	defb 001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch,001h,0f4h,007h,01ch	; 9b20  ................
	defb 001h,0f4h,007h,01ch,001h,0f4h,004h,0fdh,004h,0f4h,004h,0fdh,004h,0f4h,004h,0fdh	; 9b30  ................
	defb 004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh,004h,0f1h,004h,0fdh	; 9b40  ................
	defb 03ch,0f1h,010h,0f7h,010h,0f4h,010h,0f7h,010h,0f4h,010h,0f7h,010h,0f4h,010h,0f7h	; 9b50  <...............
	defb 010h,0f4h,010h,0f7h,010h,0f4h,068h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h	; 9b60  ......h..A...A..
	defb 007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h	; 9b70  .A...A...A...A..
	defb 007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h	; 9b80  .A...A...A...A..
	defb 007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h	; 9b90  .A...A...A...A..
	defb 007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,031h,0f1h	; 9ba0  .A...A...A...A1.
	defb 007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h,007h,041h,001h,0f1h	; 9bb0  .A...A...A...A..
	defb 007h,041h,001h,0f1h,007h,041h,031h,0f1h,003h	; 9bc0  .A...A1..

; ----------------------------------------------------------------------
; DATOS fondo_dibujo: Los dibujos del fondo, igual (0x467C)
;   0x9bc9..0xa834  (3179 bytes)
DATA_fondo_dibujo:
	defb 001h,0ffh,007h,080h,001h,0ffh,007h,000h,001h,0ffh,001h,000h,002h,0fdh,002h,0c1h	; 9bc9  ................
	defb 002h,0fdh,001h,0ffh,001h,000h,002h,0f7h,004h,086h,001h,0ffh,001h,000h,002h,0efh	; 9bd9  ................
	defb 001h,06ch,002h,06fh,001h,06dh,001h,0ffh,001h,000h,002h,0efh,001h,06ch,001h,0ech	; 9be9  .l.o.m.......l..
	defb 001h,0efh,001h,0cfh,001h,0ffh,001h,000h,002h,0c0h,004h,000h,001h,0ffh,007h,000h	; 9bf9  ................
	defb 001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,001h,000h	; 9c09  ................
	defb 002h,03fh,004h,030h,001h,0ffh,001h,000h,002h,0b0h,004h,030h,001h,0ffh,001h,000h	; 9c19  .?.0.......0....
	defb 002h,06fh,004h,06ch,001h,0ffh,001h,000h,002h,0ech,004h,00ch,001h,0ffh,001h,000h	; 9c29  .o.l............
	defb 002h,06fh,004h,061h,001h,0ffh,001h,000h,002h,0f0h,004h,080h,001h,0ffh,001h,000h	; 9c39  .o.a............
	defb 002h,03fh,004h,031h,001h,0ffh,001h,000h,002h,0bfh,004h,0b0h,001h,0ffh,001h,000h	; 9c49  .?.1............
	defb 002h,07eh,004h,060h,001h,0ffh,001h,000h,006h,0c6h,001h,0ffh,001h,000h,001h,07ch	; 9c59  .~.`...........|
	defb 003h,028h,001h,07ch,001h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; 9c69  .(.|............
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,001h,000h,002h,0ffh	; 9c79  ................
	defb 004h,018h,001h,0ffh,001h,000h,002h,06fh,004h,06ch,001h,0ffh,001h,000h,002h,0fdh	; 9c89  .......o.l......
	defb 004h,0cdh,001h,0ffh,001h,000h,002h,0f8h,002h,080h,002h,0e0h,001h,0ffh,007h,001h	; 9c99  ................
	defb 004h,080h,001h,0ffh,003h,080h,004h,000h,001h,0ffh,003h,000h,001h,00dh,002h,0fdh	; 9ca9  ................
	defb 001h,000h,001h,0ffh,003h,000h,001h,086h,002h,0f7h,001h,000h,001h,0ffh,003h,000h	; 9cb9  ................
	defb 001h,06ch,002h,0ech,001h,000h,001h,0ffh,003h,000h,001h,0ech,002h,06fh,001h,000h	; 9cc9  .l...........o..
	defb 001h,0ffh,004h,000h,002h,0c0h,001h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h	; 9cd9  ................
	defb 001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,003h,001h,005h,030h,002h,03eh	; 9ce9  .............0.>
	defb 009h,030h,006h,06ch,002h,06dh,005h,00ch,001h,00fh,001h,0efh,001h,0ech,005h,061h	; 9cf9  .0.l.m.........a
	defb 002h,0e1h,001h,061h,008h,080h,008h,031h,005h,0b0h,002h,0bfh,001h,0b0h,008h,060h	; 9d09  ...a...1.......`
	defb 002h,0c6h,001h,0ceh,001h,0cch,001h,0fch,001h,0f8h,001h,0f0h,001h,0f8h,004h,000h	; 9d19  ................
	defb 001h,0ffh,003h,080h,004h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; 9d29  ................
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,003h,000h,003h,018h,001h,000h,001h,0ffh	; 9d39  ................
	defb 003h,000h,003h,06ch,001h,000h,001h,0ffh,003h,000h,003h,0cdh,001h,000h,001h,0ffh	; 9d49  ...l............
	defb 003h,000h,001h,080h,002h,0f8h,001h,000h,001h,0ffh,003h,000h,004h,001h,001h,0ffh	; 9d59  ................
	defb 003h,001h,008h,080h,048h,000h,008h,001h,007h,030h,001h,000h,005h,030h,002h,03fh	; 9d69  ....H....0...0.?
	defb 001h,000h,005h,06ch,002h,06fh,001h,000h,005h,06ch,002h,0ech,001h,000h,007h,061h	; 9d79  ...l.o...l.....a
	defb 001h,000h,007h,080h,001h,000h,005h,031h,002h,03fh,001h,000h,005h,0b0h,002h,0bfh	; 9d89  .......1.?......
	defb 001h,000h,005h,060h,002h,07eh,001h,000h,001h,0deh,001h,0ceh,005h,0c6h,001h,000h	; 9d99  ...`.~..........
	defb 008h,080h,048h,000h,008h,001h,004h,080h,001h,0ffh,007h,000h,001h,0ffh,007h,000h	; 9da9  ..H.............
	defb 001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h	; 9db9  ................
	defb 001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,003h,000h	; 9dc9  ................
	defb 004h,001h,001h,0ffh,003h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; 9dd9  ................
	defb 003h,000h,001h,020h,001h,030h,001h,038h,001h,03ch,001h,0ffh,007h,000h,001h,0ffh	; 9de9  ... .0.8.<......
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,006h,000h,002h,0ffh	; 9df9  ................
	defb 006h,000h,002h,0ffh,006h,000h,001h,0ffh,004h,080h,001h,0ffh,002h,000h,001h,0fch	; 9e09  ................
	defb 004h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; 9e19  ................
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; 9e29  ................
	defb 007h,000h,001h,0ffh,003h,000h,004h,001h,001h,0ffh,046h,000h,003h,003h,001h,007h	; 9e39  ..........F.....
	defb 001h,00fh,003h,000h,005h,0ffh,002h,000h,006h,0ffh,002h,000h,006h,0ffh,001h,000h	; 9e49  ................
	defb 001h,007h,006h,0ffh,001h,03eh,007h,0ffh,001h,000h,01eh,0ffh,001h,0e0h,006h,0ffh	; 9e59  .....>..........
	defb 001h,0c0h,001h,03fh,004h,0ffh,001h,0feh,001h,001h,005h,0ffh,001h,0f8h,001h,007h	; 9e69  ...?............
	defb 003h,0ffh,001h,0feh,001h,0ffh,001h,0e7h,001h,01fh,004h,0ffh,003h,000h,001h,080h	; 9e79  ................
	defb 002h,0c0h,001h,0e0h,001h,0f0h,005h,000h,001h,01ch,001h,03eh,001h,0feh,06ah,000h	; 9e89  ...........>..j.
	defb 006h,00fh,002h,000h,002h,0ffh,001h,00fh,003h,07fh,002h,000h,006h,0ffh,001h,01fh	; 9e99  ................
	defb 001h,03fh,01ch,0ffh,001h,0feh,001h,001h,005h,0ffh,001h,0f8h,001h,007h,005h,0ffh	; 9ea9  .?..............
	defb 001h,0e0h,001h,01fh,005h,0ffh,001h,0c0h,001h,03fh,004h,0ffh,001h,0feh,001h,001h	; 9eb9  .........?......
	defb 004h,0ffh,001h,0e0h,001h,0f8h,001h,007h,004h,0ffh,001h,080h,001h,07fh,001h,01fh	; 9ec9  ................
	defb 003h,0ffh,001h,0fch,001h,003h,005h,0ffh,001h,0f8h,001h,007h,002h,0ffh,001h,0fch	; 9ed9  ................
	defb 002h,0ffh,001h,0f0h,001h,00fh,002h,0ffh,001h,0f8h,001h,007h,001h,0ffh,001h,0c1h	; 9ee9  ................
	defb 001h,03fh,002h,0ffh,001h,0e0h,001h,01fh,005h,0ffh,001h,0c0h,001h,03fh,002h,0ffh	; 9ef9  .?...........?..
	defb 001h,0fbh,002h,0ffh,001h,081h,001h,07fh,00bh,0ffh,002h,000h,002h,080h,002h,0c0h	; 9f09  ................
	defb 002h,0e0h,060h,000h,002h,00fh,004h,07fh,001h,07eh,002h,07fh,004h,0ffh,001h,0c0h	; 9f19  ..`......~......
	defb 001h,03fh,004h,0ffh,001h,0feh,001h,001h,005h,0ffh,001h,0f8h,001h,007h,003h,0ffh	; 9f29  .?..............
	defb 001h,0fch,001h,0ffh,001h,0f0h,001h,00fh,003h,0ffh,001h,0f0h,001h,00fh,001h,0c0h	; 9f39  ................
	defb 001h,03fh,003h,0ffh,001h,0e0h,001h,01fh,005h,0ffh,001h,080h,001h,07fh,004h,0ffh	; 9f49  .?..............
	defb 001h,0feh,001h,001h,003h,0ffh,001h,0c0h,001h,0ffh,001h,0f8h,001h,007h,002h,0ffh	; 9f59  ................
	defb 001h,0feh,001h,001h,001h,0ffh,001h,0f0h,001h,00fh,002h,0ffh,001h,0f8h,001h,007h	; 9f69  ................
	defb 002h,0ffh,001h,01fh,002h,0ffh,001h,0f0h,001h,00fh,005h,0ffh,001h,0c0h,001h,03fh	; 9f79  ...............?
	defb 005h,0ffh,001h,080h,001h,07fh,005h,0ffh,001h,003h,02fh,0ffh,001h,0fch,007h,0ffh	; 9f89  ........../.....
	defb 001h,000h,001h,0c0h,001h,0feh,005h,0ffh,003h,000h,001h,0f0h,004h,0ffh,005h,000h	; 9f99  ................
	defb 001h,0f0h,002h,0ffh,006h,000h,001h,080h,001h,0f8h,040h,000h,003h,0ffh,001h,0feh	; 9fa9  ..........@.....
	defb 003h,0ffh,001h,0feh,002h,0ffh,001h,0c0h,001h,03fh,002h,0ffh,001h,0e0h,001h,01fh	; 9fb9  .........?......
	defb 001h,0feh,001h,001h,003h,0ffh,001h,0c0h,001h,03fh,001h,0ffh,001h,003h,002h,0ffh	; 9fc9  .........?......
	defb 001h,0feh,001h,081h,001h,07fh,004h,0ffh,001h,0fch,001h,003h,005h,0ffh,001h,0f0h	; 9fd9  ................
	defb 001h,00fh,005h,0ffh,001h,0e0h,001h,01fh,006h,0ffh,001h,03fh,066h,0ffh,001h,083h	; 9fe9  ...........?f...
	defb 020h,0ffh,001h,0c0h,001h,0fch,006h,0ffh,004h,000h,002h,080h,002h,0c0h,030h,000h	; 9ff9   .............0.
	defb 003h,0ffh,005h,07fh,033h,0ffh,001h,0f0h,004h,0f7h,00bh,0ffh,001h,00fh,004h,0efh	; a009  ....3...........
	defb 003h,0ffh,001h,0e0h,004h,0efh,003h,0ffh,001h,0fch,007h,0ffh,001h,01fh,004h,0dfh	; a019  ................
	defb 003h,0ffh,001h,0c3h,004h,0dfh,003h,0ffh,001h,0fch,007h,0ffh,001h,03fh,004h,0bfh	; a029  .............?..
	defb 018h,0ffh,001h,0bbh,001h,0abh,001h,0bbh,001h,0abh,001h,0bbh,001h,0abh,001h,0bbh	; a039  ................
	defb 001h,0abh,001h,0f1h,004h,0ffh,001h,0f3h,002h,0ffh,001h,08ch,004h,0ffh,001h,036h	; a049  ...............6
	defb 002h,0ffh,001h,063h,004h,0ffh,001h,0dbh,002h,0ffh,001h,018h,004h,0ffh,001h,06dh	; a059  ...c...........m
	defb 007h,0ffh,001h,0b7h,002h,0ffh,002h,0e0h,002h,0f0h,002h,0f8h,002h,0fch,030h,000h	; a069  ..............0.
	defb 001h,07fh,006h,03fh,001h,01fh,005h,0ffh,003h,07fh,011h,0ffh,001h,0f0h,001h,0f7h	; a079  ...?............
	defb 005h,0f4h,001h,0ffh,001h,000h,001h,0ffh,005h,000h,001h,0ffh,001h,00fh,001h,0efh	; a089  ................
	defb 005h,02fh,006h,0ffh,002h,0f7h,007h,0efh,008h,0ffh,001h,0efh,007h,0ffh,001h,0efh	; a099  ./..............
	defb 001h,007h,002h,0f7h,001h,007h,002h,07fh,001h,007h,007h,0ffh,002h,0dfh,001h,0fch	; a0a9  ................
	defb 005h,0ffh,001h,0dch,001h,0dfh,001h,00fh,001h,0efh,001h,00fh,003h,0efh,001h,00fh	; a0b9  ................
	defb 002h,0ffh,005h,0feh,002h,0beh,001h,0ffh,001h,000h,001h,0ffh,005h,080h,001h,0ffh	; a0c9  ................
	defb 001h,001h,001h,0fdh,005h,005h,008h,0ffh,001h,0bbh,001h,0abh,001h,0bbh,001h,083h	; a0d9  ................
	defb 006h,0ffh,001h,0f1h,007h,0ffh,001h,08ch,004h,0ffh,001h,0f0h,002h,0ffh,001h,063h	; a0e9  ...............c
	defb 003h,0ffh,001h,0feh,001h,000h,002h,0ffh,001h,018h,003h,0ffh,002h,000h,005h,0ffh	; a0f9  ................
	defb 001h,080h,002h,000h,003h,0feh,001h,0ffh,001h,0e0h,033h,000h,003h,01fh,005h,000h	; a109  ..........3.....
	defb 001h,07fh,001h,00fh,002h,0ffh,004h,000h,004h,0ffh,001h,07fh,003h,01fh,008h,0ffh	; a119  ................
	defb 007h,0f4h,001h,0f7h,007h,000h,001h,0ffh,007h,02fh,001h,0efh,002h,0f7h,001h,0f0h	; a129  ........./......
	defb 00dh,0ffh,002h,0efh,001h,00fh,005h,0ffh,002h,0efh,001h,0e0h,007h,0ffh,001h,0fch	; a139  ................
	defb 005h,0ffh,002h,0dfh,001h,01fh,005h,0ffh,002h,0dfh,001h,0c3h,007h,0ffh,001h,0fch	; a149  ................
	defb 005h,0ffh,002h,0beh,001h,03eh,005h,0feh,007h,080h,001h,0ffh,007h,005h,001h,0fdh	; a159  .....>..........
	defb 002h,0ffh,006h,0e0h,001h,0ffh,007h,000h,001h,0c0h,06fh,000h,005h,01fh,003h,000h	; a169  ..........o.....
	defb 005h,0ffh,003h,000h,001h,0f0h,004h,0ffh,004h,000h,004h,0ffh,003h,000h,001h,00fh	; a179  ................
	defb 004h,0ffh,003h,000h,005h,0ffh,003h,000h,006h,0ffh,002h,080h,006h,0ffh,002h,000h	; a189  ................
	defb 006h,0ffh,002h,000h,006h,0ffh,002h,000h,006h,0ffh,002h,000h,006h,0ffh,002h,000h	; a199  ................
	defb 006h,0ffh,001h,001h,001h,079h,001h,0feh,004h,0ffh,001h,0f0h,001h,0e0h,001h,0c0h	; a1a9  .....y..........
	defb 001h,000h,004h,0ffh,003h,000h,001h,001h,004h,0ffh,003h,000h,005h,0e0h,0abh,000h	; a1b9  ................
	defb 005h,09ch,003h,080h,008h,000h,001h,01fh,005h,015h,001h,01fh,001h,000h,001h,0ffh	; a1c9  ................
	defb 001h,050h,003h,054h,001h,050h,001h,0ffh,001h,000h,002h,084h,002h,080h,003h,084h	; a1d9  .P.T.P..........
	defb 001h,000h,001h,020h,003h,023h,002h,020h,002h,000h,006h,009h,001h,079h,001h,001h	; a1e9  ... .#. .....y..
	defb 003h,080h,062h,000h,001h,0ffh,002h,080h,005h,000h,001h,0ffh,001h,080h,001h,0bah	; a1f9  ..b.............
	defb 005h,000h,001h,0ffh,001h,000h,001h,0aeh,005h,000h,001h,0ffh,001h,000h,001h,00eh	; a209  ................
	defb 005h,000h,001h,0ffh,001h,000h,001h,0aeh,005h,000h,001h,0ffh,001h,080h,001h,0a2h	; a219  ................
	defb 005h,000h,001h,0ffh,001h,000h,001h,0abh,005h,000h,001h,0ffh,001h,000h,001h,01dh	; a229  ................
	defb 005h,000h,001h,0ffh,001h,001h,001h,05dh,005h,000h,003h,0ffh,005h,000h,003h,0ffh	; a239  .......]........
	defb 005h,000h,003h,0ffh,005h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh	; a249  ................
	defb 004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh	; a259  ................
	defb 004h,000h,003h,0ffh,005h,000h,003h,0ffh,005h,000h,003h,0ffh,005h,000h,003h,0ffh	; a269  ................
	defb 005h,000h,003h,0ffh,005h,000h,003h,0ffh,005h,000h,001h,0ffh,001h,080h,001h,085h	; a279  ................
	defb 005h,000h,001h,0ffh,001h,000h,001h,004h,005h,000h,001h,0ffh,001h,000h,001h,055h	; a289  ...............U
	defb 005h,000h,001h,0ffh,001h,001h,001h,061h,005h,000h,001h,0ffh,001h,000h,001h,067h	; a299  .......a.......g
	defb 005h,000h,001h,0ffh,001h,000h,001h,077h,005h,000h,001h,0ffh,001h,001h,001h,06dh	; a2a9  .......w.......m
	defb 008h,080h,001h,0a2h,001h,0bbh,001h,08ah,001h,0bah,003h,080h,001h,083h,001h,0aah	; a2b9  ................
	defb 001h,0aeh,002h,0a8h,001h,000h,001h,03eh,001h,0c1h,001h,000h,001h,00ah,001h,00eh	; a2c9  .......>........
	defb 002h,00ah,002h,000h,001h,080h,001h,060h,002h,0e8h,001h,0eah,001h,0aeh,001h,000h	; a2d9  .......`........
	defb 001h,0f8h,001h,000h,001h,0f8h,001h,0a2h,002h,0aah,001h,0beh,003h,080h,001h,083h	; a2e9  ................
	defb 003h,0bah,001h,0abh,001h,000h,001h,03eh,001h,0c1h,001h,000h,001h,095h,001h,09dh	; a2f9  .......>........
	defb 001h,095h,001h,015h,002h,000h,001h,080h,001h,060h,002h,0d1h,001h,0d5h,001h,05dh	; a309  .........`.....]
	defb 001h,001h,001h,0f9h,001h,001h,001h,0f9h,008h,0c0h,070h,000h,008h,003h,001h,085h	; a319  ..........p.....
	defb 001h,082h,002h,085h,001h,080h,001h,08fh,001h,080h,001h,08fh,001h,004h,001h,075h	; a329  ...............u
	defb 001h,005h,001h,007h,001h,000h,001h,0c0h,001h,000h,001h,0c3h,003h,057h,001h,0d5h	; a339  .............W..
	defb 001h,000h,001h,03eh,001h,0c1h,001h,000h,003h,051h,001h,061h,002h,001h,001h,081h	; a349  ...>.....Q.a....
	defb 001h,061h,001h,055h,001h,057h,001h,055h,001h,065h,002h,000h,001h,03fh,001h,020h	; a359  .a.U.W.U.e...?. 
	defb 001h,075h,001h,077h,002h,055h,002h,000h,001h,0ffh,001h,000h,001h,049h,001h,04dh	; a369  .u.w.U.......I.M
	defb 001h,069h,001h,06dh,002h,001h,001h,0f9h,001h,009h,008h,080h,002h,084h,002h,088h	; a379  .i.m............
	defb 004h,090h,008h,000h,002h,010h,002h,008h,004h,004h,001h,000h,001h,0f8h,001h,000h	; a389  ................
	defb 001h,038h,001h,000h,001h,038h,001h,000h,001h,038h,002h,084h,002h,088h,004h,090h	; a399  .8...8...8......
	defb 008h,000h,002h,010h,002h,008h,004h,004h,001h,001h,001h,0f9h,001h,001h,001h,039h	; a3a9  ...............9
	defb 001h,001h,001h,039h,001h,001h,001h,039h,008h,0c0h,070h,000h,008h,003h,001h,080h	; a3b9  ...9...9..p.....
	defb 001h,08fh,001h,080h,001h,08eh,001h,080h,001h,08eh,001h,080h,001h,08eh,001h,004h	; a3c9  ................
	defb 001h,0c4h,002h,008h,004h,010h,008h,000h,002h,011h,002h,009h,004h,005h,008h,020h	; a3d9  ............... 
	defb 008h,000h,008h,009h,008h,080h,001h,090h,002h,088h,002h,084h,001h,083h,002h,080h	; a3e9  ................
	defb 006h,000h,001h,0c1h,001h,03eh,001h,004h,002h,008h,002h,010h,001h,060h,001h,080h	; a3f9  .....>.......`..
	defb 002h,000h,001h,038h,001h,000h,001h,0f8h,001h,000h,001h,0f8h,001h,000h,001h,0f8h	; a409  ...8............
	defb 001h,090h,002h,088h,002h,084h,001h,083h,002h,080h,006h,000h,001h,0c1h,001h,03eh	; a419  ...............>
	defb 001h,004h,002h,008h,002h,010h,001h,060h,001h,080h,001h,000h,001h,001h,001h,039h	; a429  .......`.......9
	defb 001h,001h,001h,0f9h,001h,001h,001h,0f9h,001h,001h,001h,0f9h,008h,0c0h,070h,000h	; a439  ..............p.
	defb 008h,003h,001h,080h,001h,08eh,001h,080h,001h,08fh,001h,080h,001h,08fh,001h,080h	; a449  ................
	defb 001h,08fh,001h,010h,002h,008h,001h,0c4h,001h,004h,001h,0c3h,001h,000h,001h,0c0h	; a459  ................
	defb 006h,000h,001h,0c1h,001h,03eh,001h,005h,002h,009h,002h,011h,001h,061h,001h,081h	; a469  .....>.......a..
	defb 001h,001h,008h,020h,008h,000h,008h,009h,00ah,080h,001h,0bah,001h,0a2h,001h,0bbh	; a479  ... ............
	defb 001h,08ah,001h,0bah,001h,080h,002h,000h,001h,0aeh,001h,0aah,001h,0aeh,002h,0a8h	; a489  ................
	defb 003h,000h,004h,00ah,001h,004h,003h,000h,001h,0e8h,001h,088h,001h,0c8h,001h,088h	; a499  ................
	defb 001h,0eeh,001h,000h,002h,080h,002h,0a2h,002h,0aah,001h,0beh,001h,080h,002h,000h	; a4a9  ................
	defb 001h,0abh,003h,0bah,001h,0abh,003h,000h,001h,015h,003h,095h,001h,009h,001h,000h	; a4b9  ................
	defb 002h,001h,001h,0d1h,001h,011h,001h,091h,001h,011h,001h,0ddh,001h,001h,008h,0c0h	; a4c9  ................
	defb 070h,000h,008h,003h,008h,080h,002h,000h,004h,015h,001h,009h,003h,000h,001h,0d0h	; a4d9  p...............
	defb 001h,010h,001h,0d0h,001h,010h,001h,0dch,001h,000h,008h,001h,008h,020h,008h,000h	; a4e9  ............. ..
	defb 008h,009h,009h,080h,001h,081h,001h,080h,001h,09fh,004h,090h,001h,000h,001h,0ffh	; a4f9  ................
	defb 001h,000h,001h,0ffh,005h,000h,001h,0ffh,001h,000h,001h,0ffh,005h,000h,001h,0e0h	; a509  ................
	defb 001h,000h,001h,0fch,004h,004h,001h,080h,001h,083h,001h,080h,001h,09fh,004h,090h	; a519  ................
	defb 001h,000h,001h,0ffh,001h,000h,001h,0ffh,005h,000h,001h,0ffh,001h,000h,001h,0ffh	; a529  ................
	defb 004h,000h,001h,001h,001h,0c1h,001h,001h,001h,0f9h,004h,009h,008h,0c0h,070h,000h	; a539  ..............p.
	defb 008h,003h,001h,080h,001h,081h,001h,080h,001h,08fh,004h,088h,001h,000h,001h,0ffh	; a549  ................
	defb 001h,000h,001h,0ffh,005h,000h,001h,0ffh,001h,000h,001h,0ffh,004h,000h,001h,001h	; a559  ................
	defb 001h,0c1h,001h,001h,001h,0f9h,004h,009h,008h,020h,008h,000h,008h,009h,008h,080h	; a569  ......... ......
	defb 008h,090h,010h,000h,008h,004h,008h,090h,010h,000h,008h,009h,008h,0c0h,070h,000h	; a579  ..............p.
	defb 008h,003h,008h,088h,010h,000h,008h,009h,008h,020h,008h,000h,008h,009h,008h,080h	; a589  ......... ......
	defb 006h,090h,001h,09fh,001h,080h,006h,000h,001h,0ffh,007h,000h,001h,0ffh,001h,000h	; a599  ................
	defb 006h,004h,001h,0fch,001h,000h,006h,090h,001h,09fh,001h,080h,006h,000h,001h,0ffh	; a5a9  ................
	defb 007h,000h,001h,0ffh,001h,000h,006h,009h,001h,0f9h,001h,001h,008h,0c0h,070h,000h	; a5b9  ..............p.
	defb 008h,003h,006h,088h,001h,08fh,001h,080h,006h,000h,001h,0ffh,007h,000h,001h,0ffh	; a5c9  ................
	defb 001h,000h,006h,009h,001h,0f9h,001h,001h,007h,020h,001h,03fh,007h,000h,001h,0ffh	; a5d9  ......... .?....
	defb 007h,009h,001h,0f9h,00bh,080h,001h,0ffh,001h,080h,003h,0a2h,003h,000h,001h,0ffh	; a5e9  ................
	defb 001h,001h,001h,0ddh,001h,089h,001h,0c9h,003h,000h,001h,0ffh,007h,000h,001h,0ffh	; a5f9  ................
	defb 004h,000h,003h,080h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,005h,0ffh,003h,001h	; a609  ................
	defb 005h,0ffh,004h,0c0h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h	; a619  ................
	defb 004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h	; a629  ................
	defb 004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h	; a639  ................
	defb 004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,000h,004h,0ffh,004h,003h	; a649  ................
	defb 004h,0ffh,003h,080h,005h,0ffh,003h,000h,005h,0ffh,003h,000h,001h,0ffh,004h,000h	; a659  ................
	defb 003h,001h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,001h,080h,003h,0a2h	; a669  ................
	defb 003h,001h,001h,0ffh,001h,001h,001h,0ddh,001h,089h,001h,0c9h,008h,080h,001h,0bah	; a679  ................
	defb 007h,080h,001h,089h,007h,001h,020h,000h,007h,080h,001h,0ffh,001h,000h,005h,080h	; a689  ...... .........
	defb 001h,000h,001h,0ffh,001h,080h,001h,081h,001h,080h,003h,081h,001h,080h,001h,0ffh	; a699  ................
	defb 001h,000h,001h,0c0h,001h,040h,001h,0c0h,001h,000h,001h,0c0h,001h,000h,001h,0ffh	; a6a9  .....@..........
	defb 001h,080h,001h,083h,001h,080h,001h,081h,001h,080h,001h,083h,001h,080h,001h,0ffh	; a6b9  ................
	defb 001h,001h,005h,081h,001h,001h,001h,0ffh,001h,000h,002h,002h,001h,003h,003h,000h	; a6c9  ................
	defb 001h,0ffh,002h,001h,004h,081h,001h,001h,001h,0ffh,001h,000h,001h,003h,001h,002h	; a6d9  ................
	defb 001h,003h,001h,001h,001h,003h,001h,000h,001h,0ffh,007h,000h,001h,0ffh,001h,080h	; a6e9  ................
	defb 005h,081h,001h,080h,001h,0ffh,001h,000h,001h,0c0h,001h,000h,001h,0c0h,001h,040h	; a6f9  ...............@
	defb 001h,0c0h,001h,000h,001h,0ffh,007h,080h,001h,0ffh,001h,000h,001h,0e0h,001h,020h	; a709  ............... 
	defb 001h,060h,002h,040h,001h,000h,001h,0ffh,001h,080h,005h,081h,001h,080h,001h,0ffh	; a719  .`.@............
	defb 001h,000h,001h,0c0h,001h,040h,001h,0c0h,001h,040h,001h,0c0h,001h,000h,001h,0ffh	; a729  .....@...@......
	defb 001h,080h,003h,081h,003h,080h,001h,0ffh,001h,000h,001h,0c0h,001h,040h,001h,0c0h	; a739  .............@..
	defb 002h,040h,001h,000h,001h,0ffh,001h,080h,005h,084h,001h,080h,001h,0ffh,001h,001h	; a749  .@..............
	defb 001h,0f1h,003h,091h,001h,0f1h,001h,001h,001h,0ffh,018h,000h,001h,0bah,007h,080h	; a759  ................
	defb 001h,089h,007h,001h,007h,080h,001h,0ffh,007h,080h,001h,0ffh,007h,001h,001h,0ffh	; a769  ................
	defb 002h,000h,001h,04bh,001h,04ah,001h,05bh,001h,07bh,001h,000h,001h,0ffh,002h,000h	; a779  ...K.J.[.{......
	defb 001h,0bbh,001h,029h,001h,039h,001h,0a9h,001h,000h,001h,0ffh,002h,000h,001h,0abh	; a789  ...).9..........
	defb 001h,02ah,001h,03bh,001h,02bh,001h,000h,001h,0ffh,002h,000h,001h,0b8h,001h,028h	; a799  .*.;.+.........(
	defb 001h,030h,001h,0a8h,001h,000h,001h,0ffh,007h,080h,001h,0ffh,007h,000h,001h,0ffh	; a7a9  .0..............
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; a7b9  ................
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; a7c9  ................
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; a7d9  ................
	defb 007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh,007h,000h,001h,0ffh	; a7e9  ................
	defb 007h,000h,001h,0ffh,007h,001h,001h,0ffh,002h,000h,001h,074h,001h,054h,001h,074h	; a7f9  ...........t.T.t
	defb 001h,046h,001h,000h,001h,0ffh,002h,000h,001h,0eeh,001h,0aah,001h,0eah,001h,0aah	; a809  .F..............
	defb 001h,000h,001h,0ffh,002h,000h,001h,0eeh,001h,088h,001h,0ceh,001h,0eeh,001h,000h	; a819  ................
	defb 001h,0ffh,007h,080h,001h,0ffh,007h,001h,001h,0ffh,001h	; a829  ...........

; ----------------------------------------------------------------------
; DATOS sprites_1: Sprites de 16 x 16, patrones 00 a BC: 16 rumbos del avion,
;   8 del camion, 8 siluetas del barco dos veces, 6 rayas del despegue, 2
;   marcas, los ocho dibujos de la explosion del misil
;   0xa834..0xae34  (1536 bytes)
DATA_sprites_1:
	defb 000h,000h,001h,001h,001h,001h,005h,005h,00dh,01dh,03dh,07dh,03dh,000h,001h,003h	; a834  ..........=}=...
	defb 080h,080h,0c0h,0c0h,0c0h,0c0h,0d0h,0d0h,0d8h,0dch,0deh,0dfh,0deh,080h,0c0h,0e0h	; a844  ................
	defb 000h,000h,000h,000h,000h,003h,00fh,01eh,07eh,03dh,00dh,003h,003h,007h,006h,000h	; a854  ........~=......
	defb 000h,004h,018h,038h,038h,070h,070h,0e8h,0e8h,0d8h,0d8h,0bch,0bch,07ch,01ch,000h	; a864  ...88pp......|..
	defb 000h,000h,000h,000h,001h,00fh,07eh,07dh,03bh,017h,00eh,05dh,03bh,031h,008h,000h	; a874  ......~};..];1..
	defb 000h,000h,004h,018h,0b8h,070h,0e0h,0d0h,0b0h,060h,0e0h,0e0h,0c0h,0c0h,0c0h,000h	; a884  .....p...`......
	defb 000h,000h,078h,07fh,07eh,039h,027h,01fh,03eh,079h,067h,007h,003h,003h,001h,000h	; a894  ..x.~9'.>yg.....
	defb 000h,000h,002h,09ch,07ch,0f8h,0e0h,080h,060h,0e0h,0c0h,0c0h,080h,000h,000h,000h	; a8a4  ....|...`.......
	defb 000h,008h,01ch,01eh,01fh,01fh,080h,0dfh,0ffh,0dfh,080h,01fh,01fh,01eh,01ch,008h	; a8b4  ................
	defb 000h,000h,000h,000h,000h,0c0h,000h,0fch,0ffh,0fch,000h,0c0h,000h,000h,000h,000h	; a8c4  ................
	defb 000h,001h,003h,003h,007h,067h,079h,03eh,01fh,027h,039h,07eh,07fh,078h,000h,000h	; a8d4  .....gy>.'9~.x..
	defb 000h,000h,000h,080h,0c0h,0c0h,0e0h,060h,080h,0e0h,0f8h,07ch,09ch,002h,000h,000h	; a8e4  .......`...|....
	defb 000h,008h,031h,03bh,05dh,00eh,017h,03bh,07dh,07eh,00fh,001h,000h,000h,000h,000h	; a8f4  ..1;]..;}~......
	defb 000h,0c0h,0c0h,0c0h,0e0h,0e0h,060h,0b0h,0d0h,0e0h,070h,0b8h,018h,004h,000h,000h	; a904  ......`...p.....
	defb 000h,006h,007h,003h,003h,00dh,03dh,07eh,01eh,00fh,003h,000h,000h,000h,000h,000h	; a914  ......=~........
	defb 000h,01ch,07ch,0bch,0bch,0d8h,0d8h,0e8h,0e8h,070h,070h,038h,038h,018h,004h,000h	; a924  ..|......pp88...
	defb 003h,001h,000h,03dh,07dh,03dh,01dh,00dh,005h,005h,001h,001h,001h,001h,000h,000h	; a934  ...=}=..........
	defb 0e0h,0c0h,080h,0deh,0dfh,0deh,0dch,0d8h,0d0h,0d0h,0c0h,0c0h,0c0h,0c0h,080h,080h	; a944  ................
	defb 000h,038h,03eh,03dh,03dh,01bh,01bh,017h,017h,00eh,00eh,01ch,01ch,018h,020h,000h	; a954  .8>==......... .
	defb 000h,060h,0e0h,0c0h,0c0h,0b0h,0bch,07eh,078h,0f0h,0c0h,000h,000h,000h,000h,000h	; a964  .`.....~x.......
	defb 000h,003h,003h,003h,007h,007h,006h,00dh,00bh,007h,00eh,01dh,018h,020h,000h,000h	; a974  ............. ..
	defb 000h,010h,08ch,0dch,0bah,070h,0e8h,0dch,0beh,07eh,0f0h,080h,000h,000h,000h,000h	; a984  .....p...~......
	defb 000h,000h,000h,001h,003h,003h,007h,006h,001h,007h,01fh,03eh,039h,040h,000h,000h	; a994  ...........>9@..
	defb 000h,080h,0c0h,0c0h,0e0h,0e6h,09eh,07ch,0f8h,0e4h,09ch,07eh,0feh,01eh,000h,000h	; a9a4  .......|...~....
	defb 000h,000h,000h,000h,000h,003h,000h,03fh,0ffh,03fh,000h,003h,000h,000h,000h,000h	; a9b4  .......?.?......
	defb 000h,010h,038h,078h,0f8h,0f8h,001h,0fbh,0ffh,0fbh,001h,0f8h,0f8h,078h,038h,010h	; a9c4  ..8x.........x8.
	defb 000h,000h,040h,039h,03eh,01fh,007h,001h,006h,007h,003h,003h,001h,000h,000h,000h	; a9d4  ..@9>...........
	defb 000h,000h,01eh,0feh,07eh,09ch,0e4h,0f8h,07ch,09eh,0e6h,0e0h,0c0h,0c0h,080h,000h	; a9e4  ....~...|.......
	defb 000h,000h,020h,018h,01dh,00eh,007h,00bh,00dh,006h,007h,007h,003h,003h,003h,000h	; a9f4  .. .............
	defb 000h,000h,000h,000h,080h,0f0h,07eh,0beh,0dch,0e8h,070h,0bah,0dch,08ch,010h,000h	; aa04  ......~...p.....
	defb 000h,020h,018h,01ch,01ch,00eh,00eh,017h,017h,01bh,01bh,03dh,03dh,03eh,038h,000h	; aa14  . .........==>8.
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,078h,07eh,0bch,0b0h,0c0h,0c0h,0e0h,060h,000h	; aa24  .......x~.....`.
	defb 000h,004h,003h,001h,001h,003h,007h,017h,01fh,017h,007h,017h,01fh,017h,007h,000h	; aa34  ................
	defb 000h,040h,080h,000h,000h,080h,0c0h,0d0h,0f0h,0d0h,0c0h,0d0h,0f0h,0d0h,0c0h,000h	; aa44  .@..............
	defb 000h,000h,000h,000h,002h,006h,001h,013h,037h,00fh,01fh,01eh,00dh,001h,000h,000h	; aa54  ........7.......
	defb 000h,000h,020h,020h,010h,0ach,0c0h,0c0h,0c0h,0b0h,020h,000h,080h,000h,000h,000h	; aa64  ..  ...... .....
	defb 000h,000h,000h,03bh,011h,07fh,07fh,07fh,07fh,07fh,011h,03bh,000h,000h,000h,000h	; aa74  ...;.......;....
	defb 000h,000h,000h,080h,000h,0c2h,0e4h,0fch,0e4h,0c2h,000h,080h,000h,000h,000h,000h	; aa84  ................
	defb 000h,000h,001h,00dh,01eh,01fh,00fh,037h,013h,001h,006h,002h,000h,000h,000h,000h	; aa94  .......7........
	defb 000h,000h,000h,080h,000h,020h,0b0h,0c0h,0e0h,0c0h,02ch,010h,020h,020h,000h,000h	; aaa4  ..... ....,.  ..
	defb 000h,003h,00bh,00fh,00bh,003h,00bh,00fh,00bh,003h,001h,000h,000h,001h,002h,000h	; aab4  ................
	defb 000h,0e0h,0e8h,0f8h,0e8h,0e0h,0e8h,0f8h,0e8h,0e0h,0c0h,080h,080h,0c0h,020h,000h	; aac4  .............. .
	defb 000h,000h,000h,001h,000h,004h,00dh,003h,003h,003h,035h,008h,004h,004h,000h,000h	; aad4  ..........5.....
	defb 000h,000h,080h,0b0h,078h,0f8h,0f0h,0ech,0c8h,080h,060h,040h,000h,000h,000h,000h	; aae4  ....x.....`@....
	defb 000h,000h,000h,000h,001h,000h,043h,027h,03fh,027h,043h,000h,001h,000h,000h,000h	; aaf4  ......C'?'C.....
	defb 000h,000h,000h,000h,0dch,088h,0feh,0feh,0feh,0feh,0feh,088h,0dch,000h,000h,000h	; ab04  ................
	defb 000h,000h,004h,004h,008h,034h,003h,007h,003h,00dh,004h,000h,001h,000h,000h,000h	; ab14  .....4..........
	defb 000h,000h,000h,000h,040h,060h,080h,0c8h,0ech,0f0h,0f8h,078h,0b0h,080h,000h,000h	; ab24  ....@`.....x....
	defb 001h,001h,001h,001h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,001h,001h	; ab34  ................
	defb 080h,080h,080h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,080h,080h,080h,080h	; ab44  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,007h,00fh,00fh,00fh,01ch,008h,000h	; ab54  ................
	defb 000h,010h,038h,030h,0f0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h	; ab64  ..80............
	defb 000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,01fh,03ch,038h,010h,000h,000h	; ab74  ...........<8...
	defb 000h,000h,00ch,05ch,0f8h,0f0h,0e0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; ab84  ...\............
	defb 000h,000h,000h,000h,000h,000h,003h,00fh,03fh,03fh,079h,060h,000h,000h,000h,000h	; ab94  ........??y`....
	defb 000h,000h,000h,000h,04eh,0feh,0fch,0f0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h	; aba4  ....N...........
	defb 000h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,007h,000h,000h,000h,000h,000h,000h	; abb4  ......?.........
	defb 000h,000h,000h,000h,000h,000h,0f0h,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h	; abc4  ................
	defb 000h,000h,000h,020h,07ch,03eh,01fh,01fh,00fh,003h,000h,000h,000h,000h,000h,000h	; abd4  ... |>..........
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0f0h,0f0h,07ch,01eh,004h,000h,000h,000h	; abe4  ..........|.....
	defb 000h,000h,018h,03eh,01fh,00fh,007h,007h,003h,001h,000h,000h,000h,000h,000h,000h	; abf4  ...>............
	defb 000h,000h,000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,070h,038h,01ch,00ch,000h,000h	; ac04  ..........p8....
	defb 000h,00ch,00fh,007h,007h,003h,003h,007h,003h,003h,000h,000h,000h,000h,000h,000h	; ac14  ................
	defb 000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0f0h,0e0h,0e0h,070h,070h,030h,000h	; ac24  ............pp0.
	defb 001h,001h,001h,001h,001h,003h,003h,003h,003h,003h,001h,001h,001h,001h,001h,001h	; ac34  ................
	defb 080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,080h,080h,080h	; ac44  ................
	defb 000h,000h,000h,000h,001h,001h,003h,003h,003h,007h,007h,00fh,00ch,01ch,008h,000h	; ac54  ................
	defb 000h,010h,038h,0f0h,0f0h,0f0h,0e0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; ac64  ..8.............
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,007h,00fh,01fh,03ah,030h,000h,000h	; ac74  ............:0..
	defb 000h,000h,008h,01ch,03ch,0f8h,0f8h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h	; ac84  ....<...........
	defb 000h,000h,000h,000h,000h,000h,003h,003h,00fh,03fh,07fh,072h,000h,000h,000h,000h	; ac94  .........?.r....
	defb 000h,000h,000h,000h,006h,09eh,0fch,0fch,0f0h,0c0h,000h,000h,000h,000h,000h,000h	; aca4  ................
	defb 000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,00fh,000h,000h,000h,000h,000h,000h	; acb4  ................
	defb 000h,000h,000h,000h,000h,000h,0e0h,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h	; acc4  ................
	defb 000h,000h,000h,020h,078h,03eh,00fh,00fh,003h,001h,000h,000h,000h,000h,000h,000h	; acd4  ... x>..........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0f0h,0f8h,0f8h,07ch,03eh,004h,000h,000h,000h	; ace4  ..........|>....
	defb 000h,000h,030h,038h,01ch,00eh,01fh,00fh,007h,003h,001h,000h,000h,000h,000h,000h	; acf4  ..08............
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0f0h,0f8h,07ch,018h,000h,000h	; ad04  ............|...
	defb 000h,00ch,00eh,00eh,007h,007h,00fh,007h,003h,003h,001h,001h,000h,000h,000h,000h	; ad14  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h,0e0h,0c0h,0c0h,0e0h,0e0h,0f0h,030h,000h	; ad24  ..............0.
	defb 080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,080h,080h	; ad34  ................
	defb 001h,001h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,001h,001h	; ad44  ................
	defb 080h,080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,080h,080h	; ad54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad74  ................
	defb 001h,001h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,001h,001h	; ad84  ................
	defb 0ffh,000h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,000h,0ffh	; ad94  ..?..........?..
	defb 0ffh,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h,0ffh	; ada4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,000h,0ffh	; adb4  .............?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h,0ffh	; adc4  ................
	defb 0ffh,000h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; add4  ..?.............
	defb 0ffh,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; adf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; ae04  ................
	defb 000h,000h,000h,001h,003h,007h,001h,001h,001h,001h,001h,001h,000h,000h,000h,000h	; ae14  ................
	defb 000h,000h,000h,080h,0c0h,0e0h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h	; ae24  ................

; ----------------------------------------------------------------------
; DATOS sprites_explosion: La explosion del misil que da en el barco, ocho
;   dibujos (0x829C)
;   0xae34..0xaf34  (256 bytes)
DATA_sprites_explosion:
	defb 000h,000h,000h,000h,001h,001h,003h,00fh,003h,001h,001h,000h,000h,000h,000h,000h	; ae34  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0e0h,080h,000h,000h,000h,000h,000h,000h,000h	; ae44  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,001h,000h,000h,000h,000h,000h,000h,000h	; ae54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; ae64  ................
	defb 000h,000h,000h,004h,00fh,00fh,007h,007h,003h,005h,007h,000h,000h,000h,000h,000h	; ae74  ................
	defb 000h,000h,000h,0e0h,0c0h,038h,0dch,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,000h	; ae84  .....8..........
	defb 070h,013h,01fh,01fh,018h,03ch,038h,03ch,03eh,03eh,01ch,01bh,09fh,087h,06bh,000h	; ae94  p....<8<>>....k.
	defb 010h,0e0h,07eh,0fch,074h,09eh,05eh,09eh,01eh,036h,00ch,0dch,0dch,0feh,0e0h,010h	; aea4  ..~.t.^..6......
	defb 078h,05eh,07eh,05fh,038h,01ch,088h,000h,000h,09eh,09ch,03ah,0feh,0e4h,078h,03ch	; aeb4  x^~_8......:..x<
	defb 01dh,066h,07eh,01eh,011h,09ah,002h,000h,002h,037h,00dh,01fh,01fh,03fh,06bh,036h	; aec4  .f~......7...?k6
	defb 000h,010h,03ch,076h,078h,020h,068h,000h,000h,000h,010h,000h,054h,07ch,01ch,000h	; aed4  ..<vx h.....T|..
	defb 000h,038h,02eh,01eh,038h,038h,000h,018h,020h,03eh,074h,07eh,06eh,03ch,018h,030h	; aee4  .8..88.. >t~n<.0
	defb 000h,012h,07ch,00ah,018h,01ch,008h,000h,000h,000h,010h,03ah,03eh,024h,038h,000h	; aef4  ..|........:>$8.
	defb 004h,064h,06eh,016h,011h,018h,002h,000h,000h,016h,004h,016h,000h,03ah,04ah,010h	; af04  .dn..........:J.
	defb 000h,002h,020h,008h,018h,010h,000h,000h,000h,000h,000h,01ah,020h,004h,008h,000h	; af14  .. ......... ...
	defb 000h,044h,04ch,004h,000h,000h,000h,000h,000h,010h,000h,000h,000h,028h,000h,000h	; af24  .DL..........(..

; ----------------------------------------------------------------------
; DATOS sprites_circulos: Patrones E0 a FF: ocho circulos, la bomba que cae
;   (0x541E los repone)
;   0xaf34..0xb034  (256 bytes)
DATA_sprites_circulos:
	defb 007h,01fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,03fh,01fh,007h	; af34  ..?..........?..
	defb 0e0h,0f8h,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0f8h,0e0h	; af44  ................
	defb 000h,007h,01fh,03fh,03fh,07fh,07fh,07fh,07fh,07fh,07fh,03fh,03fh,01fh,007h,000h	; af54  ...??......??...
	defb 000h,0e0h,0f8h,0fch,0fch,0feh,0feh,0feh,0feh,0feh,0feh,0fch,0fch,0f8h,0e0h,000h	; af64  ................
	defb 000h,000h,003h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,01fh,01fh,00fh,003h,000h,000h	; af74  ......????......
	defb 000h,000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,0f8h,0f8h,0f0h,0c0h,000h,000h	; af84  ................
	defb 000h,000h,000h,003h,00fh,00fh,01fh,01fh,01fh,01fh,00fh,00fh,003h,000h,000h,000h	; af94  ................
	defb 000h,000h,000h,0c0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0c0h,000h,000h,000h	; afa4  ................
	defb 000h,000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,007h,003h,000h,000h,000h,000h	; afb4  ................
	defb 000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,000h,000h,000h	; afc4  ................
	defb 000h,000h,000h,000h,000h,001h,003h,007h,007h,003h,001h,000h,000h,000h,000h,000h	; afd4  ................
	defb 000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h	; afe4  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; aff4  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; b004  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; b014  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; b024  ................

; ----------------------------------------------------------------------
; DATOS pantalla_cartas: La tabla de nombres de la carta y de las islas
;   (0x600A)
;   0xb034..0xb334  (768 bytes)
DATA_pantalla_cartas:
	defb 0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,024h	; b034  ...............................$
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,0c9h,0cah,024h,024h,024h,024h,024h,024h,024h,024h,024h	; b054  $$$$$$$$$$$............$$$$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0cdh,0ceh,0cdh,0ceh,0cdh,0ceh,0cdh,0ceh,0cdh,0ceh,0cdh,0ceh,024h,024h,024h,024h,024h,024h,024h,024h,024h	; b074  $$$$$$$$$$$............$$$$$$$$$
	defb 0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,0bah,024h	; b094  ...............................$
	defb 024h,024h,000h,024h,024h,001h,024h,0b8h,024h,0a2h,0a1h,0a1h,0a1h,0a9h,0a9h,0a1h,0a1h,0a1h,0a1h,0a9h,0a9h,0a1h,0a1h,0a1h,0a3h,0b8h,024h,004h,024h,024h,005h,024h	; b0b4  $$.$$.$.$.................$.$$.$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b0d4  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b0f4  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b114  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a8h,0b8h,024h,024h,024h,024h,024h,024h	; b134  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a8h,0b8h,024h,024h,024h,024h,024h,024h	; b154  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b174  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,002h,024h,024h,003h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,006h,024h,024h,007h,024h	; b194  $$.$$.$.$.$$$$$$$$$$$$$$..$.$$.$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b1b4  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b1d4  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a8h,0b8h,024h,024h,024h,024h,024h,024h	; b1f4  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a8h,0b8h,024h,024h,024h,024h,024h,024h	; b214  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b234  $$$$$$$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,008h,024h,024h,009h,024h	; b254  $$$$$$$.$.$$$$$$$$$$$$$$..$.$$.$
	defb 024h,024h,0c0h,0c1h,0c2h,0c3h,024h,0b8h,024h,0a0h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0a0h,0b8h,024h,024h,024h,024h,024h,024h	; b274  $$....$.$.$$$$$$$$$$$$$$..$$$$$$
	defb 024h,024h,0c4h,0c5h,0c6h,0c7h,024h,0b8h,024h,0a4h,0a1h,0a1h,0a1h,0a9h,0a9h,0a1h,0a1h,0a1h,0a1h,0a9h,0a9h,0a1h,0a1h,0a1h,0a5h,0b8h,024h,024h,024h,024h,024h,024h	; b294  $$....$.$.................$$$$$$
	defb 024h,024h,0c8h,0c9h,0cah,0cbh,024h,0b8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0b8h,024h,024h,024h,024h,024h,024h	; b2b4  $$....$.$$$$$$$$$$$$$$$$$.$$$$$$
	defb 024h,024h,0cch,0cdh,0ceh,0cfh,024h,0b8h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,0b8h,024h,024h,024h,024h,024h,024h	; b2d4  $$....$.$$$$$$$$$$$$$$$$$.$$$$$$
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,024h	; b2f4  ...............................$
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h	; b314  $$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$

; ----------------------------------------------------------------------
; DATOS pantalla_sin_uso: Otra tabla de nombres: la carga 0x63F0 con la
;   direccion equivocada (0xBA00) y no la usa nadie
;   0xb334..0xb634  (768 bytes)
DATA_pantalla_sin_uso:
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b334  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b354  ................................
	defb 000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh	; b374  ................................
	defb 000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh	; b394  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b3b4  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b3d4  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b3f4  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0efh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0efh,000h,000h,0efh,0ffh	; b414  ................................
	defb 0efh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; b434  ................................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; b454  ................................
	defb 0ffh,0efh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0efh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0efh,0ffh,000h,000h,0ffh,0efh,000h,000h	; b474  ................................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0efh,000h,000h,0ffh,0ffh,000h,000h,0efh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; b494  ................................
	defb 0efh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; b4b4  ................................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; b4d4  ................................
	defb 0efh,0efh,000h,000h,0efh,0efh,000h,000h,0ffh,0efh,000h,000h,0ffh,0efh,000h,000h,0ffh,0efh,000h,000h,0efh,0ffh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h	; b4f4  ................................
	defb 0efh,0efh,000h,000h,0ffh,0efh,000h,000h,0ffh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h,0efh,0efh,000h,000h	; b514  ................................
	defb 010h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b534  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b554  ................................
	defb 010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh	; b574  ................................
	defb 010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh	; b594  ................................
	defb 010h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b5b4  ................................
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; b5d4  ................................
	defb 010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh	; b5f4  ................................
	defb 010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh,010h,010h,0ffh,0ffh	; b614  ................................

; ----------------------------------------------------------------------
; DATOS sprites_antena: Los ocho dibujos de la antena del radar (0x4195)
;   0xb634..0xb734  (256 bytes)
DATA_sprites_antena:
	defb 000h,000h,000h,000h,000h,003h,00fh,01fh,03fh,038h,021h,01dh,001h,001h,000h,000h	; b634  ........?8!.....
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,0f8h,0fch,01ch,084h,0b8h,080h,080h,000h,000h	; b644  ................
	defb 000h,000h,000h,000h,001h,007h,00fh,01fh,01eh,03dh,038h,036h,038h,000h,000h,000h	; b654  .........=868...
	defb 000h,000h,000h,000h,0e0h,0f8h,0f8h,090h,020h,080h,080h,0c0h,0c0h,000h,000h,000h	; b664  ........ .......
	defb 000h,000h,000h,001h,003h,007h,007h,00fh,00fh,00eh,00eh,007h,006h,000h,000h,000h	; b674  ................
	defb 000h,000h,078h,0f8h,0e8h,0d0h,090h,040h,070h,030h,080h,000h,000h,000h,000h,000h	; b684  ..x....@p0......
	defb 000h,000h,001h,003h,007h,007h,00fh,00eh,00eh,00eh,006h,007h,003h,003h,000h,000h	; b694  ................
	defb 000h,0e0h,0e0h,090h,020h,020h,000h,078h,018h,000h,040h,040h,080h,000h,000h,000h	; b6a4  ....  .x..@@....
	defb 000h,000h,003h,003h,007h,006h,00eh,00eh,00eh,00fh,007h,007h,003h,001h,000h,000h	; b6b4  ................
	defb 000h,000h,000h,080h,040h,040h,000h,018h,078h,000h,020h,020h,090h,0e0h,0e0h,000h	; b6c4  ....@@..x.  ....
	defb 000h,000h,000h,006h,007h,00eh,00eh,00fh,00fh,007h,007h,003h,001h,000h,000h,000h	; b6d4  ................
	defb 000h,000h,000h,000h,000h,080h,030h,070h,040h,090h,0d0h,0e8h,0f8h,078h,000h,000h	; b6e4  ......0p@....x..
	defb 000h,000h,000h,038h,036h,038h,03dh,01eh,01fh,00fh,007h,001h,000h,000h,000h,000h	; b6f4  ...868=.........
	defb 000h,000h,000h,0c0h,0c0h,080h,080h,020h,090h,0f8h,0f8h,0e0h,000h,000h,000h,000h	; b704  ....... ........
	defb 000h,000h,001h,001h,01dh,021h,038h,03fh,01fh,00fh,003h,000h,000h,000h,000h,000h	; b714  .....!8?........
	defb 000h,000h,080h,080h,0b8h,084h,01ch,0fch,0f8h,0f0h,0c0h,000h,000h,000h,000h,000h	; b724  ................

; ----------------------------------------------------------------------
; DATOS sprites_estallido: Los ocho dibujos de la explosion de los aviones
;   (0x53E6)
;   0xb734..0xb834  (256 bytes)
DATA_sprites_estallido:
	defb 000h,000h,000h,020h,00eh,00bh,007h,00fh,03fh,00fh,007h,001h,002h,004h,008h,000h	; b734  ... ....?.......
	defb 000h,004h,004h,018h,058h,0f0h,0f0h,0feh,0fdh,0f8h,0f0h,0f8h,04ch,040h,020h,020h	; b744  ....X.......L@  
	defb 000h,000h,0a0h,060h,03eh,00bh,007h,01dh,07fh,0eeh,007h,003h,006h,00eh,008h,030h	; b754  ...`>..........0
	defb 002h,006h,00ch,018h,058h,0f0h,0f7h,0beh,0fdh,0f8h,0d0h,0f8h,06ch,066h,022h,060h	; b764  ....X.......lf"`
	defb 000h,0b2h,0a0h,072h,07eh,00bh,0b6h,05dh,079h,0eeh,005h,003h,016h,02eh,00ah,034h	; b774  ...r~..]y......4
	defb 002h,046h,01ch,09ch,058h,0f0h,0d7h,03eh,05dh,0bah,050h,0bah,0ech,0eeh,022h,068h	; b784  .F..X..>].P..."h
	defb 000h,0b2h,0a0h,072h,02eh,00bh,0b4h,059h,039h,06ah,085h,022h,094h,02eh,08ah,034h	; b794  ...r...Y9j."...4
	defb 012h,046h,00dh,09ch,05ah,0b0h,097h,01eh,04dh,09ah,010h,0bah,0a5h,0eeh,022h,068h	; b7a4  .F..Z...M....."h
	defb 000h,0b2h,0a5h,07eh,024h,068h,0b2h,040h,069h,062h,085h,060h,0b1h,03eh,08ah,034h	; b7b4  ...~$h.@ib.`.>.4
	defb 012h,046h,06dh,084h,05ah,020h,097h,014h,045h,092h,010h,09ah,03dh,0eeh,022h,068h	; b7c4  .Fm.Z ..E...=."h
	defb 000h,032h,025h,060h,004h,04bh,090h,002h,008h,062h,080h,06ah,0a0h,00ch,00ah,000h	; b7d4  .2%`.K...b.j....
	defb 000h,044h,06ch,080h,05ah,020h,010h,090h,005h,092h,010h,002h,064h,0c4h,020h,060h	; b7e4  .Dl.Z ......d. `
	defb 000h,000h,025h,000h,004h,00bh,090h,002h,00dh,042h,000h,04ah,000h,000h,00ah,000h	; b7f4  ..%......B.J....
	defb 000h,000h,020h,000h,050h,000h,000h,090h,004h,0a0h,010h,000h,024h,080h,020h,000h	; b804  .. .P.......$. .
	defb 000h,000h,000h,000h,000h,001h,004h,002h,008h,002h,000h,00ah,000h,000h,000h,000h	; b814  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,040h,080h,000h,040h,000h,000h,000h,000h	; b824  ........@..@....

; ----------------------------------------------------------------------
; DATOS cuadro_explorador_dibujo: La foto del explorador (0x4D3F y 0x7041)
;   0xb834..0xbc34  (1024 bytes)
DATA_cuadro_explorador_dibujo:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,002h,002h,002h,004h,014h,000h,000h,000h	; b834  ................
	defb 0c0h,080h,000h,088h,082h,00ah,000h,060h,010h,089h,080h,092h,044h,000h,080h,000h	; b844  .......`....D...
	defb 000h,002h,040h,000h,084h,004h,000h,000h,002h,00ch,012h,052h,010h,021h,0c3h,04ah	; b854  ..@........R.!.J
	defb 000h,028h,040h,064h,000h,001h,044h,020h,000h,010h,032h,007h,0c0h,020h,004h,002h	; b864  .(@d..D ..2.. ..
	defb 026h,0c0h,000h,09ch,005h,093h,080h,000h,030h,001h,032h,004h,0a0h,006h,010h,000h	; b874  &.......0.2.....
	defb 028h,000h,064h,088h,000h,082h,0a0h,002h,0c4h,011h,002h,040h,060h,008h,022h,000h	; b884  (.d........@`.".
	defb 042h,000h,011h,048h,000h,020h,022h,000h,011h,044h,000h,0c0h,080h,001h,000h,000h	; b894  B..H. "..D......
	defb 000h,018h,0c0h,000h,020h,010h,000h,020h,003h,003h,003h,003h,003h,003h,003h,003h	; b8a4  .... .. ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,004h,000h,008h,000h,000h,008h,000h,000h	; b8b4  ................
	defb 025h,000h,000h,006h,001h,020h,010h,000h,010h,022h,000h,000h,000h,000h,09ch,000h	; b8c4  %.... ..."......
	defb 01ah,000h,020h,080h,002h,048h,08ch,000h,005h,040h,002h,003h,020h,001h,000h,000h	; b8d4  .. ..H...@.. ...
	defb 000h,029h,000h,002h,000h,083h,05ah,008h,080h,000h,008h,000h,000h,000h,088h,004h	; b8e4  .)....Z.........
	defb 0c4h,040h,025h,0c0h,000h,000h,008h,000h,001h,002h,002h,080h,002h,000h,001h,010h	; b8f4  .@%.............
	defb 000h,010h,004h,090h,0b0h,010h,000h,080h,041h,080h,018h,000h,000h,000h,010h,040h	; b904  ........A......@
	defb 0c4h,000h,080h,081h,008h,041h,001h,000h,002h,000h,000h,000h,006h,000h,014h,004h	; b914  .....A..........
	defb 000h,080h,000h,000h,000h,000h,080h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; b924  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,00ch,000h,000h,008h,000h,080h,008h,000h	; b934  ................
	defb 008h,000h,000h,001h,000h,000h,014h,000h,040h,000h,001h,021h,000h,080h,000h,000h	; b944  ........@..!....
	defb 000h,000h,008h,008h,000h,000h,001h,002h,000h,000h,000h,000h,043h,03ch,0c1h,022h	; b954  ............C<."
	defb 004h,020h,000h,000h,0f0h,0afh,090h,097h,001h,082h,000h,004h,000h,080h,060h,05eh	; b964  . ............`^
	defb 004h,000h,000h,080h,010h,000h,000h,000h,000h,000h,000h,005h,008h,000h,040h,000h	; b974  ..............@.
	defb 000h,000h,010h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,022h,000h	; b984  ..............".
	defb 012h,010h,000h,000h,003h,005h,00ah,035h,008h,080h,000h,0e0h,0a0h,050h,0b0h,050h	; b994  .......5.....P.P
	defb 080h,010h,000h,020h,018h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; b9a4  ... ............
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,000h,000h,000h,000h,000h,000h,000h,001h	; b9b4  ................
	defb 000h,000h,000h,001h,007h,01fh,07fh,0ffh,000h,000h,01fh,0f3h,0fdh,0feh,0feh,0feh	; b9c4  ................
	defb 00dh,0fdh,0ffh,0f8h,080h,038h,09ch,059h,0a4h,0a3h,0fch,000h,001h,085h,0c9h,0e5h	; b9d4  .....8.Y........
	defb 09fh,0e0h,000h,007h,0fch,06eh,09eh,02eh,0abh,005h,000h,0c0h,03fh,000h,000h,00eh	; b9e4  .....n......?...
	defb 0f0h,05fh,02ah,080h,0c0h,03fh,000h,000h,000h,0c0h,0bfh,055h,002h,0c0h,03fh,000h	; b9f4  ._*..?.....U..?.
	defb 000h,000h,000h,0f0h,0afh,010h,0c0h,03ah,000h,000h,003h,004h,0f8h,018h,087h,0e0h	; ba04  .......:........
	defb 06ah,0a4h,011h,000h,000h,000h,000h,0f0h,0a0h,060h,040h,040h,040h,080h,080h,000h	; ba14  j........`@@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; ba24  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,007h,003h,001h,000h,000h,000h,000h,000h	; ba34  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,03fh,07fh,07fh,0feh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0f8h	; ba44  .....?..........
	defb 0bch,05ah,039h,054h,0f5h,00eh,000h,068h,0c9h,0e3h,0cch,0d2h,054h,0f9h,006h,000h	; ba54  .Z9T...h....T...
	defb 05fh,00fh,0bfh,0afh,0cfh,09fh,0bfh,0cfh,07fh,03fh,01fh,01fh,09fh,08fh,086h,080h	; ba64  _........?......
	defb 000h,080h,0e4h,0f1h,08ah,03dh,043h,040h,000h,000h,044h,011h,0aah,055h,0ffh,000h	; ba74  .....=C@..D..U..
	defb 001h,001h,044h,011h,0aah,055h,0aah,0ffh,0f0h,0f8h,0ffh,078h,064h,0d1h,0aah,0d5h	; ba84  ..D..U.....xd...
	defb 00fh,000h,000h,000h,044h,013h,0a4h,058h,000h,0e0h,010h,070h,0b0h,018h,004h,000h	; ba94  ....D..X...p....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; baa4  ................
	defb 0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0f6h,0fch,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0ach	; bab4  ................
	defb 03fh,000h,000h,000h,000h,000h,000h,00eh,0ffh,000h,000h,000h,000h,000h,000h,000h	; bac4  ?...............
	defb 0abh,028h,028h,050h,050h,000h,050h,000h,080h,0f8h,0afh,0d5h,0ffh,0ffh,000h,03ch	; bad4  .((PP.P........<
	defb 09fh,06fh,0ffh,047h,0c0h,0c1h,003h,080h,0ffh,03fh,07fh,07fh,0ffh,0ffh,0feh,000h	; bae4  .o.G.....?......
	defb 0f0h,0ffh,0ffh,0ffh,0ffh,0e3h,02ch,069h,000h,080h,07fh,0ffh,0ffh,0ffh,000h,040h	; baf4  ......,i.......@
	defb 000h,000h,0f0h,0ffh,0c1h,0c0h,000h,000h,0bfh,000h,000h,0ffh,0ffh,078h,078h,07bh	; bb04  .............xx{
	defb 0f0h,00fh,000h,0c0h,0ffh,03fh,020h,0e0h,007h,0f8h,000h,00fh,0f0h,080h,000h,000h	; bb14  .....? .........
	defb 0ffh,00eh,0f0h,000h,000h,000h,000h,043h,003h,003h,003h,003h,003h,003h,003h,003h	; bb24  .......C........
	defb 0ffh,0feh,0d0h,0c0h,0c2h,0c0h,0c0h,0c0h,0f8h,008h,040h,098h,04eh,007h,050h,00ch	; bb34  ..........@.N.P.
	defb 001h,002h,002h,001h,01fh,0ffh,03fh,008h,080h,044h,049h,0ffh,0ffh,0ffh,0ffh,0ffh	; bb44  ......?..DI.....
	defb 0b8h,0ceh,057h,0fdh,0bbh,0ffh,0ffh,0ffh,001h,014h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb54  ..W.............
	defb 080h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,040h,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; bb64  ........ @......
	defb 0f8h,088h,0a9h,08fh,07fh,0ffh,0ffh,0ffh,0a0h,09fh,0ffh,0ffh,0feh,0d4h,0ffh,0ffh	; bb74  ................
	defb 007h,0ffh,0feh,0e0h,040h,0f2h,0ffh,0ffh,07bh,070h,010h,039h,072h,09bh,0c8h,0efh	; bb84  ....@...{p.9r...
	defb 0a0h,001h,000h,00ah,000h,021h,010h,080h,0b4h,020h,044h,004h,0c9h,000h,028h,019h	; bb94  .....!... D...(.
	defb 001h,088h,007h,004h,004h,002h,022h,028h,083h,003h,003h,003h,007h,01bh,003h,023h	; bba4  ......"(.......#
	defb 0c4h,0e0h,0e4h,0e0h,0c0h,0d0h,0ffh,0ffh,042h,008h,002h,000h,048h,081h,0ffh,0ffh	; bbb4  ........B...H...
	defb 007h,012h,011h,000h,006h,008h,0ffh,0ffh,001h,011h,092h,052h,040h,080h,0ffh,0ffh	; bbc4  ...........R@...
	defb 030h,084h,000h,000h,009h,012h,0ffh,0ffh,0c8h,002h,064h,001h,00ah,0c1h,0ffh,0ffh	; bbd4  0.........d.....
	defb 0c8h,016h,084h,088h,004h,080h,0ffh,0ffh,08ah,040h,0c4h,01bh,054h,00ah,0ffh,0ffh	; bbe4  .........@..T...
	defb 02fh,0c8h,000h,0bch,001h,001h,0ffh,0ffh,0ffh,09fh,000h,080h,031h,080h,0ffh,0ffh	; bbf4  /...........1...
	defb 0ffh,0ffh,067h,047h,013h,080h,0ffh,0ffh,0efh,09fh,0ffh,0fch,040h,01eh,0ffh,0ffh	; bc04  ..gG........@...
	defb 0ffh,0ffh,0ffh,0ffh,091h,004h,0ffh,0ffh,0e0h,001h,0e0h,0f8h,0bfh,014h,0ffh,0ffh	; bc14  ................
	defb 038h,090h,060h,000h,0c8h,000h,0ffh,0ffh,003h,043h,007h,003h,02bh,033h,0ffh,0ffh	; bc24  8.`......C..+3..

; ----------------------------------------------------------------------
; DATOS cuadro_explorador_color: Sus colores
;   0xbc34..0xc034  (1024 bytes)
DATA_cuadro_explorador_color:
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; bc34  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bc44  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bc54  WWWWWWWWWWWWWWWW
	defb 057h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bc64  WGGGGGGGGGGGGGGG
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,047h,047h	; bc74  WWWWWWWWWWWWWWGG
	defb 057h,057h,057h,057h,057h,057h,057h,047h,057h,057h,057h,057h,057h,057h,057h,057h	; bc84  WWWWWWWGWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bc94  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; bca4  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; bcb4  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bcc4  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bcd4  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; bce4  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; bcf4  WWWWWWWW........
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; bd04  ................
	defb 057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h,057h,057h,057h,057h,0f7h,0f7h,0f7h,0f7h	; bd14  WWWW....WWWW....
	defb 057h,057h,057h,057h,057h,057h,0f7h,0f7h,017h,017h,017h,017h,017h,017h,017h,017h	; bd24  WWWWWW..........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,017h	; bd34  ........WWWWWWW.
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,017h,017h	; bd44  WWWWWWWWWWWWWW..
	defb 057h,057h,057h,057h,057h,017h,017h,017h,057h,057h,057h,017h,017h,013h,013h,013h	; bd54  WWWWW...WWW.....
	defb 057h,057h,057h,017h,017h,013h,013h,01fh,057h,057h,057h,057h,017h,017h,017h,01fh	; bd64  WWW.....WWWW....
	defb 057h,057h,057h,057h,057h,057h,017h,017h,047h,047h,047h,047h,057h,057h,017h,017h	; bd74  WWWWWW..GGGGWW..
	defb 047h,047h,047h,047h,057h,057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h	; bd84  GGGGWWWWWWWWW...
	defb 0f7h,0f7h,057h,017h,017h,017h,017h,017h,0f7h,0f7h,0f7h,017h,017h,017h,017h,017h	; bd94  ..W.............
	defb 0f7h,0f7h,0f7h,0f7h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bda4  ....WWW.........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bdb4  ................
	defb 057h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bdc4  W...............
	defb 017h,01fh,01fh,01fh,01fh,013h,013h,013h,01fh,01fh,01fh,01fh,01fh,013h,013h,013h	; bdd4  ................
	defb 01fh,01fh,01fh,01fh,01ch,01ch,01ch,01ch,01ch,01ch,01fh,01fh,01fh,01ch,01fh,01fh	; bde4  ................
	defb 017h,01ch,01ch,01fh,01fh,01ch,01ch,01fh,017h,017h,01ch,01ch,01ch,01fh,01ch,01ch	; bdf4  ................
	defb 017h,017h,017h,017h,01ch,01ch,01fh,01ch,017h,017h,017h,017h,01fh,01fh,013h,013h	; be04  ................
	defb 017h,01bh,01bh,01bh,01fh,01fh,01fh,013h,017h,017h,017h,017h,017h,017h,017h,017h	; be14  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; be24  ................
	defb 017h,017h,017h,017h,017h,01fh,017h,01bh,017h,017h,017h,01fh,01fh,01fh,017h,01bh	; be34  ................
	defb 017h,017h,017h,017h,017h,017h,017h,01fh,017h,017h,017h,017h,017h,017h,017h,01ch	; be44  ................
	defb 013h,013h,013h,013h,013h,013h,01ch,01ch,013h,013h,013h,013h,013h,013h,01ch,01ch	; be54  ................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,013h,013h,013h,013h,013h,013h,01fh,01fh	; be64  ................
	defb 01fh,01fh,01fh,01bh,01ch,01ch,01fh,01fh,01fh,01fh,01fh,01bh,01bh,01ch,01fh,01fh	; be74  ................
	defb 01ch,01fh,01fh,01bh,01bh,01bh,01ch,01fh,01fh,01fh,01fh,01fh,01bh,01bh,01ch,01ch	; be84  ................
	defb 013h,013h,01fh,01fh,01bh,01bh,01fh,01ch,017h,017h,017h,017h,017h,017h,01fh,017h	; be94  ................
	defb 017h,017h,017h,017h,01fh,01fh,017h,01bh,017h,017h,017h,017h,017h,01fh,017h,01bh	; bea4  ................
	defb 01bh,01fh,01fh,014h,017h,016h,016h,016h,01bh,01fh,01fh,014h,017h,014h,016h,016h	; beb4  ................
	defb 01bh,01fh,01fh,014h,017h,014h,016h,016h,017h,01fh,01fh,014h,017h,014h,014h,016h	; bec4  ................
	defb 01fh,01fh,01fh,014h,017h,014h,014h,016h,01bh,01bh,016h,016h,017h,016h,014h,016h	; bed4  ................
	defb 01ch,01ch,01fh,014h,017h,014h,014h,016h,01fh,01fh,01fh,01fh,01fh,01fh,017h,016h	; bee4  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,017h,016h,01fh,01fh,01fh,01fh,01fh,01fh,014h,016h	; bef4  ................
	defb 01fh,01fh,01fh,01fh,017h,014h,014h,016h,01fh,01fh,01fh,01fh,014h,014h,014h,016h	; bf04  ................
	defb 01fh,01fh,01fh,01fh,014h,014h,014h,016h,01fh,01fh,01fh,01fh,017h,014h,014h,016h	; bf14  ................
	defb 01fh,01fh,01fh,017h,017h,014h,014h,016h,01bh,01fh,014h,014h,017h,014h,014h,016h	; bf24  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; bf34  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; bf44  ................
	defb 016h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,016h,016h,01fh,01fh,01fh,01fh,01fh,01fh	; bf54  ................
	defb 016h,016h,016h,01fh,01fh,01fh,01fh,01fh,016h,016h,016h,01fh,01fh,01fh,016h,016h	; bf64  ................
	defb 016h,016h,016h,016h,01fh,01fh,016h,016h,016h,016h,01fh,016h,016h,016h,016h,016h	; bf74  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,01fh	; bf84  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; bf94  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; bfa4  ................
	defb 019h,019h,019h,01bh,01bh,019h,01fh,01fh,016h,016h,019h,01bh,01bh,01bh,01fh,01fh	; bfb4  ................
	defb 016h,016h,019h,019h,01bh,01bh,01fh,01fh,016h,016h,019h,019h,01bh,01bh,01fh,01fh	; bfc4  ................
	defb 016h,016h,019h,019h,01bh,01bh,016h,01fh,016h,016h,019h,019h,019h,01bh,016h,01fh	; bfd4  ................
	defb 016h,016h,019h,019h,019h,01bh,01fh,01fh,016h,016h,019h,019h,019h,01bh,01fh,01fh	; bfe4  ................
	defb 016h,016h,019h,019h,019h,01bh,01fh,01fh,016h,016h,019h,019h,019h,01bh,01fh,01fh	; bff4  ................
	defb 016h,016h,016h,019h,019h,019h,01fh,01fh,01fh,01fh,016h,019h,019h,019h,01fh,01fh	; c004  ................
	defb 016h,016h,016h,019h,019h,019h,01fh,01fh,016h,016h,016h,019h,019h,019h,01fh,01fh	; c014  ................
	defb 016h,016h,016h,019h,019h,019h,01fh,01fh,016h,016h,016h,016h,016h,016h,01fh,01fh	; c024  ................

; ----------------------------------------------------------------------
; DATOS cuadro_bombardero_dibujo: La foto del bombardero (0x4D46 y 0x704A)
;   0xc034..0xc434  (1024 bytes)
DATA_cuadro_bombardero_dibujo:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,022h,008h,000h,080h,000h	; c034  ..........."....
	defb 002h,006h,000h,000h,028h,028h,094h,002h,001h,000h,002h,030h,004h,050h,020h,080h	; c044  ....((.....0.P .
	defb 002h,008h,084h,000h,002h,000h,00fh,070h,000h,040h,000h,092h,008h,000h,0f0h,00eh	; c054  .......p.@......
	defb 000h,020h,021h,000h,040h,000h,010h,010h,000h,018h,000h,003h,020h,098h,009h,002h	; c064  . !.@....... ...
	defb 000h,042h,004h,020h,000h,0c4h,040h,001h,058h,008h,000h,000h,000h,046h,002h,000h	; c074  .B. ..@.X....F..
	defb 000h,002h,040h,000h,001h,021h,030h,000h,001h,010h,000h,046h,006h,080h,048h,000h	; c084  ..@..!0....F..H.
	defb 000h,010h,004h,040h,004h,000h,084h,040h,0b5h,000h,008h,081h,000h,000h,031h,004h	; c094  ...@...@......1.
	defb 040h,01ch,020h,000h,0a4h,00ch,004h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; c0a4  @. .............
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,001h,000h,002h,000h,000h,018h,000h,000h	; c0b4  ................
	defb 000h,000h,020h,040h,000h,004h,080h,000h,003h,08ch,050h,020h,032h,028h,014h,01ah	; c0c4  .. @......P 2(..
	defb 0a0h,020h,01ch,003h,080h,000h,000h,088h,061h,04eh,00fh,0c0h,03fh,000h,000h,000h	; c0d4  . ......aN..?...
	defb 0c0h,020h,090h,02ch,0c2h,001h,000h,000h,000h,000h,000h,000h,000h,080h,041h,023h	; c0e4  . .,..........A#
	defb 011h,000h,000h,000h,000h,000h,080h,0c0h,020h,000h,000h,000h,004h,000h,000h,000h	; c0f4  ........ .......
	defb 080h,000h,000h,001h,001h,003h,007h,007h,004h,000h,080h,0c0h,0c0h,0c0h,0e0h,0e0h	; c104  ................
	defb 092h,000h,000h,092h,000h,085h,000h,024h,000h,000h,090h,000h,000h,022h,000h,008h	; c114  .......$....."..
	defb 000h,000h,080h,000h,008h,010h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; c124  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c134  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,009h,006h,007h,00fh,00fh,00fh,00fh	; c144  ................
	defb 080h,020h,059h,0aeh,057h,092h,0f2h,0f6h,000h,000h,000h,020h,080h,0c2h,060h,030h	; c154  . Y.W...... ..`0
	defb 000h,000h,000h,030h,00fh,007h,00bh,03dh,017h,00fh,007h,003h,081h,0c0h,0f0h,06ch	; c164  ...0...=.......l
	defb 0e0h,0f0h,0f8h,0fdh,0feh,07ch,03eh,01fh,000h,000h,000h,080h,060h,01ch,003h,080h	; c174  .....|>.....`...
	defb 007h,00fh,00fh,01fh,01fh,03fh,0bfh,07fh,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h	; c184  .....?..........
	defb 001h,010h,002h,000h,000h,044h,000h,000h,040h,000h,040h,000h,000h,040h,000h,000h	; c194  .....D..@.@..@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; c1a4  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c1b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,004h,002h,002h,001h,001h,000h,000h	; c1c4  ................
	defb 0fah,0ffh,07fh,071h,0e8h,056h,0dah,035h,038h,0e2h,000h,015h,09ah,064h,09ah,075h	; c1d4  ...q.V.58....d.u
	defb 00ch,00fh,00bh,024h,083h,040h,080h,004h,021h,07ch,0e0h,070h,08ch,000h,000h,000h	; c1e4  ...$.@..!|.p....
	defb 00fh,007h,001h,000h,000h,000h,000h,080h,0f0h,0eeh,0f7h,0fdh,076h,05bh,035h,02bh	; c1f4  ............v[5+
	defb 01fh,003h,0c0h,0b8h,0dfh,06dh,0dbh,07dh,080h,080h,0e0h,01ch,003h,0e0h,0fch,0ffh	; c204  .....m.}........
	defb 000h,008h,000h,000h,000h,0e0h,01ch,0c3h,000h,000h,000h,000h,000h,000h,000h,000h	; c214  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h	; c224  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c234  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c244  ................
	defb 00ah,007h,001h,000h,000h,000h,000h,000h,0cah,075h,0bah,06dh,01ah,005h,006h,003h	; c254  .........u.m....
	defb 010h,080h,081h,048h,092h,025h,0cdh,03fh,006h,003h,000h,000h,020h,002h,040h,034h	; c264  ...H.%.?.... .@4
	defb 060h,098h,0e6h,031h,01ch,006h,001h,040h,035h,01ah,015h,01ah,04dh,01ah,09dh,05eh	; c274  `..1...@5...M..^
	defb 0afh,0d7h,0abh,0d7h,0abh,07fh,05dh,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0a7h	; c284  ......].........
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,018h,0e7h,0fch,0ffh,0ffh,07fh,000h	; c294  ................
	defb 000h,000h,000h,0e0h,098h,0f2h,0ech,000h,003h,003h,003h,003h,003h,003h,003h,003h	; c2a4  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,002h	; c2b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0d0h,000h,000h,000h,000h,000h,000h,000h,008h	; c2c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,016h	; c2d4  ................
	defb 0ffh,07fh,079h,03ch,03ch,01ch,01ch,00fh,0cah,0fah,0fdh,0ffh,03fh,007h,000h,029h	; c2e4  ..y<<.......?..)
	defb 002h,095h,06ah,0b6h,07dh,07bh,0feh,0c0h,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,00fh,000h	; c2f4  ..j.}{..........
	defb 057h,0aah,0d5h,0eah,0d5h,0aah,0d5h,0bfh,050h,0e0h,000h,0ffh,0f0h,0a0h,040h,0a0h	; c304  W.......P.....@.
	defb 000h,000h,000h,0ffh,000h,000h,000h,020h,000h,000h,000h,0fch,000h,000h,000h,018h	; c314  ....... ........
	defb 000h,000h,000h,000h,000h,000h,000h,090h,003h,003h,003h,003h,003h,003h,003h,083h	; c324  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,001h,042h,05dh,000h,000h,009h,052h,008h	; c334  .........B]...R.
	defb 080h,084h,020h,020h,042h,014h,002h,006h,000h,000h,08fh,068h,000h,009h,000h,000h	; c344  ..  B......h....
	defb 091h,03fh,0ffh,0ffh,07fh,000h,008h,020h,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,083h,0a0h	; c354  .?..... .....?..
	defb 0f1h,0f5h,0f9h,0efh,0ffh,0ffh,0ffh,004h,062h,0feh,0feh,0ffh,0ffh,0ffh,0ffh,008h	; c364  ........b.......
	defb 02eh,0bfh,02fh,0dfh,0ffh,0ffh,0ffh,003h,000h,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c374  ../.............
	defb 044h,0d6h,054h,038h,0feh,0ffh,0ffh,0ffh,090h,089h,00bh,040h,020h,0ffh,0ffh,0ffh	; c384  D.T8.......@ ...
	defb 000h,022h,088h,002h,015h,0ffh,0ffh,040h,000h,0a0h,002h,080h,004h,0a8h,0ffh,000h	; c394  .".....@........
	defb 021h,000h,010h,020h,006h,060h,0eah,000h,003h,007h,003h,003h,043h,003h,007h,083h	; c3a4  !.. .`......C...
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,018h,022h,020h,020h,088h,000h,0ffh,0ffh	; c3b4  ........."  ....
	defb 082h,000h,000h,04bh,040h,009h,0ffh,0ffh,009h,02bh,0a2h,0c8h,000h,010h,0ffh,0ffh	; c3c4  ...K@....+......
	defb 00ch,001h,040h,010h,000h,041h,0ffh,0ffh,004h,000h,0a4h,000h,002h,010h,0ffh,0ffh	; c3d4  ..@..A..........
	defb 003h,028h,089h,002h,000h,000h,0ffh,0ffh,002h,009h,002h,025h,008h,080h,0ffh,0ffh	; c3e4  .(.........%....
	defb 001h,0c8h,004h,050h,000h,000h,0ffh,0ffh,00dh,000h,00ah,000h,048h,06ah,0ffh,0ffh	; c3f4  ...P........Hj..
	defb 020h,001h,046h,040h,039h,028h,0ffh,0ffh,090h,000h,049h,060h,008h,001h,0ffh,0ffh	; c404   .F@9(....I`....
	defb 024h,040h,001h,000h,013h,004h,0ffh,0ffh,012h,020h,089h,031h,020h,000h,0ffh,0ffh	; c414  $@....... .1 ...
	defb 050h,020h,009h,084h,004h,04ah,0ffh,0ffh,023h,043h,053h,0c3h,003h,013h,0ffh,0ffh	; c424  P ...J..#CS.....

; ----------------------------------------------------------------------
; DATOS cuadro_bombardero_color: Sus colores
;   0xc434..0xc834  (1024 bytes)
DATA_cuadro_bombardero_color:
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; c434  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; c444  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,017h,01fh,01fh,057h,057h,057h,057h,057h,057h,017h,01fh	; c454  WWWWW...WWWWWW..
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; c464  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; c474  WWWWWWWWWWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,0f7h,057h	; c484  WWWWWWWWWWWWWW.W
	defb 057h,057h,057h,057h,057h,057h,0f7h,0f7h,057h,057h,057h,057h,057h,057h,057h,0f7h	; c494  WWWWWW..WWWWWWW.
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; c4a4  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,057h,057h	; c4b4  ........WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h,01bh,01bh,01bh,017h,013h,013h,013h,013h	; c4c4  WWWWWWWW........
	defb 01fh,01bh,01bh,01bh,01bh,01bh,01bh,013h,067h,067h,067h,067h,01bh,01bh,01bh,04fh	; c4d4  ........gggg...O
	defb 017h,017h,017h,01fh,01bh,01bh,01bh,04fh,057h,057h,017h,017h,017h,017h,017h,017h	; c4e4  .......OWW......
	defb 057h,057h,057h,017h,017h,017h,017h,017h,057h,057h,057h,057h,057h,057h,017h,017h	; c4f4  WWW.....WWWWWW..
	defb 057h,057h,067h,067h,0c7h,0c7h,0c7h,0c7h,057h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; c504  WWgg....W.......
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; c514  ................
	defb 057h,057h,057h,057h,057h,057h,057h,057h,017h,017h,017h,017h,017h,017h,017h,017h	; c524  WWWWWWWW........
	defb 017h,017h,017h,017h,017h,017h,017h,017h,057h,017h,017h,017h,017h,017h,017h,017h	; c534  ........W.......
	defb 057h,017h,017h,017h,017h,017h,017h,017h,013h,017h,017h,017h,017h,017h,017h,017h	; c544  W...............
	defb 013h,013h,013h,012h,012h,012h,012h,012h,04fh,04fh,01bh,01fh,063h,06fh,063h,063h	; c554  ........OO..cocc
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,017h,01bh,04bh,04bh,04fh,04fh,04fh,04fh	; c564  OOOOOOOO..KKOOOO
	defb 017h,017h,017h,017h,01bh,01bh,01bh,01bh,017h,017h,017h,017h,017h,017h,017h,01fh	; c574  ................
	defb 0c7h,0f7h,0f7h,0f7h,0f7h,0f7h,067h,0c7h,0c7h,067h,0f7h,0f7h,0f7h,0f7h,0f7h,067h	; c584  ......g..g.....g
	defb 057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; c594  WWWWWWWWWWWWWWWW
	defb 057h,057h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; c5a4  WW..............
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; c5b4  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; c5c4  ................
	defb 012h,012h,012h,012h,012h,012h,012h,012h,06fh,013h,013h,013h,013h,012h,012h,012h	; c5d4  ........o.......
	defb 04fh,043h,043h,043h,043h,013h,013h,013h,04fh,04fh,04fh,04fh,043h,043h,013h,013h	; c5e4  OCCCC...OOOOCC..
	defb 04fh,04fh,04fh,04fh,0ffh,0ffh,01bh,013h,01fh,01fh,012h,012h,012h,012h,012h,012h	; c5f4  OOOO............
	defb 0c7h,01fh,012h,012h,012h,012h,012h,012h,067h,017h,017h,01fh,01fh,01fh,01fh,01fh	; c604  ........g.......
	defb 057h,057h,017h,017h,017h,017h,01fh,01fh,057h,057h,017h,017h,017h,017h,017h,017h	; c614  WW......WW......
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; c624  ................
	defb 017h,017h,017h,01fh,01fh,01fh,01fh,01bh,017h,017h,017h,017h,01fh,01fh,0ffh,01bh	; c634  ................
	defb 017h,017h,017h,017h,017h,01fh,0ffh,01bh,017h,017h,017h,017h,017h,01fh,0ffh,01bh	; c644  ................
	defb 012h,017h,017h,017h,017h,017h,0ffh,01bh,012h,012h,012h,012h,017h,017h,01bh,01bh	; c654  ................
	defb 013h,013h,013h,012h,012h,012h,012h,017h,013h,013h,013h,013h,013h,012h,012h,012h	; c664  ................
	defb 013h,013h,01fh,013h,013h,013h,013h,012h,012h,012h,012h,012h,012h,012h,012h,012h	; c674  ................
	defb 012h,012h,012h,012h,012h,012h,012h,012h,01fh,01fh,012h,012h,012h,012h,012h,012h	; c684  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,017h,01fh,01fh,01fh,01fh,01fh,017h,01bh	; c694  ................
	defb 017h,017h,017h,017h,01fh,01fh,017h,01bh,017h,017h,017h,017h,017h,017h,017h,01bh	; c6a4  ................
	defb 01bh,01fh,01fh,014h,014h,016h,016h,016h,01bh,01fh,01fh,014h,014h,014h,016h,016h	; c6b4  ................
	defb 01bh,01fh,01fh,014h,014h,014h,016h,016h,01bh,01fh,01fh,014h,014h,014h,014h,016h	; c6c4  ................
	defb 01bh,01fh,01fh,014h,014h,014h,014h,016h,01bh,01fh,01fh,014h,014h,014h,014h,016h	; c6d4  ................
	defb 017h,017h,01fh,014h,014h,014h,014h,016h,012h,012h,012h,01fh,014h,014h,014h,016h	; c6e4  ................
	defb 012h,012h,012h,012h,012h,012h,01fh,016h,012h,012h,012h,01fh,01fh,014h,014h,016h	; c6f4  ................
	defb 012h,012h,012h,012h,012h,012h,012h,016h,012h,011h,01fh,01fh,014h,014h,014h,016h	; c704  ................
	defb 01bh,011h,01fh,01fh,014h,014h,014h,016h,01bh,01fh,01fh,014h,014h,014h,014h,016h	; c714  ................
	defb 01bh,01fh,01fh,014h,014h,014h,014h,016h,01bh,01fh,01fh,014h,014h,014h,014h,016h	; c724  ................
	defb 016h,016h,016h,016h,016h,019h,019h,019h,016h,016h,016h,016h,016h,016h,016h,019h	; c734  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; c744  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; c754  ................
	defb 01fh,01fh,01fh,016h,016h,016h,016h,016h,016h,01fh,01fh,01fh,01fh,01fh,01fh,016h	; c764  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,016h,016h,016h,016h,016h,016h,016h,01fh,016h,016h	; c774  ................
	defb 016h,016h,016h,016h,016h,01fh,01fh,016h,016h,016h,016h,016h,016h,016h,016h,016h	; c784  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; c794  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; c7a4  ................
	defb 019h,01bh,01bh,01bh,01fh,01fh,01fh,01fh,019h,019h,01bh,01bh,01bh,01fh,01fh,01fh	; c7b4  ................
	defb 016h,019h,019h,01bh,01bh,01fh,01bh,01fh,019h,019h,019h,019h,01bh,01fh,01bh,01fh	; c7c4  ................
	defb 019h,019h,019h,019h,01bh,01bh,01fh,01fh,016h,019h,019h,019h,019h,01bh,01fh,01fh	; c7d4  ................
	defb 016h,019h,019h,019h,019h,01bh,01fh,01fh,016h,016h,019h,019h,019h,01bh,01fh,01fh	; c7e4  ................
	defb 016h,016h,019h,019h,019h,01bh,01fh,01fh,016h,016h,019h,019h,019h,01bh,01fh,01fh	; c7f4  ................
	defb 016h,016h,016h,019h,019h,019h,01fh,01fh,016h,016h,016h,019h,019h,019h,016h,01fh	; c804  ................
	defb 016h,016h,016h,019h,019h,019h,016h,01fh,016h,016h,016h,019h,019h,019h,016h,01fh	; c814  ................
	defb 016h,016h,016h,019h,019h,019h,01fh,01fh,016h,016h,016h,019h,019h,019h,01fh,01fh	; c824  ................

; ----------------------------------------------------------------------
; DATOS musica: Los pasos de la musica: tres bytes, uno por canal (0x6F91)
;   0xc834..0xd25b  (2599 bytes)
DATA_musica:
	defb 000h,000h,000h	; c834
	defb 023h,01ah,011h	; c837
	defb 023h,011h,000h	; c83a
	defb 023h,011h,000h	; c83d
	defb 023h,011h,000h	; c840
	defb 023h,011h,000h	; c843
	defb 011h,000h,000h	; c846
	defb 021h,01ah,011h	; c849
	defb 021h,011h,000h	; c84c
	defb 021h,011h,000h	; c84f
	defb 083h,021h,011h	; c852
	defb 083h,021h,011h	; c855
	defb 011h,000h,000h	; c858
	defb 01ah,011h,000h	; c85b
	defb 011h,000h,000h	; c85e
	defb 011h,000h,000h	; c861
	defb 083h,023h,000h	; c864
	defb 023h,000h,000h	; c867
	defb 083h,023h,000h	; c86a
	defb 024h,01ah,013h	; c86d
	defb 024h,013h,000h	; c870
	defb 024h,013h,000h	; c873
	defb 024h,013h,000h	; c876
	defb 023h,000h,000h	; c879
	defb 023h,000h,000h	; c87c
	defb 086h,021h,018h	; c87f
	defb 086h,021h,015h	; c882
	defb 086h,021h,015h	; c885
	defb 086h,021h,015h	; c888
	defb 086h,015h,000h	; c88b
	defb 015h,000h,000h	; c88e
	defb 01fh,018h,015h	; c891
	defb 01fh,015h,000h	; c894
	defb 01fh,015h,000h	; c897
	defb 083h,01fh,015h	; c89a
	defb 083h,01fh,015h	; c89d
	defb 015h,000h,000h	; c8a0
	defb 01ch,018h,015h	; c8a3
	defb 015h,000h,000h	; c8a6
	defb 015h,000h,000h	; c8a9
	defb 092h,023h,015h	; c8ac
	defb 08fh,023h,000h	; c8af
	defb 023h,000h,000h	; c8b2
	defb 024h,01fh,010h	; c8b5
	defb 024h,010h,000h	; c8b8
	defb 024h,010h,000h	; c8bb
	defb 024h,010h,000h	; c8be
	defb 023h,010h,000h	; c8c1
	defb 000h,000h,000h	; c8c4
	defb 023h,01ah,011h	; c8c7
	defb 023h,011h,000h	; c8ca
	defb 023h,011h,000h	; c8cd
	defb 023h,011h,000h	; c8d0
	defb 023h,011h,000h	; c8d3
	defb 011h,000h,000h	; c8d6
	defb 021h,01ah,011h	; c8d9
	defb 021h,011h,000h	; c8dc
	defb 021h,011h,000h	; c8df
	defb 083h,021h,011h	; c8e2
	defb 083h,021h,011h	; c8e5
	defb 011h,000h,000h	; c8e8
	defb 083h,01ah,011h	; c8eb
	defb 083h,011h,000h	; c8ee
	defb 011h,000h,000h	; c8f1
	defb 023h,011h,000h	; c8f4
	defb 023h,000h,000h	; c8f7
	defb 023h,000h,000h	; c8fa
	defb 024h,01ah,013h	; c8fd
	defb 024h,013h,000h	; c900
	defb 024h,013h,000h	; c903
	defb 083h,023h,013h	; c906
	defb 083h,023h,013h	; c909
	defb 000h,000h,000h	; c90c
	defb 021h,01ch,00ch	; c90f
	defb 021h,00ch,000h	; c912
	defb 021h,00ch,000h	; c915
	defb 021h,00ch,000h	; c918
	defb 00ch,000h,000h	; c91b
	defb 00ch,000h,000h	; c91e
	defb 01fh,01ch,00ch	; c921
	defb 01fh,00ch,000h	; c924
	defb 01fh,00ch,000h	; c927
	defb 01fh,00ch,000h	; c92a
	defb 00ch,000h,000h	; c92d
	defb 00ch,000h,000h	; c930
	defb 083h,01ch,018h	; c933
	defb 083h,00ch,000h	; c936
	defb 00ch,000h,000h	; c939
	defb 028h,01ch,00ch	; c93c
	defb 028h,01ch,00ch	; c93f
	defb 028h,01ch,00ch	; c942
	defb 029h,01dh,00ch	; c945
	defb 029h,01dh,00ch	; c948
	defb 029h,01dh,00ch	; c94b
	defb 02bh,01fh,00ch	; c94e
	defb 02bh,01fh,000h	; c951
	defb 000h,000h,000h	; c954
	defb 02bh,01fh,000h	; c957
	defb 02bh,01fh,000h	; c95a
	defb 02bh,01fh,000h	; c95d
	defb 000h,000h,000h	; c960
	defb 000h,000h,000h	; c963
	defb 000h,000h,000h	; c966
	defb 092h,023h,010h	; c969
	defb 092h,010h,000h	; c96c
	defb 092h,010h,000h	; c96f
	defb 092h,010h,000h	; c972
	defb 092h,000h,000h	; c975
	defb 000h,000h,000h	; c978
	defb 086h,024h,015h	; c97b
	defb 086h,015h,000h	; c97e
	defb 086h,015h,000h	; c981
	defb 086h,028h,01ch	; c984
	defb 086h,028h,01ch	; c987
	defb 000h,000h,000h	; c98a
	defb 029h,01dh,000h	; c98d
	defb 029h,01dh,000h	; c990
	defb 000h,000h,000h	; c993
	defb 02bh,01fh,000h	; c996
	defb 02bh,01fh,000h	; c999
	defb 000h,000h,000h	; c99c
	defb 02bh,01fh,000h	; c99f
	defb 021h,000h,000h	; c9a2
	defb 01fh,000h,000h	; c9a5
	defb 01fh,000h,000h	; c9a8
	defb 000h,000h,000h	; c9ab
	defb 000h,000h,000h	; c9ae
	defb 086h,023h,010h	; c9b1
	defb 086h,010h,000h	; c9b4
	defb 086h,010h,000h	; c9b7
	defb 086h,000h,000h	; c9ba
	defb 086h,000h,000h	; c9bd
	defb 000h,000h,000h	; c9c0
	defb 086h,024h,015h	; c9c3
	defb 086h,015h,000h	; c9c6
	defb 086h,015h,000h	; c9c9
	defb 086h,030h,024h	; c9cc
	defb 086h,030h,024h	; c9cf
	defb 086h,000h,000h	; c9d2
	defb 086h,032h,026h	; c9d5
	defb 086h,032h,026h	; c9d8
	defb 086h,000h,000h	; c9db
	defb 086h,034h,028h	; c9de
	defb 086h,034h,028h	; c9e1
	defb 086h,000h,000h	; c9e4
	defb 035h,026h,01ah	; c9e7
	defb 035h,026h,01ah	; c9ea
	defb 01ah,000h,000h	; c9ed
	defb 035h,026h,01ah	; c9f0
	defb 035h,026h,01ah	; c9f3
	defb 01ah,000h,000h	; c9f6
	defb 083h,035h,026h	; c9f9
	defb 083h,035h,026h	; c9fc
	defb 000h,000h,000h	; c9ff
	defb 035h,026h,01ah	; ca02
	defb 035h,026h,01ah	; ca05
	defb 035h,026h,000h	; ca08
	defb 035h,026h,000h	; ca0b
	defb 035h,026h,000h	; ca0e
	defb 01ah,000h,000h	; ca11
	defb 034h,024h,01ah	; ca14
	defb 034h,024h,01ah	; ca17
	defb 034h,024h,01ah	; ca1a
	defb 034h,024h,01ah	; ca1d
	defb 034h,024h,01ah	; ca20
	defb 000h,000h,000h	; ca23
	defb 08fh,032h,023h	; ca26
	defb 08fh,032h,023h	; ca29
	defb 000h,000h,000h	; ca2c
	defb 035h,026h,018h	; ca2f
	defb 035h,026h,018h	; ca32
	defb 018h,000h,000h	; ca35
	defb 035h,026h,018h	; ca38
	defb 035h,026h,018h	; ca3b
	defb 018h,000h,000h	; ca3e
	defb 035h,026h,018h	; ca41
	defb 035h,026h,000h	; ca44
	defb 000h,000h,000h	; ca47
	defb 035h,026h,018h	; ca4a
	defb 035h,026h,018h	; ca4d
	defb 035h,026h,000h	; ca50
	defb 035h,026h,018h	; ca53
	defb 018h,000h,000h	; ca56
	defb 018h,000h,000h	; ca59
	defb 034h,026h,018h	; ca5c
	defb 034h,026h,018h	; ca5f
	defb 034h,026h,018h	; ca62
	defb 034h,026h,018h	; ca65
	defb 034h,026h,018h	; ca68
	defb 018h,000h,000h	; ca6b
	defb 08fh,032h,029h	; ca6e
	defb 08fh,032h,029h	; ca71
	defb 000h,000h,000h	; ca74
	defb 035h,026h,016h	; ca77
	defb 035h,026h,016h	; ca7a
	defb 016h,000h,000h	; ca7d
	defb 035h,026h,016h	; ca80
	defb 035h,026h,016h	; ca83
	defb 016h,000h,000h	; ca86
	defb 035h,026h,016h	; ca89
	defb 035h,026h,016h	; ca8c
	defb 016h,000h,000h	; ca8f
	defb 035h,026h,016h	; ca92
	defb 035h,026h,000h	; ca95
	defb 035h,026h,000h	; ca98
	defb 035h,026h,015h	; ca9b
	defb 035h,026h,015h	; ca9e
	defb 015h,000h,000h	; caa1
	defb 037h,028h,015h	; caa4
	defb 037h,028h,015h	; caa7
	defb 015h,000h,000h	; caaa
	defb 034h,024h,015h	; caad
	defb 034h,024h,015h	; cab0
	defb 015h,000h,000h	; cab3
	defb 032h,022h,015h	; cab6
	defb 032h,022h,015h	; cab9
	defb 032h,022h,000h	; cabc
	defb 032h,022h,013h	; cabf
	defb 032h,022h,013h	; cac2
	defb 032h,022h,013h	; cac5
	defb 032h,022h,013h	; cac8
	defb 032h,022h,013h	; cacb
	defb 032h,022h,013h	; cace
	defb 032h,022h,013h	; cad1
	defb 032h,022h,013h	; cad4
	defb 032h,022h,013h	; cad7
	defb 032h,022h,013h	; cada
	defb 000h,000h,000h	; cadd
	defb 000h,000h,000h	; cae0
	defb 000h,000h,000h	; cae3
	defb 000h,000h,000h	; cae6
	defb 000h,000h,000h	; cae9
	defb 000h,000h,000h	; caec
	defb 000h,000h,000h	; caef
	defb 000h,000h,000h	; caf2
	defb 03ch,016h,000h	; caf5
	defb 03ch,016h,000h	; caf8
	defb 03eh,000h,000h	; cafb
	defb 03eh,000h,000h	; cafe
	defb 040h,000h,000h	; cb01
	defb 040h,000h,000h	; cb04
	defb 041h,030h,015h	; cb07
	defb 041h,030h,015h	; cb0a
	defb 041h,030h,015h	; cb0d
	defb 041h,030h,015h	; cb10
	defb 041h,030h,015h	; cb13
	defb 041h,030h,015h	; cb16
	defb 041h,030h,015h	; cb19
	defb 041h,030h,015h	; cb1c
	defb 041h,030h,015h	; cb1f
	defb 03ch,029h,015h	; cb22
	defb 03ch,029h,015h	; cb25
	defb 03ch,029h,015h	; cb28
	defb 03eh,026h,016h	; cb2b
	defb 03eh,026h,016h	; cb2e
	defb 03eh,026h,016h	; cb31
	defb 03eh,026h,016h	; cb34
	defb 03eh,026h,016h	; cb37
	defb 03eh,026h,016h	; cb3a
	defb 03eh,026h,016h	; cb3d
	defb 03eh,026h,016h	; cb40
	defb 03eh,026h,016h	; cb43
	defb 03eh,026h,016h	; cb46
	defb 03ah,026h,016h	; cb49
	defb 03ah,026h,016h	; cb4c
	defb 039h,028h,018h	; cb4f
	defb 039h,028h,018h	; cb52
	defb 037h,028h,018h	; cb55
	defb 037h,028h,018h	; cb58
	defb 037h,028h,018h	; cb5b
	defb 037h,028h,018h	; cb5e
	defb 037h,028h,018h	; cb61
	defb 037h,028h,018h	; cb64
	defb 037h,028h,018h	; cb67
	defb 037h,028h,018h	; cb6a
	defb 037h,028h,018h	; cb6d
	defb 037h,028h,018h	; cb70
	defb 037h,028h,016h	; cb73
	defb 037h,028h,016h	; cb76
	defb 037h,028h,016h	; cb79
	defb 028h,016h,000h	; cb7c
	defb 028h,016h,000h	; cb7f
	defb 016h,000h,000h	; cb82
	defb 03ch,028h,016h	; cb85
	defb 03ch,028h,016h	; cb88
	defb 03eh,028h,016h	; cb8b
	defb 03eh,028h,016h	; cb8e
	defb 040h,028h,016h	; cb91
	defb 040h,028h,016h	; cb94
	defb 041h,029h,015h	; cb97
	defb 041h,029h,015h	; cb9a
	defb 041h,029h,015h	; cb9d
	defb 041h,029h,015h	; cba0
	defb 041h,029h,015h	; cba3
	defb 041h,029h,015h	; cba6
	defb 041h,029h,015h	; cba9
	defb 041h,029h,015h	; cbac
	defb 041h,029h,015h	; cbaf
	defb 03ch,024h,015h	; cbb2
	defb 03ch,024h,015h	; cbb5
	defb 03ch,024h,015h	; cbb8
	defb 03eh,026h,016h	; cbbb
	defb 03eh,026h,016h	; cbbe
	defb 03eh,026h,016h	; cbc1
	defb 03eh,026h,016h	; cbc4
	defb 03eh,026h,016h	; cbc7
	defb 03eh,026h,016h	; cbca
	defb 03eh,026h,017h	; cbcd
	defb 03eh,026h,017h	; cbd0
	defb 03eh,026h,017h	; cbd3
	defb 03eh,026h,017h	; cbd6
	defb 040h,028h,017h	; cbd9
	defb 040h,017h,000h	; cbdc
	defb 03eh,028h,018h	; cbdf
	defb 03eh,028h,018h	; cbe2
	defb 03ch,028h,018h	; cbe5
	defb 03ch,028h,018h	; cbe8
	defb 03ch,028h,018h	; cbeb
	defb 03ch,028h,018h	; cbee
	defb 03ch,028h,018h	; cbf1
	defb 03ch,028h,018h	; cbf4
	defb 03ch,028h,018h	; cbf7
	defb 03ch,028h,018h	; cbfa
	defb 03ch,028h,018h	; cbfd
	defb 03ch,028h,018h	; cc00
	defb 03ch,028h,016h	; cc03
	defb 03ch,028h,016h	; cc06
	defb 03ch,028h,016h	; cc09
	defb 028h,016h,000h	; cc0c
	defb 028h,016h,000h	; cc0f
	defb 028h,016h,000h	; cc12
	defb 03ch,028h,016h	; cc15
	defb 03ch,028h,016h	; cc18
	defb 03eh,028h,016h	; cc1b
	defb 03eh,028h,016h	; cc1e
	defb 040h,028h,016h	; cc21
	defb 040h,028h,016h	; cc24
	defb 041h,029h,015h	; cc27
	defb 041h,029h,015h	; cc2a
	defb 041h,029h,015h	; cc2d
	defb 041h,029h,015h	; cc30
	defb 041h,029h,015h	; cc33
	defb 041h,029h,015h	; cc36
	defb 041h,029h,015h	; cc39
	defb 041h,029h,015h	; cc3c
	defb 041h,029h,015h	; cc3f
	defb 03ch,024h,015h	; cc42
	defb 03ch,024h,015h	; cc45
	defb 03ch,024h,015h	; cc48
	defb 03eh,029h,016h	; cc4b
	defb 03eh,029h,016h	; cc4e
	defb 03eh,029h,016h	; cc51
	defb 03eh,029h,016h	; cc54
	defb 03eh,029h,016h	; cc57
	defb 03eh,029h,016h	; cc5a
	defb 03eh,029h,015h	; cc5d
	defb 03eh,029h,015h	; cc60
	defb 03eh,029h,015h	; cc63
	defb 03eh,029h,015h	; cc66
	defb 03ah,015h,000h	; cc69
	defb 03ah,015h,000h	; cc6c
	defb 039h,035h,013h	; cc6f
	defb 039h,013h,000h	; cc72
	defb 037h,013h,000h	; cc75
	defb 037h,013h,000h	; cc78
	defb 037h,013h,000h	; cc7b
	defb 037h,013h,000h	; cc7e
	defb 03bh,037h,013h	; cc81
	defb 037h,013h,000h	; cc84
	defb 037h,013h,000h	; cc87
	defb 037h,013h,000h	; cc8a
	defb 037h,013h,000h	; cc8d
	defb 013h,000h,000h	; cc90
	defb 03ch,039h,013h	; cc93
	defb 013h,000h,000h	; cc96
	defb 013h,000h,000h	; cc99
	defb 013h,000h,000h	; cc9c
	defb 013h,000h,000h	; cc9f
	defb 013h,000h,000h	; cca2
	defb 03eh,03bh,013h	; cca5
	defb 013h,000h,000h	; cca8
	defb 013h,000h,000h	; ccab
	defb 013h,000h,000h	; ccae
	defb 013h,000h,000h	; ccb1
	defb 013h,000h,000h	; ccb4
	defb 039h,035h,011h	; ccb7
	defb 011h,000h,000h	; ccba
	defb 011h,000h,000h	; ccbd
	defb 011h,000h,000h	; ccc0
	defb 011h,000h,000h	; ccc3
	defb 011h,000h,000h	; ccc6
	defb 03bh,037h,011h	; ccc9
	defb 011h,000h,000h	; cccc
	defb 011h,000h,000h	; cccf
	defb 011h,000h,000h	; ccd2
	defb 011h,000h,000h	; ccd5
	defb 011h,000h,000h	; ccd8
	defb 03ch,039h,011h	; ccdb
	defb 011h,000h,000h	; ccde
	defb 011h,000h,000h	; cce1
	defb 011h,000h,000h	; cce4
	defb 011h,000h,000h	; cce7
	defb 011h,000h,000h	; ccea
	defb 03eh,03bh,011h	; cced
	defb 011h,000h,000h	; ccf0
	defb 011h,000h,000h	; ccf3
	defb 011h,000h,000h	; ccf6
	defb 011h,000h,000h	; ccf9
	defb 011h,000h,000h	; ccfc
	defb 039h,035h,00eh	; ccff
	defb 00eh,000h,000h	; cd02
	defb 00eh,000h,000h	; cd05
	defb 00eh,000h,000h	; cd08
	defb 00eh,000h,000h	; cd0b
	defb 00eh,000h,000h	; cd0e
	defb 03bh,037h,00eh	; cd11
	defb 00eh,000h,000h	; cd14
	defb 00eh,000h,000h	; cd17
	defb 00eh,000h,000h	; cd1a
	defb 00eh,000h,000h	; cd1d
	defb 00eh,000h,000h	; cd20
	defb 03ch,039h,00eh	; cd23
	defb 00eh,000h,000h	; cd26
	defb 00eh,000h,000h	; cd29
	defb 00eh,000h,000h	; cd2c
	defb 00eh,000h,000h	; cd2f
	defb 00eh,000h,000h	; cd32
	defb 03eh,03bh,00eh	; cd35
	defb 00eh,000h,000h	; cd38
	defb 00eh,000h,000h	; cd3b
	defb 00eh,000h,000h	; cd3e
	defb 00eh,000h,000h	; cd41
	defb 00eh,000h,000h	; cd44
	defb 039h,035h,013h	; cd47
	defb 013h,000h,000h	; cd4a
	defb 013h,000h,000h	; cd4d
	defb 013h,000h,000h	; cd50
	defb 013h,000h,000h	; cd53
	defb 013h,000h,000h	; cd56
	defb 013h,000h,000h	; cd59
	defb 013h,000h,000h	; cd5c
	defb 013h,000h,000h	; cd5f
	defb 02fh,02bh,013h	; cd62
	defb 02fh,02bh,013h	; cd65
	defb 02fh,02bh,013h	; cd68
	defb 013h,000h,000h	; cd6b
	defb 013h,000h,000h	; cd6e
	defb 030h,02dh,013h	; cd71
	defb 030h,02dh,013h	; cd74
	defb 030h,02dh,013h	; cd77
	defb 013h,000h,000h	; cd7a
	defb 013h,000h,000h	; cd7d
	defb 02fh,02bh,013h	; cd80
	defb 02fh,02bh,013h	; cd83
	defb 013h,000h,000h	; cd86
	defb 013h,000h,000h	; cd89
	defb 013h,000h,000h	; cd8c
	defb 02fh,01ah,011h	; cd8f
	defb 02fh,01ah,011h	; cd92
	defb 02fh,011h,000h	; cd95
	defb 02fh,011h,000h	; cd98
	defb 02fh,011h,000h	; cd9b
	defb 011h,000h,000h	; cd9e
	defb 02dh,01ah,011h	; cda1
	defb 02dh,01ah,011h	; cda4
	defb 02dh,011h,000h	; cda7
	defb 02dh,011h,000h	; cdaa
	defb 093h,011h,000h	; cdad
	defb 011h,000h,000h	; cdb0
	defb 01ah,011h,000h	; cdb3
	defb 01ah,011h,000h	; cdb6
	defb 011h,000h,000h	; cdb9
	defb 02fh,011h,000h	; cdbc
	defb 02fh,000h,000h	; cdbf
	defb 02fh,000h,000h	; cdc2
	defb 030h,01ah,013h	; cdc5
	defb 030h,01ah,013h	; cdc8
	defb 030h,013h,000h	; cdcb
	defb 083h,02fh,013h	; cdce
	defb 083h,02fh,013h	; cdd1
	defb 013h,000h,000h	; cdd4
	defb 02dh,01ch,018h	; cdd7
	defb 02dh,01ch,018h	; cdda
	defb 02dh,018h,000h	; cddd
	defb 02dh,018h,000h	; cde0
	defb 02dh,018h,000h	; cde3
	defb 02dh,018h,000h	; cde6
	defb 02bh,01ch,018h	; cde9
	defb 02bh,01ch,018h	; cdec
	defb 02bh,018h,000h	; cdef
	defb 02bh,018h,000h	; cdf2
	defb 02bh,018h,000h	; cdf5
	defb 02bh,018h,000h	; cdf8
	defb 083h,01ch,018h	; cdfb
	defb 083h,01ch,018h	; cdfe
	defb 018h,000h,000h	; ce01
	defb 02fh,000h,000h	; ce04
	defb 02fh,000h,000h	; ce07
	defb 02fh,000h,000h	; ce0a
	defb 030h,01fh,010h	; ce0d
	defb 030h,01fh,010h	; ce10
	defb 030h,010h,000h	; ce13
	defb 083h,02fh,010h	; ce16
	defb 083h,02fh,010h	; ce19
	defb 010h,000h,000h	; ce1c
	defb 02fh,01ah,011h	; ce1f
	defb 02fh,01ah,011h	; ce22
	defb 02fh,011h,000h	; ce25
	defb 02fh,011h,000h	; ce28
	defb 02fh,011h,000h	; ce2b
	defb 02fh,011h,000h	; ce2e
	defb 02dh,01ah,011h	; ce31
	defb 02dh,01ah,011h	; ce34
	defb 02dh,011h,000h	; ce37
	defb 02dh,011h,000h	; ce3a
	defb 02dh,011h,000h	; ce3d
	defb 02dh,011h,000h	; ce40
	defb 083h,01ah,011h	; ce43
	defb 083h,01ah,011h	; ce46
	defb 011h,000h,000h	; ce49
	defb 02fh,000h,000h	; ce4c
	defb 02fh,000h,000h	; ce4f
	defb 02fh,000h,000h	; ce52
	defb 030h,01ah,013h	; ce55
	defb 030h,01ah,013h	; ce58
	defb 030h,013h,000h	; ce5b
	defb 030h,013h,000h	; ce5e
	defb 02fh,000h,000h	; ce61
	defb 02fh,000h,000h	; ce64
	defb 02dh,01ch,00ch	; ce67
	defb 02dh,01ch,00ch	; ce6a
	defb 02dh,00ch,000h	; ce6d
	defb 02dh,00ch,000h	; ce70
	defb 00ch,000h,000h	; ce73
	defb 00ch,000h,000h	; ce76
	defb 02bh,01ch,00ch	; ce79
	defb 02bh,01ch,00ch	; ce7c
	defb 02bh,00ch,000h	; ce7f
	defb 02bh,00ch,000h	; ce82
	defb 00ch,000h,000h	; ce85
	defb 00ch,000h,000h	; ce88
	defb 083h,01ch,018h	; ce8b
	defb 083h,01ch,018h	; ce8e
	defb 00ch,000h,000h	; ce91
	defb 034h,028h,00ch	; ce94
	defb 034h,028h,00ch	; ce97
	defb 034h,028h,00ch	; ce9a
	defb 035h,029h,00ch	; ce9d
	defb 035h,029h,00ch	; cea0
	defb 00ch,000h,000h	; cea3
	defb 08fh,037h,02bh	; cea6
	defb 08fh,037h,02bh	; cea9
	defb 08fh,000h,000h	; ceac
	defb 037h,02bh,000h	; ceaf
	defb 037h,02bh,000h	; ceb2
	defb 037h,02bh,000h	; ceb5
	defb 000h,000h,000h	; ceb8
	defb 000h,000h,000h	; cebb
	defb 000h,000h,000h	; cebe
	defb 083h,010h,004h	; cec1
	defb 083h,010h,000h	; cec4
	defb 083h,000h,000h	; cec7
	defb 000h,000h,000h	; ceca
	defb 000h,000h,000h	; cecd
	defb 000h,000h,000h	; ced0
	defb 086h,015h,009h	; ced3
	defb 015h,000h,000h	; ced6
	defb 000h,000h,000h	; ced9
	defb 034h,028h,000h	; cedc
	defb 034h,028h,000h	; cedf
	defb 000h,000h,000h	; cee2
	defb 035h,029h,000h	; cee5
	defb 035h,029h,000h	; cee8
	defb 000h,000h,000h	; ceeb
	defb 037h,02bh,000h	; ceee
	defb 037h,02bh,000h	; cef1
	defb 000h,000h,000h	; cef4
	defb 039h,02dh,000h	; cef7
	defb 039h,02dh,000h	; cefa
	defb 039h,02fh,000h	; cefd
	defb 039h,02dh,000h	; cf00
	defb 039h,02fh,000h	; cf03
	defb 039h,02dh,000h	; cf06
	defb 095h,010h,004h	; cf09
	defb 095h,010h,000h	; cf0c
	defb 095h,000h,000h	; cf0f
	defb 000h,000h,000h	; cf12
	defb 000h,000h,000h	; cf15
	defb 000h,000h,000h	; cf18
	defb 086h,015h,009h	; cf1b
	defb 086h,015h,000h	; cf1e
	defb 086h,000h,000h	; cf21
	defb 030h,024h,000h	; cf24
	defb 030h,024h,000h	; cf27
	defb 000h,000h,000h	; cf2a
	defb 032h,026h,000h	; cf2d
	defb 032h,026h,000h	; cf30
	defb 000h,000h,000h	; cf33
	defb 083h,034h,028h	; cf36
	defb 083h,034h,028h	; cf39
	defb 000h,000h,000h	; cf3c
	defb 035h,021h,00eh	; cf3f
	defb 035h,021h,00eh	; cf42
	defb 021h,00eh,000h	; cf45
	defb 035h,021h,00eh	; cf48
	defb 035h,021h,00eh	; cf4b
	defb 021h,00eh,000h	; cf4e
	defb 035h,021h,00eh	; cf51
	defb 035h,021h,00eh	; cf54
	defb 021h,00eh,000h	; cf57
	defb 032h,021h,00eh	; cf5a
	defb 032h,00eh,000h	; cf5d
	defb 000h,000h,000h	; cf60
	defb 035h,021h,00ch	; cf63
	defb 035h,021h,00ch	; cf66
	defb 021h,00ch,000h	; cf69
	defb 037h,021h,00ch	; cf6c
	defb 037h,021h,00ch	; cf6f
	defb 021h,00ch,000h	; cf72
	defb 034h,021h,00ch	; cf75
	defb 034h,021h,00ch	; cf78
	defb 00ch,000h,000h	; cf7b
	defb 086h,032h,00ch	; cf7e
	defb 086h,032h,00ch	; cf81
	defb 086h,032h,000h	; cf84
	defb 086h,032h,02eh	; cf87
	defb 086h,032h,00ah	; cf8a
	defb 086h,032h,00ah	; cf8d
	defb 086h,00ah,000h	; cf90
	defb 086h,00ah,000h	; cf93
	defb 086h,00ah,000h	; cf96
	defb 086h,034h,030h	; cf99
	defb 086h,00ah,000h	; cf9c
	defb 086h,00ah,000h	; cf9f
	defb 086h,00ah,000h	; cfa2
	defb 086h,00ah,000h	; cfa5
	defb 086h,00ah,000h	; cfa8
	defb 086h,035h,032h	; cfab
	defb 086h,00ah,000h	; cfae
	defb 086h,00ah,000h	; cfb1
	defb 086h,00ah,000h	; cfb4
	defb 086h,00ah,000h	; cfb7
	defb 086h,00ah,000h	; cfba
	defb 086h,037h,034h	; cfbd
	defb 086h,00ah,000h	; cfc0
	defb 086h,00ah,000h	; cfc3
	defb 086h,00ah,000h	; cfc6
	defb 086h,00ah,000h	; cfc9
	defb 086h,00ah,000h	; cfcc
	defb 086h,039h,035h	; cfcf
	defb 086h,007h,000h	; cfd2
	defb 086h,007h,000h	; cfd5
	defb 086h,007h,000h	; cfd8
	defb 086h,007h,000h	; cfdb
	defb 086h,007h,000h	; cfde
	defb 086h,03bh,037h	; cfe1
	defb 086h,007h,000h	; cfe4
	defb 086h,007h,000h	; cfe7
	defb 086h,007h,000h	; cfea
	defb 086h,007h,000h	; cfed
	defb 086h,007h,000h	; cff0
	defb 086h,03ch,039h	; cff3
	defb 086h,007h,000h	; cff6
	defb 086h,007h,000h	; cff9
	defb 086h,007h,000h	; cffc
	defb 086h,007h,000h	; cfff
	defb 086h,007h,000h	; d002
	defb 086h,03eh,03bh	; d005
	defb 086h,007h,000h	; d008
	defb 086h,007h,000h	; d00b
	defb 086h,007h,000h	; d00e
	defb 086h,007h,000h	; d011
	defb 086h,007h,000h	; d014
	defb 086h,02dh,009h	; d017
	defb 086h,02dh,009h	; d01a
	defb 086h,02dh,009h	; d01d
	defb 086h,02dh,009h	; d020
	defb 086h,02dh,009h	; d023
	defb 086h,02dh,009h	; d026
	defb 086h,02dh,009h	; d029
	defb 086h,02dh,009h	; d02c
	defb 086h,02dh,009h	; d02f
	defb 086h,02dh,009h	; d032
	defb 086h,02dh,009h	; d035
	defb 086h,02dh,009h	; d038
	defb 086h,009h,000h	; d03b
	defb 086h,000h,000h	; d03e
	defb 086h,000h,000h	; d041
	defb 086h,000h,000h	; d044
	defb 086h,000h,000h	; d047
	defb 086h,000h,000h	; d04a
	defb 086h,02bh,00bh	; d04d
	defb 086h,02bh,00bh	; d050
	defb 086h,02bh,00bh	; d053
	defb 086h,02bh,00bh	; d056
	defb 086h,029h,00bh	; d059
	defb 086h,029h,00bh	; d05c
	defb 086h,028h,00ch	; d05f
	defb 086h,028h,00ch	; d062
	defb 086h,028h,00ch	; d065
	defb 086h,028h,00ch	; d068
	defb 086h,028h,00ch	; d06b
	defb 086h,028h,00ch	; d06e
	defb 086h,028h,00ch	; d071
	defb 086h,028h,00ch	; d074
	defb 086h,028h,00ch	; d077
	defb 086h,028h,00ch	; d07a
	defb 086h,028h,00ch	; d07d
	defb 086h,028h,00ch	; d080
	defb 086h,000h,000h	; d083
	defb 086h,000h,000h	; d086
	defb 086h,000h,000h	; d089
	defb 086h,000h,000h	; d08c
	defb 086h,000h,000h	; d08f
	defb 086h,000h,000h	; d092
	defb 086h,026h,00eh	; d095
	defb 086h,026h,00eh	; d098
	defb 086h,026h,00eh	; d09b
	defb 086h,026h,00eh	; d09e
	defb 086h,024h,00eh	; d0a1
	defb 086h,024h,00eh	; d0a4
	defb 086h,023h,010h	; d0a7
	defb 086h,023h,010h	; d0aa
	defb 086h,023h,010h	; d0ad
	defb 086h,023h,010h	; d0b0
	defb 086h,023h,010h	; d0b3
	defb 086h,023h,010h	; d0b6
	defb 086h,023h,010h	; d0b9
	defb 086h,023h,010h	; d0bc
	defb 086h,023h,010h	; d0bf
	defb 086h,023h,010h	; d0c2
	defb 086h,023h,010h	; d0c5
	defb 086h,023h,010h	; d0c8
	defb 086h,010h,000h	; d0cb
	defb 086h,000h,000h	; d0ce
	defb 086h,000h,000h	; d0d1
	defb 086h,000h,000h	; d0d4
	defb 086h,000h,000h	; d0d7
	defb 086h,000h,000h	; d0da
	defb 086h,026h,011h	; d0dd
	defb 086h,026h,011h	; d0e0
	defb 086h,026h,011h	; d0e3
	defb 086h,026h,011h	; d0e6
	defb 086h,024h,011h	; d0e9
	defb 086h,024h,011h	; d0ec
	defb 086h,023h,020h	; d0ef
	defb 086h,023h,020h	; d0f2
	defb 086h,023h,020h	; d0f5
	defb 086h,023h,020h	; d0f8
	defb 086h,023h,020h	; d0fb
	defb 083h,023h,010h	; d0fe
	defb 029h,026h,010h	; d101
	defb 010h,000h,000h	; d104
	defb 010h,000h,000h	; d107
	defb 010h,000h,000h	; d10a
	defb 010h,000h,000h	; d10d
	defb 083h,000h,000h	; d110
	defb 028h,024h,000h	; d113
	defb 000h,000h,000h	; d116
	defb 000h,000h,000h	; d119
	defb 000h,000h,000h	; d11c
	defb 000h,000h,000h	; d11f
	defb 083h,000h,000h	; d122
	defb 026h,023h,004h	; d125
	defb 026h,023h,004h	; d128
	defb 026h,023h,004h	; d12b
	defb 026h,023h,004h	; d12e
	defb 004h,000h,000h	; d131
	defb 000h,000h,000h	; d134
	defb 02dh,024h,009h	; d137
	defb 02dh,009h,000h	; d13a
	defb 02dh,009h,000h	; d13d
	defb 096h,02dh,009h	; d140
	defb 085h,02dh,009h	; d143
	defb 084h,02dh,009h	; d146
	defb 02dh,024h,009h	; d149
	defb 02dh,009h,000h	; d14c
	defb 02dh,009h,000h	; d14f
	defb 02dh,009h,000h	; d152
	defb 02dh,009h,000h	; d155
	defb 02dh,009h,000h	; d158
	defb 02dh,028h,024h	; d15b
	defb 02dh,000h,000h	; d15e
	defb 02dh,000h,000h	; d161
	defb 086h,02dh,000h	; d164
	defb 086h,02dh,000h	; d167
	defb 086h,000h,000h	; d16a
	defb 02bh,026h,00bh	; d16d
	defb 02bh,026h,00bh	; d170
	defb 02bh,00bh,000h	; d173
	defb 02bh,00bh,000h	; d176
	defb 083h,029h,00bh	; d179
	defb 083h,029h,00bh	; d17c
	defb 028h,01fh,00ch	; d17f
	defb 028h,00ch,000h	; d182
	defb 028h,00ch,000h	; d185
	defb 028h,00ch,000h	; d188
	defb 028h,00ch,000h	; d18b
	defb 00ch,000h,000h	; d18e
	defb 083h,028h,01fh	; d191
	defb 083h,000h,000h	; d194
	defb 084h,000h,000h	; d197
	defb 095h,000h,000h	; d19a
	defb 084h,000h,000h	; d19d
	defb 085h,000h,000h	; d1a0
	defb 083h,028h,01fh	; d1a3
	defb 083h,000h,000h	; d1a6
	defb 083h,000h,000h	; d1a9
	defb 000h,000h,000h	; d1ac
	defb 000h,000h,000h	; d1af
	defb 000h,000h,000h	; d1b2
	defb 032h,01dh,00eh	; d1b5
	defb 032h,00eh,000h	; d1b8
	defb 085h,032h,00eh	; d1bb
	defb 096h,032h,00eh	; d1be
	defb 096h,030h,00eh	; d1c1
	defb 084h,030h,00eh	; d1c4
	defb 02fh,020h,010h	; d1c7
	defb 02fh,010h,000h	; d1ca
	defb 02fh,010h,000h	; d1cd
	defb 02fh,010h,000h	; d1d0
	defb 02fh,010h,000h	; d1d3
	defb 02fh,010h,000h	; d1d6
	defb 02fh,020h,010h	; d1d9
	defb 010h,000h,000h	; d1dc
	defb 010h,000h,000h	; d1df
	defb 087h,010h,000h	; d1e2
	defb 092h,010h,000h	; d1e5
	defb 083h,000h,000h	; d1e8
	defb 086h,020h,01ch	; d1eb
	defb 086h,000h,000h	; d1ee
	defb 086h,000h,000h	; d1f1
	defb 086h,000h,000h	; d1f4
	defb 086h,000h,000h	; d1f7
	defb 086h,000h,000h	; d1fa
	defb 032h,02dh,011h	; d1fd
	defb 032h,02dh,011h	; d200
	defb 032h,011h,000h	; d203
	defb 032h,011h,000h	; d206
	defb 030h,011h,000h	; d209
	defb 011h,000h,000h	; d20c
	defb 030h,02dh,013h	; d20f
	defb 030h,02dh,013h	; d212
	defb 030h,013h,000h	; d215
	defb 030h,013h,000h	; d218
	defb 030h,013h,000h	; d21b
	defb 013h,000h,000h	; d21e
	defb 02fh,02bh,013h	; d221
	defb 02fh,02bh,013h	; d224
	defb 02fh,02bh,013h	; d227
	defb 02fh,02bh,013h	; d22a
	defb 02fh,02bh,013h	; d22d
	defb 013h,000h,000h	; d230
	defb 030h,02dh,013h	; d233
	defb 030h,02dh,013h	; d236
	defb 030h,02dh,000h	; d239
	defb 030h,02dh,000h	; d23c
	defb 000h,000h,000h	; d23f
	defb 000h,000h,000h	; d242
	defb 02fh,02bh,007h	; d245
	defb 02fh,02bh,007h	; d248
	defb 02fh,02bh,007h	; d24b
	defb 02fh,02bh,007h	; d24e
	defb 007h,000h,000h	; d251
	defb 007h,000h,000h	; d254
	defb 0ffh,0ffh,010h	; d257
	defb 020h	; d25a

; ----------------------------------------------------------------------
; DATOS sprites_vista: Sprites del aterrizaje y de los fuegos artificiales: 16
;   de cohetes, 9 aviones de lado, 2 lamparas, 8 del chapuzon, 8 de los restos
;   y 3 de la popa (0x6D4E y 0x7E05)
;   0xd25b..0xd880  (1573 bytes)
DATA_sprites_vista:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h	; d25b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d26b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,001h,000h	; d27b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d28b  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,001h,000h,001h,000h,001h	; d29b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2ab  ................
	defb 000h,000h,002h,000h,004h,001h,005h,001h,001h,000h,001h,000h,000h,001h,000h,000h	; d2bb  ................
	defb 000h,000h,080h,000h,0a0h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2cb  ......@.........
	defb 001h,000h,012h,000h,004h,011h,004h,001h,004h,000h,000h,000h,000h,000h,000h,000h	; d2db  ................
	defb 000h,000h,090h,000h,020h,000h,040h,010h,040h,000h,000h,000h,000h,000h,000h,000h	; d2eb  .... .@.@.......
	defb 001h,000h,002h,021h,004h,011h,044h,001h,014h,000h,014h,001h,000h,000h,000h,000h	; d2fb  ...!..D.........
	defb 000h,000h,090h,000h,024h,000h,048h,010h,040h,084h,010h,040h,000h,000h,000h,000h	; d30b  ....$.H.@..@....
	defb 000h,000h,002h,000h,000h,001h,004h,000h,010h,000h,004h,000h,000h,000h,000h,000h	; d31b  ................
	defb 000h,000h,000h,000h,020h,000h,040h,010h,000h,080h,000h,040h,000h,000h,000h,000h	; d32b  .... .@....@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,004h,000h,000h,000h,000h,000h	; d33b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; d34b  ...........@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h	; d35b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d36b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,001h,000h	; d37b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d38b  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,001h,000h,001h,000h,001h	; d39b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3ab  ................
	defb 000h,000h,002h,000h,004h,001h,005h,001h,001h,000h,001h,000h,000h,001h,000h,000h	; d3bb  ................
	defb 000h,000h,080h,000h,040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3cb  ....@.@.........
	defb 000h,004h,002h,000h,00ch,001h,005h,009h,000h,000h,000h,001h,000h,000h,000h,000h	; d3db  ................
	defb 000h,040h,080h,000h,060h,000h,040h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; d3eb  .@..`.@ ........
	defb 009h,004h,002h,010h,00ch,010h,005h,009h,012h,000h,000h,000h,000h,000h,000h,000h	; d3fb  ................
	defb 020h,040h,090h,000h,060h,010h,040h,020h,090h,000h,000h,000h,000h,000h,000h,000h	; d40b   @..`.@ ........
	defb 000h,014h,002h,010h,005h,010h,004h,009h,020h,00ah,000h,000h,000h,000h,000h,000h	; d41b  ........ .......
	defb 010h,040h,080h,010h,040h,010h,040h,020h,090h,020h,000h,000h,000h,000h,000h,000h	; d42b  .@..@.@ . ......
	defb 000h,000h,002h,000h,000h,001h,004h,000h,010h,000h,004h,000h,000h,000h,000h,000h	; d43b  ................
	defb 000h,000h,000h,000h,020h,000h,040h,010h,000h,080h,000h,040h,000h,000h,000h,000h	; d44b  .... .@....@....
	defb 000h,000h,000h,000h,000h,0ceh,0f3h,0ffh,0ffh,00fh,03fh,0f8h,000h,000h,000h,000h	; d45b  ..........?.....
	defb 000h,000h,000h,000h,000h,000h,0b8h,0ffh,0fch,080h,000h,000h,000h,000h,000h,000h	; d46b  ................
	defb 000h,000h,000h,000h,0c0h,0e0h,078h,0ffh,0ffh,01fh,0f8h,000h,000h,000h,000h,000h	; d47b  ......x.........
	defb 000h,000h,000h,000h,000h,000h,038h,0ffh,0fch,080h,000h,000h,000h,000h,000h,000h	; d48b  ......8.........
	defb 000h,000h,000h,0c0h,0f0h,07eh,07fh,0ffh,0ffh,007h,01ch,000h,000h,000h,000h,000h	; d49b  .....~..........
	defb 000h,000h,000h,000h,000h,000h,038h,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h	; d4ab  ......8.........
	defb 000h,000h,000h,000h,000h,00eh,0cfh,0f3h,0ffh,0ffh,00fh,03ch,0f0h,000h,000h,000h	; d4bb  ...........<....
	defb 000h,000h,000h,000h,000h,018h,0bfh,0fch,0e0h,080h,000h,000h,000h,000h,000h,000h	; d4cb  ................
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,077h,0ffh,0ffh,018h,0e0h,000h,000h,000h,000h	; d4db  .......w........
	defb 000h,000h,000h,000h,000h,038h,0ffh,0fch,0f0h,080h,000h,000h,000h,000h,000h,000h	; d4eb  .....8..........
	defb 000h,000h,000h,000h,0c0h,0f0h,07eh,07fh,0ffh,0ffh,007h,01eh,000h,000h,000h,000h	; d4fb  ......~.........
	defb 000h,000h,000h,000h,000h,038h,07fh,0fch,0e0h,080h,000h,000h,000h,000h,000h,000h	; d50b  .....8..........
	defb 000h,000h,000h,000h,0cch,0f2h,0ffh,0ffh,01fh,03fh,0fch,000h,000h,000h,000h,000h	; d51b  .........?......
	defb 000h,000h,000h,000h,000h,000h,0a0h,0f8h,0ffh,09ch,000h,000h,000h,000h,000h,000h	; d52b  ................
	defb 000h,000h,000h,0c0h,0e0h,070h,0f8h,0ffh,01fh,0ffh,000h,000h,000h,000h,000h,000h	; d53b  .....p..........
	defb 000h,000h,000h,000h,000h,000h,070h,0fch,0ffh,01ch,000h,000h,000h,000h,000h,000h	; d54b  ......p.........
	defb 000h,000h,0c0h,0f0h,078h,07ch,0ffh,0ffh,01fh,007h,01ch,000h,000h,000h,000h,000h	; d55b  ....x|..........
	defb 000h,000h,000h,000h,000h,000h,030h,0fch,0ffh,07ch,000h,000h,000h,000h,000h,000h	; d56b  ......0..|......
	defb 000h,000h,000h,003h,00fh,00fh,01fh,01fh,01fh,01fh,00fh,00fh,003h,000h,000h,000h	; d57b  ................
	defb 000h,000h,000h,0c0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0c0h,000h,000h,000h	; d58b  ................
	defb 000h,000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,007h,003h,000h,000h,000h,000h	; d59b  ................
	defb 000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,000h,000h,000h	; d5ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,030h,038h,0f8h,07ch,03eh,09fh,07fh	; d5bb  .........08.|>..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,063h,020h,00ch,088h	; d5cb  ............c ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,030h,038h,0f8h,07ch,03eh	; d5db  ...........08.|>
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,020h,00ah,080h,0b4h,000h,020h	; d5eb  .......... .... 
	defb 000h,000h,000h,000h,000h,000h,00ch,008h,002h,003h,000h,002h,010h,030h,039h,0f9h	; d5fb  .............09.
	defb 000h,000h,040h,0c1h,013h,030h,000h,004h,04ch,001h,003h,000h,040h,020h,004h,08ch	; d60b  ..@..0..L...@ ..
	defb 000h,000h,000h,000h,060h,040h,009h,00ch,000h,008h,040h,0c0h,002h,004h,000h,000h	; d61b  ....`@....@.....
	defb 041h,0c3h,000h,008h,018h,000h,001h,003h,000h,030h,07ch,034h,05ch,030h,030h,010h	; d62b  A........0|4\00.
	defb 000h,000h,000h,000h,001h,003h,003h,061h,043h,00bh,009h,001h,009h,040h,0c0h,010h	; d63b  .......aC....@..
	defb 000h,000h,000h,0ech,076h,0feh,0eeh,07fh,053h,03fh,0beh,076h,0fah,0f8h,0ach,000h	; d64b  ....v...S?.v....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,060h,040h,000h,008h	; d65b  ............`@..
	defb 000h,000h,000h,000h,000h,000h,060h,078h,050h,03ch,0beh,074h,0f8h,070h,030h,020h	; d66b  ......`xP<.t.p0 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d67b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,070h,070h,070h,030h,020h	; d68b  .......... ppp0 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d69b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,020h	; d6ab  ..............0 
	defb 000h,000h,000h,000h,0c0h,0e0h,078h,0ffh,0ffh,01fh,0f8h,000h,000h,000h,000h,000h	; d6bb  ......x.........
	defb 000h,000h,000h,003h,002h,030h,020h,003h,0c1h,084h,00ch,000h,000h,000h,000h,000h	; d6cb  .....0 .........
	defb 000h,000h,000h,000h,010h,018h,01eh,01fh,01fh,007h,01eh,000h,000h,000h,000h,000h	; d6db  ................
	defb 00ch,008h,0c0h,080h,000h,000h,000h,0c0h,0f0h,0e0h,002h,006h,000h,010h,030h,000h	; d6eb  ..............0.
	defb 003h,002h,000h,000h,002h,003h,003h,003h,003h,000h,001h,000h,000h,000h,000h,001h	; d6fb  ................
	defb 000h,000h,018h,010h,000h,006h,0c4h,0f8h,0ffh,0fch,0c0h,004h,00ch,000h,081h,083h	; d70b  ................
	defb 000h,000h,000h,018h,010h,000h,000h,004h,008h,000h,000h,000h,000h,000h,001h,003h	; d71b  ................
	defb 0c0h,080h,00ch,008h,040h,060h,079h,07fh,07fh,01ch,078h,000h,010h,030h,000h,000h	; d72b  ....@`y...x..0..
	defb 000h,000h,000h,003h,002h,004h,000h,002h,060h,040h,003h,000h,000h,000h,001h,003h	; d73b  ........`@......
	defb 030h,020h,000h,000h,000h,000h,009h,08fh,0afh,02ch,018h,000h,000h,000h,000h,000h	; d74b  0 .......,......
	defb 000h,006h,004h,000h,000h,034h,020h,002h,000h,000h,003h,0c0h,080h,010h,030h,000h	; d75b  .....4 .......0.
	defb 000h,000h,000h,000h,018h,000h,000h,098h,0a0h,020h,0a4h,084h,018h,0c0h,000h,000h	; d76b  ......... ......
	defb 000h,008h,010h,000h,019h,010h,000h,003h,0d0h,080h,00ah,002h,000h,06eh,042h,000h	; d77b  .............nB.
	defb 000h,080h,080h,020h,044h,009h,081h,060h,004h,002h,068h,090h,0a0h,080h,000h,006h	; d78b  ... D..`..h.....
	defb 000h,000h,001h,00ah,000h,00ah,011h,032h,00bh,001h,00dh,018h,003h,015h,008h,000h	; d79b  .......2........
	defb 000h,000h,028h,044h,092h,0b4h,0ach,01eh,0f5h,045h,079h,0c4h,02ch,070h,000h,000h	; d7ab  ..(D.....Ey.,p..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d7bb  ................
	defb 000h,07fh,07bh,07bh,06ah,031h,03fh,01fh,01fh,01fh,00fh,00fh,007h,003h,000h,000h	; d7cb  ..{{j1?.........
	defb 001h,0ffh,0ffh,0ffh,0ffh,0fdh,0f8h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; d7db  ................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0fdh,0f8h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; d7eb  ................
	defb 001h,0ffh,0efh,0ffh,0efh,0ffh,0efh,0ffh,0eah,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; d7fb  ................
	defb 000h,0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; d80b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d81b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d82b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d83b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d84b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d85b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d86b  ................
	defb 000h,000h,000h,000h,000h	; d87b

; ----------------------------------------------------------------------
; DATOS mandos: 0xD880, la ranura del cartucho; 0xD881, teclado (0) o mando
;   (1)
;   0xd880..0xd882  (2 bytes)
DATA_mandos:
	defb 000h,000h	; d880

; ----------------------------------------------------------------------
; DATOS sprites_cubierta: Los 32 sprites del principio de la partida (0x46A3)
;   0xd882..0xd902  (128 bytes)
DATA_sprites_cubierta:
	defb 044h,070h,048h,006h	; d882
	defb 0d2h,000h,000h,000h	; d886
	defb 0d2h,000h,000h,008h	; d88a
	defb 0d2h,000h,000h,008h	; d88e
	defb 0d2h,000h,000h,008h	; d892
	defb 0d2h,000h,060h,00eh	; d896
	defb 0d2h,000h,000h,000h	; d89a
	defb 0d2h,000h,000h,000h	; d89e
	defb 0d2h,000h,000h,000h	; d8a2
	defb 0d2h,000h,000h,000h	; d8a6
	defb 0d2h,000h,000h,000h	; d8aa
	defb 0d2h,000h,000h,000h	; d8ae
	defb 0d2h,000h,000h,000h	; d8b2
	defb 0d2h,000h,000h,000h	; d8b6
	defb 0d2h,000h,000h,000h	; d8ba
	defb 0d2h,000h,000h,000h	; d8be
	defb 0d2h,000h,000h,000h	; d8c2
	defb 0d2h,000h,000h,000h	; d8c6
	defb 0d2h,000h,000h,000h	; d8ca
	defb 0d2h,000h,000h,000h	; d8ce
	defb 0d2h,000h,000h,000h	; d8d2
	defb 0d2h,000h,000h,000h	; d8d6
	defb 0d2h,000h,000h,000h	; d8da
	defb 0d2h,000h,000h,000h	; d8de
	defb 0d2h,000h,000h,000h	; d8e2
	defb 0d2h,000h,000h,000h	; d8e6
	defb 0d2h,000h,000h,000h	; d8ea
	defb 0d2h,000h,000h,000h	; d8ee
	defb 0d2h,000h,000h,000h	; d8f2
	defb 0d2h,000h,000h,000h	; d8f6
	defb 0d2h,000h,000h,000h	; d8fa
	defb 0d2h,000h,000h,000h	; d8fe

; ----------------------------------------------------------------------
; DATOS letra_hueco: El caracter vacio y los dos puntos, delante de la fuente
;   0xd902..0xd90a  (8 bytes)
DATA_letra_hueco:
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; d902  ........

; ----------------------------------------------------------------------
; DATOS letra_10: El numero 10 en una sola letra (0x43C4)
;   0xd90a..0xd912  (8 bytes)
DATA_letra_10:
	defb 000h,04fh,0c9h,049h,049h,049h,049h,0efh	; d90a  .O.IIII.

; ----------------------------------------------------------------------
; DATOS letras: 36 cifras y letras, el espacio, 8 trozos de nube, sol, lluvia
;   y rayo, el avion en dos letras y los dos puntos
;   0xd912..0xda92  (384 bytes)
DATA_letras:
	defb 000h,07fh,041h,041h,041h,041h,041h,07fh	; d912  ..AAAAA.
	defb 000h,008h,018h,008h,008h,008h,008h,01ch	; d91a  ........
	defb 000h,07fh,001h,001h,07fh,040h,040h,07fh	; d922  .....@@.
	defb 000h,07fh,001h,001h,07fh,001h,001h,07fh	; d92a  ........
	defb 000h,041h,041h,041h,07fh,001h,001h,001h	; d932  .AAA....
	defb 000h,07fh,040h,040h,07fh,001h,001h,07fh	; d93a  ..@@....
	defb 000h,07fh,040h,040h,07fh,041h,041h,07fh	; d942  ..@@.AA.
	defb 000h,07fh,001h,001h,001h,002h,002h,002h	; d94a  ........
	defb 000h,07fh,041h,041h,07fh,041h,041h,07fh	; d952  ..AA.AA.
	defb 000h,07fh,041h,041h,07fh,001h,001h,07fh	; d95a  ..AA....
	defb 000h,07fh,041h,041h,07fh,041h,041h,041h	; d962  ..AA.AAA
	defb 000h,07eh,041h,041h,07eh,041h,041h,07eh	; d96a  .~AA~AA~
	defb 000h,07fh,040h,040h,040h,040h,040h,07fh	; d972  ..@@@@@.
	defb 000h,07eh,041h,041h,041h,041h,041h,07eh	; d97a  .~AAAAA~
	defb 000h,07fh,040h,040h,07ch,040h,040h,07fh	; d982  ..@@|@@.
	defb 000h,07fh,040h,040h,07ch,040h,040h,040h	; d98a  ..@@|@@@
	defb 000h,07fh,040h,040h,047h,041h,041h,07fh	; d992  ..@@GAA.
	defb 000h,041h,041h,041h,07fh,041h,041h,041h	; d99a  .AAA.AAA
	defb 000h,038h,010h,010h,010h,010h,010h,038h	; d9a2  .8.....8
	defb 000h,00eh,004h,004h,004h,004h,044h,07ch	; d9aa  ......D|
	defb 000h,043h,04ch,070h,060h,070h,04ch,043h	; d9b2  .CLp`pLC
	defb 000h,040h,040h,040h,040h,040h,040h,07fh	; d9ba  .@@@@@@.
	defb 000h,063h,055h,049h,041h,041h,041h,041h	; d9c2  .cUIAAAA
	defb 000h,041h,061h,051h,049h,045h,043h,041h	; d9ca  .AaQIECA
	defb 000h,07fh,041h,041h,041h,041h,041h,07fh	; d9d2  ..AAAAA.
	defb 000h,07fh,041h,041h,07fh,040h,040h,040h	; d9da  ..AA.@@@
	defb 000h,07fh,041h,041h,049h,045h,07fh,001h	; d9e2  ..AAIE..
	defb 000h,07fh,041h,041h,07fh,044h,042h,041h	; d9ea  ..AA.DBA
	defb 000h,07fh,040h,040h,07fh,001h,001h,07fh	; d9f2  ..@@....
	defb 000h,07fh,049h,008h,008h,008h,008h,008h	; d9fa  ..I.....
	defb 000h,041h,041h,041h,041h,041h,041h,07fh	; da02  .AAAAAA.
	defb 000h,041h,041h,041h,041h,041h,022h,01ch	; da0a  .AAAAA".
	defb 000h,041h,041h,041h,041h,049h,055h,063h	; da12  .AAAAIUc
	defb 000h,041h,022h,014h,008h,014h,022h,041h	; da1a  .A"..."A
	defb 000h,041h,041h,022h,014h,008h,008h,008h	; da22  .AA"....
	defb 000h,07fh,001h,002h,00ch,010h,020h,07fh	; da2a  ...... .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da32  ........
	defb 000h,000h,00dh,032h,050h,040h,03fh,000h	; da3a  ...2P@?.
	defb 000h,0c0h,020h,030h,048h,008h,0f0h,000h	; da42  .. 0H...
	defb 001h,01fh,072h,0cdh,0afh,0bfh,0c0h,07fh	; da4a  ..r.....
	defb 0e0h,030h,0d8h,0cch,0b4h,0f4h,00ch,0f8h	; da52  .0......
	defb 092h,054h,028h,0c6h,028h,054h,092h,000h	; da5a  .T(.(T..
	defb 010h,010h,038h,05ah,052h,0e7h,0e7h,052h	; da62  ..8ZR..R
	defb 00ch,018h,030h,078h,03ch,01ch,030h,060h	; da6a  ..0x<.0`
	defb 000h,054h,038h,07ch,038h,054h,000h,000h	; da72  .T8|8T..
	defb 000h,000h,000h,000h,01fh,0ffh,07fh,000h	; da7a  ........
	defb 000h,003h,007h,01fh,0feh,0feh,0fch,000h	; da82  ........
	defb 000h,008h,008h,000h,000h,008h,008h,000h	; da8a  ........

; ----------------------------------------------------------------------
; DATOS carta_pequenia: Hueco para las islas en 16 x 16 puntos (0x5154)
;   0xda92..0xdab2  (32 bytes)
DATA_carta_pequenia:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daa2  ................

; ----------------------------------------------------------------------
; DATOS letra_guion: Un caracter suelto, 7E 00 00 7E
;   0xdab2..0xdaba  (8 bytes)
DATA_letra_guion:
	defb 000h,000h,07eh,000h,000h,07eh,000h,000h	; dab2  ..~..~..

; ----------------------------------------------------------------------
; DATOS sprites_ascensor: El avion pequenio, en cuatro tamanios (0x5084)
;   0xdaba..0xdb3a  (128 bytes)
DATA_sprites_ascensor:
	defb 000h,000h,001h,001h,001h,001h,005h,005h,00dh,01dh,03dh,07dh,03dh,000h,001h,003h	; daba  ..........=}=...
	defb 080h,080h,0c0h,0c0h,0c0h,0c0h,0d0h,0d0h,0d8h,0dch,0deh,0dfh,0deh,080h,0c0h,0e0h	; daca  ................
	defb 000h,000h,001h,001h,001h,005h,005h,00dh,01dh,03dh,01dh,001h,001h,003h,000h,000h	; dada  .........=......
	defb 000h,000h,080h,080h,080h,0a0h,0a0h,0b0h,0b8h,0bch,0b8h,080h,080h,0c0h,000h,000h	; daea  ................
	defb 000h,000h,000h,000h,000h,000h,002h,002h,006h,006h,000h,001h,000h,000h,000h,000h	; dafa  ................
	defb 000h,000h,000h,000h,080h,080h,0a0h,0a0h,0b0h,0b0h,080h,0c0h,000h,000h,000h,000h	; db0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; db1a  ................
	defb 000h,000h,000h,000h,000h,000h,080h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h	; db2a  ................

; ----------------------------------------------------------------------
; DATOS centros_de_aguja: La X del centro de cada una: 20, 52 y 220
;   0xdb3a..0xdb3d  (3 bytes)
DATA_centros_de_aguja:
	defb 014h,034h,0dch	; db3a

; ----------------------------------------------------------------------
; DATOS cuarto_de_circulo: 9 x coseno, de 0 a 90 grados en 16 pasos
;   0xdb3d..0xdb4e  (17 bytes)
DATA_cuarto_de_circulo:
	defb 009h,009h,009h,009h,008h,008h,007h,007h,006h,006h,005h,004h,003h,003h,002h,001h	; db3d  ................
	defb 000h	; db4d

; ----------------------------------------------------------------------
; DATOS tiempo_por_hora: Tres dibujos por hora, de las 0 a las 9 (0x5126)
;   0xdb4e..0xdb6c  (30 bytes)
DATA_tiempo_por_hora:
	defb 029h,024h,024h	; db4e
	defb 029h,025h,026h	; db51
	defb 025h,026h,024h	; db54
	defb 027h,028h,024h	; db57
	defb 027h,028h,02ah	; db5a
	defb 027h,028h,02bh	; db5d
	defb 027h,028h,02ch	; db60
	defb 02ch,02ah,024h	; db63
	defb 02ch,02bh,024h	; db66
	defb 02ch,02ch,024h	; db69

; ----------------------------------------------------------------------
; DATOS pasos_viejos: 24 veces 10 y una vuelta de 16 pasos (4, 3, 2, 1, 0,
;   -1...). No la lee nada de lo ejecutado
;   0xdb6c..0xdb94  (40 bytes)
DATA_pasos_viejos:
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; db6c  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,004h,003h,002h,001h,000h,0ffh,0feh,0fdh	; db7c  ................
	defb 0fch,0fdh,0feh,0ffh,000h,001h,002h,003h	; db8c  ........

; ----------------------------------------------------------------------
; DATOS plazas: Que avion lleva cada uno de los tres sprites de cubierta
;   0xdb94..0xdb97  (3 bytes)
DATA_plazas:
	defb 000h,000h,000h	; db94

; ----------------------------------------------------------------------
; DATOS marcador: Ocho cifras del marcador, y una de sobra
;   0xdb97..0xdba0  (9 bytes)
DATA_marcador:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; db97  .........

; ----------------------------------------------------------------------
; DATOS reloj: HH MM SS, una cifra por byte
;   0xdba0..0xdba6  (6 bytes)
DATA_reloj:
	defb 000h,000h,000h,000h,000h,000h	; dba0

; ----------------------------------------------------------------------
; DATOS reloj_pintado: Lo mismo con los dos puntos
;   0xdba6..0xdbae  (8 bytes)
DATA_reloj_pintado:
	defb 000h,000h,02fh,000h,000h,02fh,000h,000h	; dba6  ../../..

; ----------------------------------------------------------------------
; DATOS mapa_y_esquina: El mapa en uso y la esquina de las islas en el mar
;   0xdbae..0xdbb3  (5 bytes)
DATA_mapa_y_esquina:
	defb 000h,000h,000h,000h,000h	; dbae

; ----------------------------------------------------------------------
; DATOS mapa_en_uso: Las 256 casillas; bit 7, fotografiada
;   0xdbb3..0xdcb5  (258 bytes)
DATA_mapa_en_uso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dca3  ................
	defb 000h,000h	; dcb3

; ----------------------------------------------------------------------
; DATOS a_remolque: 0xDCB5, el avion a remolque; los tres siguientes, los
;   aparcados en 3, 2 y 1
;   0xdcb5..0xdcb9  (4 bytes)
DATA_a_remolque:
	defb 000h,000h,000h,000h	; dcb5

; ----------------------------------------------------------------------
; DATOS que_pantalla: 0, cubierta; 1, carta; 2, islas
;   0xdcb9..0xdcba  (1 bytes)
DATA_que_pantalla:
	defb 000h	; dcb9

; ----------------------------------------------------------------------
; DATOS columnas_de_avion: Doce tablas de diez bytes, una por avion
;   0xdcba..0xdd32  (120 bytes)
DATA_columnas_de_avion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcba  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcc4  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcce  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcd8  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dce2  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcec  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcf6  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd00  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd0a  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd14  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd1e  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd28  ..........

; ----------------------------------------------------------------------
; DATOS cola: Los aviones que esperan abajo, por orden
;   0xdd32..0xdd3c  (10 bytes)
DATA_cola:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd32  ..........

; ----------------------------------------------------------------------
; DATOS aceleradores: De -2 a 3
;   0xdd3c..0xdd46  (10 bytes)
DATA_aceleradores:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd3c  ..........

; ----------------------------------------------------------------------
; DATOS estado_inicial: Los diez estados del principio (bit 7: en el taller) y
;   lo que tarda cada uno
;   0xdd46..0xdd5a  (20 bytes)
DATA_estado_inicial:
	defb 000h,001h,002h,083h,084h,085h,086h,087h,088h,089h	; dd46  ..........
	defb 000h,000h,000h,010h,020h,030h,050h,070h,0a0h,0b8h	; dd50  .... 0Pp..

; ----------------------------------------------------------------------
; DATOS color_de_clase: 5, caza; 13, explorador; 12, bombardero
;   0xdd5a..0xdd64  (10 bytes)
DATA_color_de_clase:
	defb 050h,050h,050h,050h,0d0h,0d0h,0d0h,0d0h,0c0h,0c0h	; dd5a  PPPP......

; ----------------------------------------------------------------------
; DATOS barco: Sitio, paso, rumbo, velocidad y si esta en la zona de las islas
;   0xdd64..0xdd70  (12 bytes)
DATA_barco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd64  ............

; ----------------------------------------------------------------------
; DATOS danio: Los puntos de danio y el dibujo de la barra
;   0xdd70..0xdd7a  (10 bytes)
DATA_danio:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; dd70  ..........

; ----------------------------------------------------------------------
; DATOS antena: El sprite de la antena
;   0xdd7a..0xdd8a  (16 bytes)
DATA_antena:
	defb 05ah,067h,0c0h,001h,05ah,067h,0c0h,001h,0d2h,000h,000h,000h,000h,000h,000h,000h	; dd7a  Zg..Zg..........

; ----------------------------------------------------------------------
; DATOS sprites_guardados: Los sprites de la cubierta mientras se mira otra
;   pantalla
;   0xdd8a..0xde0a  (128 bytes)
DATA_sprites_guardados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddfa  ................

; ----------------------------------------------------------------------
; DATOS trampa_puesta: FF: el enemigo no derriba (0x4397)
;   0xde0a..0xde0b  (1 bytes)
DATA_trampa_puesta:
	defb 000h	; de0a

; ----------------------------------------------------------------------
; DATOS reloj_parado: La hora mientras dura la pausa
;   0xde0b..0xde11  (6 bytes)
DATA_reloj_parado:
	defb 000h,000h,000h,000h,000h,000h	; de0b

; ----------------------------------------------------------------------
; DATOS letrero_pausa: PAUSED y su hueco
;   0xde11..0xde1f  (14 bytes)
DATA_letrero_pausa:
	defb 050h,041h,055h,053h,045h,044h,024h,05bh,05bh,05bh,05bh,05bh,05bh,024h	; de11  PAUSED$[[[[[[$

; ----------------------------------------------------------------------
; DATOS sitios_de_pausa: Color, columna y fila en cada pantalla
;   0xde1f..0xde28  (9 bytes)
DATA_sitios_de_pausa:
	defb 01ch,00eh,00fh	; de1f
	defb 011h,00eh,017h	; de22
	defb 011h,00eh,017h	; de25

; ----------------------------------------------------------------------
; DATOS blanco: X e Y del blanco en las islas
;   0xde28..0xde2a  (2 bytes)
DATA_blanco:
	defb 000h,000h	; de28

; ----------------------------------------------------------------------
; DATOS salidas: Las cuatro esquinas de las que puede salir el barco: X, y
;   luego Y
;   0xde2a..0xde3a  (16 bytes)
DATA_salidas:
	defw 01000h,07000h,01000h,07000h	; de2a  -> DATA_mapas 0x7000 DATA_mapas 0x7000
	defw 00800h,00800h,06800h,06800h	; de32  -> DATA_cuadro_nueva_york_color DATA_cuadro_nueva_york_color 0x6800 0x6800

; ----------------------------------------------------------------------
; DATOS viento_y_cuentas
;   0xde3a..0xde45  (11 bytes)
DATA_viento_y_cuentas:
	defb 0ffh,000h,000h,000h,001h,010h,001h,010h,000h,0ffh,0ffh	; de3a  ...........

; ----------------------------------------------------------------------
; DATOS agujas: Las tres rectas pintadas ahora: dos puntas cada una
;   0xde45..0xde51  (12 bytes)
DATA_agujas:
	defb 000h,000h,001h,001h	; de45
	defb 000h,000h,001h,001h	; de49
	defb 000h,000h,001h,001h	; de4d

; ----------------------------------------------------------------------
; DATOS cuenta_y_voces: La cuenta del barco, y las cuatro voces del borde del
;   mar (0x4A49)
;   0xde51..0xde56  (5 bytes)
DATA_cuenta_y_voces:
	defb 0ffh,000h,003h,004h,005h	; de51

; ----------------------------------------------------------------------
; DATOS pasos_del_barco: 16 pasos, en palabras; la Y empieza 8 mas alla
;   0xde56..0xde76  (32 bytes)
DATA_pasos_del_barco:
	defw 0fffch,0fffdh,0fffeh,0ffffh	; de56
	defw 00000h,00001h,00002h,00003h	; de5e  -> DATA_relleno_vectores 0x0001 0x0002 0x0003
	defw 00004h,00003h,00002h,00001h	; de66
	defw 00000h,0ffffh,0fffeh,0fffdh	; de6e  -> DATA_relleno_vectores 0xffff 0xfffe 0xfffd

; ----------------------------------------------------------------------
; DATOS topes_del_reloj: La cuenta, y 10 10 6 10 6 10
;   0xde76..0xde7d  (7 bytes)
DATA_topes_del_reloj:
	defb 0feh,00ah,00ah,006h,00ah,006h,00ah	; de76

; ----------------------------------------------------------------------
; DATOS segundo_pintado
;   0xde7d..0xde7e  (1 bytes)
DATA_segundo_pintado:
	defb 002h	; de7d

; ----------------------------------------------------------------------
; DATOS sonido_motor: 14 registros del PSG (0x4CB7)
;   0xde7e..0xde8c  (14 bytes)
DATA_sonido_motor:
	defb 032h,003h,000h,000h,000h,000h,01fh,0beh,010h,000h,000h,040h,000h,00ah	; de7e  2..........@..

; ----------------------------------------------------------------------
; DATOS motor_en_marcha
;   0xde8c..0xde8d  (1 bytes)
DATA_motor_en_marcha:
	defb 000h	; de8c

; ----------------------------------------------------------------------
; DATOS orillas: Por donde puede ir el camion: ocho limites izquierdos y ocho
;   derechos por filas, 21 de arriba y 21 de abajo por columnas
;   0xde8d..0xdec7  (58 bytes)
DATA_orillas:
	defb 047h,02ch,028h,028h,028h,028h,03ch,060h	; de8d  G,((((<`
	defb 0a5h,0b3h,0c1h,0cfh,0cfh,0b0h,0ach,090h	; de95  ........
	defb 027h,027h,027h,020h,01fh,01fh,01eh,01eh,01dh,01dh,01ch,01ch,01bh,01bh,01ah,025h,025h,02bh,02fh,032h,034h	; de9d  ''' ...........%%+/24
	defb 047h,047h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,046h,044h,043h,040h,03eh	; deb2  GGOOOOOOOOOOOOOOFDC@>

; ----------------------------------------------------------------------
; DATOS ascensor_y_faena
;   0xdec7..0xdecf  (8 bytes)
DATA_ascensor_y_faena:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dec7  ........

; ----------------------------------------------------------------------
; DATOS plazas_de_cubierta: Columna y fila de las tres: (12, 7), (15, 7) y
;   (18, 7)
;   0xdecf..0xded5  (6 bytes)
DATA_plazas_de_cubierta:
	defb 00ch,007h	; decf
	defb 00fh,007h	; ded1
	defb 012h,007h	; ded3

; ----------------------------------------------------------------------
; DATOS hora_del_tiempo_y_colores: La hora pintada y los colores de los
;   dibujos del tiempo
;   0xded5..0xdedf  (10 bytes)
DATA_hora_del_tiempo_y_colores:
	defb 000h,011h,0f1h,0f1h,0d1h,0d1h,0b1h,071h,0c1h,0f1h	; ded5  .......q..

; ----------------------------------------------------------------------
; DATOS explosion_en_marcha
;   0xdedf..0xdee7  (8 bytes)
DATA_explosion_en_marcha:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dedf  ........

; ----------------------------------------------------------------------
; DATOS sonido_explosion: 14 registros del PSG (0x543A), y si hay parpadeo
;   0xdee7..0xdef6  (15 bytes)
DATA_sonido_explosion:
	defb 000h,000h,000h,000h,000h,004h,01dh,09fh,000h,000h,010h,000h,03ch,000h,000h	; dee7  ............<..

; ======================================================================
; CODIGO 0xdef6..0xdef7  (1 bytes)
; ======================================================================


L_DEF6:
	ret			;def6

; ----------------------------------------------------------------------
; DATOS gancho_guardado: El resto del gancho H.KEYI que habia (0x545A)
;   0xdef7..0xdefb  (4 bytes)
DATA_gancho_guardado:
	defb 0c9h,0c9h,0c9h,0c9h	; def7

; ----------------------------------------------------------------------
; DATOS parpadeo: Los dos sprites que parpadean: direccion y Y
;   0xdefb..0xdf02  (7 bytes)
DATA_parpadeo:
	defb 000h,000h,01bh,0d2h,000h,01bh,0d2h	; defb

; ----------------------------------------------------------------------
; DATOS sitio_del_remolque: Para los ocho rumbos, cuanto se separa el avion
;   del camion: dY, dX
;   0xdf02..0xdf12  (16 bytes)
DATA_sitio_del_remolque:
	defb 0f8h,000h	; df02
	defb 0fah,006h	; df04
	defb 000h,008h	; df06
	defb 006h,006h	; df08
	defb 008h,000h	; df0a
	defb 006h,0fah	; df0c
	defb 000h,0f8h	; df0e
	defb 0fah,0fah	; df10

; ----------------------------------------------------------------------
; DATOS vuelo_variables
;   0xdf12..0xdf1e  (12 bytes)
DATA_vuelo_variables:
	defb 000h,00ah,00ah,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; df12  ............

; ----------------------------------------------------------------------
; DATOS pasos_de_avion: 16 pasos en X y, 16 mas alla, su signo; la Y empieza
;   en el 12
;   0xdf1e..0xdf3e  (32 bytes)
DATA_pasos_de_avion:
	defb 000h,001h,002h,003h,004h,003h,002h,001h,000h,0ffh,0feh,0fdh,0fch,0fdh,0feh,0ffh	; df1e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; df2e  ................

; ----------------------------------------------------------------------
; DATOS fuente_y_mando
;   0xdf3e..0xdf41  (3 bytes)
DATA_fuente_y_mando:
	defb 000h,000h,000h	; df3e

; ----------------------------------------------------------------------
; DATOS bits_de_palanca: De GTSTCK a bits (0x5A27)
;   0xdf41..0xdf4b  (10 bytes)
DATA_bits_de_palanca:
	defb 000h,004h,006h,002h,00ah,008h,009h,001h,005h,000h	; df41  ..........

; ======================================================================
; CODIGO 0xdf4b..0xdf62  (23 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TRUCOS CON LA PILA =====
; Un `call DF4B` al principio de una rutina hace que todos los registros menos A vuelvan intactos. Saca la direccion de vuelta, guarda los registros y llama desde aqui al resto de la rutina; cuando esta acaba, los recupera y vuelve al que la llamo. El `call` de 0xDF57 se escribe sobre la marcha: esto corre en la RAM.
; ----------------------------------------------------------------------
guarda_todo:		; que los registros, salvo A, vuelvan como estaban
	ex (sp),hl			;df4b
	ld (0df58h),hl		;df4c   ; la direccion se mete en el call de mas abajo
	pop hl			;df4f
	push bc			;df50   ; a la pila
	push de			;df51
	push hl			;df52
	push ix		;df53
	push iy		;df55
	call 00000h		;df57   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | el resto de la rutina que ha llamado aqui
	pop iy		;df5a   ; y a su sitio
	pop ix		;df5c
	pop hl			;df5e
	pop de			;df5f
	pop bc			;df60
	ret			;df61

; ----------------------------------------------------------------------
; DATOS recta_variables
;   0xdf62..0xdf6f  (13 bytes)
DATA_recta_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df62  .............

; ----------------------------------------------------------------------
; DATOS tabla_de_voces: Principio y final de las once grabaciones (0x5C4D)
;   0xdf6f..0xdf9b  (44 bytes)
DATA_tabla_de_voces:
	defw 01d21h,02281h	; df6f  -> DATA_voz_0 0x2281
	defw 02bb2h,0321ch	; df73  -> DATA_voz_1 0x321c
	defw 02282h,025d8h	; df77  -> DATA_voz_2 0x25d8
	defw 0948fh,0977eh	; df7b  -> DATA_voz_3 0x977e
	defw 08500h,08697h	; df7f  -> DATA_voz_4 0x8697
	defw 0321dh,037aah	; df83  -> DATA_voz_5 0x37aa
	defw 08698h,08bb0h	; df87  -> DATA_voz_6 0x8bb0
	defw 025d9h,02bb1h	; df8b  -> DATA_voz_7 0x2bb1
	defw 0908fh,0948eh	; df8f  -> DATA_voz_8 0x948e
	defw 01800h,01d20h	; df93  -> DATA_voz_9 0x1d20
	defw 08bb1h,0908eh	; df97  -> DATA_voz_10 0x908e

; ----------------------------------------------------------------------
; DATOS psg_guardado_y_cursor
;   0xdf9b..0xdfc0  (37 bytes)
DATA_psg_guardado_y_cursor:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dfab  ................
	defb 000h,000h,000h,000h,001h	; dfbb

; ----------------------------------------------------------------------
; DATOS colores_carta: 32 colores de SCREEN 1 (0x5FFE)
;   0xdfc0..0xdfe0  (32 bytes)
DATA_colores_carta:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,034h,034h,034h,034h,034h,0c3h,0c3h,013h,013h,043h,043h	; dfc0  .....44444....CC
	defb 043h,0c3h,0e4h,0e4h,041h,061h,061h,071h,041h,041h,0f1h,0f1h,0f1h,0e4h,0e4h,0e4h	; dfd0  C...AaaqAA......

; ----------------------------------------------------------------------
; DATOS caracteres_carta_1: Dos puntos, cuadro lleno y vacio
;   0xdfe0..0xdff8  (24 bytes)
DATA_caracteres_carta_1:
	defb 000h,008h,008h,000h,000h,008h,008h,000h	; dfe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dfe8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dff0  ........

; ----------------------------------------------------------------------
; DATOS caracteres_costa: Caracteres 28 a 35: las 14 formas de la costa.
;   Tambien van a los 92 a 9F, con otro color
;   0xdff8..0xe068  (112 bytes)
DATA_caracteres_costa:
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; dff8  ........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; e000  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; e008  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; e010  ........
	defb 0ffh,0fch,0f0h,0c0h,000h,000h,000h,000h	; e018  ........
	defb 0ffh,03fh,00fh,003h,000h,000h,000h,000h	; e020  .?......
	defb 000h,003h,00fh,03fh,0ffh,0ffh,0ffh,0ffh	; e028  ...?....
	defb 000h,0c0h,0f0h,0fch,0ffh,0ffh,0ffh,0ffh	; e030  ........
	defb 000h,000h,000h,000h,0c0h,0f0h,0fch,0ffh	; e038  ........
	defb 000h,000h,000h,000h,003h,00fh,03fh,0ffh	; e040  ......?.
	defb 0ffh,0ffh,0ffh,0ffh,03fh,00fh,003h,000h	; e048  ....?...
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h,000h	; e050  ........
	defb 0f0h,0f0h,0e0h,0e0h,0c0h,0c0h,080h,080h	; e058  ........
	defb 00fh,00fh,007h,007h,003h,003h,001h,001h	; e060  ........

; ----------------------------------------------------------------------
; DATOS caracteres_tierra: Caracteres 36 a 8F: las casillas del mapa. Los 24
;   primeros van tambien a los E8 a FF
;   0xe068..0xe338  (720 bytes)
DATA_caracteres_tierra:
	defb 00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh	; e068  ....??..
	defb 0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh	; e070  ........
	defb 080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h	; e078  ........
	defb 001h,001h,003h,003h,007h,007h,00fh,00fh	; e080  ........
	defb 07fh,07fh,03fh,03fh,01fh,01fh,00fh,00fh	; e088  ..??....
	defb 0feh,0feh,0fch,0fch,0f8h,0f8h,0f0h,0f0h	; e090  ........
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; e098  ........
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; e0a0  ..?.....
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh	; e0a8  .....?..
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh	; e0b0  ........
	defb 0ffh,07eh,000h,000h,000h,000h,000h,000h	; e0b8  .~......
	defb 000h,000h,000h,000h,000h,000h,07eh,0ffh	; e0c0  ......~.
	defb 080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h	; e0c8  ........
	defb 001h,003h,003h,003h,003h,003h,003h,001h	; e0d0  ........
	defb 000h,000h,000h,000h,001h,003h,007h,00fh	; e0d8  ........
	defb 000h,000h,000h,000h,080h,0c0h,0e0h,0f0h	; e0e0  ........
	defb 00fh,007h,003h,001h,000h,000h,000h,000h	; e0e8  ........
	defb 0f0h,0e0h,0c0h,080h,000h,000h,000h,000h	; e0f0  ........
	defb 0f0h,0f8h,0fch,0feh,0ffh,0ffh,0ffh,0ffh	; e0f8  ........
	defb 00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh	; e100  ..?.....
	defb 0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh,00fh	; e108  .....?..
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f0h	; e110  ........
	defb 080h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h	; e118  ........
	defb 001h,003h,007h,007h,007h,007h,003h,001h	; e120  ........
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h	; e128  .U.U.U.U
	defb 055h,0aah,055h,0aah,055h,0aah,055h,0aah	; e130  U.U.U.U.
	defb 000h,001h,00eh,010h,020h,021h,042h,044h	; e138  .... !BD
	defb 000h,0f8h,006h,001h,000h,0e0h,01ch,003h	; e140  ........
	defb 000h,000h,000h,080h,070h,00ch,002h,081h	; e148  ....p...
	defb 028h,024h,022h,012h,00ch,0c0h,0c3h,003h	; e150  ($".....
	defb 044h,044h,042h,042h,031h,009h,004h,004h	; e158  DDBB1...
	defb 000h,038h,046h,041h,020h,020h,090h,048h	; e160  .8FA  .H
	defb 060h,018h,004h,084h,042h,022h,021h,011h	; e168  `...B"!.
	defb 080h,080h,040h,040h,020h,020h,020h,020h	; e170  ..@@    
	defb 002h,002h,002h,002h,001h,001h,000h,000h	; e178  ........
	defb 026h,020h,010h,010h,00ch,003h,080h,070h	; e180  & .....p
	defb 0c9h,032h,002h,031h,0c9h,006h,000h,0f9h	; e188  .2.1....
	defb 080h,081h,0c2h,07ch,021h,01eh,008h,004h	; e190  ...|!...
	defb 060h,090h,010h,021h,0c8h,007h,016h,001h	; e198  `..!....
	defb 00fh,000h,000h,000h,000h,000h,000h,000h	; e1a0  ........
	defb 006h,000h,000h,000h,000h,000h,000h,000h	; e1a8  ........
	defb 000h,0cfh,030h,010h,0c9h,026h,010h,008h	; e1b0  ..0..&..
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; e1b8  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; e1c0  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; e1c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; e1d0  ........
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; e1d8  ..... @.
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; e1e0  .@ .....
	defb 0c0h,020h,010h,010h,010h,010h,020h,0c0h	; e1e8  . .... .
	defb 003h,004h,008h,008h,008h,008h,004h,003h	; e1f0  ........
	defb 081h,081h,042h,03ch,000h,000h,000h,000h	; e1f8  ..B<....
	defb 000h,000h,000h,000h,03ch,042h,081h,081h	; e200  ....<B..
	defb 001h,001h,002h,002h,004h,004h,008h,0ffh	; e208  ........
	defb 0ffh,008h,004h,004h,002h,002h,001h,001h	; e210  ........
	defb 083h,08ch,0b0h,0c0h,080h,080h,080h,080h	; e218  ........
	defb 0c1h,031h,00dh,003h,001h,001h,001h,001h	; e220  .1......
	defb 0f8h,004h,002h,001h,001h,001h,001h,001h	; e228  ........
	defb 080h,080h,080h,080h,080h,040h,020h,01fh	; e230  .....@ .
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; e238  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; e240  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; e248  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; e250  ........
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; e258  ..... @.
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; e260  .@ .....
	defb 0c0h,020h,010h,010h,010h,010h,020h,0c0h	; e268  . .... .
	defb 003h,004h,008h,008h,008h,008h,004h,003h	; e270  ........
	defb 081h,081h,042h,03ch,000h,000h,000h,000h	; e278  ..B<....
	defb 000h,000h,000h,000h,03ch,042h,081h,081h	; e280  ....<B..
	defb 001h,001h,002h,002h,004h,004h,008h,0ffh	; e288  ........
	defb 0ffh,008h,004h,004h,002h,002h,001h,001h	; e290  ........
	defb 083h,08ch,0b0h,0c0h,080h,080h,080h,080h	; e298  ........
	defb 0c1h,031h,00dh,003h,001h,001h,001h,001h	; e2a0  .1......
	defb 0f8h,004h,002h,001h,001h,001h,001h,001h	; e2a8  ........
	defb 080h,080h,080h,080h,080h,040h,020h,01fh	; e2b0  .....@ .
	defb 000h,038h,038h,038h,038h,038h,000h,000h	; e2b8  .88888..
	defb 000h,004h,00eh,01fh,03eh,01ch,008h,000h	; e2c0  ....>...
	defb 000h,000h,03eh,03eh,03eh,000h,000h,000h	; e2c8  ..>>>...
	defb 000h,010h,038h,07ch,03eh,01ch,008h,000h	; e2d0  ..8|>...
	defb 049h,051h,004h,022h,010h,0c4h,014h,021h	; e2d8  IQ."...!
	defb 012h,041h,02ah,040h,095h,020h,089h,03fh	; e2e0  .A*@. .?
	defb 025h,082h,028h,08dh,026h,053h,003h,0a5h	; e2e8  %.(.&S..
	defb 000h,076h,076h,076h,076h,070h,070h,000h	; e2f0  .vvvvpp.
	defb 002h,098h,03eh,07eh,07ch,03ah,018h,040h	; e2f8  ..>~|:.@
	defb 002h,050h,014h,079h,038h,07dh,010h,080h	; e300  .P.y8}..
	defb 000h,066h,0f6h,0f0h,060h,006h,006h,000h	; e308  .f..`...
	defb 000h,003h,01bh,018h,000h,066h,066h,000h	; e310  .....ff.
	defb 006h,006h,018h,018h,0cch,0cch,030h,030h	; e318  ......00
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h	; e320  .U.U.U.U
	defb 0a0h,050h,0a0h,050h,0a0h,050h,0a0h,050h	; e328  .P.P.P.P
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e330  ........

; ----------------------------------------------------------------------
; DATOS caracteres_mar: Caracteres 90 a AF: 90 el agua y 91 la tierra sin
;   fotografiar
;   0xe338..0xe438  (256 bytes)
DATA_caracteres_mar:
	defb 000h,000h,008h,014h,062h,042h,000h,000h	; e338  ....bB..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e340  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e348  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e350  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e358  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e360  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e368  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e370  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e378  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e380  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e388  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e390  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e398  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3b0  ........
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; e3b8  <<<<<<<<
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; e3c0  ........
	defb 000h,000h,03fh,03fh,03fh,03fh,03ch,03ch	; e3c8  ..????<<
	defb 000h,000h,0fch,0fch,0fch,0fch,03ch,03ch	; e3d0  ......<<
	defb 03ch,03ch,03fh,03fh,03fh,03fh,000h,000h	; e3d8  <<????..
	defb 03ch,03ch,0fch,0fch,0fch,0fch,000h,000h	; e3e0  <<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3f0  ........
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; e3f8  <<<<<<<<
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; e400  ........
	defb 000h,000h,03fh,03fh,03fh,03fh,03ch,03ch	; e408  ..????<<
	defb 000h,000h,0fch,0fch,0fch,0fch,03ch,03ch	; e410  ......<<
	defb 03ch,03ch,03fh,03fh,03fh,03fh,000h,000h	; e418  <<????..
	defb 03ch,03ch,0fch,0fch,0fch,0fch,000h,000h	; e420  <<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e428  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e430  ........

; ----------------------------------------------------------------------
; DATOS caracteres_barra: Caracteres B0 a B7: las barras de combustible
;   0xe438..0xe478  (64 bytes)
DATA_caracteres_barra:
	defb 000h,000h,000h,000h,000h,000h,000h,0a5h	; e438  ........
	defb 000h,000h,000h,000h,000h,000h,0a5h,0c9h	; e440  ........
	defb 000h,000h,000h,000h,000h,0a5h,0c9h,093h	; e448  ........
	defb 000h,000h,000h,000h,0a5h,0c9h,093h,0a5h	; e450  ........
	defb 000h,000h,000h,0a5h,0c9h,093h,0a5h,0c9h	; e458  ........
	defb 000h,000h,0a5h,0c9h,093h,0a5h,0c9h,093h	; e460  ........
	defb 000h,0a5h,0c9h,093h,0a5h,0c9h,093h,0a5h	; e468  ........
	defb 0a5h,0c9h,093h,0a5h,0c9h,093h,0a5h,0c9h	; e470  ........

; ----------------------------------------------------------------------
; DATOS caracteres_cartas: Caracteres B8 a CF
;   0xe478..0xe538  (192 bytes)
DATA_caracteres_cartas:
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; e478  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; e480  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; e488  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; e490  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e498  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4b8  ........
	defb 000h,000h,000h,001h,001h,001h,003h,000h	; e4c0  ........
	defb 080h,080h,084h,0c6h,0c5h,0c4h,0e4h,080h	; e4c8  ........
	defb 000h,000h,080h,080h,080h,080h,080h,000h	; e4d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4e0  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; e4e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4f8  ........
	defb 000h,000h,000h,000h,000h,002h,002h,00eh	; e500  ........
	defb 080h,080h,080h,080h,080h,0a0h,0a0h,0b8h	; e508  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e510  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e518  ........
	defb 000h,03fh,000h,00eh,002h,002h,000h,000h	; e520  .?......
	defb 080h,0feh,080h,0b8h,0a0h,0a0h,080h,080h	; e528  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e530  ........

; ----------------------------------------------------------------------
; DATOS carta_grande: Hueco para las islas en 32 x 32 puntos (0x5154): los
;   caracteres D0 a DF
;   0xe538..0xe5b9  (129 bytes)
DATA_carta_grande:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e538  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e548  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e558  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e568  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e578  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e588  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e598  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5a8  ................
	defb 000h	; e5b8

; ----------------------------------------------------------------------
; DATOS sprite_mira: La mira del cursor en la carta
;   0xe5b9..0xe5d9  (32 bytes)
DATA_sprite_mira:
	defb 0e3h,081h,080h,000h,000h,000h,081h,0c3h,081h,000h,000h,000h,080h,081h,0e3h,000h	; e5b9  ................
	defb 08eh,002h,002h,000h,000h,000h,002h,006h,002h,000h,000h,000h,002h,002h,08eh,000h	; e5c9  ................

; ----------------------------------------------------------------------
; DATOS rumbo_variables
;   0xe5d9..0xe5e3  (10 bytes)
DATA_rumbo_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5d9  ..........

; ----------------------------------------------------------------------
; DATOS flechas_8x8: 16 rumbos de 8 x 8 (0x62AB)
;   0xe5e3..0xe663  (128 bytes)
DATA_flechas_8x8:
	defb 000h,010h,010h,038h,038h,07ch,07ch,000h	; e5e3  ...88||.
	defb 000h,004h,00ch,01ch,03ch,03ch,01ch,000h	; e5eb  ....<<..
	defb 000h,00ch,03ch,078h,078h,030h,000h,000h	; e5f3  ..<xx0..
	defb 000h,000h,07eh,07ch,078h,030h,000h,000h	; e5fb  ..~|x0..
	defb 000h,060h,078h,07eh,078h,060h,000h,000h	; e603  .`x~x`..
	defb 000h,000h,030h,078h,07ch,07eh,000h,000h	; e60b  ..0x|~..
	defb 000h,030h,078h,078h,03ch,00ch,000h,000h	; e613  .0xx<...
	defb 000h,01ch,03ch,03ch,01ch,00ch,004h,000h	; e61b  ..<<....
	defb 000h,07ch,07ch,038h,038h,010h,010h,000h	; e623  .||88...
	defb 000h,038h,03ch,03ch,038h,030h,020h,000h	; e62b  .8<<80 .
	defb 000h,00ch,01eh,01eh,03ch,030h,000h,000h	; e633  ....<0..
	defb 000h,000h,00ch,01eh,03eh,07eh,000h,000h	; e63b  ....>~..
	defb 000h,006h,01eh,07eh,01eh,006h,000h,000h	; e643  ...~....
	defb 000h,000h,07eh,03eh,01eh,00ch,000h,000h	; e64b  ..~>....
	defb 000h,030h,03ch,01eh,01eh,00ch,000h,000h	; e653  .0<.....
	defb 000h,020h,030h,038h,03ch,03ch,038h,000h	; e65b  . 08<<8.

; ----------------------------------------------------------------------
; DATOS sitio_del_combustible: Donde va la barra de cada avion en la pantalla
;   0xe663..0xe677  (20 bytes)
DATA_sitio_del_combustible:
	defw 018c2h,018c5h,019a2h,019a5h,018dbh	; e663
	defw 018deh,019bbh,019beh,01a9bh,01a9eh	; e66d

; ----------------------------------------------------------------------
; DATOS cuenta_combustible
;   0xe677..0xe678  (1 bytes)
DATA_cuenta_combustible:
	defb 0ffh	; e677

; ----------------------------------------------------------------------
; DATOS sprite_punto: El cursor de las islas
;   0xe678..0xe698  (32 bytes)
DATA_sprite_punto:
	defb 000h,000h,000h,000h,000h,000h,001h,003h,001h,000h,000h,000h,000h,000h,000h,000h	; e678  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; e688  ................

; ----------------------------------------------------------------------
; DATOS islas_variables: Avion cogido, bombas y los ocho misiles
;   0xe698..0xe6ad  (21 bytes)
DATA_islas_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,000h	; e698  ................
	defb 000h,000h,000h,000h,000h	; e6a8

; ----------------------------------------------------------------------
; DATOS pasos_de_misil: 16 pasos en Y; la X, cuatro mas alla
;   0xe6ad..0xe6c1  (20 bytes)
DATA_pasos_de_misil:
	defb 0feh,0feh,0ffh,0ffh,000h,001h,001h,002h,002h,002h,001h,001h,000h,0ffh,0ffh,0feh	; e6ad  ................
	defb 0feh,0feh,0ffh,0ffh	; e6bd

; ----------------------------------------------------------------------
; DATOS enemigo_variables
;   0xe6c1..0xe6cc  (11 bytes)
DATA_enemigo_variables:
	defb 000h,001h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; e6c1  ...........

; ----------------------------------------------------------------------
; DATOS pasos_del_enemigo: Los mismos
;   0xe6cc..0xe6e0  (20 bytes)
DATA_pasos_del_enemigo:
	defb 0feh,0feh,0ffh,0ffh,000h,001h,001h,002h,002h,002h,001h,001h,000h,0ffh,0ffh,0feh	; e6cc  ................
	defb 0feh,0feh,0ffh,0ffh	; e6dc

; ----------------------------------------------------------------------
; DATOS enemigo_presas
;   0xe6e0..0xe71c  (60 bytes)
DATA_enemigo_presas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e700  ................
	defb 000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h	; e710  ............

; ----------------------------------------------------------------------
; DATOS sprite_blanco: Las dos caras del blanco (0x6418)
;   0xe71c..0xe75c  (64 bytes)
DATA_sprite_blanco:
	defb 0c0h,0e0h,078h,038h,038h,000h,000h,000h,000h,000h,000h,038h,038h,078h,0e0h,0c0h	; e71c  ..x88......88x..
	defb 003h,007h,01eh,01ch,01ch,000h,000h,000h,000h,000h,000h,01ch,01ch,01eh,007h,003h	; e72c  ................
	defb 000h,000h,030h,038h,01eh,00eh,00eh,000h,000h,00eh,00eh,01eh,038h,030h,000h,000h	; e73c  ..08........80..
	defb 000h,000h,00ch,01ch,078h,070h,070h,000h,000h,070h,070h,078h,01ch,00ch,000h,000h	; e74c  ....xpp..ppx....

; ----------------------------------------------------------------------
; DATOS cuenta_blanco
;   0xe75c..0xe75d  (1 bytes)
DATA_cuenta_blanco:
	defb 0ffh	; e75c

; ----------------------------------------------------------------------
; DATOS sonido_prima: 14 registros (0x6D34 y 0x7C65)
;   0xe75d..0xe76b  (14 bytes)
DATA_sonido_prima:
	defb 000h,000h,000h,000h,080h,000h,000h,0bbh,000h,000h,010h,000h,012h,000h	; e75d  ..............

; ----------------------------------------------------------------------
; DATOS cohetes
;   0xe76b..0xe76f  (4 bytes)
DATA_cohetes:
	defb 000h,000h,000h,000h	; e76b

; ----------------------------------------------------------------------
; DATOS sonido_cohete: 14 registros (0x6E19)
;   0xe76f..0xe77d  (14 bytes)
DATA_sonido_cohete:
	defb 000h,012h,000h,000h,000h,000h,009h,0b1h,010h,010h,010h,000h,030h,000h	; e76f  ............0.

; ----------------------------------------------------------------------
; DATOS presentacion_variables
;   0xe77d..0xe787  (10 bytes)
DATA_presentacion_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e77d  ..........

; ----------------------------------------------------------------------
; DATOS lista_musica: Cinco trozos, principio y final en pasos: 1-360, 2-180,
;   100-6A8, 348-6A8 y 348-4C8 (en hexadecimal), y 0000
;   0xe787..0xe79f  (24 bytes)
DATA_lista_musica:
	defw 00002h,00360h	; e787
	defw 00002h,00180h	; e78b
	defw 00000h,00001h	; e78f  -> DATA_relleno_vectores 0x0001
	defw 006a8h,00348h	; e793
	defw 006a8h,00348h	; e797
	defw 004c8h,00000h	; e79b  -> 0x04c8 DATA_relleno_vectores

; ----------------------------------------------------------------------
; DATOS letrero_marca: NEW HIGH SCORE
;   0xe79f..0xe7ae  (15 bytes)
DATA_letrero_marca:
	defb 04eh,045h,057h,05bh,048h,049h,047h,048h,05bh,053h,043h,04fh,052h,045h,024h	; e79f  NEW[HIGH[SCORE$

; ----------------------------------------------------------------------
; DATOS letrero_marca_vacio
;   0xe7ae..0xe7bd  (15 bytes)
DATA_letrero_marca_vacio:
	defb 05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,05bh,024h	; e7ae  [[[[[[[[[[[[[[$

; ----------------------------------------------------------------------
; DATOS letrero_puntos: Catorce huecos para el nombre
;   0xe7bd..0xe7cc  (15 bytes)
DATA_letrero_puntos:
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,024h	; e7bd  ..............$

; ----------------------------------------------------------------------
; DATOS mejor_marca: Ocho cifras, a cero al encender
;   0xe7cc..0xe7d4  (8 bytes)
DATA_mejor_marca:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7cc  ........

; ----------------------------------------------------------------------
; DATOS nombre_de_la_marca: RODNEY, el que viene de fabrica
;   0xe7d4..0xe7e4  (16 bytes)
DATA_nombre_de_la_marca:
	defb 05bh,05bh,05bh,05bh,052h,04fh,044h,04eh,045h,059h,05bh,05bh,05bh,05bh,024h,000h	; e7d4  [[[[RODNEY[[[[$.

; ----------------------------------------------------------------------
; DATOS letrero_bonus: BONUS
;   0xe7e4..0xe7ee  (10 bytes)
DATA_letrero_bonus:
	defb 05bh,05bh,05bh,05bh,042h,04fh,04eh,055h,053h,024h	; e7e4  [[[[BONUS$

; ----------------------------------------------------------------------
; DATOS letrero_planes: PLANES..200X
;   0xe7ee..0xe7fb  (13 bytes)
DATA_letrero_planes:
	defb 050h,04ch,041h,04eh,045h,053h,02eh,02eh,032h,030h,030h,058h,024h	; e7ee  PLANES..200X$

; ----------------------------------------------------------------------
; DATOS letrero_hours: HOURS...100X
;   0xe7fb..0xe808  (13 bytes)
DATA_letrero_hours:
	defb 048h,04fh,055h,052h,053h,02eh,02eh,02eh,031h,030h,030h,058h,024h	; e7fb  HOURS...100X$

; ----------------------------------------------------------------------
; DATOS letrero_damage: DAMAGE...20X
;   0xe808..0xe815  (13 bytes)
DATA_letrero_damage:
	defb 044h,041h,04dh,041h,047h,045h,02eh,02eh,02eh,032h,030h,058h,024h	; e808  DAMAGE...20X$

; ----------------------------------------------------------------------
; DATOS letrero_new_york: NEW YORK  LOST
;   0xe815..0xe824  (15 bytes)
DATA_letrero_new_york:
	defb 04eh,045h,057h,05bh,059h,04fh,052h,04bh,05bh,05bh,04ch,04fh,053h,054h,024h	; e815  NEW[YORK[[LOST$

; ----------------------------------------------------------------------
; DATOS letrero_mission: MISSION FAILED
;   0xe824..0xe833  (15 bytes)
DATA_letrero_mission:
	defb 04dh,049h,053h,053h,049h,04fh,04eh,05bh,046h,041h,049h,04ch,045h,044h,024h	; e824  MISSION[FAILED$

; ----------------------------------------------------------------------
; DATOS letrero_firma: BY D.ARON AND B.KOKX. En el volcado de Zemina,
;   [[[[[[ZEMINA[[[[[[[[
;   0xe833..0xe848  (21 bytes)
DATA_letrero_firma:
	defb 042h,059h,05bh,044h,02eh,041h,052h,04fh,04eh,05bh,041h,04eh,044h,05bh,042h,02eh	; e833  BY[D.ARON[AND[B.
	defb 04bh,04fh,04bh,058h,024h	; e843

; ----------------------------------------------------------------------
; DATOS despegue_variables
;   0xe848..0xe84d  (5 bytes)
DATA_despegue_variables:
	defb 000h,000h,000h,000h,000h	; e848

; ----------------------------------------------------------------------
; DATOS pista_en_perspectiva: Las cuatro rectas del despegue, y hueco para ir
;   abriendolas
;   0xe84d..0xe86d  (32 bytes)
DATA_pista_en_perspectiva:
	defb 078h,082h,0a0h,080h	; e84d
	defb 078h,08eh,0a0h,090h	; e851
	defb 080h,07fh,0a0h,05fh	; e855
	defb 080h,08fh,0a0h,0b1h	; e859
	defb 000h,000h,000h,000h	; e85d
	defb 000h,000h,000h,000h	; e861
	defb 000h,000h,000h,000h	; e865
	defb 000h,000h,000h,000h	; e869

; ----------------------------------------------------------------------
; DATOS desvio_morro_carrera
;   0xe86d..0xe870  (3 bytes)
DATA_desvio_morro_carrera:
	defb 000h,000h,000h	; e86d

; ----------------------------------------------------------------------
; DATOS bordes_del_cuadro: Las dos rayas de los lados
;   0xe870..0xe880  (16 bytes)
DATA_bordes_del_cuadro:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; e870  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; e878  ........

; ----------------------------------------------------------------------
; DATOS sprites_despegue: El avion visto por detras y sus dos avisos
;   0xe880..0xe88c  (12 bytes)
DATA_sprites_despegue:
	defb 090h,080h,0bch,007h	; e880
	defb 090h,080h,0a0h,005h	; e884
	defb 090h,080h,0ach,005h	; e888

; ----------------------------------------------------------------------
; DATOS despegue_cuentas
;   0xe88c..0xe88f  (3 bytes)
DATA_despegue_cuentas:
	defb 000h,000h,000h	; e88c

; ----------------------------------------------------------------------
; DATOS avion_por_detras: Ocho tamanios de 32 bytes, del mas grande al mas
;   pequenio
;   0xe88f..0xe98f  (256 bytes)
DATA_avion_por_detras:
	defb 000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,00fh,007h,000h,000h,000h	; e88f  ................
	defb 000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0f0h,000h,000h,000h	; e89f  ................
	defb 000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,007h,000h,000h,000h,000h	; e8af  ................
	defb 000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f0h,000h,000h,000h,000h	; e8bf  ................
	defb 000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,007h,003h,000h,000h,000h,000h	; e8cf  ................
	defb 000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h	; e8df  ................
	defb 000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,003h,000h,000h,000h,000h	; e8ef  ................
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0e0h,000h,000h,000h,000h	; e8ff  ................
	defb 000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,003h,000h,000h,000h,000h,000h	; e90f  ................
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0e0h,000h,000h,000h,000h,000h	; e91f  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,003h,000h,000h,000h,000h,000h	; e92f  ................
	defb 000h,000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h	; e93f  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,000h,000h,000h,000h,000h	; e94f  ................
	defb 000h,000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; e95f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; e96f  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; e97f  ................

; ----------------------------------------------------------------------
; DATOS tono_variables
;   0xe98f..0xe994  (5 bytes)
DATA_tono_variables:
	defb 000h,000h,000h,000h,000h	; e98f

; ----------------------------------------------------------------------
; DATOS sonido_frenada: 14 registros (0x742A)
;   0xe994..0xe9a2  (14 bytes)
DATA_sonido_frenada:
	defb 010h,000h,013h,000h,0c3h,000h,01fh,0b0h,010h,010h,010h,0ffh,0ffh,003h	; e994  ..............

; ----------------------------------------------------------------------
; DATOS sonido_catapulta_datos: 14 registros (0x7393)
;   0xe9a2..0xe9b0  (14 bytes)
DATA_sonido_catapulta_datos:
	defb 0c8h,000h,0cbh,000h,0c6h,000h,01fh,0b0h,00ch,00ch,00bh,002h,000h,00ah	; e9a2  ..............

; ----------------------------------------------------------------------
; DATOS aterrizaje_variables
;   0xe9b0..0xe9d8  (40 bytes)
DATA_aterrizaje_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,008h,000h,000h,000h,000h,000h	; e9b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,001h,000h,000h,000h,000h	; e9c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e9d0  ........

; ----------------------------------------------------------------------
; DATOS sprites_de_cubierta_guardados
;   0xe9d8..0xea58  (128 bytes)
DATA_sprites_de_cubierta_guardados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e9d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e9e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e9f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ea08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ea18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ea28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ea38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ea48  ................

; ----------------------------------------------------------------------
; DATOS puntos_de_luz: Direcciones de la VRAM de los destellos del cielo y del
;   mar
;   0xea58..0xea78  (32 bytes)
DATA_puntos_de_luz:
	defw 0036ch,0036dh,0036eh,0036fh	; ea58
	defw 00397h,0039fh,003a7h,003afh	; ea60
	defw 00d68h,00d70h,00d78h,00d80h	; ea68
	defw 00d88h,00d90h,00d98h,00000h	; ea70  -> 0x0d88 0x0d90 0x0d98 DATA_relleno_vectores

; ----------------------------------------------------------------------
; DATOS lampara: Un caracter redondo
;   0xea78..0xea80  (8 bytes)
DATA_lampara:
	defb 000h,03ch,07eh,07eh,07eh,07eh,03ch,000h	; ea78  .<~~~~<.

; ----------------------------------------------------------------------
; DATOS linea_de_bajada: La altura buena para cada uno de los 256 puntos del
;   recorrido
;   0xea80..0xeb80  (256 bytes)
DATA_linea_de_bajada:
	defb 033h,033h,034h,034h,035h,036h,036h,037h,037h,038h,038h,038h,039h,039h,03ah,03ah	; ea80  33445667788899::
	defb 03ah,03bh,03bh,03ch,03ch,03ch,03dh,03dh,03dh,03eh,03eh,03eh,03fh,03fh,03fh,03fh	; ea90  :;;<<<===>>>????
	defb 040h,040h,040h,041h,041h,041h,041h,042h,042h,042h,042h,043h,043h,043h,043h,044h	; eaa0  @@@AAAABBBBCCCCD
	defb 044h,044h,044h,044h,045h,045h,045h,045h,045h,046h,046h,046h,046h,046h,047h,047h	; eab0  DDDDEEEEEFFFFFGG
	defb 047h,047h,047h,047h,048h,048h,048h,048h,048h,048h,049h,049h,049h,049h,049h,049h	; eac0  GGGGHHHHHHIIIIII
	defb 04ah,04ah,04ah,04ah,04ah,04ah,04ah,04bh,04bh,04bh,04bh,04bh,04bh,04bh,04ch,04ch	; ead0  JJJJJJJKKKKKKKLL
	defb 04ch,04ch,04ch,04ch,04ch,04ch,04dh,04dh,04dh,04dh,04dh,04dh,04dh,04dh,04eh,04eh	; eae0  LLLLLLMMMMMMMMNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; eaf0  NNNNNNNOOOOOOOOO
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,051h,051h,051h,051h,051h,051h	; eb00  PPPPPPPPPPQQQQQQ
	defb 051h,051h,051h,051h,052h,052h,052h,052h,052h,052h,052h,052h,052h,052h,052h,053h	; eb10  QQQQRRRRRRRRRRRS
	defb 053h,053h,053h,053h,053h,053h,053h,053h,053h,053h,053h,054h,054h,054h,054h,054h	; eb20  SSSSSSSSSSSTTTTT
	defb 054h,054h,054h,054h,054h,054h,054h,054h,055h,055h,055h,055h,055h,055h,055h,055h	; eb30  TTTTTTTTUUUUUUUU
	defb 055h,055h,055h,055h,055h,056h,056h,056h,056h,056h,056h,056h,056h,056h,056h,056h	; eb40  UUUUUVVVVVVVVVVV
	defb 056h,056h,056h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; eb50  VVVWWWWWWWWWWWWW
	defb 057h,057h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; eb60  WWXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; eb70  XXXXXXXXXXXXXXXX

; ----------------------------------------------------------------------
; DATOS sprites_de_luces: 13 lamparas y los tres trozos de la popa
;   0xeb80..0xebc0  (64 bytes)
DATA_sprites_de_luces:
	defb 083h,080h,064h,00ah	; eb80
	defb 077h,080h,068h,00eh	; eb84
	defb 06bh,080h,068h,00eh	; eb88
	defb 08fh,080h,068h,00eh	; eb8c
	defb 09bh,080h,068h,00eh	; eb90
	defb 06bh,098h,068h,00eh	; eb94
	defb 077h,08ch,068h,00eh	; eb98
	defb 08fh,08ch,068h,00eh	; eb9c
	defb 09bh,098h,068h,00eh	; eba0
	defb 06bh,068h,068h,00eh	; eba4
	defb 077h,074h,068h,00eh	; eba8
	defb 08fh,074h,068h,00eh	; ebac
	defb 09bh,068h,068h,00eh	; ebb0
	defb 059h,0d0h,0ach,00fh	; ebb4
	defb 059h,0e0h,0b0h,00fh	; ebb8
	defb 059h,0f0h,0b4h,00fh	; ebbc

; ----------------------------------------------------------------------
; DATOS puertos_vdp
;   0xebc0..0xebc2  (2 bytes)
DATA_puertos_vdp:
	defb 000h,000h	; ebc0

; ======================================================================
; CODIGO 0xebc2..0xebd5  (19 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Codigo que no se ejecuta: el mismo truco para cerrar y abrir las interrupciones. Solo lo llaman 0x7EDE y 0x7EF3, a los que no llega nadie.
; ----------------------------------------------------------------------
muerta_con_di:		; (no se ejecuta)
	di			;ebc2
	ex (sp),hl			;ebc3
	ld (0ebc9h),hl		;ebc4   ; 0xEBC9: dentro del call de 0xEBC8
	pop hl			;ebc7
	call 00000h		;ebc8   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	push af			;ebcb
	ld a,(0ebd5h)		;ebcc   ; 0xEBD5: 0
	and a			;ebcf   ; 0?
	jr nz,L_EBD3		;ebd0
	ei			;ebd2
L_EBD3:
	pop af			;ebd3
	ret			;ebd4

; ----------------------------------------------------------------------
; DATOS misiles_variables
;   0xebd5..0xebe4  (15 bytes)
DATA_misiles_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ebd5  ...............

; ----------------------------------------------------------------------
; DATOS sitio_de_las_plazas: Y y X de las tres, para las explosiones
;   0xebe4..0xebea  (6 bytes)
DATA_sitio_de_las_plazas:
	defb 092h,046h	; ebe4
	defb 07ah,046h	; ebe6
	defb 062h,046h	; ebe8

; ----------------------------------------------------------------------
; DATOS olas_variables
;   0xebea..0xec1c  (50 bytes)
DATA_olas_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ebea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ebfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h	; ec0a  ................
	defb 000h,000h	; ec1a

; ----------------------------------------------------------------------
; DATOS dibujos_de_ola: Nueve dibujos, del vacio al mas grande
;   0xec1c..0xec64  (72 bytes)
DATA_dibujos_de_ola:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec1c  ........
	defb 000h,000h,000h,000h,029h,000h,000h,000h	; ec24  ....)...
	defb 000h,000h,000h,008h,0d6h,000h,000h,000h	; ec2c  ........
	defb 000h,000h,000h,00ch,036h,000h,000h,000h	; ec34  ....6...
	defb 000h,000h,060h,09ah,004h,000h,000h,000h	; ec3c  ..`.....
	defb 000h,000h,030h,048h,085h,002h,000h,000h	; ec44  ..0H....
	defb 000h,000h,008h,014h,062h,001h,000h,000h	; ec4c  ....b...
	defb 000h,000h,000h,00ch,0b2h,000h,000h,000h	; ec54  ........
	defb 000h,000h,000h,000h,056h,000h,000h,000h	; ec5c  ....V...

; ----------------------------------------------------------------------
; DATOS columnas_de_mar: Nueve listas, una por fila: las columnas donde hay
;   mar. 1F acaba cada una
;   0xec64..0xeccb  (103 bytes)
DATA_columnas_de_mar:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,019h,01ah,01bh,01ch,01dh,01eh,01fh,000h	; ec64  ................
	defb 001h,002h,003h,004h,019h,01ah,01bh,01ch,01dh,01eh,01fh,000h,001h,002h,003h,004h	; ec74  ................
	defb 01eh,01fh,000h,001h,002h,003h,004h,01fh,000h,001h,002h,003h,004h,01fh,000h,001h	; ec84  ................
	defb 002h,003h,004h,01fh,000h,001h,002h,003h,004h,01ah,01bh,01ch,01dh,01eh,01fh,000h	; ec94  ................
	defb 001h,002h,003h,004h,005h,006h,018h,019h,01ah,01bh,01ch,01dh,01eh,01fh,000h,001h	; eca4  ................
	defb 002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,015h,016h,017h,018h,019h	; ecb4  ................
	defb 01ah,01bh,01ch,01dh,01eh,01fh,01fh	; ecc4

; ----------------------------------------------------------------------
; DATOS azar_y_frases
;   0xeccb..0xecce  (3 bytes)
DATA_azar_y_frases:
	defb 000h,000h,000h	; eccb

; ======================================================================
; CODIGO 0xecce..0xed0a  (60 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; El motor trabaja desde la interrupcion con tres canales, nueve instrumentos en la bateria de 0xF076 y una tabla de frases en 0xC834. Cada paso son tres notas, una por canal; 80 quiere decir seguir igual.
; ----------------------------------------------------------------------
interrupcion_musica:		; Gancho H.KEYI: jp ECCE. El 0 de este `ld a,` lo cambia 0xECD4: es un cerrojo
	ld a,000h		;ecce   ; el cerrojo
	and a			;ecd0   ; ya esta dentro
	ret nz			;ecd1
	ld a,0ffh		;ecd2   ; cierra
	ld (0eccfh),a		;ecd4   ; 0xECCF: el cerrojo
	call paso_de_musica		;ecd7   ; toca paso nuevo?
	ld a,(0edbdh)		;ecda   ; musica en marcha?
	or a			;ecdd
	jr z,L_ECE6		;ecde
	call cambia_notas		;ece0   ; cambia las notas
	call envolventes		;ece3   ; volumenes y deslizamientos
L_ECE6:
	call cuentas		;ece6   ; y las cuentas
	xor a			;ece9   ; abre
	ld (0eccfh),a		;ecea   ; 0xECCF: el cerrojo
	jp L_EFF1		;eced   ; y sigue con el gancho de antes
pon_nota:		; El tono de la nota A en el canal B
	call periodo		;ecf0   ; -> DE, el periodo de la nota A
	ld a,b			;ecf3   ; registros 0 y 1, 2 y 3 o 4 y 5
	dec a			;ecf4
	add a,a			;ecf5   ; por 2
	call wrtpsg		;ecf6   ; -> E en el registro A, sin perder el estado de las interrupciones
	ld e,d			;ecf9   ; el byte alto
	inc a			;ecfa
wrtpsg:		; E en el registro A, sin perder el estado de las interrupciones
	call guarda_registros		;ecfb   ; el registro
	ld d,a			;ecfe
	ld a,i		;ecff   ; si las interrupciones estaban abiertas
	push af			;ed01
	ld a,d			;ed02
	call 00093h		;ed03   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;ed06
	ret pe			;ed07   ; lo estaban: ya las ha abierto la BIOS
	di			;ed08   ; si estaban cerradas, que sigan
	ret			;ed09

; ----------------------------------------------------------------------
; DATOS periodos: Los periodos de la octava mas grave (y un DO de la
;   siguiente)
;   0xed0a..0xed24  (26 bytes)
DATA_periodos:
	defw 00d60h,00ca0h,00be8h,00b3ch,00a9bh,00a03h	; ed0a
	defw 00974h,008ech,00870h,007f2h,00780h,00714h	; ed16
	defw 006b0h	; ed22

; ----------------------------------------------------------------------
; DATOS musica_variables
;   0xed24..0xed40  (28 bytes)
DATA_musica_variables:
	defb 000h,0ffh,00bh,002h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ed24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ed34  ............

; ======================================================================
; CODIGO 0xed40..0xef77  (567 bytes)
; ======================================================================


abre_canal:		; E: bit 0, tono; bit 3, ruido. En el registro 7, para el canal C
	call guarda_registros		;ed40   ; -> Igual que 0xDF4B
	ld a,0bfh		;ed43   ; lo ultimo que se escribio en el registro 7: se guarda dentro de la propia instruccion
	ld l,a			;ed45
	and 0c0h		;ed46   ; fuera los 6 bits de abajo
	ld h,a			;ed48
	ld a,l			;ed49
	cpl			;ed4a   ; del reves
	ld d,a			;ed4b   ; lleva los dos bits a su canal
	ld b,c			;ed4c
	ld a,009h		;ed4d
	jr L_ED55		;ed4f
L_ED51:
	sla e		;ed51   ; una vez por canal
	sla a		;ed53   ; por 2
L_ED55:
	djnz L_ED51		;ed55
	cpl			;ed57   ; en el registro, 0 es abierto
	and d			;ed58
	or e			;ed59
	cpl			;ed5a   ; del reves
	and 03fh		;ed5b   ; de 0 a 63
	or h			;ed5d
	ld e,a			;ed5e
	ld (0ed44h),a		;ed5f   ; 0xED44: el registro 7, dentro del ld a
	ld a,007h		;ed62   ; registro 7: mezclador
	jp wrtpsg		;ed64
olvida_notas:		; ninguna nota pendiente
	call guarda_registros		;ed67   ; -> Igual que 0xDF4B
	ld hl,0ed31h		;ed6a   ; 0xED31: las notas de ahora
	call tres_ceros		;ed6d   ; -> tres bytes a 0
	call guarda_paso		;ed70   ; -> Y las de antes, a 0xED37
	ld hl,0ed29h		;ed73   ; 0xED29: los tres volumenes
tres_ceros:		; tres bytes a 0
	xor a			;ed76   ; un 0
	ld (hl),a			;ed77
	inc hl			;ed78
	ld (hl),a			;ed79
	inc hl			;ed7a
	ld (hl),a			;ed7b
	ret			;ed7c
octava:		; B, la octava, y A, la nota
	ld b,000h		;ed7d   ; de doce en doce
L_ED7F:
	inc b			;ed7f   ; resta 12 y sube de octava
	sub 00ch		;ed80
	jr nc,L_ED7F		;ed82
	add a,00ch		;ed84   ; lo que se paso
	ret			;ed86
periodo:		; DE, el periodo de la nota A
	push bc			;ed87   ; los registros, a la pila
	push af			;ed88
	push hl			;ed89
	call octava		;ed8a   ; -> B, la octava, y A, la nota
	add a,a			;ed8d   ; 0xED0A: la octava mas grave
	ld l,a			;ed8e
	ld h,000h		;ed8f
	ld de,0ed0ah		;ed91   ; 0xED0A: los periodos
	add hl,de			;ed94
	ld e,(hl)			;ed95
	inc hl			;ed96
	ld d,(hl)			;ed97
	jr L_ED9E		;ed98
L_ED9A:
	srl d		;ed9a   ; cada octava, la mitad
	rr e		;ed9c
L_ED9E:
	djnz L_ED9A		;ed9e
	pop hl			;eda0   ; y de vuelta
	pop af			;eda1
	pop bc			;eda2
	ret			;eda3
ficha_instrumento:		; HL, la del A
	push af			;eda4   ; lo guarda para luego
	push de			;eda5   ; ocho bytes por instrumento, desde 0xF076
	sub 082h		;eda6
	ld l,a			;eda8
	ld h,000h		;eda9
	add hl,hl			;edab   ; por 8
	add hl,hl			;edac
	add hl,hl			;edad
	ld de,0f076h		;edae   ; 0xF076: las fichas
	add hl,de			;edb1   ; mas la tabla
	pop de			;edb2   ; lo que se guardo
	pop af			;edb3
	ret			;edb4
toca:		; La nota A en el canal B
	cp 0ffh		;edb5   ; FF: nada
	ret z			;edb7
	call guarda_registros		;edb8   ; -> Igual que 0xDF4B
	ld e,a			;edbb

; ----------------------------------------------------------------------
; El FF de este `ld a,` es el volumen general: 0 calla la musica.
; ----------------------------------------------------------------------
	ld a,0ffh		;edbc
	and a			;edbe
	ret z			;edbf
	ld a,e			;edc0   ; 0: silencio
	and a			;edc1
	jr z,L_EDD7		;edc2
	bit 7,a		;edc4   ; de 80 en adelante, un instrumento
	jr nz,instrumento		;edc6
	call pon_nota		;edc8   ; una nota: su tono
	ld e,001h		;edcb   ; solo tono
	ld c,b			;edcd
	call abre_canal		;edce   ; -> E
	ld hl,0ed28h		;edd1   ; 0xED28: el volumen
	ld e,(hl)			;edd4
	jr L_EDDD		;edd5
L_EDD7:
	ld e,000h		;edd7   ; cierra el canal
	ld c,b			;edd9
	call abre_canal		;edda   ; -> E
L_EDDD:
	ld a,007h		;eddd   ; registros 8, 9 y 10
	add a,b			;eddf
	jp wrtpsg		;ede0
instrumento:
	bit 6,a		;ede3
	jr z,L_EDE9		;ede5
	res 6,a		;ede7
L_EDE9:
	cp 080h		;ede9   ; 80 a secas: seguir igual
	ret z			;edeb
	call ficha_instrumento		;edec   ; su ficha
	ld a,(hl)			;edef   ; la nota siguiente, si la hay
	ld (0f1adh),a		;edf0   ; 0xF1AD: la cuenta del instrumento
	inc hl			;edf3   ; lo que pasa cuando acaba
	ld a,(hl)			;edf4
	ld (0ed24h),a		;edf5   ; 0xED24: el instrumento que sigue
	inc hl			;edf8
	ld a,(hl)			;edf9
	ld (0ed25h),a		;edfa   ; 0xED25: al soltar
	inc hl			;edfd
	ld a,(hl)			;edfe   ; una nota de verdad?
	inc hl			;edff
	ld c,(hl)			;ee00
	ld d,000h		;ee01
	bit 6,c		;ee03
	jr z,L_EE0E		;ee05
	set 0,d		;ee07   ; con tono
	push de			;ee09
	call pon_nota		;ee0a   ; -> El tono de la nota A en el canal B
	pop de			;ee0d
L_EE0E:
	bit 7,c		;ee0e   ; con ruido
	jr z,L_EE1D		;ee10
	set 3,d		;ee12   ; registro 6
	ld a,01fh		;ee14
	and c			;ee16
	ld e,a			;ee17
	ld a,006h		;ee18   ; registro 6: periodo del ruido
	call wrtpsg		;ee1a   ; -> E en el registro A, sin perder el estado de las interrupciones
L_EE1D:
	ld e,d			;ee1d   ; los abre
	ld c,b			;ee1e
	call abre_canal		;ee1f   ; -> E
	ld a,c			;ee22   ; volumen 16: con la envolvente
	add a,007h		;ee23
	ld e,010h		;ee25
	call byte_a_psg		;ee27   ; -> el byte siguiente, al registro siguiente
	ld a,00bh		;ee2a   ; registros 11, 12 y 13
	call byte_siguiente		;ee2c
	inc a			;ee2f
	call byte_siguiente		;ee30
	inc a			;ee33
byte_siguiente:		; el byte de HL, al registro A
	ld e,(hl)			;ee34
byte_a_psg:		; el byte siguiente, al registro siguiente
	push af			;ee35
	call wrtpsg		;ee36   ; -> E en el registro A, sin perder el estado de las interrupciones
	inc hl			;ee39
	pop af			;ee3a
	ret			;ee3b
nota_nueva:		; La del canal B, si no la tiene ya
	ld hl,0ed34h		;ee3c   ; 0xED34: las que suenan
	ld ix,0ed36h		;ee3f   ; 0xED36: la tercera
	jr L_EE4C		;ee43
nota_vieja:		; La que hay que soltar
	ld hl,0ed37h		;ee45   ; 0xED37: las de antes
	ld ix,0ed33h		;ee48   ; 0xED33: uno antes
L_EE4C:
	call cambia_desplazamiento		;ee4c   ; -> Escribe B dentro de la instruccion siguiente
	ld a,(ix+001h)		;ee4f
	ld e,a			;ee52
	bit 7,a		;ee53
	jr z,L_EE59		;ee55   ; bit 7: instrumento
	res 6,a		;ee57
L_EE59:
	and a			;ee59
	ret z			;ee5a
	push bc			;ee5b   ; esta en la otra lista?
	ld b,003h		;ee5c
L_EE5E:
	ld c,(hl)			;ee5e   ; entre las tres de la otra lista
	bit 7,c		;ee5f
	jr z,L_EE65		;ee61
	res 6,c		;ee63
L_EE65:
	cp c			;ee65
	jr z,L_EE6B		;ee66
	inc hl			;ee68   ; no es esa
	djnz L_EE5E		;ee69
L_EE6B:
	pop bc			;ee6b
	ld a,e			;ee6c
	ret			;ee6d
cambia_notas:		; Suelta las que ya no estan y pone las nuevas
	ld b,003h		;ee6e   ; los tres canales
L_EE70:
	call nota_vieja		;ee70   ; el canal B
	call nz,suelta_nota		;ee73   ; -> la suelta
	djnz L_EE70		;ee76
	ld b,003h		;ee78
L_EE7A:
	call nota_nueva		;ee7a   ; el canal B
	call nz,reparte		;ee7d   ; -> Busca canal para la nota A
	djnz L_EE7A		;ee80   ; hasta acabar
	ret			;ee82
reparte:		; Busca canal para la nota A
	push bc			;ee83
	ld d,000h		;ee84
	ld e,a			;ee86
	bit 7,a		;ee87
	jr z,L_EEA6		;ee89
	ld d,010h		;ee8b   ; los instrumentos prefieren uno que ya lleve envolvente
	ld hl,0ed36h		;ee8d   ; 0xED36: la tercera
	ld ix,0ed28h		;ee90   ; 0xED28: el volumen de las notas
	ld b,003h		;ee94
L_EE96:
	bit 7,(hl)		;ee96
	jr nz,L_EECD		;ee98
	call cambia_desplazamiento		;ee9a   ; -> Escribe B dentro de la instruccion siguiente
	ld a,(ix+001h)		;ee9d
	cp d			;eea0
	jr z,L_EECD		;eea1
	dec hl			;eea3
	djnz L_EE96		;eea4
L_EEA6:
	ld hl,0ed36h		;eea6   ; un canal libre y callado
	ld b,003h		;eea9   ; un hueco
L_EEAB:
	ld a,(hl)			;eeab
	and a			;eeac
	jr nz,L_EEBC		;eead
	ld ix,0ed28h		;eeaf   ; 0xED28: el volumen de las notas
	call cambia_desplazamiento		;eeb3   ; su volumen
	ld a,(ix+001h)		;eeb6
	and a			;eeb9
	jr z,L_EECD		;eeba
L_EEBC:
	dec hl			;eebc   ; el siguiente
	djnz L_EEAB		;eebd
	ld b,003h		;eebf   ; o cualquiera libre
	ld hl,0ed36h		;eec1   ; 0xED36: la tercera
L_EEC4:
	ld a,(hl)			;eec4   ; un hueco cualquiera
	and a			;eec5
	jr z,L_EECD		;eec6
	dec hl			;eec8   ; el siguiente
	djnz L_EEC4		;eec9
	jr L_EEDC		;eecb
L_EECD:
	ld (hl),e			;eecd   ; suya
	ld a,e			;eece
	call toca		;eecf   ; -> La nota A en el canal B
	ld ix,0ed28h		;eed2   ; 0xED28: el volumen de las notas
	call cambia_desplazamiento		;eed6   ; -> Escribe B dentro de la instruccion siguiente
	ld (ix+001h),d		;eed9
L_EEDC:
	pop bc			;eedc
	ret			;eedd
encadena:		; lo que manda la ficha
	cp 0ffh		;eede   ; FF: perdido, o nada
	jr z,L_EEE9		;eee0   ; nada
	call toca		;eee2   ; -> La nota A en el canal B
	and a			;eee5   ; suena?
	ret nz			;eee6
	ld e,a			;eee7
	dec a			;eee8
L_EEE9:
	ld (0ed24h),a		;eee9   ; 0xED24: el instrumento que sigue
	ld (0ed25h),a		;eeec   ; 0xED25: al soltar
	ld (0f1adh),a		;eeef   ; 0xF1AD: la cuenta del instrumento
	ret			;eef2
suelta_nota:		; la suelta
	ld de,00010h		;eef3
	bit 7,a		;eef6
	jr nz,L_EF00		;eef8
	ld a,(0ed28h)		;eefa   ; el volumen, a que baje poco a poco
	ld e,a			;eefd
	jr L_EF06		;eefe
L_EF00:
	ld a,(0ed25h)		;ef00   ; o lo que diga su ficha
	call encadena		;ef03   ; -> lo que manda la ficha
L_EF06:
	ld ix,0ed28h		;ef06   ; 0xED28: el volumen de las notas
	call cambia_desplazamiento		;ef0a   ; -> Escribe B dentro de la instruccion siguiente
	ld (ix+001h),e		;ef0d
	ld ix,0ed33h		;ef10   ; 0xED33: uno antes
	call cambia_desplazamiento		;ef14   ; -> Escribe B dentro de la instruccion siguiente
	ld (ix+001h),d		;ef17
	ret			;ef1a
envolventes:		; Lo que va pasando dentro de cada nota
	ld a,(0f1adh)		;ef1b   ; 0xF1AD: la cuenta del instrumento
	and a			;ef1e   ; 0?
	jr nz,L_EF39		;ef1f
	ld e,010h		;ef21   ; busca un canal con envolvente
	ld b,003h		;ef23
	ld hl,0ed2bh		;ef25   ; 0xED2B: el del tercer canal
	ld a,010h		;ef28   ; 16: con envolvente
L_EF2A:
	cp (hl)			;ef2a
	jr z,L_EF32		;ef2b
	dec hl			;ef2d   ; el siguiente
	djnz L_EF2A		;ef2e
	jr L_EF39		;ef30
L_EF32:
	ld a,(0ed24h)		;ef32   ; y lo que sigue
	call encadena		;ef35   ; -> lo que manda la ficha
	ld (hl),e			;ef38
L_EF39:
	ld a,(0f1ach)		;ef39   ; los que bajan de volumen a mano
	and a			;ef3c   ; 0?
	jr nz,L_EF76		;ef3d
	ld a,(0ed26h)		;ef3f   ; 0xED26: cuadros por bajada de volumen
	ld hl,0ed2bh		;ef42   ; 0xED2B: el del tercer canal
	ld b,003h		;ef45   ; la cuenta, otra vez
	ld (0f1ach),a		;ef47   ; 0xF1AC: la cuenta de la bajada
L_EF4A:
	ld a,(hl)			;ef4a
	and a			;ef4b
	jr z,L_EF73		;ef4c
	cp 010h		;ef4e   ; es igual a 16
	jr z,L_EF73		;ef50
	ld a,(0ed27h)		;ef52   ; lo que baja cada vez
	ld c,a			;ef55
	ld a,(hl)			;ef56
	sub c			;ef57
	jr nc,L_EF6B		;ef58
	ld e,000h		;ef5a   ; llega a cero: cierra el canal
	ld c,b			;ef5c
	call abre_canal		;ef5d   ; -> E
	xor a			;ef60
	ld ix,0ed33h		;ef61   ; 0xED33: uno antes
	call cambia_desplazamiento		;ef65   ; -> Escribe B dentro de la instruccion siguiente
	ld (ix+001h),a		;ef68
L_EF6B:
	ld (hl),a			;ef6b
	ld e,a			;ef6c   ; registros 8, 9 y 10
	ld a,007h		;ef6d
	add a,b			;ef6f
	call wrtpsg		;ef70   ; el registro del canal
L_EF73:
	dec hl			;ef73   ; el siguiente
	djnz L_EF4A		;ef74   ; hasta acabar
L_EF76:
	ret			;ef76

; ----------------------------------------------------------------------
; DATOS gancho_musica: Lo que se copia a H.KEYI: jp ECCE y un ret; el quinto
;   byte que se copia es ya el CD de 0xEF7B
;   0xef77..0xef7b  (4 bytes)
DATA_gancho_musica:
	defb 0c3h	; ef77
	defw 0ecceh	; ef78  -> interrupcion_musica
	defb 0c9h	; ef7a

; ======================================================================
; CODIGO 0xef7b..0xf076  (251 bytes)
; ======================================================================


empieza_musica:		; HL, la lista de trozos: por donde empieza y donde acaba cada uno, y 0000 al final
	call guarda_registros		;ef7b   ; -> Igual que 0xDF4B
	call sin_interrupciones		;ef7e   ; -> Las cierra, y si estaban abiertas las abre al volver del que llama
	ld (0ed3eh),hl		;ef81   ; la lista
	call prepara_musica		;ef84   ; el gancho
	call trozo_siguiente		;ef87   ; -> el trozo que sigue
	ret			;ef8a
trozo_siguiente:		; el trozo que sigue
	ld hl,(0ed3eh)		;ef8b   ; 0xED3E: la lista de trozos
	ld a,(hl)			;ef8e   ; principio
	inc hl			;ef8f
	ld d,(hl)			;ef90
	ld e,a			;ef91   ; 0000: se acabo
	or d			;ef92
	jr z,L_EFA1		;ef93
	inc hl			;ef95   ; final
	ld c,(hl)			;ef96
	inc hl			;ef97
	ld b,(hl)			;ef98
	inc hl			;ef99
	ld (0ed3eh),hl		;ef9a   ; 0xED3E: la lista de trozos
	call pon_trozo		;ef9d   ; -> Principio y final, de numero de paso a direccion
	ret			;efa0
L_EFA1:
	call para_musica		;efa1   ; calla
	ret			;efa4
prepara_musica:		; calla y arranca
	call guarda_registros		;efa5   ; -> Igual que 0xDF4B
	call volumen_general		;efa8   ; volumen general
	call carga_paso		;efab   ; -> Las tres notas de ahora, a 0xED31
	call guarda_paso		;efae   ; -> Y las de antes, a 0xED37
	ld a,0ffh		;efb1   ; FF: suena
	jr L_EFBF		;efb3
para_musica:
	call guarda_registros		;efb5   ; -> Igual que 0xDF4B
	call calla_musica		;efb8   ; calla los tres canales
	ld hl,L_EFF1		;efbb
	xor a			;efbe
L_EFBF:
	ld (0ed2ch),a		;efbf   ; 0xED2C: FF si suena
	and a			;efc2
	ld a,(L_EFF1)		;efc3
	jr z,L_EFE4		;efc6
	and a			;efc8   ; ya estaba puesto el gancho
	ret nz			;efc9
	call sin_interrupciones		;efca   ; -> Las cierra, y si estaban abiertas las abre al volver del que llama
	ld hl,0fd9ah		;efcd   ; guarda el gancho que habia en 0xEFF1
	ld de,L_EFF1		;efd0
	ld bc,00005h		;efd3
	ldir		;efd6   ; copia
	ld hl,0ef77h		;efd8   ; y pone el suyo
pon_gancho_musica:		; cinco bytes en H.KEYI
	ld de,0fd9ah		;efdb   ; 0xFD9A: el gancho H.KEYI
	ld bc,00005h		;efde
	ldir		;efe1   ; copia
	ret			;efe3
L_EFE4:
	and a			;efe4
	ret z			;efe5
	call sin_interrupciones		;efe6   ; lo repone
	push hl			;efe9
	call pon_gancho_musica		;efea
	pop hl			;efed
	ld (hl),000h		;efee
	ret			;eff0
L_EFF1:
	nop			;eff1
	nop			;eff2
	nop			;eff3
	nop			;eff4
	nop			;eff5
dentro_del_trozo:		; C si no ha llegado al final
	push hl			;eff6
	ld hl,(0ed2fh)		;eff7   ; el final
	scf			;effa
	sbc hl,de		;effb
	pop hl			;effd
	ccf			;effe
	ret nc			;efff
	push hl			;f000
	ld hl,(0ed3ch)		;f001   ; el principio de la tabla
	scf			;f004
	sbc hl,de		;f005
	pop hl			;f007
	ret			;f008
avanza_frase:		; avanza DE bytes
	push hl			;f009
	ld hl,(0ed2dh)		;f00a   ; 0xED2D: el paso de ahora
	add hl,de			;f00d   ; DE bytes mas alla
	ex de,hl			;f00e
	call dentro_del_trozo		;f00f   ; -> C si no ha llegado al final
	pop hl			;f012
	ret nc			;f013   ; no pasa del final
	ld (0ed2dh),de		;f014   ; se queda ahi
	ret			;f018
paso_siguiente:		; Tres notas mas alla; si se acaba, el trozo siguiente
	push de			;f019
	ld de,00003h		;f01a
	call avanza_frase		;f01d   ; -> avanza DE bytes
	pop de			;f020
	ret			;f021
siguiente:		; el paso que sigue
	call paso_siguiente		;f022   ; -> Tres notas mas alla
	ret c			;f025
	call trozo_siguiente		;f026   ; -> el trozo que sigue
	scf			;f029   ; C: si
	ret			;f02a
carga_paso:		; Las tres notas de ahora, a 0xED31
	call guarda_registros		;f02b   ; -> Igual que 0xDF4B
	ld hl,(0ed2dh)		;f02e   ; 0xED2D: el paso de ahora
	ld de,0ed31h		;f031   ; las tres de ahora
	jr L_F03F		;f034
guarda_paso:		; Y las de antes, a 0xED37
	call guarda_registros		;f036   ; -> Igual que 0xDF4B
	ld de,0ed37h		;f039   ; 0xED37: las de antes
	ld hl,0ed31h		;f03c   ; 0xED31: las notas de ahora
L_F03F:
	ld bc,00003h		;f03f   ; tres bytes
	ldir		;f042   ; copia
	ret			;f044
volumen_general:		; sin silenciar
	ld a,0ffh		;f045
	ld (0edbdh),a		;f047   ; 0xEDBD: el volumen general, dentro del ld a
	ret			;f04a
calla_musica:		; en silencio
	call sin_interrupciones		;f04b   ; -> Las cierra, y si estaban abiertas las abre al volver del que llama
	call olvida_notas		;f04e   ; -> ninguna nota pendiente
	call cambia_notas		;f051   ; -> Suelta las que ya no estan y pone las nuevas
	call olvida_notas		;f054   ; -> ninguna nota pendiente
	xor a			;f057   ; los tres canales, en silencio
	ld b,003h		;f058
L_F05A:
	call toca		;f05a   ; -> La nota A en el canal B
	djnz L_F05A		;f05d
	ld (0edbdh),a		;f05f   ; 0xEDBD: el volumen general, dentro del ld a
	ret			;f062
paso_de_musica:		; el paso que toca
	call guarda_paso		;f063   ; las notas de antes
	ld a,(0f1a7h)		;f066   ; toca?
	and a			;f069   ; 0?
	ret z			;f06a
	xor a			;f06b
	ld (0f1a7h),a		;f06c   ; 0xF1A7: pasos pendientes
	call siguiente		;f06f   ; avanza
	call carga_paso		;f072   ; -> Las tres notas de ahora, a 0xED31
	ret			;f075

; ----------------------------------------------------------------------
; DATOS instrumentos: 32 fichas de 8 bytes: la nota que sigue, lo que pasa al
;   acabar, la nota, tono y ruido, y la envolvente
;   0xf076..0xf176  (256 bytes)
DATA_instrumentos:
	defb 0ffh,000h,000h,000h,000h,040h,006h,009h	; f076  .....@..
	defb 0ffh,000h,000h,000h,088h,029h,009h,009h	; f07e  .....)..
	defb 0ffh,000h,000h,018h,040h,09ah,001h,009h	; f086  ....@...
	defb 0ffh,000h,000h,00ch,040h,0e0h,001h,009h	; f08e  ....@...
	defb 03ch,09ah,0ffh,064h,0c3h,040h,02bh,009h	; f096  <..d.@+.
	defb 004h,098h,099h,000h,0c3h,000h,002h,009h	; f09e  ........
	defb 014h,000h,000h,015h,040h,00bh,000h,00eh	; f0a6  ....@...
	defb 000h,000h,089h,02dh,040h,00dh,000h,00ch	; f0ae  ...-@...
	defb 0ffh,000h,000h,03ch,040h,047h,001h,009h	; f0b6  ...<@G..
	defb 0ffh,000h,000h,037h,040h,047h,001h,009h	; f0be  ...7@G..
	defb 0ffh,000h,000h,009h,0dah,062h,00ch,009h	; f0c6  .....b..
	defb 021h,000h,093h,009h,0dfh,062h,004h,009h	; f0ce  !....b..
	defb 00dh,09ch,09dh,018h,040h,000h,00ch,009h	; f0d6  ....@...
	defb 0ffh,0ffh,090h,000h,082h,000h,021h,009h	; f0de  ......!.
	defb 0ffh,000h,0ffh,000h,081h,000h,002h,00fh	; f0e6  ........
	defb 0ffh,000h,0ffh,000h,082h,000h,021h,009h	; f0ee  ......!.
	defb 0ffh,000h,000h,000h,082h,000h,021h,009h	; f0f6  ......!.
	defb 012h,000h,000h,009h,0cdh,063h,004h,009h	; f0fe  .....c..
	defb 004h,0ffh,0ffh,000h,084h,037h,001h,009h	; f106  .....7..
	defb 0ffh,000h,000h,01ch,0cch,094h,011h,009h	; f10e  ........
	defb 0ffh,000h,000h,023h,0cch,016h,005h,009h	; f116  ...#....
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; f11e  ........
	defb 0ffh,0ffh,099h,000h,082h,000h,021h,009h	; f126  ......!.
	defb 0ffh,000h,0ffh,000h,081h,000h,002h,00fh	; f12e  ........
	defb 0ffh,09ah,09bh,064h,0d6h,048h,02ch,00eh	; f136  ...d.H,.
	defb 0ffh,000h,0ffh,066h,0ceh,040h,014h,00fh	; f13e  ...f.@..
	defb 0ffh,000h,000h,00ch,042h,0a0h,00ah,009h	; f146  ....B...
	defb 0ffh,000h,000h,01fh,0c1h,0d0h,007h,009h	; f14e  ........
	defb 0ffh,000h,000h,013h,0c1h,0b8h,009h,009h	; f156  ........
	defb 0ffh,000h,000h,018h,045h,098h,006h,009h	; f15e  ....E...
	defb 0ffh,000h,000h,007h,0c0h,0cch,010h,009h	; f166  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; f16e  ........

; ======================================================================
; CODIGO 0xf176..0xf1a6  (48 bytes)
; ======================================================================


guarda_registros:		; Igual que 0xDF4B: el resto de la rutina que llama vuelve por 0xF19D, que los recupera
	ex (sp),iy		;f176
	push af			;f178   ; los registros, a la pila
	push bc			;f179
	push de			;f17a
	push ix		;f17b
	push hl			;f17d   ; la vuelta
	push iy		;f17e
	ld iy,recupera_registros		;f180
	ex (sp),iy		;f184
	push iy		;f186   ; y sigue por donde iba el que llamo
	push de			;f188
	ld iy,00000h		;f189
	add iy,sp		;f18d
	ld d,(iy+011h)		;f18f
	ld e,(iy+010h)		;f192
	ld iy,00000h		;f195
	add iy,de		;f199
	pop de			;f19b
	ret			;f19c
recupera_registros:
	pop hl			;f19d   ; en el orden contrario
	pop ix		;f19e
	pop de			;f1a0
	pop bc			;f1a1
	pop af			;f1a2
	pop iy		;f1a3
	ret			;f1a5

; ----------------------------------------------------------------------
; DATOS cuentas_musica: Cuadros por paso y las seis cuentas
;   0xf1a6..0xf1b0  (10 bytes)
DATA_cuentas_musica:
	defb 003h,000h,003h,00ah,00ah,003h,005h,0ffh,000h,000h	; f1a6  ..........

; ======================================================================
; CODIGO 0xf1b0..0xf203  (83 bytes)
; ======================================================================


cuentas:		; Seis cuentas: la primera lleva el paso
	ld hl,0f1a8h		;f1b0   ; 0xF1A8: las cuentas
	ld b,006h		;f1b3
	ld hl,0f1a8h		;f1b5   ; cuantos cuadros lleva
	inc (hl)			;f1b8   ; cuadros por paso
	ld a,(0f1a6h)		;f1b9   ; 0xF1A6: cuadros por paso
	cp (hl)			;f1bc
	jr nc,L_F1C8		;f1bd
	ld (hl),000h		;f1bf   ; otra vez desde 0
	ld a,(0f1a7h)		;f1c1   ; un paso mas
	inc a			;f1c4
	ld (0f1a7h),a		;f1c5   ; 0xF1A7: pasos pendientes
L_F1C8:
	inc hl			;f1c8   ; las demas, hacia 0
L_F1C9:
	ld a,(hl)			;f1c9   ; otra cuenta
	and a			;f1ca
	jr z,L_F1CF		;f1cb
	dec a			;f1cd   ; una menos
	ld (hl),a			;f1ce
L_F1CF:
	inc hl			;f1cf
	djnz L_F1C9		;f1d0   ; hasta acabar
	ret			;f1d2
cambia_desplazamiento:		; Escribe B dentro de la instruccion siguiente: (IX+01) pasa a ser (IX+B)
	ex (sp),ix		;f1d3
	ld (ix+002h),b		;f1d5
	ex (sp),ix		;f1d8
	ret			;f1da
pon_trozo:		; Principio y final, de numero de paso a direccion
	dec de			;f1db
	call direccion_de_paso		;f1dc   ; -> 0xC834 + 3 x DE
	ld (0ed2dh),hl		;f1df   ; 0xED2D: el paso de ahora
	ld e,c			;f1e2
	ld d,b			;f1e3
	call direccion_de_paso		;f1e4   ; -> 0xC834 + 3 x DE
	ld (0ed2fh),hl		;f1e7   ; 0xED2F: el ultimo paso
	ret			;f1ea
direccion_de_paso:		; 0xC834 + 3 x DE
	ld h,d			;f1eb
	ld l,e			;f1ec   ; por tres
	add hl,de			;f1ed
	add hl,de			;f1ee
	ld de,(0ed3ch)		;f1ef   ; 0xED3C: la tabla de frases
	add hl,de			;f1f3
	ret			;f1f4
sin_interrupciones:		; Las cierra, y si estaban abiertas las abre al volver del que llama
	ld a,i		;f1f5   ; el indicador P dice si estaban abiertas
	ret po			;f1f7   ; no lo estaban: nada que hacer
	ld iy,con_interrupciones		;f1f8   ; la vuelta pasara por 0xF201
	ex (sp),iy		;f1fc
	di			;f1fe   ; cerradas
	jp (iy)		;f1ff
con_interrupciones:
	ei			;f201   ; abiertas otra vez
	ret			;f202

; ----------------------------------------------------------------------
; DATOS relleno_final: Todo 00
;   0xf203..0x10000  (3581 bytes)
DATA_relleno_final:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f203  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f213  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f223  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f233  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f243  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f253  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f263  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f273  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f283  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f293  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c9h,0c9h,0c9h	; f2f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f303  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f313  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f323  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f333  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f343  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f353  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f363  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f373  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f383  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f393  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f3f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f403  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f413  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f423  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f433  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f443  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f453  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f463  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f473  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f483  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f493  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f4f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f503  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f513  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f523  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f533  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f543  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f553  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f563  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f573  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f583  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f593  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f5f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f603  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f613  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f623  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f633  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f643  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f653  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f663  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f673  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f683  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f693  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f6f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f703  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f713  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f723  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f733  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f743  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f753  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f763  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f773  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f783  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f793  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f7f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f803  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f813  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f823  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f833  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f843  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f853  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f863  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f873  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f883  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f893  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f8f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f903  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f913  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f923  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f933  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f943  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f953  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f963  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f973  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f983  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f993  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9a3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9b3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9c3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9d3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9e3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; f9f3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fa93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; faa3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fab3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fac3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fad3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fae3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; faf3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fb93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fba3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fbb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fbc3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fbd3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fbe3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fbf3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fc93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fca3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fcb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fcc3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fcd3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fce3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fcf3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fd93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fda3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fdb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fdc3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fdd3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fde3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fdf3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fe93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fea3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; feb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fec3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fed3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fee3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fef3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff03  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff13  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff23  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ff93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ffa3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ffb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ffc3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ffd3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; ffe3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; fff3  .............
