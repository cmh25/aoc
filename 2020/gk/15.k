/ AoC 2020 day 15: rambunctious recitation (Van Eck)
s:0$","_*0:"../15.in"
/ T[v] = the turn v was last spoken (0 = never).  the next number is the gap t-p back to that
/ turn, or 0 for a new number -- and since p=0 gives t-0, "(t-p) mod t" covers both cases
play:{[N] T:N#0; T[-1_s]:1+!-1+#s               / seed all but the last start number
 cur:*|s; t:#s
 do[N-t; p:T cur; T[cur]:t; cur:(t-p)!t; t+:1]
 cur}
play 2020                                        / part 1
play 30000000                                    / part 2
\\
