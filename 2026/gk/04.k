/ AoC 2026 day 4: perilous pier
L:0:"../04.in"
/ D[d]: do two known, different colors sit d apart?  period p fits <=> no multiple of p is in D
dist:{[s] k:~s="?"; 0,{[s;k;d] |/(~(d_s)=(-d)_s)&(d_k)&(-d)_k}[s;k]'1+!-1+#s}
per:{[s] D:dist s; n:#s; p:1; while[|/D@p*1+!(n-1) div p; p+:1]; p}
+/per'L                       / part 1: shortest fitting period per barcode, summed
per@,/L                       / part 2: the whole document as one barcode
\\
