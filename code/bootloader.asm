;The code for bootloader
org 0x7C00 ; Loads this code at this memory location as thr bios looks at this location to boot the OS


mov AH, 0x0E        ; Loads the hex code 0x0E to the AH registor this will be latter used when calling the interuupt 
                    ; 0x10 -    The video display services provide by the BIOS. When it finds the 0x0E code in 
                    ;the higher Accumulator (AH). It selects the "Write character in TTY mode". The character that has to be
                    ; written is stored in AL registor

mov AL, 'H'
int 0x10


mov AL,'i'
int 0x10


jmp $  ;Infinetly jump 


times 510  - ($ - $$) db 0                       ; pad all the remaining 510 byte ith zeros, as the bootloader must be 512 byte
dw 0xAA55



