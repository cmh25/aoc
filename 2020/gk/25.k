/ AoC 2020 day 25: combo breaker
pk:0j$0:"../25.in"
M:20201227j
pw:{[b;e] r:1j; while[e>0; if[e!2; r:(r*b)!M]; b:(b*b)!M; e:e div 2]; r}
/ the card's loop size n has 7^n = pk 0: baby-step giant-step with m ~ sqrt M.  the baby steps
/ are 7^j for j<m; the giant steps pk0*7^(-m*i) -- the first one that is a baby step gives n = m*i+j
m:1+_sqrt M
B:(m-1){(7*x)!M}\1j
G:(m-1){[f;x] (f*x)!M}[modinv[pw[7j;m];M]]\pk 0
j:B?/G
i:*&j<m
pw[pk 1;(m*i)+j i]                               / part 1: the door's key transformed n times
\\
