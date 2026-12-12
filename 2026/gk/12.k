/ AoC 2026 day 12: unfathomable workshop
/ a room's only useful doors are the four mid-side ones, at every depth (side doors of border
/ rooms never lead anywhere), so a room at any depth is just a 4x4 door-to-door distance table.
/ depth 0 comes from flooding the mundane layout; each deeper level is a shortest-path problem
/ on the n x n template, solved for all rooms and all four source doors at once
L:0:"../12.in"
hd:&{$[9=#x;x[5]="\"";0]}'L                  / the Room "x": lines
nm:L[hd]@'6
NR:#nm
n:#L 2+*hd                                   / template size
m:#L 3+n+*hd                                 / mundane size
h:n div 2
n2:n*n
INF:100000000000000000j
/ depth 0: flood the mundane map from each door (U R D L), read the distance at every door
dr:((m div 2);(m-1)+m*m div 2;(m div 2)+m*m-1;m*m div 2)
fl:{[o;p] f:(m,m)#@[(m*m)#0;p;:;1]; d:(m,m)#INF; z:,m#0; k:0j
 while[|/,/f
  d:(d*~f)+k*f
  o&:~f
  k+:1
  f:o&((1_f),z)|(z,-1_f)|((1_'f),'0)|0,'-1_'f]
 (,/d)@dr}
A:{[g] o:"."=g; fl[o]'dr}'{L[x+3+n+!m]}'hd   / A[room;from;to]
D:{[a] {[a;b] A[;a;b]}[a]'!4}'!4             / D[from;to] = vector over rooms
/ one vector slot per (source door; room; template tile); ty = which room sits on each tile
ty:,/,/{{nm?/x}'L[x+2+!n]}'hd
Q:NR*n2
TT:4*Q
i:!TT
r:(i!n2) div n
c:i!n
NU:(TT*r=0)+(r>0)*i-n                        / neighbour tile above (TT = none: reads the INF pad)
ND:(TT*r=n-1)+(r<n-1)*i+n
NL:(TT*c=0)+(c>0)*i-1
NX:(TT*c=n-1)+(c<n-1)*i+1
mt:(h;(n-1)+n*h;h+n*n-1;n*h)                 / template tile holding the U R D L door
src:{[s] (Q*s)+(n2*!NR)+mt s}'!4             / slots where source door s starts at distance 0
/ relax: cross each tile by its current table, then step through the door into the neighbour
relax:{[W;ds] w:{[ds;wb] &/ds+wb}[ds]'+W
 (INF&(w 0)&1+((w 2),INF)@NU;INF&(w 1)&1+((w 3),INF)@NX;INF&(w 2)&1+((w 0),INF)@ND;INF&(w 3)&1+((w 1),INF)@NL)}
level:{[D] W:{{TT#x@ty}'x}'D
 ds:relax[W]/{[s] @[TT#INF;src s;:;0j]}'!4
 {[ds;s] {[ds;s;t] ds[t]@(Q*s)+(n2*!NR)+mt t}[ds;s]'!4}[ds]'!4}
D9:9 level/D                                 / template T + eight expansions = nine levels
D9[3;1;nm?"T"]                               / part 1: left door to right door of room T
\\
