// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

// PSEUDOCODE:
// R2.val = 0
// for i from 0 to R0.val
// 	R2.val = R1.val + R2.val
// 

//// Actual Code
    @R2
    M=0			// R2.val = 0

(LOOP)
    @R0
    D=M
    @END
    D;JLE		// if R0.val is <= 0 jump to END

    @R1
    D=M
    @R2
    M=D+M		// R2.val = R1.val + R2.val

    @R0
    M=M-1
    @LOOP
    0;JMP 		// decrement R0.val and return to LOOP

(END)

