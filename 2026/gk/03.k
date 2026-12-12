/ AoC 2026 day 3: foggy forest
g:"#"=0:"../03.in"
h:#g
w:#*g
m:h&w
/ squares with edge vector (a down, b right), a>0, b>=0 -- each square has exactly one such edge.
/ corners (r;c) (r+a;c+b) (r+a-b;c+a+b) (r-b;c+a): AND four shifted windows of the grid
f:{[a;b] i:b+!h-a+b; j:!w-a+b; +/,/g[i;j]&g[i+a;j+b]&g[(i+a)-b;j+a+b]&g[i-b;j+a]}
n:{[a] f[a]'!m-a}'1+!m-1      / n[a-1;b] = count for edge (a;b), while the a+b box still fits
+/*'n                         / part 1: axis-aligned squares (b=0)
+/,/n                         / part 2: squares at any rotation
\\
