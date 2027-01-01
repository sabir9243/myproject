#include <stdint.h>

/* Linker symbols */
extern uint32_t _estack;
extern uint32_t _sidata, _sdata, _edata;
extern uint32_t _sbss, _ebss;

extern int main(void);

void Default_Handler(void) {
    while (1) { __asm volatile("wfi"); }
}

void Reset_Handler(void) {
    /* Copy .data from Flash to SRAM */
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;
    while (dst < &_edata) {
        *dst++ = *src++;
    }

    /* Zero-initialize .bss */
    dst = &_sbss;
    while (dst < &_ebss) {
        *dst++ = 0;
    }

    main();
    while (1);
}

/* Cortex-M33 Vector Table */
__attribute__((section(".vectors"), used))
const uint32_t vector_table[16] = {
    (uint32_t)&_estack,         /* 0: Initial Stack Pointer */
    (uint32_t)Reset_Handler,    /* 1: Reset Handler (Thumb bit set automatically by compiler) */
    (uint32_t)Default_Handler,  /* 2: NMI */
    (uint32_t)Default_Handler,  /* 3: HardFault */
    (uint32_t)Default_Handler,  /* 4: MemManage */
    (uint32_t)Default_Handler,  /* 5: BusFault */
    (uint32_t)Default_Handler,  /* 6: UsageFault */
    (uint32_t)Default_Handler,  /* 7: SecureFault */
    0, 0, 0,                    /* 8-10: Reserved */
    (uint32_t)Default_Handler,  /* 11: SVCall */
    (uint32_t)Default_Handler,  /* 12: Debug Monitor */
    0,                          /* 13: Reserved */
    (uint32_t)Default_Handler,  /* 14: PendSV */
    (uint32_t)Default_Handler   /* 15: SysTick */
};

/* RP2350 Boot ROM Metadata Block (Arm Cortex-M33 Secure EXE) */
__attribute__((section(".embedded_block"), used))
const uint32_t image_def[5] = {
    0xffffded3, /* PICOBIN_BLOCK_MARKER_START */
    0x10210142, /* IMAGE_TYPE: EXE + Secure + Arm + RP2350 */
    0x000001ff, /* PICOBIN_BLOCK_ITEM_2BS_LAST (1 item, size 1) */
    0x00000000, /* Relative offset to next block (0 = loop to self) */
    0xab123579  /* PICOBIN_BLOCK_MARKER_END */
};