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
/ ---- day 13 ----
prog:pp@*0:"../13.in"
sg:{(x>0)-x<0}
boot[prog;()]; run[]
nt:(#OUT)div 3; T:(nt,3)#OUT
+/T[;2]=2
/ part2: free play, joystick = sign(ballx - paddlex)
boot[prog;()]; @[`MEM;0;:;2j];
bx:0; px:0; score:0
while[~HALT
  run[]
  nt:(#OUT)div 3; T:(nt,3)#OUT; OUT::()
  si:&(T[;0]=-1)&T[;1]=0; if[#si; score::*|T[si;2]]
  bi:&T[;2]=4; if[#bi; bx::T[*|bi;0]]
  pi:&T[;2]=3; if[#pi; px::T[*|pi;0]]
  INQ::INQ,sg bx-px]
score
\\
