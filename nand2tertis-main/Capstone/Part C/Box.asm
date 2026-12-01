// =============================================================
// Box.asm - Nand2Tetris Capstone, Part C
// Nishant Kumar, Roll No. 2501420046, K = 46
//
// Shows a black box while any key is pressed, erases it when
// the key is released.
//
// Box: starts at row K = 46, column 0
//      top-left word = SCREEN + 32*46 = 16384 + 1472 = 17856
//      20 rows tall, 4 words (64 pixels) wide
//
// Variables (assigned by the assembler from RAM 16 upward):
//   colour (RAM[16])  -1 = black (key pressed), 0 = white
//   addr   (RAM[17])  screen word of the current row
//   rows   (RAM[18])  rows still to draw
// =============================================================

(MAIN)
    @KBD
    D=M             // D = key code (0 if no key)
    @PRESSED
    D;JGT           // key pressed -> black
    @colour
    M=0             // no key -> white (erase)
    @DRAW
    0;JMP
(PRESSED)
    @colour
    M=-1            // -1 = all 16 bits set = 16 black pixels

(DRAW)
    @17856          // SCREEN + 32*46  (row 46 = K)
    D=A
    @addr
    M=D             // addr = first word of the box
    @20
    D=A
    @rows
    M=D             // rows = 20

(ROWLOOP)
    @colour
    D=M             // D = colour for this row
    @addr
    A=M
    M=D             // word 1 (pixels 0-15)
    A=A+1
    M=D             // word 2 (pixels 16-31)
    A=A+1
    M=D             // word 3 (pixels 32-47)
    A=A+1
    M=D             // word 4 (pixels 48-63)

    @32
    D=A
    @addr
    M=D+M           // addr = addr + 32 -> next screen row
    @rows
    MD=M-1          // rows = rows - 1
    @ROWLOOP
    D;JGT           // more rows? draw the next one

    @MAIN
    0;JMP           // check the keyboard again
