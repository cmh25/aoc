L:0:"../02.in"
/ the keypad laid out flat with a rim of spaces: a move is a fixed step in that string, and a
/ step onto a space is ignored.  scan the position through every move; the code is the key
/ under it at the end of each line
walk:{[pad;s] PD::,/pad; w:#*pad
  q:{[p;m;z] n:p+m; $[" "=PD n;p;n]}\[s;(0-w;w;-1;1)@"UDLR"?/,/L;nul]
  PD@q@+\#'L}

/ part 1: 3x3 pad, start at 5
walk[("     ";" 123 ";" 456 ";" 789 ";"     ");12]

/ part 2: diamond, start at 5
walk[("       ";"   1   ";"  234  ";" 56789 ";"  ABC  ";"   D   ";"       ");22]
\\
