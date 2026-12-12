n:*0:"../14.in"
num:0$n
p:-48+ic n                                   / the pattern, as digits
m:#p
S:64#0                                       / the scoreboard; L recipes so far (capacity doubles)
NX:64#0                                      / where an elf standing on each recipe goes next
S[0 1]:3 7; NX[0 1]:4 9; L:2
f:0; g:1
/ a batch of steps at once: until an elf runs off the end of the board as it stands, both
/ elves only read recipes that already exist, so each elf's path is a pointer chase (NX\f; ten
/ slots past the end are made fixed points) and the new digits are the summed scores along it.
/ the leading elf is chased to the end, the other only for as many steps (the elves are alike)
grow:{NX[L+!10]::L+!10; qf:NX\f|g; qg:(-1+#qf)NX\f&g; k:(-1+#qf)&+/qg<L
  s:(S k#qf)+S k#qg; e:+\1+s>9; d:(*|e)#0; d[e-1]:s!10; d[(e@&s>9)-2]:1
  while[(#S)<20+L+#d; S::S,(#S)#0; NX::NX,(#NX)#0]
  i:L+!#d; S[i]::d; NX[i]::i+1+d; L::L+#d
  f::qf[k]!L; g::qg[k]!L}
while[L<num+10; grow[]]
"0123456789"@S@num+!10
fnd:{[lo;hi] q:1+(hi-lo)-m; lo+&&/{S[lo+x+!q]=p x}'!m}
lo:0
w:fnd[lo;L]
while[~#w; lo:L-m; grow[]; w:fnd[lo;L]]
*w
\\
