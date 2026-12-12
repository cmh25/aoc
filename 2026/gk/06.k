/ AoC 2026 day 6: obscured airfield
e:,/{p:"-"_x; (0$*p),/0$","_p 1}'0:"../06.in"   / wires as (light;light) pairs
a:e[;0]
b:e[;1]
n:1+|/a,b
A:(n,n)#@[(n*n)#0;(a+n*b),b+n*a;:;1]         / symmetric adjacency matrix, indexed by light ID
/ breadth-first distances from light s (-1 = unreached / unused ID)
bfs:{[s] d:n#-1; f:@[n#0;s;:;1]; k:0; while[|/f; d[&f]:k; k+:1; f:(|/A@&f)&d<0]; d}
c:&2=+/A                                     / the four corners (the degree-2 lights)
D:bfs'c
*&(0<*D)&(&/D)=|/D                           / part 1: the one light equally far from all four corners
/ part 2: lay the grid out from corner 0 and an adjacent corner (the nearest other one, m away):
/ d0=i+j and d1=(m-i)+j give every light's (i;j); then find which of the 8 flips/rotations
/ puts lights 1 2 3 at the required spots, and apply it to light 2026
T:(47 30;29 59;56 35)
o:<D[0;c]
m:D[0;c o 1]
j:((D 0)+(D o 1)-m) div 2
P:+((D 0)-j;j)                               / P[id] = (i;j) in the local frame
q:{[w;v] (w 1 2)*v@(w 0),1-w 0}              / w = (swap axes?; sign; sign)
W:(0 1 1;0 1 -1;0 -1 1;0 -1 -1;1 1 1;1 1 -1;1 -1 1;1 -1 -1)
ok:{[w] ((q[w;P 2]-q[w;P 1])~(T 1)-T 0)&(q[w;P 3]-q[w;P 1])~(T 2)-T 0}
w:W@&ok'W
r:(T 0)+q[*w;P 2026]-q[*w;P 1]
($r 0),",",$r 1
\\
