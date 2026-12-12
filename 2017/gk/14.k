key:*0:"../14.in"
knot:{[lens] V::!256; P::0; SK::0
  do[64; {[L] ix:(P+!L)!256; @[`V;ix;:;|V ix]; P::(P+L+SK)!256; SK+:1}'lens]
  V}
khbits:{d:{xor/x}'16 16#knot@(ic x),17 31 73 47 23; ,/{(8#2)vs x}'d}    / 128 bits
G:khbits'({key,"-",$x}'!128)                       / 128x128 grid of 0/1
+/,/G                                            / part 1: used squares
/ part 2: connected components (4-adjacency): every pair of used neighbours is an edge; label
/ each cell with the smallest index in its region by hooking roots and collapsing labels
F:,/G
n:#F
a:&F&(1_F,0)&127>(!n)!128                        / used cell with a used cell to its right
b:&F&128_F,128#0                                 / ... and below
u:a,b; v:(a+1),b+128
l:{[l] p:l u; q:l v; {x@x}/@[l;p,q;&;q,p]}/!n
#?l@&F                                           / part 2: number of regions
\\
