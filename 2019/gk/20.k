L:0:"../20.in"
w:|/#'L
h:#L
cc:ic(,/{x,(w-#x)#" "}'L)                    / the map, flat, as char codes
n:h*w
op:cc=46
d:&op
isL:{(x>64)&x<91}
/ a portal is an open cell with two letters beside it: (first;second) letter offsets, reading order
pt:{[a;b] m:&isL[cc d+a]&isL cc d+b; (d m;(26*cc[a+d m]-65)+cc[b+d m]-65)}
P:pt'[(1;-2;w;-2*w);(2;-1;2*w;0-w)]
c:,/P@'0; c:c@<,/P@'1                        / portal cells by label: AA first, ZZ last, the rest in pairs
sf:*c; ef:*|c
c:1_-1_c; q:,/|'(((#c) div 2),2)#c           / q: each paired cell's partner
PP:@[n#-1;c;:;q]                             / where each portal cell leads
PO:{[x;y] (x=2)|(x=w-3)|(y=2)|y=h-3}[(!n)!w;(!n) div w]   / on the outer rim?
dl:(1;-1;w;0-w)
/ breadth-first over (cell;level) packed as cell+n*level.  part 1 has one level and portals
/ stay on it; part 2 goes a level deeper through inner portals and back out through outer ones
/ (never above level 0, and never deeper than there are portal pairs)
bfs:{[rec] K:$[rec;(#c) div 2;1]; vis:(n*K)#0; f:,sf; vis[f]:1; k:0
  while[(~vis ef)&0<#f
    g:,/f+/dl; g:g@&op g!n
    j:&-1<PP f!n; a:f[j]!n; lv:(f[j] div n)+rec*1-2*PO a
    i:&(~lv<0)&lv<K
    f:?g,PP[a i]+n*lv i; f:f@&~vis f; vis[f]:1; k+:1]
  k}
bfs 0
bfs 1
\\
