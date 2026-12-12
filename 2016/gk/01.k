t:","_ssr[*0:"../01.in";" ";""]             / ("R1";"R3";...)
d:(+\1+2*"L"=*'t)!4                          / heading after each turn (0 N, 1 E, 2 S, 3 W)
s:d@&0$1_'t                                  / the heading of every single block walked
x:0,+\0 1 0 -1@s; y:0,+\1 0 -1 0@s           / every intersection visited (start included)
(abs*|x)+abs*|y                              / part 1

/ part 2: first position seen before -- k?/k is each position's first occurrence
k:x+100000*y
i:*&(k?/k)<!#k
(abs x i)+abs y i
\\
