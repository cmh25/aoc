pass:*0:"../17.in"
DX:0 0 -1 1; DY:-1 1 0 0                  / U D L R

/ breadth-first, a whole frontier at a time: rooms X, Y and the paths P that led there.
/ one md5 call hashes every path; its first four chars are the doors (b..f = open)
X:,0; Y:,0; P:,""
sols:()
while[#P
  o:(4#'md5 pass,/P)>"a"
  r:{[o;q] k:&o[;q]; x:X[k]+DX q; y:Y[k]+DY q; i:&(~x<0)&(x<4)&(~y<0)&y<4
    (x i;y i;P[k i],'"UDLR"q)}[o]'!4
  X:,/r@'0; Y:,/r@'1; P:,/r@'2
  v:(X=3)&Y=3                               / paths that reached the vault stop here
  sols,:P@&v
  k:&~v; X:X k; Y:Y k; P:P k]

*sols                                     / part 1: shortest (BFS order)
|/#'sols                                  / part 2: longest path length
\\
