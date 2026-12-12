j:kj *0:"../12.in"
/ sum every number in the document; with r set, an object holding the value "red" counts as 0
f:{[r;v] t:4:v; $[t=5; $[r&|/"red"~/v[]; 0; +/f[r]'v[]]; t=0; +/f[r]'v; t in 1 -1; +/v; 0]}
f[0;j]
f[1;j]
\\
