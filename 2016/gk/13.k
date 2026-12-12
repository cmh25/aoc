fav:0$*0:"../13.in"
N:128                                        / a corner of the building big enough for both walks
x:(!N*N)!N; y:(!N*N) div N
op:(x<N-1)&0=(+/2 vs (x*x)+(3*x)+(2*x*y)+(y*y)+y+fav)!2   / open = even bit count (last column walled)

/ flood from (1;1), a whole frontier per step
D:(N*N)#-1; f:,1+N; d:0
while[#f; D[f]:d; d+:1; f:?,/f+/(1;-1;N;0-N); f:f@&(f>-1)&f<N*N; f:f@&op[f]&0>D f]
D 31+N*39                                    / part 1: steps to (31;39)
+/(D>-1)&D<51                                / part 2: cells within 50 steps
\\
