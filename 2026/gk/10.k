/ AoC 2026 day 10: icy expanse
L:0:"../10.in"
R:{x@&0<#'x}'L@=+\0=#'L                      / regions: lines grouped by the blank lines before them
/ part 1: flood out from every robot at once; each robot is walled into its own cell with one
/ shelter, so the step count at which a shelter is first reached is that robot's distance
dist:{[g] o:~g="#"; s:g="S"; f:g="@"; z:,(#*g)#0; t:k:0j
 while[|/,/f
  t+:k*+/,/f&s
  o&:~f
  k+:1
  f:o&((1_f),z)|(z,-1_f)|((1_'f),'0)|0,'-1_'f]
 t}
*/dist'R
/ part 2: one instruction moves every robot (or not, if blocked), so search the joint state.
/ per robot: its reachable tiles renumbered 0.. (0 = start), a 4 x tiles move table (U D L R),
/ and a shelter mask.  joint states are mixed-radix codes over the robots' tile numbers
prep:{[g] w:#*g; N:w*#g; c:,/g; o:~c="#"; i:!N
 NX::{[N;o;i;d] i+d*o&o@0|(N-1)&i+d}[N;o;i]'(-w;w;-1;1)
 cs:{{?x,,/NX[;x]}/,x}'&c="@"
 MV::{[N;t] (@[N#0;t;:;!#t])@NX[;t]}[N]'cs
 GL::{[c;t] c[t]="S"}[c]'cs
 SZ::0j+#'cs}
dec:{[rs;cd] s:SZ rs; r:(); j:#rs; while[j>0; j-:1; r:(,cd!s j),r; cd:cd div s j]; r}
enc:{[rs;dg] s:SZ rs; c:0j*dg 0; j:0; while[j<#rs; c:(c*s j)+dg j; j+:1]; c}
mvd:{[rs;dg;d] {[r;v;d] MV[r;d]@v}'[rs;dg;d]}        / every robot of rs takes direction d
nxt:{[rs;dg] {[rs;dg;d] enc[rs;mvd[rs;dg;d]]}[rs;dg]'!4}
goal:{[rs;dg] &/{GL[x]@y}'[rs;dg]}
/ small joint spaces: plain breadth-first search from the start code 0 with a visited bitmap
fwd:{[rs] seen:(*/SZ rs)#0; f:,0j; k:0; r:-1
 while[(r<0)&0<#f
  dg:dec[rs;f]
  if[|/goal[rs;dg]; r:k]
  seen[f]:1
  nf:?,/nxt[rs;dg]
  f:nf@&~seen nf
  k+:1]
 r}
/ big joint spaces (12 robots x 17 tiles): exact distance-to-goal tables for every triple of
/ robots (value iteration to a fixpoint) give an admissible bound h = max over triples; then
/ breadth-first by level, keeping only states with level + h <= B, for B = h(start), h(start)+1 ...
pdb:{[rs] dg:dec[rs;!*/SZ rs]; {[nx;d] d&1+&/d@nx}[nxt[rs;dg]]/1000000*~goal[rs;dg]}
hf:{[dg] |/{[dg;t;D] D@enc[t;dg t]}[dg]'[T;DB]}
bs:{[B] f:,0j; k:0; r:-1
 while[(r<0)&(0<#f)&~k>B
  dg:dec[A;f]
  if[|/0=hf dg; r:k]
  nf:?,/nxt[A;dg]
  f:nf@&~(k+1+hf dec[A;nf])>B
  k+:1]
 r}
big:{n:#SZ; A::!n; i:!n*n*n; a:i div n*n; b:(i div n)!n; c:i!n; k:&(a<b)&b<c
 T::+(a k;b k;c k); DB::pdb'T
 B:*hf dec[A;,0j]; while[0>r:bs B; B+:1]; r}
solve:{[g] prep g; $[5000000<*/SZ; big[]; fwd@!#SZ]}
*/0j+solve'R
\\
