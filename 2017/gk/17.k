step:0$*0:"../17.in"
/ part 1: simulate 2017 inserts, report the value after 2017
buf:,0
pos:0
v:1
while[v<2018; pos:((pos+step)!v)+1; buf:(pos#buf),v,pos_buf; v+:1]
buf@(1+buf?2017)!#buf                             / value after 2017
/ part 2: 50M inserts; value 0 stays at index 0, track whatever lands at index 1.
/ while pos+step stays short of the buffer length nothing wraps (so nothing lands at index 1):
/ take all k such inserts in one go, then one ordinary insert
N:50000001
pos:0
ans:0
v:1
while[v<N
  k:(N-v)&0|((v-pos)-1) div step
  pos+:k*step+1; v+:k
  if[v<N; pos:((pos+step)!v)+1; if[pos=1; ans:v]; v+:1]]
ans
\\
