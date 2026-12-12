/ AoC 2022 day 16: proboscidea volcanium
L:0:"../16.in"
nm:(" "_'L)@'1
ra:{0$x@&(x>"/")&x<":"}'L
nbi:{[s] t:" "_ssr[s;",";""]; nm?/9_t}'L
n:#nm
D:(n,n)#9999
{[i] D[i;nbi i]::1; D[i;i]::0}'!n;
{[k] D::D&D[;k]+\D k}'!n;
vv:&ra>0; nv:#vv; rt:ra vv
dm:,/D[vv;vv]; d0:D[nm?"AA";vv]
bt:_2^!nv
/ every opening order at once, a layer per valve opened: a state is (valve; minutes left; set of
/ open valves; pressure released by the end).  valve j extends the states that have it shut
/ and can still reach and open it in time.  best[set] = the most any order of that set releases
ex:{[P;T;M;A;j] k:&0=(M div bt j)!2; t:(T k)-1+dm j+nv*P k; i:&t>0; k:k i; t:t i
 ((#i)#j;t;(M k)+bt j;(A k)+t*rt j)}
run:{[tm] best:(_2^nv)#0; T:tm-1+d0; P:&T>0; T:T P; M:bt P; A:T*rt P
 while[#P
  best:@[best;M;|;A]
  r:ex[P;T;M;A]'!nv
  P:,/r@'0; T:,/r@'1; M:,/r@'2; A:,/r@'3]
 best}
|/run 30                     / part 1: alone, 30 minutes
mx:run 26
{[b] i:&0<((!_2^nv)div bt b)!2; mx[i]::mx[i]|mx i-bt b}'!nv;
|/mx+|mx                     / part 2: you + elephant on disjoint valve sets
\\
