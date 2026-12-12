/ AoC 2026 day 8: word pass
L:0:"../08.in"
seed:*|" "_L 0
s:0j+#seed
st:0j$*|" "_L 1
ln:0$*|" "_L 2
/ never build the string: step N appends block N at [s+N(N-1)/2, s+N(N+1)/2), and its j-th
/ letter is a copy of 0-based position 2N-2-j.  chase every wanted position back into the seed
/ (each hop takes roughly a square root, so a handful of hops even for huge positions)
tri:{(x*x-1) div 2}
back:{q:0|x-s; N:0j+_0.5*1+sqrt 1+8*q; N-:q<tri N; N+:~q<tri N+1; m:x<s; (m*x)+(~m)*(2*N)-2+q-tri N}
seed@(back/(st-1)+!ln)                       / part 1
seed@(back/(st-1)+100000000000000j+!ln)      / part 2: start 1e14 further on
\\
