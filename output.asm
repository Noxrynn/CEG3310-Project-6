.ORIG x5000

OUTPUT_TRAP
        ST R7, SAVE_R7
        ST R1, SAVE_R1
        ST R2, SAVE_R2
        ST R3, SAVE_R3

        AND R1, R1, #0

TENS_LOOP
        ADD R2, R0, #-10
        BRn TENS_DONE

        ADD R0, R2, #0
        ADD R1, R1, #1
        BR TENS_LOOP

TENS_DONE
        ADD R2, R0, #0

        ADD R1, R1, #0
        BRz PRINT_ONES

        LD R3, ASCII_ZERO
        ADD R0, R1, R3
        OUT

PRINT_ONES
        LD R3, ASCII_ZERO
        ADD R0, R2, R3
        OUT

        LD R1, SAVE_R1
        LD R2, SAVE_R2
        LD R3, SAVE_R3
        LD R7, SAVE_R7

        RET

ASCII_ZERO .FILL x0030

SAVE_R1    .BLKW 1
SAVE_R2    .BLKW 1
SAVE_R3    .BLKW 1
SAVE_R7    .BLKW 1

.END
