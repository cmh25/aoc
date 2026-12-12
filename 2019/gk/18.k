G:0:"../18.in"
w:#*G
cc:ic(,/G)
n:#cc
kf:&(cc>96)&cc<123
kf:kf@<cc kf                                 / key cells, a first
nk:#kf
P2:*\1,(nk-1)#2
df:&(cc>64)&cc<91
cb:@[@[n#0;kf;:;P2];df;:;(P2,0)@(cc kf)?/32+cc df]   / per cell: the key it is, or the key its door needs
dl:(1;-1;w;0-w)
/ flood from s; for every key: its distance and the keys needed on the way (door keys, plus keys
/ lying in between -- those must already be held, which keeps the search from skipping over keys)
bfs:{[op;s] vd:n#-1; nd:n#0; th:n#0; vd[s]:0; f:,s; k:0
 while[#f
  k+:1; g:!0; i:0
  while[i<4; c:f+dl i; m:&op[c]&0>vd c; c2:c m; vd[c2]:k; nd[c2]:th f m; th[c2]:or[nd c2;cb c2]; g,:c2; i+:1]
  f:g]
 (vd kf;nd kf)}
/ one more key for every state at once: key j is fetched by the robot that owns it, from where
/ that robot stands, if it is not held yet and everything needed on the way is.  a state is
/ (keys held; the robots' nodes packed base 32; distance); nodes are the starts, then the keys
ex:{[M;P;D;j] r:own j; s:(P div sh r)!32; a:j+nk*s; d:Dt a; nd:Nt a
 k:&(d>0)&(0=and[M;P2 j])&nd=and[nd;M]
 (or[M k;P2 j];(P k)+((ns+j)-s k)*sh r;(D k)+d k)}
solve:{[op;st] ns::#st; R:bfs[op]'st,kf; Dt::,/R@'0; Nt::,/R@'1
 own::*'&'~0>+(ns#R)@'0; sh::*\1,(ns-1)#32
 M:,0; P:,+/sh*!ns; D:,0
 do[nk
  r:ex[M;P;D]'!nk
  M:,/r@'0; P:,/r@'1; D:,/r@'2
  o:<D; c:(P o)+1048576j*M o; o:o@<c; c:(P o)+1048576j*M o     / per state keep the shortest:
  f:o@&1,~(1_c)=-1_c                                            / sort by distance, then stably by state
  M:M f; P:P f; D:D f]
 &/D}
op:~cc=35
s:cc?64
solve[op;,s]
solve[@[op;s+0,dl;:;0];s+(-1-w;1-w;w-1;w+1)]
\\
