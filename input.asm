
.ORIG x4000

INPUT_TRAP
        ST R7, SAVE_R7
        ST R1, SAVE_R1
        ST R2, SAVE_R2
        ST R3, SAVE_R3

READ_FIRST
        GETC

        ADD R3, R0, #-10
        BRz READ_FIRST

        ADD R3, R0, #-13
        BRz READ_FIRST

        OUT

        LD R3, NEG_ASCII_ZERO
        ADD R1, R0, R3

        GETC
        OUT

        ADD R2, R0, R3

        ADD R3, R1, #0

        ADD R1, R1, R1
        ADD R1, R1, R1
        ADD R1, R1, R1

        ADD R3, R3, R3
        ADD R1, R1, R3

        ADD R0, R1, R2

        LD R1, SAVE_R1
        LD R2, SAVE_R2
        LD R3, SAVE_R3
        LD R7, SAVE_R7

        RET

NEG_ASCII_ZERO .FILL xFFD0

SAVE_R1        .BLKW 1
SAVE_R2        .BLKW 1
SAVE_R3        .BLKW 1
SAVE_R7        .BLKW 1

.END
