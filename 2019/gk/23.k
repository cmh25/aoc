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
/ ---- day 23: 50-computer network ----
prog:pp@*0:"../23.in"
ld:{MEM::x 0; IP::x 1; RB::x 2; INQ::x 3; OUT::x 4; HALT::x 5}
save:{(MEM;IP;RB;INQ;OUT;HALT)}
ST::{boot[prog;,0j+x]; save[]}'!50
p1::-1; natx::0; naty::0; hasNAT::0; lastY::-1; p2::-1
while[p2<0
  idle:1; i:0
  while[i<50
    ld ST i
    if[0<#INQ; idle:0]
    if[0=#INQ; INQ::,-1]
    run[]
    o:OUT; OUT::(); j:0
    while[j<#o
      dst:o j; x:o[j+1]; y:o[j+2]; j+:3; idle:0
      if[dst=255; if[p1<0; p1::y]; natx::x; naty::y; hasNAT::1]
      if[~dst=255; s:ST dst; s[3]:(s 3),x,y; ST[dst]:s]]
    ST[i]:save[]; i+:1]
  if[idle; if[hasNAT
     if[naty=lastY; p2::naty]
     lastY::naty
     s0:ST 0; s0[3]:(s0 3),natx,naty; ST[0]:s0]]]
p1
p2
\\
