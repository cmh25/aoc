sa:0$*|" "_(0:"../15.in")0                       / generator A start
sb:0$*|" "_(0:"../15.in")1
M:2147483647j
B:1000000
pw:{p:,x; while[B>#p; p:p,(p**|p)!M]; B#p}       / x^(1..B) mod M, doubling the table each round
PA:pw 16807j                                     / jump-ahead powers, block of B
PB:pw 48271j
/ one pass, a block of B values from each generator at a time: part 1 compares the first 40
/ blocks pairwise; part 2 keeps A's multiples of 4 and B's multiples of 8 until both have 5M
need:5000000
a:0j+sa; b:0j+sb
cnt:0; k:0; na:0; nb:0; CA:(); CB:()
while[(k<40)|(na<need)|nb<need
  ba:(a*PA)!M; bb:(b*PB)!M; a:*|ba; b:*|bb
  if[k<40; cnt+:+/(ba!65536)=bb!65536]
  ca:ba@&0=ba!4; cb:bb@&0=bb!8
  CA,:,ca; CB,:,cb; na+:#ca; nb+:#cb; k+:1]
cnt                                              / part 1: 40M pairs, low-16 matches
+/((need#,/CA)!65536)=(need#,/CB)!65536          / part 2: 5M picky pairs
\\
