L:0:"../25.in"
up:"ABCDEFGH"
start:-65+ic*|(L 0)@&(L 0) lin up
N:0$(L 1)@&(L 1) lin "0123456789"
/ the rules, all indexed by 2*state+value
WR:{0$x@&x lin "01"}'L@&{0<#ss[x;"Write"]}'L
MV:{$[#ss[x;"right"];1;-1]}'L@&{0<#ss[x;"Move"]}'L
NX:{-65+ic*|x@&x lin up}'L@&{0<#ss[x;"Continue"]}'L
/ 12 million single steps are too slow, so work in blocks of B tape cells (a block is a number,
/ cell j its bit j).  sim runs the machine inside one block from state st at cell p, for at
/ most lim steps or until the head leaves: (state; block; exit -1 left / 1 right / 0 neither; steps)
B:8
P2:*\1,(B-1)#2
sim:{[st;v;p;lim] n:0
  while[(n<lim)&(p>-1)&p<B
    b:(v div P2 p)!2; k:b+2*st
    v+:(WR[k]-b)*P2 p; p+:MV k; st:NX k; n+:1]
  (st;v;(p=B)-p<0;n)}
/ tabulate a whole visit to a block, keyed k = side entered (0 left, 1 right) + 2*block + 512*state:
/ TV the block left behind (doubled, as the tape stores it), TD which way out, TN steps taken,
/ KB the next key less the next block's contents
T:{sim[x div 512;(x div 2)!256;(B-1)*x!2;N]}'!256*#WR
TV:2*T@'1; TD:T@'2; TN:T@'3
KB:(TD<0)+512*T@'0
TP:200000#0; bp:100000                       / the tape, in blocks (doubled)
k:512*start; n:0
while[~N<n+TN k; TP[bp]:TV k; n+:TN k; bp+:TD k; k:KB[k]+TP bp]
r:sim[k div 512;(TP bp) div 2;(B-1)*k!2;N-n]    / the last visit is cut short at N steps
TP[bp]:2*r 1
+/({+/(x div P2)!2}'!256)@TP div 2            / ones on the tape: bit count of every block
\\
