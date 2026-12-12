/ AoC 2026 day 5: rhythmic factory
t:1_'-1_'" "_*0:"../05.in"                   / button labels without the brackets
str:{(),$x}                                  / digits of a long as a string (never a char atom)
oct:{$[x=0;x;0j$,/$8 vs x]}                  / [oct]: octal digits reread as decimal (8 vs 0 is empty)
app:{[a;x] 0j$($[x=0;a;str[x],a])}           / [A]: append (0 is replaced)
rep:{[a;b;x] 0j$ssr[str x;a;b]}              / [A->B]: replace within the digits
mk:{[s] i:ss[s;"->"]; $[s~"oct";oct; s~"bksp";{x div 10}; "*"=*s;{[a;x]x*a}[0j$1_s]; "/"=*s;{[a;x]x div a}[0j$1_s]; 0<#i;rep[(*i)#s;(2+*i)_s]; app[s]]}
F:mk't
nx:{?,/{y'x}[x]'F}                           / every value one press away from the set x
+/3{?x,nx x}/,0j                             / part 1: sum of everything within three presses
/ part 2: closure under the buttons on a four-digit screen (an overflowing press does nothing).
/ breadth-first, pressing only from the values found in the previous round
S:fr:,0j
while[#fr
 r:nx fr
 fr:(r@&r<10000) dvl S
 S,:fr]
+/S
\\
