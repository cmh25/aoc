R:{"#"="/"_'x 0 2}'" "_'0:"../21.in"            / rules as (pattern;result) 0/1 matrices
rt:{|'+x}
oris:{(3 rt\x),3 rt\|x}                          / 8 dihedral orientations
enc:{2 sv,/x}                                    / block -> bit-code
/ T[b]: code of any orientation of a b x b pattern -> its result
tb:{[b] r:R@&b=#'R@'0; @[(_2^b*b)#,();,/{enc'oris x 0}'r;:;,/{8#,x 1}'r]}
T:(();();tb 2;tb 3)
/ all block codes at once (one weighted sum of shifted sub-grids), then per block-row look the
/ results up and join them row by row
step:{[G] b:2+(#G)!2; i:b*!(#G) div b; t:T b
  C:+/{[G;b;i;k] (_2^((b*b)-1)-k)*G[i+k div b;i+k!b]}[G;b;i]'!b*b
  ,/{[t;b;c] m:t c; {[m;r] ,/m[;r]}[m]'!b+1}[t;b]'C}
G0:(0 1 0;0 0 1;1 1 1)
+/,/5 step/G0                                    / part 1: on-pixels after 5
+/,/18 step/G0                                   / part 2: after 18
\\
