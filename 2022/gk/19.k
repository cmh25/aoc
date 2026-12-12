/ AoC 2022 day 19: not enough minerals
ns:{c:(x>"/")&x<":"; t:" "_@[x;&~c;:;" "]; 0$'t@&0<#'t}'0:"../19.in"
go:{[t;re;bo;g]
 if[g>best; best::g]
 / bound: even with a new obsidian robot every minute the next geode robot is k minutes off
 / (re+bo*k+k(k-1)/2 obsidian by then), and at best one more follows every minute after it
 q:(2*bo 2)-1; h:mx[2]-re 2
 m:(t-1)-$[h>0; -_-0.5*(sqrt(q*q)+8*h)-q; 0]
 if[best<g+_0.5*m*m+1
  {[k] sk:$[k<3; ~bo[k]<mx k; 0]
   if[~sk
    c:CM k; d:c-re; z:bo+0=bo                          / wait: ceil(shortfall%robots), 99 with none
    w:|/(d>0)*(99*0=bo)|(d+z-1)div z
    tn:t-w+1
    if[tn>0
     bo2:bo; g2:g
     if[k<3; bo2[k]:1+bo2 k]
     if[k=3; g2:g2+tn]
     go[tn;(re+bo*w+1)-c;bo2;g2]]]}'!4]}
sol:{[row;tm]
 CM::(row[1],0,0;row[2],0,0;(row 3;row 4;0);(row 5;0;row 6))
 mx::(|/CM[;0]),row[4],row 6
 best::0
 go[tm;0 0 0;1 0 0;0]
 best}
+/{x[0]*sol[x;24]}'ns       / part 1: sum of id * geodes in 24 min
*/sol[;32]'3#ns           / part 2: product of first three, 32 min
\\
