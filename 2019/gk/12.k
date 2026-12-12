L:0:"../12.in"
sg:{(x>0)-x<0}
nums:{. @[x;&~x lin "-0123456789";:;" "]}
A:+nums'L                                    / the axes never mix: one row of positions per axis
/ one axis at a time: every moon is pulled one unit toward each other moon (p-\p is the table
/ of all pairwise differences), then moves
run:{[p] v:(#p)#0; do[1000; v+:+/sg p-\p; p+:v]; (p;v)}
r:run'A
+/(+/abs r@'0)*+/abs r@'1                    / part 1: potential * kinetic energy per moon
/ part 2: the motion is reversible, so each axis first repeats at its starting state; count the
/ steps back to it per axis and take the lcm
per:{[p0] p:p0; v:(#p)#0; c:0; go:1
  while[go; v+:+/sg p-\p; p+:v; c+:1; go:(|/~v=0)|~p~p0]
  c}
prs:0j+per'A
lcm[lcm[prs 0;prs 1];prs 2]
\\
