                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _init_uart1
                                     13 	.globl _milis
                                     14 	.globl _init_milis
                                     15 	.globl _GPIO_WriteReverse
                                     16 	.globl _GPIO_Init
                                     17 	.globl _CLK_HSIPrescalerConfig
                                     18 	.globl _perioda
                                     19 	.globl _frekvence
                                     20 	.globl _ledtime
                                     21 	.globl _zprava
                                     22 	.globl _nula
                                     23 	.globl _init
                                     24 ;--------------------------------------------------------
                                     25 ; ram data
                                     26 ;--------------------------------------------------------
                                     27 	.area DATA
      000001                         28 _nula::
      000001                         29 	.ds 1
      000002                         30 _zprava::
      000002                         31 	.ds 1
                                     32 ;--------------------------------------------------------
                                     33 ; ram data
                                     34 ;--------------------------------------------------------
                                     35 	.area INITIALIZED
      000003                         36 _ledtime::
      000003                         37 	.ds 2
      000005                         38 _frekvence::
      000005                         39 	.ds 2
      000007                         40 _perioda::
      000007                         41 	.ds 2
                                     42 ;--------------------------------------------------------
                                     43 ; Stack segment in internal ram
                                     44 ;--------------------------------------------------------
                                     45 	.area SSEG
      008921                         46 __start__stack:
      008921                         47 	.ds	1
                                     48 
                                     49 ;--------------------------------------------------------
                                     50 ; absolute external ram data
                                     51 ;--------------------------------------------------------
                                     52 	.area DABS (ABS)
                                     53 
                                     54 ; default segment ordering for linker
                                     55 	.area HOME
                                     56 	.area GSINIT
                                     57 	.area GSFINAL
                                     58 	.area CONST
                                     59 	.area INITIALIZER
                                     60 	.area CODE
                                     61 
                                     62 ;--------------------------------------------------------
                                     63 ; interrupt vector
                                     64 ;--------------------------------------------------------
                                     65 	.area HOME
      008000                         66 __interrupt_vect:
      008000 82 00 80 6F             67 	int s_GSINIT ; reset
      008004 82 00 82 6D             68 	int _TRAP_IRQHandler ; trap
      008008 82 00 82 6E             69 	int _TLI_IRQHandler ; int0
      00800C 82 00 82 6F             70 	int _AWU_IRQHandler ; int1
      008010 82 00 82 70             71 	int _CLK_IRQHandler ; int2
      008014 82 00 82 71             72 	int _EXTI_PORTA_IRQHandler ; int3
      008018 82 00 82 72             73 	int _EXTI_PORTB_IRQHandler ; int4
      00801C 82 00 82 73             74 	int _EXTI_PORTC_IRQHandler ; int5
      008020 82 00 82 74             75 	int _EXTI_PORTD_IRQHandler ; int6
      008024 82 00 82 75             76 	int _EXTI_PORTE_IRQHandler ; int7
      008028 82 00 82 76             77 	int _CAN_RX_IRQHandler ; int8
      00802C 82 00 82 77             78 	int _CAN_TX_IRQHandler ; int9
      008030 82 00 82 78             79 	int _SPI_IRQHandler ; int10
      008034 82 00 82 79             80 	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
      008038 82 00 82 7A             81 	int _TIM1_CAP_COM_IRQHandler ; int12
      00803C 82 00 82 7B             82 	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
      008040 82 00 82 7C             83 	int _TIM2_CAP_COM_IRQHandler ; int14
      008044 82 00 82 7D             84 	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
      008048 82 00 82 7E             85 	int _TIM3_CAP_COM_IRQHandler ; int16
      00804C 82 00 82 7F             86 	int _UART1_TX_IRQHandler ; int17
      008050 82 00 82 80             87 	int _UART1_RX_IRQHandler ; int18
      008054 82 00 82 BC             88 	int _I2C_IRQHandler ; int19
      008058 82 00 82 BD             89 	int _UART3_TX_IRQHandler ; int20
      00805C 82 00 82 BE             90 	int _UART3_RX_IRQHandler ; int21
      008060 82 00 82 BF             91 	int _ADC2_IRQHandler ; int22
      008064 82 00 82 C0             92 	int _TIM4_UPD_OVF_IRQHandler ; int23
      008068 82 00 82 DA             93 	int _EEPROM_EEC_IRQHandler ; int24
                                     94 ;--------------------------------------------------------
                                     95 ; global & static initialisations
                                     96 ;--------------------------------------------------------
                                     97 	.area HOME
                                     98 	.area GSINIT
                                     99 	.area GSFINAL
                                    100 	.area GSINIT
      00806F CD 85 67         [ 4]  101 	call	___sdcc_external_startup
      008072 4D               [ 1]  102 	tnz	a
      008073 27 03            [ 1]  103 	jreq	__sdcc_init_data
      008075 CC 80 6C         [ 2]  104 	jp	__sdcc_program_startup
      008078                        105 __sdcc_init_data:
                                    106 ; stm8_genXINIT() start
      008078 AE 00 02         [ 2]  107 	ldw x, #l_DATA
      00807B 27 07            [ 1]  108 	jreq	00002$
      00807D                        109 00001$:
      00807D 72 4F 00 00      [ 1]  110 	clr (s_DATA - 1, x)
      008081 5A               [ 2]  111 	decw x
      008082 26 F9            [ 1]  112 	jrne	00001$
      008084                        113 00002$:
      008084 AE 00 0A         [ 2]  114 	ldw	x, #l_INITIALIZER
      008087 27 09            [ 1]  115 	jreq	00004$
      008089                        116 00003$:
      008089 D6 80 EC         [ 1]  117 	ld	a, (s_INITIALIZER - 1, x)
      00808C D7 00 02         [ 1]  118 	ld	(s_INITIALIZED - 1, x), a
      00808F 5A               [ 2]  119 	decw	x
      008090 26 F7            [ 1]  120 	jrne	00003$
      008092                        121 00004$:
                                    122 ; stm8_genXINIT() end
                                    123 	.area GSFINAL
      008092 CC 80 6C         [ 2]  124 	jp	__sdcc_program_startup
                                    125 ;--------------------------------------------------------
                                    126 ; Home
                                    127 ;--------------------------------------------------------
                                    128 	.area HOME
                                    129 	.area HOME
      00806C                        130 __sdcc_program_startup:
      00806C CC 81 D3         [ 2]  131 	jp	_main
                                    132 ;	return from main will return to caller
                                    133 ;--------------------------------------------------------
                                    134 ; code
                                    135 ;--------------------------------------------------------
                                    136 	.area CODE
                                    137 ;	./src/main.c: 20: void init(void)
                                    138 ; genLabel
                                    139 ;	-----------------------------------------
                                    140 ;	 function init
                                    141 ;	-----------------------------------------
                                    142 ;	Register assignment is optimal.
                                    143 ;	Stack space usage: 0 bytes.
      0081BE                        144 _init:
                                    145 ;	./src/main.c: 22: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
                                    146 ; genSend
      0081BE 4F               [ 1]  147 	clr	a
                                    148 ; genCall
      0081BF CD 85 85         [ 4]  149 	call	_CLK_HSIPrescalerConfig
                                    150 ;	./src/main.c: 23: init_milis();
                                    151 ; genCall
      0081C2 CD 82 4C         [ 4]  152 	call	_init_milis
                                    153 ;	./src/main.c: 24: init_uart1();
                                    154 ; genCall
      0081C5 CD 82 DB         [ 4]  155 	call	_init_uart1
                                    156 ;	./src/main.c: 26: GPIO_Init(LED_PORT, LED_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
                                    157 ; genIPush
      0081C8 4B C0            [ 1]  158 	push	#0xc0
                                    159 ; genSend
      0081CA A6 20            [ 1]  160 	ld	a, #0x20
                                    161 ; genSend
      0081CC AE 50 0A         [ 2]  162 	ldw	x, #0x500a
                                    163 ; genCall
      0081CF CD 83 28         [ 4]  164 	call	_GPIO_Init
                                    165 ; genLabel
      0081D2                        166 00101$:
                                    167 ;	./src/main.c: 28: }
                                    168 ; genEndFunction
      0081D2 81               [ 4]  169 	ret
                                    170 ;	./src/main.c: 31: int main(void)
                                    171 ; genLabel
                                    172 ;	-----------------------------------------
                                    173 ;	 function main
                                    174 ;	-----------------------------------------
                                    175 ;	Register assignment might be sub-optimal.
                                    176 ;	Stack space usage: 12 bytes.
      0081D3                        177 _main:
      0081D3 52 0C            [ 2]  178 	sub	sp, #12
                                    179 ;	./src/main.c: 34: uint32_t time = 0;
                                    180 ; genAssign
      0081D5 5F               [ 1]  181 	clrw	x
      0081D6 1F 03            [ 2]  182 	ldw	(0x03, sp), x
      0081D8 1F 01            [ 2]  183 	ldw	(0x01, sp), x
                                    184 ;	./src/main.c: 36: init();
                                    185 ; genCall
      0081DA CD 81 BE         [ 4]  186 	call	_init
                                    187 ;	./src/main.c: 38: while (1) {
                                    188 ; genLabel
      0081DD                        189 00110$:
                                    190 ;	./src/main.c: 39: if ((milis() - time > ledtime) && nula == FALSE) {
                                    191 ; genCall
      0081DD CD 82 2C         [ 4]  192 	call	_milis
      0081E0 1F 0B            [ 2]  193 	ldw	(0x0b, sp), x
      0081E2 17 09            [ 2]  194 	ldw	(0x09, sp), y
                                    195 ; genMinus
      0081E4 1E 0B            [ 2]  196 	ldw	x, (0x0b, sp)
      0081E6 72 F0 03         [ 2]  197 	subw	x, (0x03, sp)
      0081E9 1F 07            [ 2]  198 	ldw	(0x07, sp), x
      0081EB 7B 0A            [ 1]  199 	ld	a, (0x0a, sp)
      0081ED 12 02            [ 1]  200 	sbc	a, (0x02, sp)
      0081EF 6B 06            [ 1]  201 	ld	(0x06, sp), a
      0081F1 7B 09            [ 1]  202 	ld	a, (0x09, sp)
      0081F3 12 01            [ 1]  203 	sbc	a, (0x01, sp)
      0081F5 6B 05            [ 1]  204 	ld	(0x05, sp), a
                                    205 ; genCast
                                    206 ; genAssign
      0081F7 CE 00 03         [ 2]  207 	ldw	x, _ledtime+0
      0081FA 1F 0B            [ 2]  208 	ldw	(0x0b, sp), x
      0081FC 0F 0A            [ 1]  209 	clr	(0x0a, sp)
      0081FE 0F 09            [ 1]  210 	clr	(0x09, sp)
                                    211 ; genCmp
                                    212 ; genCmpTnz
      008200 1E 0B            [ 2]  213 	ldw	x, (0x0b, sp)
      008202 13 07            [ 2]  214 	cpw	x, (0x07, sp)
      008204 4F               [ 1]  215 	clr	a
      008205 12 06            [ 1]  216 	sbc	a, (0x06, sp)
      008207 4F               [ 1]  217 	clr	a
      008208 12 05            [ 1]  218 	sbc	a, (0x05, sp)
      00820A 25 03            [ 1]  219 	jrc	00135$
      00820C CC 81 DD         [ 2]  220 	jp	00110$
      00820F                        221 00135$:
                                    222 ; skipping generated iCode
                                    223 ; genIfx
      00820F 72 01 00 01 03   [ 2]  224 	btjf	_nula+0, #0, 00136$
      008214 CC 81 DD         [ 2]  225 	jp	00110$
      008217                        226 00136$:
                                    227 ;	./src/main.c: 40: time = milis();
                                    228 ; genCall
      008217 CD 82 2C         [ 4]  229 	call	_milis
      00821A 1F 03            [ 2]  230 	ldw	(0x03, sp), x
      00821C 17 01            [ 2]  231 	ldw	(0x01, sp), y
                                    232 ;	./src/main.c: 41: REVERSE(LED); 
                                    233 ; genSend
      00821E A6 20            [ 1]  234 	ld	a, #0x20
                                    235 ; genSend
      008220 AE 50 0A         [ 2]  236 	ldw	x, #0x500a
                                    237 ; genCall
      008223 CD 84 32         [ 4]  238 	call	_GPIO_WriteReverse
                                    239 ;	./src/main.c: 43: continue;
                                    240 ; genGoto
      008226 CC 81 DD         [ 2]  241 	jp	00110$
                                    242 ;	./src/main.c: 53: zprava = FALSE;
                                    243 ; genLabel
      008229                        244 00112$:
                                    245 ;	./src/main.c: 55: }
                                    246 ; genEndFunction
      008229 5B 0C            [ 2]  247 	addw	sp, #12
      00822B 81               [ 4]  248 	ret
                                    249 	.area CODE
                                    250 	.area CONST
                                    251 	.area CONST
      008095                        252 ___str_1:
      008095 4C 45 44 20 7A 61 73   253 	.ascii "LED zastavena ve stavu p"
             74 61 76 65 6E 61 20
             76 65 20 73 74 61 76
             75 20 70
      0080AD C5                     254 	.db 0xc5
      0080AE 99                     255 	.db 0x99
      0080AF 69 20 73 74 69 73 6B   256 	.ascii "i stisku '0'. "
             75 20 27 30 27 2E 20
      0080BD 00                     257 	.db 0x00
                                    258 	.area CODE
                                    259 	.area CONST
      0080BE                        260 ___str_2:
      0080BE 50 65 72 69 6F 64 61   261 	.ascii "Perioda: %u ms, Frekvence: %u Hz "
             3A 20 25 75 20 6D 73
             2C 20 46 72 65 6B 76
             65 6E 63 65 3A 20 25
             75 20 48 7A 20
      0080DF 0A                     262 	.db 0x0a
      0080E0 00                     263 	.db 0x00
                                    264 	.area CODE
                                    265 	.area INITIALIZER
      0080ED                        266 __xinit__ledtime:
      0080ED 03 20                  267 	.dw #0x0320
      0080EF                        268 __xinit__frekvence:
      0080EF 00 00                  269 	.dw #0x0000
      0080F1                        270 __xinit__perioda:
      0080F1 00 00                  271 	.dw #0x0000
                                    272 	.area CABS (ABS)
