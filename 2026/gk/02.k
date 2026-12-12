/ AoC 2026 day 2: fulminating farmland
p:"roygbv"?/*0:"../02.in"     / color index of each instruction
d:{+/1+(5+x-0,-1_x)!6}        / each hop is 1..6 ahead of the previous color (start: red)
d p                           / part 1: distance of the program as written
d p@<(6-p)!6                  / part 2: greedy = exhaust a color, then step back one: r v b g y o
\\
