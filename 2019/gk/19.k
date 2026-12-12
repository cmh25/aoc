/ ---- Intcode ----
pp:{0j$","_x}                                 / parse comma prog to longs
boot:{[p;ins] MEM::p,(16384-#p)#0j; IP::0j; RB::0j; INQ::ins; OUT::(); HALT::0}
/ decode once per instruction word w: OP its opcode, LN its length, and KK its address recipe --
/ a parameter lives at its value (mode 0), in its own slot (mode 1) or at RB+value (mode 2), so
/ the three addresses are +/(values;slots;RB)*KK w and reads and writes need no mode tests
IW:!22300
OP:IW!100
LN:@[100#1;1+!9;:;4 4 2 2 3 3 4 4 2]
KK:{[m;u] +(+u&~m=1;+u&m=1;+u&m=2)}[{(IW div x)!10}'100 1000 10000;(!3)<\(LN OP)-1]
rd:{[a] if[0=#INQ; :0]; MEM[a]::*INQ; INQ::1_INQ; 1}
/ run until the program halts or wants input that is not there
run:{ip:IP; rb:RB; out:(); go:1
 while[go
  w:MEM ip; i:ip+1 2 3; ad:+/(MEM i;i;rb)*KK w; v:MEM ad; op:OP w; ip+:LN op
  $[op=1; MEM[ad 2]::(v 0)+v 1
    op=2; MEM[ad 2]::(v 0)*v 1
    op=7; MEM[ad 2]::0j+(v 0)<v 1
    op=8; MEM[ad 2]::0j+(v 0)=v 1
    op=5; ip:$[v 0;v 1;ip]
    op=6; ip:$[v 0;ip;v 1]
    op=9; rb+:v 0
    op=4; out,:v 0
    op=3; go:rd ad 0
    go:0]]
 IP::ip-(2*op=3)+op=99; RB::rb; OUT::OUT,out; HALT::op=99}
/ ---- day 19 ----
prog:pp@*0:"../19.in"
beam:{[x;y] boot[prog;(0j+x;0j+y)]; run[]; *OUT}
/ every probe is a fresh run of the program, so probe sparingly: each row of the beam is one
/ run of cells whose two ends only ever move right as y grows.
/ part 1: per row, look for the left end from last row's, then the right end from last row's
l:0; r:0; n:0j; y:0
while[y<50
  x:l; while[(x<50)&~beam[x;y]; x+:1]
  if[x<50; l:x; x:r|l+1; while[(x<50)&beam[x;y]; x+:1]; r:x; n+:r-l]
  y+:1]
n
/ part 2: the square with bottom row y fits when the right end t of row y-99 is at least 99
/ past the left end x of row y.  while it misses by d, no row nearer than d div g can fit
/ (g = the most the right end can gain per row), so jump there; ends are found from a guess
/ scaled up from the last known end
le:{[x;y] while[beam[x;y]; x-:1]; x+:1; while[~beam[x;y]; x+:1]; x}
re:{[x;y] while[~beam[x;y]; x-:1]; while[beam[x+1;y]; x+:1]; x}
y:148; x:le[(l*y) div 49;y]; t:re[l;49]
d:(x+99)-t
while[d>0
  y2:y+1|d div 1+(t+1) div y-99
  x:le[(x*y2) div y;y2]; t:re[(t*(y2-99)) div y-99;y2-99]
  y:y2; d:(x+99)-t]
(x*10000)+y-99
\\
