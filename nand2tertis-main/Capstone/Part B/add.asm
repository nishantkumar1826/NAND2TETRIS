// Add.asm
// Computes R0 = 2 + 3 and stores the result in RAM[0].

@2
D=A
@3
D=D+A
@R0
M=D
