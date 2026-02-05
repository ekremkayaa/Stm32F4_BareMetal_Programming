ENTRY(Reset_Handler)  /*the first piece of code that executes right after the processor reset */

MEMORY
{
    FLASH(rx):ORIGIN =0x08000000,LENGTH =1024K
    SRAM(rwx):ORIGIN =0x20000000,LENGTH =128K
}

SECTIONS
{
    .text :
    {
        *(.isr_vector)
        *(.text)
        *(.text.*)
        *(.rodata)
        *(.rodata.*)
        . = ALIGN(4);
        _etext = .; /*The location counter is then incremented by the size of the output section*/
    }> FLASH

    _la_data_ = LOADADDR(.data);

    .data :
    {
        _sdata = .; /*location counter always tracks VMA of the section in which being used*/
        *(.data)
        *(.data.*)
        . = ALIGN(4);
        _edata = .;
    }> SRAM AT> FLASH

    .bss :
    {
        __bss_start__ = .;
        *(.bss)
        *(.bss.*)
        . = ALIGN(4);
        __bss_end__ = .;
        . = ALIGN(4);
        end = .;
        __end__ = .;
    }> SRAM
}

