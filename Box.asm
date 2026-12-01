@@ -0,0 +1,92 @@




























(START)
@KBD
D=M
@DRAW
D;JGT

// Clear the box
@17280
D=A
@addr
M=D

@20
D=A
@count
M=D

(CLEAR_LOOP)
@addr
A=M
M=0

@32
D=A
@addr
M=D+M

@count
MD=M-1
@CLEAR_LOOP
D;JGT

@START
0;JMP

// Draw the black box
(DRAW)
@17280
D=A
@addr
M=D

@20
D=A
@count
M=D

(DRAW_LOOP)
@addr
A=M
M=-1

@32
D=A
@addr
M=D+M

@count
MD=M-1
@DRAW_LOOP
D;JGT

@START
0;JMP
