R:0j$"-"_'0:"../20.in"
R:R@<R[;0]                                   / sort by range start
/ m[i] = lowest address not blocked by the first i ranges; whatever lies between it and the
/ next range's start is free, and so is the stretch after the last range up to 2^32
m:0j,|\1+R[;1]
g:0|(R[;0],4294967296j)-m
m@*&g>0                                      / part 1: lowest unblocked
+/g                                          / part 2: count allowed
\\
