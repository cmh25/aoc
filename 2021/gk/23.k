/ AoC 2021 day 23: amphipod (all states at once, a layer per move made)
L:0:"../23.in"
top:L[2]@3 5 7 9; bot:L[3]@3 5 7 9
hx:0 1 3 5 7 9 10            / usable hall slots
rx:2 4 6 8
CST:1 10 100 1000j
BTW:{[i] {(!7)@&(hx>hx[x]&rx y)&hx<hx[x]|rx y}[i]'!4}'!7   / hall slots strictly between
DST:{abs(hx x)-rx}'!7
/ a state is a base-5 number: one digit per cell (7 hall slots, then each room top to bottom),
/ 0 empty, 1..4 = A..D, so moving v from cell a to cell b is K+v*(5^b - 5^a).  the moves made so
/ far follow from the state itself, so states can be advanced a layer at a time: decode every
/ state's cells (S), then per (hall slot;room) pair build the moved states and their costs
step:{[K;C] m:#K; S:{(K div x)!5}'P5; E:S=0; SF:,/S
 NE:{+/E 7+(x*DP)+!DP}'!4                          / empty cells per room
 OE:{c:7+(x*DP)+!DP; &/(E c)|S[c]=x+1}'!4          / room holds no stranger: its owners may enter
 PC:{[i] {$[#x;&/E x;m#1]}'BTW i}'!7               / PC[i;r]: hall clear between slot i and room r
 AP:{[i] {[i;r] (S[i]=r+1)&OE[r]&PC[i;r]}[i]'!4}'!7  / the amphipod in slot i can go home to r
 HM:+/&\~{|/x}'AP                                  / first slot with a way home (7: none)
 / going home is always right, so a state with a way home takes only that move
 a:,/{[i] {[i;r] k:&(HM=i)&AP[i;r]; d:NE[r;k]-1
   (K[k]+(r+1)*P5[7+(r*DP)+d]-P5 i;C[k]+CST[r]*DST[i;r]+d+1)}[i]'!4}'!7
 / otherwise the top amphipod of any room holding a stranger may step out to any reachable slot
 b:,/{[r] {[r;k] u:&(HM=7)&(~OE r)&E[k]&PC[k;r]; d:NE[r;u]; c:7+(r*DP)+d; v:SF@u+m*c
   (K[u]+v*P5[k]-P5 c;C[u]+CST[v-1]*DST[k;r]+d+1)}[r]'!7}'!4
 K:,/(a,b)@'0; C:,/(a,b)@'1
 if[~#K; :(K;C)]
 o:<C; o:o@<K o; k:K o                             / keep the cheapest of each state: sort by cost,
 o:o@&1,~(1_k)=-1_k                                / then stably by state, and take the firsts
 (K o;C o)}
run:{[dp;s0] DP::dp; P5::*\1j,(6+4*dp)#5j
 G:+/P5*".ABCD"?/(7#"."),,/{DP#"ABCD"x}'!4; K:,+/P5*".ABCD"?/s0; C:,0j; ans:0j
 while[#K
  i:K?G; if[i<#K; ans:C i]
  r:step[K;C]; K:r 0; C:r 1]
 ans}
run[2;(7#"."),,/+(top;bot)]                       / part 1
run[4;(7#"."),,/+(top;"DCBA";"DBAC";bot)]         / part 2: unfolded diagram
\\
