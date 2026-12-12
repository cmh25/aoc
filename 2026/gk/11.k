/ AoC 2026 day 11: sprawling warehouse
t:" "_'0:"../11.in"
ad:{(x 2)~"acc"}'t                           / "acc = acc + X" (else "acc = X - acc")
S:-1+2*ad                                    / every instruction is acc <- C + S*acc
C:0j${$[y;x 4;x 2]}'[t;ad]
cn:6<#'t                                     / has a condition?
O:cn*{$[6<#x;-1+2*">"=*x 7;0]}'t             / -1: if acc < Y, 1: if acc > Y, 0: always
Y:0j${$[6<#x;x 8;,"0"]}'t
run:{[a;i;z] $[$[O[i]=0;1;O[i]<0;a<Y i;a>Y i];C[i]+a*S i;a]}
run/[2026j;!#t;nul]                          / part 1: where item 2026 lives
/ part 2: every input that ends at 2026.  run the program backwards on a set of inclusive
/ intervals (los;his): the pre-image under one instruction is the un-done image of the part
/ that satisfies the condition, plus the untouched part that fails it; then sort and merge
mrg:{[lo;hi] g:<lo; lo:lo g; hi:hi g; m:|\hi; b:&1,(1_lo)>1+-1_m; (lo b;m@(-1+1_b),-1+#m)}
back:{[T;i;z] lo:T 0; hi:T 1; s:S i; c:C i; o:O i; y:Y i
 a:$[s>0;lo-c;c-hi]; b:$[s>0;hi-c;c-lo]
 if[o=0; :mrg[a;b]]
 if[o<0; b:b&y-1; lo:lo|y]
 if[o>0; a:a|y+1; hi:hi&y]
 k:&~a>b; j:&~lo>hi
 mrg[(a k),lo j;(b k),hi j]}
T:back/[(,2026j;,2026j);|!#t;nul]
+/1+(T 1)-T 0
\\
