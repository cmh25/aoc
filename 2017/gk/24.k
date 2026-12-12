C:0$"/"_'0:"../24.in"                           / each row [a b]
a:C[;0]; b:C[;1]
m:#C
bit:*\1j,(m-1)#2j                               / bit value per component
/ grow every bridge by one component at a time: a layer is all bridges of one length, as
/ vectors (open port; components used, as a bitmask; strength).  component i extends the
/ bridges that end on one of its ports and have not used it
ex:{[P;U;S;i] k:&((P=a i)|P=b i)&0=and[U;bit i]; ((a[i]+b i)-P k;or[U k;bit i];(S k)+a[i]+b i)}
P:,0; U:,0j; S:,0j
best:0j
while[#P
  top:|/S; best|:top
  r:ex[P;U;S]'!m
  P:,/r@'0; U:,/r@'1; S:,/r@'2]
best                                            / part 1: strongest of all
top                                             / part 2: strongest in the last (longest) layer
\\
