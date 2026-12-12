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
/ ---- day 15 ----
prog:pp@*0:"../15.in"
boot[prog;()];
DX:0 0 0 -1 1; DY:0 -1 1 0 0    / dir 1=N 2=S 3=W 4=E
rv:0 2 1 4 3
enc:{[x;y](100000j*x+1000)+y+1000}
mv:{INQ::INQ,x; run[]; r:*|OUT; OUT::(); r}
vis::,enc[0;0]; walls::(); oxy::0j
explore:{[x;y] d:1
  while[d<5
    nx:x+DX d; ny:y+DY d; k:enc[nx;ny]
    if[~(k in vis)|k in walls
       r:mv d
       if[r=0; walls::walls,k]
       if[~r=0; vis::vis,k; if[r=2; oxy::k]; explore[nx;ny]; mv rv d]]
    d+:1]}
explore[0;0]
/ BFS on open cells (vis)
dx4:0 0 -1 1; dy4:-1 1 0 0
nbrs:{[k] x:(k div 100000)-1000; y:(k!100000)-1000; nk:enc'[x+dx4;y+dy4]; nk@&nk lin vis}
bfsd:{[src] seen:,src; fr:,src; d:0; D:,0
  while[#fr; nx:?,/nbrs'fr; nw:nx@&~nx lin seen; seen:seen,nw; D:D,(#nw)#d+1; fr:nw; d+:1]
  (seen;D)}
sd:bfsd enc[0;0]
(sd 1)@(sd 0)?oxy
|/(bfsd oxy)1
\\
