# Advent of Code 2026

[Advent of Code 2026](https://adventofcode.com/2026).

Run the whole suite with `run.sh` in the gk directory.

```
GK=/path/to/gk 2026/gk/run.sh     # one-shot, or:  export GK=/path/to/gk
```

Inputs are not committed (see the [top-level README](../README.md)); save
your own as `2026/NN.in`.

## Day-by-day notes

| Day | Technique |
|-----|-----------|
| 1 | group counts of the IDs (`#'=v`); grade down for the three most common, grade up for the three least |
| 2 | color indices, hop = 1 + (5 + difference) mod 6; part 2: the greedy order is just a sort by (6 − color) mod 6, i.e. all r, then v b g y o |
| 3 | boolean grid ANDed with three shifted windows of itself, one pass per edge vector (a down, b right; a>0, b≥0 names each square once); part 1 is the b=0 column, part 2 the whole table |
| 4 | wildcard period: mark every distance d at which two known, different colors sit; a period p fits iff no multiple of p is marked. Part 2 is the same test on the joined document (n ≈ 20k, one vector pass per distance) |
| 5 | each button becomes a function on a long (digit-string round trips for append / replace / octal); part 1 expands the reachable set three times, part 2 is a breadth-first closure capped at four digits |
| 6 | adjacency matrix + breadth-first distances from the four degree-2 corners; the centre is the light equidistant from all four. Part 2: distances from two adjacent corners give every light (i;j), then try the 8 flips/rotations against the three anchored lights |
| 7 | every instruction is a linear constraint (fixed point, offset, midpoint): one sparse row each, x and y right-hand sides side by side, `rref`; a location is pinned when its pivot row touches no other location (X is only reachable through coupled midpoints, so plain substitution stalls) |
| 8 | never build the string: block N sits at a triangular-number offset and its j-th letter copies position 2N−2−j, so chase each wanted position back into the seed (converge; each hop is about a square root). Part 2 is the same with start + 1e14 |
| 9 | edge states (on / off / unknown) between tiles; converge "two on → rest off, two off → rest on". Part 2 adds the single-loop rule: label path pieces by hooking each root onto the smallest label across an edge, then collapsing label-of-label (a few rounds regardless of path length), and switch off any open edge inside one piece, alternating with the local rules until the board is full |
| 10 | part 1: flood from all robots at once (each is walled in with one shelter). Part 2 (broadcast moves): joint state as a mixed-radix code over per-robot tile numbers; small spaces get a plain breadth-first search with a visited bitmap, the 12-robot region gets exact distance tables for every robot triple (value iteration) as an admissible bound for a level-by-level bounded search |
| 11 | every instruction is acc ← C ± acc under an optional threshold; part 1 folds forward. Part 2 runs the program backwards on a sorted list of inclusive intervals: un-do the instruction on the part meeting the condition, keep the part failing it, sort and merge |
| 12 | never expand: only the four mid-side doors of a room connect to anything, at every depth (checked on the input), so each room is a 4×4 door-distance table. Depth 0 by flooding the mundane layout; each level up is min-plus relaxation on the template, vectorised over all rooms × source doors, converged; nine levels |
