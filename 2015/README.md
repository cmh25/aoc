# Advent of Code 2015

[Advent of Code 2015](https://adventofcode.com/2015).

Run the whole suite with `run.sh` in the gk directory.

```
GK=/path/to/gk 2015/gk/run.sh     # one-shot, or:  export GK=/path/to/gk
```

Inputs are not committed (see the [top-level README](../README.md)); save
your own as `2015/NN.in`.

## Day-by-day notes

| Day | Technique |
|-----|-----------|
| 1 | paren floor counter: `+\` of ±1; p2 first index reaching -1 |
| 2 | sort each box's dims; paper `3ab+2(bc+ac)`, ribbon `2(a+b)+abc` |
| 3 | cumulative sums of moves, positions keyed `x+10000*y`, count uniques; p2 de-interleave santa/robot |
| 4 | MD5 brute force for 00000/000000 prefixes: `md5` takes a list, so hash 100k candidates per call and test the leading chars column-wise; p2 resumes from p1's index |
| 5 | vectorized string predicates (`lin`, aligned drops); p2 pair-repeat via self-find gap `(!#p)-p?/p` |
| 6 | 1000×1000 grid as a flat vector; per-instruction rectangle index vector, indexed assign / `~`toggle / `0|`floor |
| 7 | wire circuit: memoized recursive eval over parsed rules; `and`/`or`/`xor` builtins, shifts via `*`/`div` powers of 2 |
| 8 | escape decoding: per-line scan loop (`\\`, `\"`, `\xHH`); p2 is just counting `"` and `\` |
| 9 | 8-city TSP: flat distance table + all `8!` routes built by inserting city k at every position; every route's length in one indexed sum (min and max) |
| 10 | look-and-say on an int vector: run starts `&1,~=`-style; the run lengths go to the even slots of the next vector and the digits to the odd ones; 40 and 50 rounds |
| 11 | passwords as base-26 numbers: test a block of 20k successors at once on a digit matrix (no i/o/l, a straight, two different pairs) and take the first hit |
| 12 | one recursive sum over `kj`-parsed JSON serves both parts; with the flag set, an object holding the value "red" counts 0 |
| 13 | circular table happiness: all `7!` seatings with one seat fixed, scored in one indexed sum of `H[a;b]+H[b;a]`; p2 fixes a zero-row extra guest instead |
| 14 | reindeer distance closed form per second grid (2503 cols); p2 points = rows matching column max |
| 15 | ingredient amounts summing to 100: every (a;b;c) from base-101 digits, d the remainder; one row of totals per property, score `*/0|`; p2 masks calories=500 |
| 16 | match Sue properties against the ticker; p2 turns cats/trees into `>` and pomeranians/goldfish into `<` |
| 17 | container combinations: DP over (count;sum) matrix, one row-shift per container |
| 18 | Conway life 100×100 ×100 steps: zero-pad + sum of 8 shifted submatrices; p2 pins the corners |
| 19 | p1 all one-step replacements via `ss` positions, count uniques; p2 closed form `atoms - Rn - Ar - 2Y - 1` |
| 20 | divisor sieve to 1M in ~2000 vector adds: elves up to 1000 add to all their multiples, then the j-th multiples of all larger elves go in together; p2 (50 visits) is just 50 adds |
| 21 | RPG shop: enumerate all 660 loadouts, fight decided by ceil-division turn counts |
| 22 | wizard fight: DFS over (hp;mana;bosshp;timers;spent) with best-so-far pruning; p2 hard mode -1 hp/turn |
| 23 | hlf/tpl/inc/jmp/jie/jio VM on two long registers (the program is a Collatz chase) |
| 24 | balance packages: table `B[count;weight]` = smallest product, one shifted min per package; the answer is the first count that reaches the target weight. QE needs longs |
| 25 | grid code = `20151125 * 252533^(n-1) mod 33554393`, diagonal index + square-and-multiply modpow |
