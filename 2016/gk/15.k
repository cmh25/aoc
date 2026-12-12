L:0:"../15.in"
keepdig:{$[x in"0123456789"; x; " "]}
nums:{w:" "_keepdig'x; 0$'w@&0<#'w}    / all integers in a line

N:nums'L
Ns:N@'1                                 / positions per disc
Ps:N@'3                                 / start position per disc
Ks:1+!#L                                / disc index (1-based)

/ sieve: line the discs up one at a time, stepping by the product of the sizes already
/ lined up (they are coprime), so each disc costs at most its own size in tries
first:{[Ns;Ps;Ks] t:0; s:1; i:0
  while[i<#Ns; while[(Ps[i]+Ks[i]+t)!Ns i; t+:s]; s*:Ns i; i+:1]
  t}

first[Ns;Ps;Ks]                         / part 1

/ part 2: add a 7th disc, 11 positions, at position 0
first[Ns,11; Ps,0; Ks,1+#L]
\\
