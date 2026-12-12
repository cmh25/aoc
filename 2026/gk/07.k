/ AoC 2026 day 7: lava flows
/ the instructions are linear constraints, not definitions (X can only be pinned through a tangle
/ of midpoints that mention it), so solve them all at once: one row per instruction, one column
/ per location, x and y right-hand sides side by side, then reduced row echelon form
t:" "_'0:"../07.in"
c:*'t@'2                                     / "a"t, "b"etween, or the sign of an offset
A:t@&c="a"
B:t@&c="b"
O:t@&~c lin "ab"
nm:?(t@'0),O[;4],B[;3],B[;5]
id:{nm?/x}
xy:{+{0.0$","_x}'x}                          / list of "x,y" strings -> (xs;ys)
ai:id A[;0]                                  / ai = av
av:xy A[;3]
oy:id O[;0]                                  / oy - ox = od
ox:id O[;4]
od:xy O[;2]
bm:id B[;0]                                  / 2*bm - bx - by = 0
bx:id B[;3]
by:id B[;5]
n:#nm
C:n+2
ra:C*!#ai                                    / flat offset of each instruction's row
ro:C*(#ai)+!#ox
rb:C*(#ai)+(#ox)+!#bm
i:(ai+ra),(n+ra),(n+1+ra),(oy+ro),(ox+ro),(n+ro),(n+1+ro),(bm+rb),(bx+rb),by+rb
v:((#ai)#1.0),(av 0),(av 1),((#ox)#1.0),((#ox)#-1.0),(od 0),(od 1),((#bm)#2.0),(2*#bm)#-1.0
E:rref((#t),C)#@[((#t)*C)#0.0;i;+;v]
/ a location is pinned when its column is a pivot whose row touches no other location
pin:{[s] k:nm?s; r:&1e-6<abs E[;k]; w:E@*r; $[(1=#r)&1=+/1e-6<abs n#w;($_0.5+w n),",",$_0.5+w n+1;"undetermined"]}
pin"SHOVEL"                                  / part 1
pin@,"X"                                     / part 2
\\
