T:" "_'0:"../13.in"
P:?T[;0]
n:#P
a:P?/T[;0]; b:P?/-1_'T[;10]; v:(-1+2*"gain"~/T[;2])*0$T[;3]
m:n+1                                        / room for the neutral extra guest of part 2
H:@[(m*m)#0;b+m*a;:;v]
step:{[P;k;z] ,/{[P;k;j] (j#'P),'k,'j_'P}[P;k]'!k+1}
sc:{[q] r:1!q; |/+/H[(m*q)+r]+H@q+m*r}       / q: seatings, one row per seat (circular)
sc@+0,'1+step/[,!0;!n-1;nul]                 / seat 0 fixed; everyone else permuted
sc@+n,'step/[,!0;!n;nul]                     / the extra guest fixed; all n permuted
\\
