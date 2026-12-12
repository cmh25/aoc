L:0:"../22.in"
sz:#L
inf:&,/"#"=L                                     / infected cells of the map, flat
/ one burst is three table lookups keyed k = cell state + 4*direction (0 up 1 right 2 down 3 left):
/ the turn (as the next 4*direction), the cell's new state, and the step taken after turning.
/ C counts the visits per key, so the infections are read off it afterwards
run:{[W;n;tn;ns;g] G:(W*W)#0; o:(W div 2)-sz div 2
  G[(o+inf!sz)+W*o+inf div sz]:g                 / the map, centred, infected = state g
  k:!16; d:(tn[k!4]+k div 4)!4
  ND:4*d; NS:ns k!4; DI:(0-W;1;W;-1)d
  C:16#0; i:(W div 2)*W+1; e:0
  do[n; k:e+G i; e:ND k; G[i]:NS k; C[k]+:1; i+:DI k]
  C}
/ part 1: clean<->infected (states 0,1); clean turns left, infected turns right
c:run[401;10000;3 1 0 0;1 0 0 0;1]
+/c@4*!4                                         / bursts that found a clean cell infect it
/ part 2: clean -> weakened -> infected -> flagged -> clean (states 0..3); left, straight, right, back
c:run[1001;10000000;3 0 1 2;1 2 3 0;2]
+/c@1+4*!4                                       / bursts that found a weakened cell infect it
\\
