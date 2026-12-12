L:0:"../12.in"
id:{0$*" "_x}'L
nb:{p:ss[x;"> "]; 0$'","_ssr[(2+*p)_x;", ";","]}'L   / neighbours per line
u:id@&#'nb; v:,/nb                               / every pipe as an edge u-v
/ label each program with the smallest id in its group: hook every root onto the smallest
/ label seen across an edge, collapse label-of-label, repeat until nothing changes
roots:{[l] p:l u; q:l v; {x@x}/@[l;p,q;&;q,p]}/!#L
+/roots=roots 0                                   / part 1: size of 0's group
#?roots                                          / part 2: number of groups
\\
