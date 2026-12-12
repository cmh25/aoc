J:0$0:"../05.in"
n:#J
/ take the jumps a run at a time: F jumps forward from every positive offset and stays put on
/ the others (and on the exit, n), so F\i is a whole run of forward jumps up to the next cell
/ that sends us back -- no cell is seen twice within a run, so its offsets can be bumped at once
run:{[p] A:J,0; F:((!n)+(J>0)*J)&n; F,:n; i:0; c:0
  while[i<n
    q:F\i; m:-1_q; j:*|q                        / m: cells jumped from; j: where the run stops
    a:A m; a+:$[p;1-2*a>2;1]                    / p2: offsets of three or more go down instead
    A[m]:a; F[m]:n&m+a; c+:#m
    i:n
    if[j<n; o:A j; A[j]:o+1; if[o=0; F[j]:j+1]; c+:1; i:j+o]]
  c}
run 0
run 1
\\
