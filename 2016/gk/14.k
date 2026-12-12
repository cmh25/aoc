salt:*0:"../14.in"
B:4000

/ key indices among the hashes H (those whose 1000-hash lookahead is complete): the first
/ triple's char must come up five-in-a-row in one of the next 1000 hashes
keys:{[H] e:(1_'H)=-1_'H                          / adjacent chars equal
  t:(-1_'e)&1_'e; p:t?\1; i:&(p<30)&(!#H)<(#H)-1000  / first triple per hash; candidates
  c:(H i)@'p i
  f:&,/(-3_'e)&(1_'-2_'e)&(2_'-1_'e)&3_'e; j:f div 28   / every five-run: its hash, its char
  d:(H j)@'f!28
  i@&|/{[i;c;j;d] (c=d)&(i<j)&~j>i+1000}[i;c]'[j;d]}

/ hash in blocks of B (h maps an index vector to hashes) until 64 keys are certain
solve:{[h] H:(); k:!0; while[64>#k; H,:h(#H)+!B; k:keys H]; k 63}

solve[{md5 salt,/$x}]                             / part 1
solve[{2016 md5/md5 salt,/$x}]                    / part 2: 2016 extra rounds per hash
\\
