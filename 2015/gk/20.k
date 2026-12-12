t:0$*0:"../20.in"
N:1000000
m:1000                                       / m*m = N
/ part 1: house h gets 10*e from every divisor e.  elves up to m: add to all their multiples;
/ elves above m have fewer than m multiples each, so add the j-th multiple of all of them at once
s:(N+1)#0
e:1; while[~e>m; s[e*1+!N div e]+:10*e; e+:1]
j:1; while[j<m; E:m+1+!(N div j)-m; s[j*E]+:10*E; j+:1]
*&~s<t
/ part 2: only the first 50 multiples count, so the per-multiple form is the whole job
s:(N+1)#0
j:1; while[j<51; E:1+!N div j; s[j*E]+:11*E; j+:1]
*&~s<t
\\
