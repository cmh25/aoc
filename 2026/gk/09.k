/ AoC 2026 day 9: peaceful parlor
g:0:"../09.in"
h:#g
w:#*g
n:h*w
T:~g="#"                                     / trace tiles (damaged or not)
/ work on the edges between tiles: 1 connected, 0 not, -1 unknown.  V[r;c] is the edge above
/ tile (r;c) (h+1 rows), H[r;c] the edge to its left (w+1 columns); board edges and # give 0
e:{[s] (lin[;s]'g)-g="."}                      / does each tile claim this side?  (-1 for damaged)
V:(e["|LJ"],,w#0)|(,w#0),e"|F7"
H:(e["-7J"],'0)|0,'e"-FL"
sides:{[v;hh] (h#v;1_'hh;1_v;-1_'hh)}        / each tile's up right down left edges
/ a trace has exactly two connections: two known -> the rest are off; two ruled out -> the rest are on
step:{s:sides[x 0;x 1]; p:+/s=1; a:+/s=0; s1:T&a=2; s0:T&p=2; f:s1-~s0|s1
 vn:(f,,w#-1)|(,w#-1),f; hn:(f,'-1)|-1,'f
 ((x 0)+((x 0)<0)*vn-x 0;(x 1)+((x 1)<0)*hn-x 1)}
cost:@[16#0j;5 10 6 12 3 9;:;2 3 5 7 11 13j] / by side bits up=1 right=2 down=4 left=8: | - F 7 L J
time:{s:1=sides[x 0;x 1]; +/,/(T&2=+/s)*cost[+/1 2 4 8*s]*(1+!h)+\1000*!w}
r:step/(V;H)
time r                                       / part 1: print time of every trace settled so far
/ part 2: one closed loop through every trace.  label the pieces of path built so far by
/ their smallest tile index -- hook each piece's root onto the smallest label seen across an
/ edge, then collapse label-of-label, until stable (a handful of rounds, however long the
/ paths) -- and rule out any open edge joining two tiles of the same piece: it would close a
/ loop too early
lab:{[s] a:&,/s 1; b:&,/s 2; {[u;v;l] p:l u; q:l v; {x@x}/@[l;p,q;&;q,p]}[a,b;(a+1),b+w]/!n}
loop:{x:step/x; l:lab 1=sides[x 0;x 1]; if[2>#?l@&,/T; :x]; m:(h,w)#l
 ((x 0)+((x 0)<0)&(,w#0),((-1_m)=1_m),,w#0;(x 1)+((x 1)<0)&0,'((-1_'m)=1_'m),'0)}
r:loop/r
time r                                       / part 2: print time of the finished board
\\
