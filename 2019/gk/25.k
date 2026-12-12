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
/ ---- day 25: text adventure auto-solver ----
prog:pp@*0:"../25.in"
A:ci !128
lns:{(ci 10)_x}
rname:{ls:lns x; m:ls@&{(2#x)~"=="}'ls; $[#m; 3_(-3)_*m; ""]}
glist:{[x;hdr] ls:lns x; j:ls?hdr; res:(); k:j+1; while[$[$[j<#ls;k<#ls;0]; "- "~2#ls k; 0]; res:res,,2_ls k; k+:1]; res}
rdoors:{glist[x;"Doors here lead:"]}
ritems:{glist[x;"Items here:"]}
send:{[cmd] INQ::INQ,(ic cmd),10; run[]; t:A@OUT; OUT::(); t}
BAD:("infinite loop";"giant electromagnet";"escape pod";"molten lava";"photons")
opp:{$[x~"north";"south"; x~"south";"north"; x~"east";"west"; "east"]}
VIS::(); CKPATH::(); FLOORD::""; ITEMS::()
dfs:{[txt;path]
  nm:rname txt; VIS::VIS,,nm
  {[it] if[~it in BAD; send "take ",it; ITEMS::ITEMS,,it]}'ritems txt
  if[nm~"Security Checkpoint"; CKPATH::path]
  {[nm;path;d]
     ntxt:send d; nnm:rname ntxt
     if[nnm~"Pressure-Sensitive Floor"; if[nm~"Security Checkpoint"; FLOORD::d]]
     if[~nnm~"Pressure-Sensitive Floor"
        if[nnm in VIS; send opp d]
        if[~nnm in VIS; dfs[ntxt; path,,d]; send opp d]]
  }[nm;path]'rdoors txt}
boot[prog;()]; run[]; t0:A@OUT; OUT::()
dfs[t0;()];
{send x}'CKPATH;
n:#ITEMS
{send "drop ",x}'ITEMS;
PW:1,*\24#2
held:n#0
res:-1; m:1; lim:_2^n
while[$[m<lim; res<0; 0]
  wnt:(m div PW@!n)!2
  td:ITEMS@&held&~wnt; tk:ITEMS@&wnt&~held
  {send "drop ",x}'td; {send "take ",x}'tk; held:wnt
  ntxt:send FLOORD
  if[0=#ss[ntxt;"Alert"]; res:0$ntxt@&ntxt lin "0123456789"]
  m+:1]
res
\\
