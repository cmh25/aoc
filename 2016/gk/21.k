L:" "_'0:"../21.in"

/ compile each line to (op;a;b): 0 swap positions, 1 swap letters, 2 rotate left by a (right if
/ negative), 3 rotate right by the position of letter a, 4 reverse a..b, 5 move a to b
cmp:{[t] w:t 0; v:t 1
  $[w~"swap"; $[v~"position"; (0;0$t 2;0$t 5); (1;*t 2;*t 5)]
    w~"rotate"; $[v~"based"; (3;*t 6;0); (2;(0$t 2)*-1+2*v~"left";0)]
    w~"reverse"; (4;0$t 2;0$t 4)
    (5;0$t 2;0$t 5)]}
Q:cmp'L

based:{[s;a] i:s?a; (-(1+i+3<i))!s}
unbased:{[s;a] c:(!#s)!\s; *c@&s~/based[;a]'c}   / the rotation that "based" turns back into s
mv:{[s;a;b] r:s di a; (b#r),(s a),b_r}
ap:{[s;q;z] o:q 0; a:q 1; b:q 2
  $[o=0; @[s;a,b;:;s b,a]
    o=1; @[s;(s?a),s?b;:;b,a]
    o=2; a!s
    o=3; based[s;a]
    o=4; (a#s),(|s a+!1+b-a),(b+1)_s
    o=5; mv[s;a;b]
    unbased[s;a]]}

ap/["abcdefgh";Q;nul]                            / part 1

/ part 2: undo the steps last to first -- swaps and reversals undo themselves, a rotation
/ flips direction, a move swaps its ends, and "based" (op 6) is undone by trying all rotations
iv:{o:x 0; $[o=2; (2;-x 1;0); o=3; (6;x 1;0); o=5; (5;x 2;x 1); x]}
ap/["fbgdceah";iv'|Q;nul]
\\
