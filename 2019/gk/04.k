s:0$"-"_*0:"../04.in"
ns:(s 0)+!1+(s 1)-s 0
D:{(ns div x)!10}'100000 10000 1000 100 10 1 / the candidates' digits, one row per position
e:(1_D)=-1_D                                 / adjacent digits equal
nd:~|/(1_D)<-1_D                             / digits never decrease
+/nd&|/e                                     / some adjacent pair equal
z:,(#ns)#0
+/nd&|/e&(~z,-1_e)&~(1_e),z                  / some pair that is not part of a longer run
\\
