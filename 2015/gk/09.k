T:" "_'0:"../09.in"
C:?(T[;0]),T[;2]
n:#C
a:C?/T[;0]; b:C?/T[;2]; d:0$T[;4]
D:@[(n*n)#0;(b+n*a),a+n*b;:;d,d]             / flat symmetric distance table
step:{[P;k;z] ,/{[P;k;j] (j#'P),'k,'j_'P}[P;k]'!k+1}
P:+step/[,!0;!n;nul]                         / every route, one row per stop
S:+/D@(n*-1_P)+1_P
&/S
|/S
\\
