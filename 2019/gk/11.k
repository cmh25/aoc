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
/ ---- day 11 ----
prog:pp@*0:"../11.in"
enc:{[x;y](100000j*x+1000)+y+1000}
DX:0 1 0 -1; DY:-1 0 1 0            / up,right,down,left
colorAt:{i:kx?x; $[i<#kx; cx i; 0j]}
paint:{[k;c] i:kx?k; if[i<#kx; @[`cx;i;:;c]]; if[i=#kx; kx::kx,k; cx::cx,c]}
robot:{[start]
 boot[prog;()]; kx::(); cx::(); px:0; py:0; hd:0
 if[start=1; kx::,enc[0;0]; cx::,1j]
 while[~HALT
   INQ::INQ,colorAt enc[px;py]
   run[]
   if[1<#OUT; c:OUT 0; t:OUT 1; OUT::()
      paint[enc[px;py];c]
      hd:$[t=0;(hd+3)!4;(hd+1)!4]
      px:px+DX hd; py:py+DY hd]]
 }
robot 0
#kx
/ part2
robot 1
wk:kx@&cx=1                          / white panel keys
X:(wk div 100000)-1000
Y:(wk!100000)-1000
x0:&/X; y0:&/Y
h:1+(|/Y)-y0; w:1+(|/X)-x0
flat:@[(h*w)#" "; ((Y-y0)*w)+X-x0; :; "#"]   / scatter via flat index
(h,w)#flat
\\
