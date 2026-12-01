// Max.asm
// Computes the maximum of RAM[0] and RAM[1].
// Stores the result in RAM[2].

@R0
D=M
@R1
D=D-M
@R0_IS_GREATER
D;JGT

// R1 is greater than or equal to R0.
@R1
D=M
@R2
M=D
@END
0;JMP

// R0 is greater than R1.
(R0_IS_GREATER)
@R0
D=M
@R2
M=D

(END)
@END
0;JMP
