;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.4.0 #14620 (Linux)
;--------------------------------------------------------
	.module main
	.optsdcc -mstm8
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _init_uart1
	.globl _milis
	.globl _init_milis
	.globl _GPIO_WriteReverse
	.globl _GPIO_Init
	.globl _CLK_HSIPrescalerConfig
	.globl _perioda
	.globl _frekvence
	.globl _ledtime
	.globl _zprava
	.globl _nula
	.globl _init
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area DATA
_nula::
	.ds 1
_zprava::
	.ds 1
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area INITIALIZED
_ledtime::
	.ds 2
_frekvence::
	.ds 2
_perioda::
	.ds 2
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area DABS (ABS)

; default segment ordering for linker
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area CONST
	.area INITIALIZER
	.area CODE

;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME
__interrupt_vect:
	int s_GSINIT ; reset
	int _TRAP_IRQHandler ; trap
	int _TLI_IRQHandler ; int0
	int _AWU_IRQHandler ; int1
	int _CLK_IRQHandler ; int2
	int _EXTI_PORTA_IRQHandler ; int3
	int _EXTI_PORTB_IRQHandler ; int4
	int _EXTI_PORTC_IRQHandler ; int5
	int _EXTI_PORTD_IRQHandler ; int6
	int _EXTI_PORTE_IRQHandler ; int7
	int _CAN_RX_IRQHandler ; int8
	int _CAN_TX_IRQHandler ; int9
	int _SPI_IRQHandler ; int10
	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
	int _TIM1_CAP_COM_IRQHandler ; int12
	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
	int _TIM2_CAP_COM_IRQHandler ; int14
	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
	int _TIM3_CAP_COM_IRQHandler ; int16
	int _UART1_TX_IRQHandler ; int17
	int _UART1_RX_IRQHandler ; int18
	int _I2C_IRQHandler ; int19
	int _UART3_TX_IRQHandler ; int20
	int _UART3_RX_IRQHandler ; int21
	int _ADC2_IRQHandler ; int22
	int _TIM4_UPD_OVF_IRQHandler ; int23
	int _EEPROM_EEC_IRQHandler ; int24
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area GSINIT
	call	___sdcc_external_startup
	tnz	a
	jreq	__sdcc_init_data
	jp	__sdcc_program_startup
__sdcc_init_data:
; stm8_genXINIT() start
	ldw x, #l_DATA
	jreq	00002$
00001$:
	clr (s_DATA - 1, x)
	decw x
	jrne	00001$
00002$:
	ldw	x, #l_INITIALIZER
	jreq	00004$
00003$:
	ld	a, (s_INITIALIZER - 1, x)
	ld	(s_INITIALIZED - 1, x), a
	decw	x
	jrne	00003$
00004$:
; stm8_genXINIT() end
	.area GSFINAL
	jp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME
	.area HOME
__sdcc_program_startup:
	jp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CODE
;	./src/main.c: 20: void init(void)
; genLabel
;	-----------------------------------------
;	 function init
;	-----------------------------------------
;	Register assignment is optimal.
;	Stack space usage: 0 bytes.
_init:
;	./src/main.c: 22: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
; genSend
	clr	a
; genCall
	call	_CLK_HSIPrescalerConfig
;	./src/main.c: 23: init_milis();
; genCall
	call	_init_milis
;	./src/main.c: 24: init_uart1();
; genCall
	call	_init_uart1
;	./src/main.c: 26: GPIO_Init(LED_PORT, LED_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
; genIPush
	push	#0xc0
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x500a
; genCall
	call	_GPIO_Init
; genLabel
00101$:
;	./src/main.c: 28: }
; genEndFunction
	ret
;	./src/main.c: 31: int main(void)
; genLabel
;	-----------------------------------------
;	 function main
;	-----------------------------------------
;	Register assignment might be sub-optimal.
;	Stack space usage: 12 bytes.
_main:
	sub	sp, #12
;	./src/main.c: 34: uint32_t time = 0;
; genAssign
	clrw	x
	ldw	(0x03, sp), x
	ldw	(0x01, sp), x
;	./src/main.c: 36: init();
; genCall
	call	_init
;	./src/main.c: 38: while (1) {
; genLabel
00110$:
;	./src/main.c: 39: if ((milis() - time > ledtime) && nula == FALSE) {
; genCall
	call	_milis
	ldw	(0x0b, sp), x
	ldw	(0x09, sp), y
; genMinus
	ldw	x, (0x0b, sp)
	subw	x, (0x03, sp)
	ldw	(0x07, sp), x
	ld	a, (0x0a, sp)
	sbc	a, (0x02, sp)
	ld	(0x06, sp), a
	ld	a, (0x09, sp)
	sbc	a, (0x01, sp)
	ld	(0x05, sp), a
; genCast
; genAssign
	ldw	x, _ledtime+0
	ldw	(0x0b, sp), x
	clr	(0x0a, sp)
	clr	(0x09, sp)
; genCmp
; genCmpTnz
	ldw	x, (0x0b, sp)
	cpw	x, (0x07, sp)
	clr	a
	sbc	a, (0x06, sp)
	clr	a
	sbc	a, (0x05, sp)
	jrc	00135$
	jp	00110$
00135$:
; skipping generated iCode
; genIfx
	btjf	_nula+0, #0, 00136$
	jp	00110$
00136$:
;	./src/main.c: 40: time = milis();
; genCall
	call	_milis
	ldw	(0x03, sp), x
	ldw	(0x01, sp), y
;	./src/main.c: 41: REVERSE(LED); 
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x500a
; genCall
	call	_GPIO_WriteReverse
;	./src/main.c: 43: continue;
; genGoto
	jp	00110$
;	./src/main.c: 53: zprava = FALSE;
; genLabel
00112$:
;	./src/main.c: 55: }
; genEndFunction
	addw	sp, #12
	ret
	.area CODE
	.area CONST
	.area CONST
___str_1:
	.ascii "LED zastavena ve stavu p"
	.db 0xc5
	.db 0x99
	.ascii "i stisku '0'. "
	.db 0x00
	.area CODE
	.area CONST
___str_2:
	.ascii "Perioda: %u ms, Frekvence: %u Hz "
	.db 0x0a
	.db 0x00
	.area CODE
	.area INITIALIZER
__xinit__ledtime:
	.dw #0x0320
__xinit__frekvence:
	.dw #0x0000
__xinit__perioda:
	.dw #0x0000
	.area CABS (ABS)
