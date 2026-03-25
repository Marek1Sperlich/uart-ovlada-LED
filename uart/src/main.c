#include <stdbool.h>
#include <stm8s.h>
#include <stdio.h>
#include "main.h"
#include "milis.h"
//#include "delay.h"
#include "uart1.h"
#include "daughterboard.h"


#define LED_PORT GPIOC
#define LED_PIN GPIO_PIN_5

uint16_t ledtime = 800;
bool premena ;
bool kls;
uint16_t frekvence = 0;
uint16_t perioda = 0;

void init(void)
{
    CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
    init_milis();
    init_uart1();

    GPIO_Init(LED_PORT, LED_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);

}


int main(void)
{
  
    uint32_t time = 0;
    
    init();

    while (1) {
        if ((milis() - time > ledtime) && premena == FALSE) {
            time = milis();
            REVERSE(LED); 
        }
        continue;
        if (kls == TRUE){
            if (premena == TRUE){
                printf("LED zastavena ve stavu při stisku '0'. \n");
            }else{
                perioda = ledtime*2;
                frekvence = (1000/perioda);
                printf("Perioda: %u ms, Frekvence: %u Hz \n", perioda, frekvence);
            }
        }
        kls = FALSE;
    }
}

/*-------------------------------  Assert -----------------------------------*/
#include "__assert__.h"
