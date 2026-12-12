p:ic*0:"../05.in"
react:{[s]                        / stack machine, returns the fully reacted polymer
  stk:(#s)#0
  q:0
  i:0
  do[#s
    c:s i
    stk[q]:c                      / push; a reacting pair takes the top off instead
    q+:1-2*$[q;32=abs c-stk q-1;0]
    i+:1]
  q#stk}
r:react p
#r
/ reacting first and removing a unit type afterwards ends in the same place, so start from r
&/{#react r@&~r lin x,x-32}'97+!26
\\
