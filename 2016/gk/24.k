G:0:"../24.in"
C:#*G
g:,/G
p:&g lin "0123456789"
P:p@<g p                                     / the numbered cells, in digit order
np:#P

/ flood from a cell, a whole frontier per step (the map's rim is wall, so no edge tests)
bfs:{[s] D:(#g)#-1; f:,s; d:0
  while[#f; D[f]:d; d+:1; f:?,/f+/(1;-1;C;0-C); f:f@&(~"#"=g f)&0>D f]
  D}
DM:,/{(bfs x)@P}'P                           / flat table of distances between numbered cells

/ every visiting order of 1..np-1 after 0, one row per stop; all route lengths in one sum
step:{[P;k;z] ,/{[P;k;j] (j#'P),'k,'j_'P}[P;k]'!k+1}
T:+0,'1+step/[,!0;!np-1;nul]
c:+/DM@(np*-1_T)+1_T
&/c                                          / part 1: shortest path from 0
&/c+DM@np**|T                                / part 2: return to 0
\\
