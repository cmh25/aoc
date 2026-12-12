L:2_0:"../22.in"
keepdig:{$[x in"0123456789"; x; " "]}
nums:{w:" "_keepdig'x; 0$'w@&0<#'w}
D:+nums'L
X:D 0; Y:D 1; SZ:D 2; U:D 3; V:D 4

+/(U>0)*(+/'~V</U)-~V<U                       / part 1: pairs where A's data fits on another node B

/ part 2: slide the empty node around; move goal data (top-right) to (0,0).
/ the grid goes flat with a rim of wall around it; nodes too full to ever move are wall too,
/ and so is the goal-data cell
e:*&U=0
W:3+|/X
ix:{(1+x)+W*1+y}
op:@[(W*3+|/Y)#0;ix[X;Y];:;~U>SZ e]
op[ix[W-3;0]]:0
/ shortest empty-node path to the cell just left of the goal data, a frontier per step
bfs:{[s;t] D:(#op)#-1; f:,s; d:0
  while[0>D t; D[f]:d; d+:1; f:?,/f+/(1;-1;W;0-W); f:f@&op[f]&0>D f]
  D t}
dA:bfs[ix[X e;Y e];ix[W-4;0]]
dA+1+5*(W-3)-1                                    / part 2: dA + 1 + 5*(goalX-1)
\\
