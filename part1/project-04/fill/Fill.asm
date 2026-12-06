// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Fill.asm

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel. When no key is pressed, 
// the screen should be cleared.

// Pseudocode:
// screen_black = 0
// while true:
// 	if @KBD pressed: 
//		if !screen_black:
//			for i from 0 to 8192:
//				screen[i] = -1
//			screen_black = 1
//	else:
//		if screen_fulL:
//			for i from 0 to 8192:
//				screen[i] = 0
//			screen_black = 0

//// Replace this comment with your code.
    @screenBlack
    M=0			// screen_black = 0 

(whileTrue)		// start while true
    
    @KBD
    D=M
    @else
    D;JEQ		// if @KBD pressed
    
    @screenBlack
    D=M
    @skipBlacken
    D;JNE		// if !screen_black

    // Fill Black --------------

    @i
    M=0			// i = 0

(loop)

    @SCREEN
    D=A
    @i
    D=D+M
    @KBD
    D=A-D
    @endLoop
    D;JLE		// end loop if KBD - (SCREEN + i) >= 0

    @SCREEN
    D=A
    @i
    A=D+M
    M=-1		// screen[i] = 0

    @i
    M=M+1		// i++
    
    @loop
    0;JMP

(endLoop)

    // -------------------------

    @screenBlack
    M=1			// screen_black = 1

(skipBlacken)
    
    @whileTrue
    0;JMP		// skip else since we already went into the if

(else)			// else (kdb not pressed) 

    @screenBlack
    D=M
    @skipLighten
    D;JEQ		// if screen_black

    // Fill White --------------

    @i
    M=0			// i = 0

(loop2)

    @SCREEN
    D=A
    @i
    D=D+M
    @KBD
    D=A-D
    @endLoop2
    D;JLE		// end loop if KBD - (SCREEN + i) >= 0

    @SCREEN
    D=A
    @i
    A=D+M
    M=0			// screen[i] = 0

    @i
    M=M+1		// i++
    
    @loop2
    0;JMP

(endLoop2) 

    // -------------------------

    @screenBlack
    M=0			// screen_black = 0

(skipLighten)

    @whileTrue
    0;JMP		// end while true
