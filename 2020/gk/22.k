/ AoC 2020 day 22: crab combat
L:0:"../22.in"
gid:+\0=#'L
d1:0$1_L@&(gid=0)&0<#'L
d2:0$1_L@&(gid=1)&0<#'L
score:{+/x*(#x)-!#x}                             / top card weighted highest
play1:{[a;b] while[(0<#a)&0<#b
  x:*a;y:*b;a:1_a;b:1_b
  if[x>y;a:a,x,y]; if[y>x;b:b,y,x]]
 $[0<#a;a;b]}
score play1[d1;d2]                               / part 1
/ part 2: recursive combat; returns (winner;deck).  two shortcuts:
/ - a seen position is remembered as one symbol (cards as letters, "0" between the decks),
/   so the repeat test is a scan of a symbol vector, not a deep compare of deck pairs
/ - in a sub-game only the winner matters, and player 1 cannot lose while holding the top card
/   if it outnumbers the cards in play (it never triggers a recursion, and a repeat is a P1 win)
AL:"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
play2:{[a;b;sub] seen:0#`
 if[sub; m:|/a,b; if[(m in a)&m>-2+#a,b; :(1;a)]]
 while[(0<#a)&0<#b
  k:`$AL[a],"0",AL b; if[k in seen;:(1;a)]; seen,:k
  x:*a;y:*b;a:1_a;b:1_b
  w:$[(~x>#a)&~y>#b; *play2[x#a;y#b;1]; $[x>y;1;2]]
  if[w=1;a:a,x,y]; if[w=2;b:b,y,x]]
 $[0<#a;(1;a);(2;b)]}
score play2[d1;d2;0]1                            / part 2: recursive combat
\\
