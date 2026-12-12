/ passwords as base-26 numbers; test a block of K successors at once, one digit row per position
K:20000
pw:|*\1,7#26j
dg:{[c] {[c;p] (c div p)!26}[c]'pw}
/ no i o l; a straight of three; two pairs of different letters (max pair letter > min pair letter)
ok:{[D] p:(1_D)=-1_D; q:-1_D
  (~|/(D=8)|(D=11)|D=14)&(|/((1_-1_D)=1+-2_D)&(2_D)=2+-2_D)&(|/(q*p)-~p)>&/(q*p)+99*~p}
nxt:{[n] r:0; while[~r; c:n+1+!K; g:&ok dg c; $[#g; r:c@*g; n+:K]]; r}
show:{(ci 97+!26)@,/dg@,x}
a:nxt 26j sv -97+ic *0:"../11.in"
show a
show nxt a
\\
