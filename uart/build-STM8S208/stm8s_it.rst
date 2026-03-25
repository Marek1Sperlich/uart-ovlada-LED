                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module stm8s_it
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _UART1_ReceiveData8
                                     12 	.globl _TIM4_ClearFlag
                                     13 	.globl _TRAP_IRQHandler
                                     14 	.globl _TLI_IRQHandler
                                     15 	.globl _AWU_IRQHandler
                                     16 	.globl _CLK_IRQHandler
                                     17 	.globl _EXTI_PORTA_IRQHandler
                                     18 	.globl _EXTI_PORTB_IRQHandler
                                     19 	.globl _EXTI_PORTC_IRQHandler
                                     20 	.globl _EXTI_PORTD_IRQHandler
                                     21 	.globl _EXTI_PORTE_IRQHandler
                                     22 	.globl _CAN_RX_IRQHandler
                                     23 	.globl _CAN_TX_IRQHandler
                                     24 	.globl _SPI_IRQHandler
                                     25 	.globl _TIM1_UPD_OVF_TRG_BRK_IRQHandler
                                     26 	.globl _TIM1_CAP_COM_IRQHandler
                                     27 	.globl _TIM2_UPD_OVF_BRK_IRQHandler
                                     28 	.globl _TIM2_CAP_COM_IRQHandler
                                     29 	.globl _TIM3_UPD_OVF_BRK_IRQHandler
                                     30 	.globl _TIM3_CAP_COM_IRQHandler
                                     31 	.globl _UART1_TX_IRQHandler
                                     32 	.globl _UART1_RX_IRQHandler
                                     33 	.globl _I2C_IRQHandler
                                     34 	.globl _UART3_TX_IRQHandler
                                     35 	.globl _UART3_RX_IRQHandler
                                     36 	.globl _ADC2_IRQHandler
                                     37 	.globl _TIM4_UPD_OVF_IRQHandler
                                     38 	.globl _EEPROM_EEC_IRQHandler
                                     39 ;--------------------------------------------------------
                                     40 ; ram data
                                     41 ;--------------------------------------------------------
                                     42 	.area DATA
                                     43 ;--------------------------------------------------------
                                     44 ; ram data
                                     45 ;--------------------------------------------------------
                                     46 	.area INITIALIZED
                                     47 ;--------------------------------------------------------
                                     48 ; absolute external ram data
                                     49 ;--------------------------------------------------------
                                     50 	.area DABS (ABS)
                                     51 
                                     52 ; default segment ordering for linker
                                     53 	.area HOME
                                     54 	.area GSINIT
                                     55 	.area GSFINAL
                                     56 	.area CONST
                                     57 	.area INITIALIZER
                                     58 	.area CODE
                                     59 
                                     60 ;--------------------------------------------------------
                                     61 ; global & static initialisations
                                     62 ;--------------------------------------------------------
                                     63 	.area HOME
                                     64 	.area GSINIT
                                     65 	.area GSFINAL
                                     66 	.area GSINIT
                                     67 ;--------------------------------------------------------
                                     68 ; Home
                                     69 ;--------------------------------------------------------
                                     70 	.area HOME
                                     71 	.area HOME
                                     72 ;--------------------------------------------------------
                                     73 ; code
                                     74 ;--------------------------------------------------------
                                     75 	.area CODE
                                     76 ;	./src/stm8s_it.c: 68: INTERRUPT_HANDLER_TRAP(TRAP_IRQHandler)
                                     77 ; genLabel
                                     78 ;	-----------------------------------------
                                     79 ;	 function TRAP_IRQHandler
                                     80 ;	-----------------------------------------
                                     81 ;	Register assignment is optimal.
                                     82 ;	Stack space usage: 0 bytes.
      00826D                         83 _TRAP_IRQHandler:
                                     84 ;	./src/stm8s_it.c: 73: }
                                     85 ; genLabel
      00826D                         86 00101$:
                                     87 ; genEndFunction
      00826D 80               [11]   88 	iret
                                     89 ;	./src/stm8s_it.c: 79: INTERRUPT_HANDLER(TLI_IRQHandler, 0)
                                     90 ; genLabel
                                     91 ;	-----------------------------------------
                                     92 ;	 function TLI_IRQHandler
                                     93 ;	-----------------------------------------
                                     94 ;	Register assignment is optimal.
                                     95 ;	Stack space usage: 0 bytes.
      00826E                         96 _TLI_IRQHandler:
                                     97 ;	./src/stm8s_it.c: 84: }
                                     98 ; genLabel
      00826E                         99 00101$:
                                    100 ; genEndFunction
      00826E 80               [11]  101 	iret
                                    102 ;	./src/stm8s_it.c: 91: INTERRUPT_HANDLER(AWU_IRQHandler, 1)
                                    103 ; genLabel
                                    104 ;	-----------------------------------------
                                    105 ;	 function AWU_IRQHandler
                                    106 ;	-----------------------------------------
                                    107 ;	Register assignment is optimal.
                                    108 ;	Stack space usage: 0 bytes.
      00826F                        109 _AWU_IRQHandler:
                                    110 ;	./src/stm8s_it.c: 96: }
                                    111 ; genLabel
      00826F                        112 00101$:
                                    113 ; genEndFunction
      00826F 80               [11]  114 	iret
                                    115 ;	./src/stm8s_it.c: 103: INTERRUPT_HANDLER(CLK_IRQHandler, 2)
                                    116 ; genLabel
                                    117 ;	-----------------------------------------
                                    118 ;	 function CLK_IRQHandler
                                    119 ;	-----------------------------------------
                                    120 ;	Register assignment is optimal.
                                    121 ;	Stack space usage: 0 bytes.
      008270                        122 _CLK_IRQHandler:
                                    123 ;	./src/stm8s_it.c: 108: }
                                    124 ; genLabel
      008270                        125 00101$:
                                    126 ; genEndFunction
      008270 80               [11]  127 	iret
                                    128 ;	./src/stm8s_it.c: 115: INTERRUPT_HANDLER(EXTI_PORTA_IRQHandler, 3)
                                    129 ; genLabel
                                    130 ;	-----------------------------------------
                                    131 ;	 function EXTI_PORTA_IRQHandler
                                    132 ;	-----------------------------------------
                                    133 ;	Register assignment is optimal.
                                    134 ;	Stack space usage: 0 bytes.
      008271                        135 _EXTI_PORTA_IRQHandler:
                                    136 ;	./src/stm8s_it.c: 120: }
                                    137 ; genLabel
      008271                        138 00101$:
                                    139 ; genEndFunction
      008271 80               [11]  140 	iret
                                    141 ;	./src/stm8s_it.c: 127: INTERRUPT_HANDLER(EXTI_PORTB_IRQHandler, 4)
                                    142 ; genLabel
                                    143 ;	-----------------------------------------
                                    144 ;	 function EXTI_PORTB_IRQHandler
                                    145 ;	-----------------------------------------
                                    146 ;	Register assignment is optimal.
                                    147 ;	Stack space usage: 0 bytes.
      008272                        148 _EXTI_PORTB_IRQHandler:
                                    149 ;	./src/stm8s_it.c: 132: }
                                    150 ; genLabel
      008272                        151 00101$:
                                    152 ; genEndFunction
      008272 80               [11]  153 	iret
                                    154 ;	./src/stm8s_it.c: 139: INTERRUPT_HANDLER(EXTI_PORTC_IRQHandler, 5)
                                    155 ; genLabel
                                    156 ;	-----------------------------------------
                                    157 ;	 function EXTI_PORTC_IRQHandler
                                    158 ;	-----------------------------------------
                                    159 ;	Register assignment is optimal.
                                    160 ;	Stack space usage: 0 bytes.
      008273                        161 _EXTI_PORTC_IRQHandler:
                                    162 ;	./src/stm8s_it.c: 144: }
                                    163 ; genLabel
      008273                        164 00101$:
                                    165 ; genEndFunction
      008273 80               [11]  166 	iret
                                    167 ;	./src/stm8s_it.c: 151: INTERRUPT_HANDLER(EXTI_PORTD_IRQHandler, 6)
                                    168 ; genLabel
                                    169 ;	-----------------------------------------
                                    170 ;	 function EXTI_PORTD_IRQHandler
                                    171 ;	-----------------------------------------
                                    172 ;	Register assignment is optimal.
                                    173 ;	Stack space usage: 0 bytes.
      008274                        174 _EXTI_PORTD_IRQHandler:
                                    175 ;	./src/stm8s_it.c: 156: }
                                    176 ; genLabel
      008274                        177 00101$:
                                    178 ; genEndFunction
      008274 80               [11]  179 	iret
                                    180 ;	./src/stm8s_it.c: 163: INTERRUPT_HANDLER(EXTI_PORTE_IRQHandler, 7)
                                    181 ; genLabel
                                    182 ;	-----------------------------------------
                                    183 ;	 function EXTI_PORTE_IRQHandler
                                    184 ;	-----------------------------------------
                                    185 ;	Register assignment is optimal.
                                    186 ;	Stack space usage: 0 bytes.
      008275                        187 _EXTI_PORTE_IRQHandler:
                                    188 ;	./src/stm8s_it.c: 168: }
                                    189 ; genLabel
      008275                        190 00101$:
                                    191 ; genEndFunction
      008275 80               [11]  192 	iret
                                    193 ;	./src/stm8s_it.c: 189: INTERRUPT_HANDLER(CAN_RX_IRQHandler, 8)
                                    194 ; genLabel
                                    195 ;	-----------------------------------------
                                    196 ;	 function CAN_RX_IRQHandler
                                    197 ;	-----------------------------------------
                                    198 ;	Register assignment is optimal.
                                    199 ;	Stack space usage: 0 bytes.
      008276                        200 _CAN_RX_IRQHandler:
                                    201 ;	./src/stm8s_it.c: 194: }
                                    202 ; genLabel
      008276                        203 00101$:
                                    204 ; genEndFunction
      008276 80               [11]  205 	iret
                                    206 ;	./src/stm8s_it.c: 201: INTERRUPT_HANDLER(CAN_TX_IRQHandler, 9)
                                    207 ; genLabel
                                    208 ;	-----------------------------------------
                                    209 ;	 function CAN_TX_IRQHandler
                                    210 ;	-----------------------------------------
                                    211 ;	Register assignment is optimal.
                                    212 ;	Stack space usage: 0 bytes.
      008277                        213 _CAN_TX_IRQHandler:
                                    214 ;	./src/stm8s_it.c: 206: }
                                    215 ; genLabel
      008277                        216 00101$:
                                    217 ; genEndFunction
      008277 80               [11]  218 	iret
                                    219 ;	./src/stm8s_it.c: 214: INTERRUPT_HANDLER(SPI_IRQHandler, 10)
                                    220 ; genLabel
                                    221 ;	-----------------------------------------
                                    222 ;	 function SPI_IRQHandler
                                    223 ;	-----------------------------------------
                                    224 ;	Register assignment is optimal.
                                    225 ;	Stack space usage: 0 bytes.
      008278                        226 _SPI_IRQHandler:
                                    227 ;	./src/stm8s_it.c: 219: }
                                    228 ; genLabel
      008278                        229 00101$:
                                    230 ; genEndFunction
      008278 80               [11]  231 	iret
                                    232 ;	./src/stm8s_it.c: 226: INTERRUPT_HANDLER(TIM1_UPD_OVF_TRG_BRK_IRQHandler, 11)
                                    233 ; genLabel
                                    234 ;	-----------------------------------------
                                    235 ;	 function TIM1_UPD_OVF_TRG_BRK_IRQHandler
                                    236 ;	-----------------------------------------
                                    237 ;	Register assignment is optimal.
                                    238 ;	Stack space usage: 0 bytes.
      008279                        239 _TIM1_UPD_OVF_TRG_BRK_IRQHandler:
                                    240 ;	./src/stm8s_it.c: 231: }
                                    241 ; genLabel
      008279                        242 00101$:
                                    243 ; genEndFunction
      008279 80               [11]  244 	iret
                                    245 ;	./src/stm8s_it.c: 238: INTERRUPT_HANDLER(TIM1_CAP_COM_IRQHandler, 12)
                                    246 ; genLabel
                                    247 ;	-----------------------------------------
                                    248 ;	 function TIM1_CAP_COM_IRQHandler
                                    249 ;	-----------------------------------------
                                    250 ;	Register assignment is optimal.
                                    251 ;	Stack space usage: 0 bytes.
      00827A                        252 _TIM1_CAP_COM_IRQHandler:
                                    253 ;	./src/stm8s_it.c: 243: }
                                    254 ; genLabel
      00827A                        255 00101$:
                                    256 ; genEndFunction
      00827A 80               [11]  257 	iret
                                    258 ;	./src/stm8s_it.c: 275: INTERRUPT_HANDLER(TIM2_UPD_OVF_BRK_IRQHandler, 13)
                                    259 ; genLabel
                                    260 ;	-----------------------------------------
                                    261 ;	 function TIM2_UPD_OVF_BRK_IRQHandler
                                    262 ;	-----------------------------------------
                                    263 ;	Register assignment is optimal.
                                    264 ;	Stack space usage: 0 bytes.
      00827B                        265 _TIM2_UPD_OVF_BRK_IRQHandler:
                                    266 ;	./src/stm8s_it.c: 280: }
                                    267 ; genLabel
      00827B                        268 00101$:
                                    269 ; genEndFunction
      00827B 80               [11]  270 	iret
                                    271 ;	./src/stm8s_it.c: 287: INTERRUPT_HANDLER(TIM2_CAP_COM_IRQHandler, 14)
                                    272 ; genLabel
                                    273 ;	-----------------------------------------
                                    274 ;	 function TIM2_CAP_COM_IRQHandler
                                    275 ;	-----------------------------------------
                                    276 ;	Register assignment is optimal.
                                    277 ;	Stack space usage: 0 bytes.
      00827C                        278 _TIM2_CAP_COM_IRQHandler:
                                    279 ;	./src/stm8s_it.c: 292: }
                                    280 ; genLabel
      00827C                        281 00101$:
                                    282 ; genEndFunction
      00827C 80               [11]  283 	iret
                                    284 ;	./src/stm8s_it.c: 302: INTERRUPT_HANDLER(TIM3_UPD_OVF_BRK_IRQHandler, 15)
                                    285 ; genLabel
                                    286 ;	-----------------------------------------
                                    287 ;	 function TIM3_UPD_OVF_BRK_IRQHandler
                                    288 ;	-----------------------------------------
                                    289 ;	Register assignment is optimal.
                                    290 ;	Stack space usage: 0 bytes.
      00827D                        291 _TIM3_UPD_OVF_BRK_IRQHandler:
                                    292 ;	./src/stm8s_it.c: 307: }
                                    293 ; genLabel
      00827D                        294 00101$:
                                    295 ; genEndFunction
      00827D 80               [11]  296 	iret
                                    297 ;	./src/stm8s_it.c: 314: INTERRUPT_HANDLER(TIM3_CAP_COM_IRQHandler, 16)
                                    298 ; genLabel
                                    299 ;	-----------------------------------------
                                    300 ;	 function TIM3_CAP_COM_IRQHandler
                                    301 ;	-----------------------------------------
                                    302 ;	Register assignment is optimal.
                                    303 ;	Stack space usage: 0 bytes.
      00827E                        304 _TIM3_CAP_COM_IRQHandler:
                                    305 ;	./src/stm8s_it.c: 319: }
                                    306 ; genLabel
      00827E                        307 00101$:
                                    308 ; genEndFunction
      00827E 80               [11]  309 	iret
                                    310 ;	./src/stm8s_it.c: 329: INTERRUPT_HANDLER(UART1_TX_IRQHandler, 17)
                                    311 ; genLabel
                                    312 ;	-----------------------------------------
                                    313 ;	 function UART1_TX_IRQHandler
                                    314 ;	-----------------------------------------
                                    315 ;	Register assignment is optimal.
                                    316 ;	Stack space usage: 0 bytes.
      00827F                        317 _UART1_TX_IRQHandler:
                                    318 ;	./src/stm8s_it.c: 334: }
                                    319 ; genLabel
      00827F                        320 00101$:
                                    321 ; genEndFunction
      00827F 80               [11]  322 	iret
                                    323 ;	./src/stm8s_it.c: 341: INTERRUPT_HANDLER(UART1_RX_IRQHandler, 18)
                                    324 ; genLabel
                                    325 ;	-----------------------------------------
                                    326 ;	 function UART1_RX_IRQHandler
                                    327 ;	-----------------------------------------
                                    328 ;	Register assignment might be sub-optimal.
                                    329 ;	Stack space usage: 0 bytes.
      008280                        330 _UART1_RX_IRQHandler:
                                    331 ;	Reset bit 6 of reg CC. Hardware bug workaround.
      008280 62               [ 2]  332 	div	x, a
                                    333 ;	./src/stm8s_it.c: 345: c = UART1_ReceiveData8();
                                    334 ; genCall
      008281 CD 84 DB         [ 4]  335 	call	_UART1_ReceiveData8
                                    336 ;	./src/stm8s_it.c: 346: if (c == '0'){
                                    337 ; genCmpEQorNE
      008284 A1 30            [ 1]  338 	cp	a, #0x30
      008286 26 03            [ 1]  339 	jrne	00130$
      008288 CC 82 8E         [ 2]  340 	jp	00131$
      00828B                        341 00130$:
      00828B CC 82 96         [ 2]  342 	jp	00102$
      00828E                        343 00131$:
                                    344 ; skipping generated iCode
                                    345 ;	./src/stm8s_it.c: 347: nula = TRUE;
                                    346 ; genAssign
      00828E 35 01 00 01      [ 1]  347 	mov	_nula+0, #0x01
                                    348 ;	./src/stm8s_it.c: 348: zprava = TRUE;
                                    349 ; genAssign
      008292 35 01 00 02      [ 1]  350 	mov	_zprava+0, #0x01
                                    351 ; genLabel
      008296                        352 00102$:
                                    353 ;	./src/stm8s_it.c: 350: if (c >= '1' && c <= '9'){
                                    354 ; genCmp
                                    355 ; genCmpTnz
      008296 A1 31            [ 1]  356 	cp	a, #0x31
      008298 24 03            [ 1]  357 	jrnc	00132$
      00829A CC 82 BB         [ 2]  358 	jp	00106$
      00829D                        359 00132$:
                                    360 ; skipping generated iCode
                                    361 ; genCmp
                                    362 ; genCmpTnz
      00829D A1 39            [ 1]  363 	cp	a, #0x39
      00829F 23 03            [ 2]  364 	jrule	00133$
      0082A1 CC 82 BB         [ 2]  365 	jp	00106$
      0082A4                        366 00133$:
                                    367 ; skipping generated iCode
                                    368 ;	./src/stm8s_it.c: 351: ledtime = 400 / (c - '0');
                                    369 ; genCast
                                    370 ; genAssign
      0082A4 5F               [ 1]  371 	clrw	x
                                    372 ; genMinus
      0082A5 97               [ 1]  373 	ld	xl, a
      0082A6 1D 00 30         [ 2]  374 	subw	x, #0x0030
                                    375 ; genIPush
      0082A9 89               [ 2]  376 	pushw	x
                                    377 ; genSend
      0082AA AE 01 90         [ 2]  378 	ldw	x, #0x0190
                                    379 ; genCall
      0082AD CD 88 B2         [ 4]  380 	call	__divsint
                                    381 ; genCast
                                    382 ; genAssign
                                    383 ; genAssign
      0082B0 CF 00 03         [ 2]  384 	ldw	_ledtime+0, x
                                    385 ;	./src/stm8s_it.c: 352: nula = FALSE;
                                    386 ; genAssign
      0082B3 72 5F 00 01      [ 1]  387 	clr	_nula+0
                                    388 ;	./src/stm8s_it.c: 353: zprava = TRUE;
                                    389 ; genAssign
      0082B7 35 01 00 02      [ 1]  390 	mov	_zprava+0, #0x01
                                    391 ; genLabel
      0082BB                        392 00106$:
                                    393 ;	./src/stm8s_it.c: 360: }
                                    394 ; genEndFunction
      0082BB 80               [11]  395 	iret
                                    396 ;	./src/stm8s_it.c: 368: INTERRUPT_HANDLER(I2C_IRQHandler, 19)
                                    397 ; genLabel
                                    398 ;	-----------------------------------------
                                    399 ;	 function I2C_IRQHandler
                                    400 ;	-----------------------------------------
                                    401 ;	Register assignment is optimal.
                                    402 ;	Stack space usage: 0 bytes.
      0082BC                        403 _I2C_IRQHandler:
                                    404 ;	./src/stm8s_it.c: 373: }
                                    405 ; genLabel
      0082BC                        406 00101$:
                                    407 ; genEndFunction
      0082BC 80               [11]  408 	iret
                                    409 ;	./src/stm8s_it.c: 407: INTERRUPT_HANDLER(UART3_TX_IRQHandler, 20)
                                    410 ; genLabel
                                    411 ;	-----------------------------------------
                                    412 ;	 function UART3_TX_IRQHandler
                                    413 ;	-----------------------------------------
                                    414 ;	Register assignment is optimal.
                                    415 ;	Stack space usage: 0 bytes.
      0082BD                        416 _UART3_TX_IRQHandler:
                                    417 ;	./src/stm8s_it.c: 412: }
                                    418 ; genLabel
      0082BD                        419 00101$:
                                    420 ; genEndFunction
      0082BD 80               [11]  421 	iret
                                    422 ;	./src/stm8s_it.c: 419: INTERRUPT_HANDLER(UART3_RX_IRQHandler, 21)
                                    423 ; genLabel
                                    424 ;	-----------------------------------------
                                    425 ;	 function UART3_RX_IRQHandler
                                    426 ;	-----------------------------------------
                                    427 ;	Register assignment is optimal.
                                    428 ;	Stack space usage: 0 bytes.
      0082BE                        429 _UART3_RX_IRQHandler:
                                    430 ;	./src/stm8s_it.c: 424: }
                                    431 ; genLabel
      0082BE                        432 00101$:
                                    433 ; genEndFunction
      0082BE 80               [11]  434 	iret
                                    435 ;	./src/stm8s_it.c: 433: INTERRUPT_HANDLER(ADC2_IRQHandler, 22)
                                    436 ; genLabel
                                    437 ;	-----------------------------------------
                                    438 ;	 function ADC2_IRQHandler
                                    439 ;	-----------------------------------------
                                    440 ;	Register assignment is optimal.
                                    441 ;	Stack space usage: 0 bytes.
      0082BF                        442 _ADC2_IRQHandler:
                                    443 ;	./src/stm8s_it.c: 439: return;
                                    444 ; genReturn
                                    445 ; genLabel
      0082BF                        446 00101$:
                                    447 ;	./src/stm8s_it.c: 441: }
                                    448 ; genEndFunction
      0082BF 80               [11]  449 	iret
                                    450 ;	./src/stm8s_it.c: 490: INTERRUPT_HANDLER(TIM4_UPD_OVF_IRQHandler, 23)
                                    451 ; genLabel
                                    452 ;	-----------------------------------------
                                    453 ;	 function TIM4_UPD_OVF_IRQHandler
                                    454 ;	-----------------------------------------
                                    455 ;	Register assignment might be sub-optimal.
                                    456 ;	Stack space usage: 0 bytes.
      0082C0                        457 _TIM4_UPD_OVF_IRQHandler:
                                    458 ;	Reset bit 6 of reg CC. Hardware bug workaround.
      0082C0 62               [ 2]  459 	div	x, a
                                    460 ;	./src/stm8s_it.c: 492: TIM4_ClearFlag(TIM4_FLAG_UPDATE);
                                    461 ; genSend
      0082C1 A6 01            [ 1]  462 	ld	a, #0x01
                                    463 ; genCall
      0082C3 CD 87 0F         [ 4]  464 	call	_TIM4_ClearFlag
                                    465 ;	./src/stm8s_it.c: 493: miliseconds++;
                                    466 ; genAssign
      0082C6 CE 00 0B         [ 2]  467 	ldw	x, _miliseconds+2
      0082C9 90 CE 00 09      [ 2]  468 	ldw	y, _miliseconds+0
                                    469 ; genPlus
      0082CD 5C               [ 1]  470 	incw	x
      0082CE 26 02            [ 1]  471 	jrne	00103$
      0082D0 90 5C            [ 1]  472 	incw	y
      0082D2                        473 00103$:
                                    474 ; genAssign
      0082D2 CF 00 0B         [ 2]  475 	ldw	_miliseconds+2, x
      0082D5 90 CF 00 09      [ 2]  476 	ldw	_miliseconds+0, y
                                    477 ; genLabel
      0082D9                        478 00101$:
                                    479 ;	./src/stm8s_it.c: 494: }
                                    480 ; genEndFunction
      0082D9 80               [11]  481 	iret
                                    482 ;	./src/stm8s_it.c: 502: INTERRUPT_HANDLER(EEPROM_EEC_IRQHandler, 24)
                                    483 ; genLabel
                                    484 ;	-----------------------------------------
                                    485 ;	 function EEPROM_EEC_IRQHandler
                                    486 ;	-----------------------------------------
                                    487 ;	Register assignment is optimal.
                                    488 ;	Stack space usage: 0 bytes.
      0082DA                        489 _EEPROM_EEC_IRQHandler:
                                    490 ;	./src/stm8s_it.c: 507: }
                                    491 ; genLabel
      0082DA                        492 00101$:
                                    493 ; genEndFunction
      0082DA 80               [11]  494 	iret
                                    495 	.area CODE
                                    496 	.area CONST
                                    497 	.area INITIALIZER
                                    498 	.area CABS (ABS)
