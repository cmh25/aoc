W:0$0:"../24.in"
S:1000000000000000j                          / "no such group"
/ B[k;s] = smallest product of k packages weighing s in total; each package w extends every
/ group by one row down and w columns right
step:{[B;w;z] B&S&(,(#*B)#S),-1_{[w;r] (w#S),(-w)_r}[w]'B*w}
/ fewest packages first: the first k with any group of weight t, and its smallest product
go:{[t] B:((1+#W),t+1)#S; B[0;0]:1j; c:step/[B;W;nul][;t]; *c@&c<S}
go(+/W) div 3
go(+/W) div 4
\\
