key:*0:"../04.in"
B:100000
/ first number from x on whose hash starts with y zeros, hashing B candidates at a time
f:{[i;z] r:!0; while[~#r; h:md5 key,/$i+!B; r:&&/"0"=+h[;!z]; i+:B]; (i-B)+*r}
a:f[1;5]
a
f[a;6]
\\
