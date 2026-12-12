/ AoC 2020 day 23: crab cups (linked list via a next[] array; PR[v] is the label below v)
s:-48+ic *0:"../23.in"
run:{[seq;M] N:#seq; NX:(N+1)#0; NX[seq]:1!seq; PR:N,N,1+!N-1; cur:*seq
 do[M
  a:NX cur; b:NX a; c:NX b
  d:PR cur; while[(d=a)|(d=b)|d=c; d:PR d]
  cur:NX[cur]:NX c; NX[c]:NX d; NX[d]:a]
 NX}
NX:run[s;100]
"0123456789"@7 NX\NX 1                           / part 1: labels after cup 1
NX:run[s,10+!1000000-9;10000000]
(0j+NX 1)*NX NX 1                                 / part 2: product of two cups after 1
\\
