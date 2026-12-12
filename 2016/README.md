# Advent of Code 2016

[Advent of Code 2016](https://adventofcode.com/2016).

Run the whole suite with `run.sh` in the gk directory.

```
GK=/path/to/gk 2016/gk/run.sh     # one-shot, or:  export GK=/path/to/gk
```

Inputs are not committed (see the [top-level README](../README.md)); save
your own as `2016/NN.in`.

## Day-by-day notes

| Day | Technique |
|-----|-----------|
| 1 | turtle walk without a loop: headings are a running sum of the turns, `&` of the distances expands them to unit steps, and running sums give every intersection; p2's first revisited one comes from `k?/k` |
| 2 | keypad walk on a flat pad rimmed with spaces: a scan carries the position through every move (a step onto a space is ignored); p2 is the diamond pad |
| 3 | valid triangles (`(2*max)<perimeter`); p2 reads the columns in groups of three via `,/+M` |
| 4 | room checksum = five most common letters, ties alphabetical (stable grade-down); p2 shift-decrypts to find "north" |
| 5 | MD5 password, hashing 200k indices per `md5` call: p1 the 6th char of the first eight 00000-hashes, p2 places the 7th char by the 6th (first hit per position wins, non-digit positions skipped) |
| 6 | most / least common char per column (`+M` then group-size max/min) |
| 7 | IPv7 TLS (ABBA outside, none inside) and SSL (ABA in supernet with reversed BAB in a hypernet) |
| 8 | 2-D screen: `rect`/`rotate row`/`rotate column` via re-index; p2 reads the letters AFBUPZBJPS off the pixels |
| 9 | decompression *length* only (marker `(AxB)`); p2 recurses into the referenced span — lengths are longs |
| 10 | balance-bot simulation; process any bot holding 2 chips, route low/high to bots or output bins |
| 11 | RTG floors: BFS with pair-canonicalization (elements interchangeable → sort the (gen,chip) pairs), longs as keys |
| 12 | assembunny VM; pre-compile each line to `(op;kind;val;kind;val)`, plus one peephole — `inc X; dec Y; jnz Y -2` is `X+:Y` — which removes the only hot loop |
| 13 | maze where wall = odd popcount of `x²+3x+2xy+y+y²+fav`, computed for a whole corner at once; whole-frontier BFS for p1's distance, p2 counts cells within 50 |
| 14 | one-time-pad: a triple then the same char five-of-a-kind in the next 1000 hashes, found with shifted compares over all hashes at once; hashes come in blocks until 64 keys are certain; p2 stretches 2017 rounds (`2016 md5/`) |
| 15 | disc alignment as a sieve: line the discs up one at a time, stepping by the product of the sizes already aligned |
| 16 | dragon curve on a 0/1 vector (`a,0,reverse(~a)`), then pair-fold checksum until odd length |
| 17 | MD5-gated 4×4 maze, BFS a whole frontier at a time: one `md5` call hashes every path, and its first four chars open U/D/L/R; shortest, longest path length |
| 18 | trap tiles: a tile is a trap iff its two upper diagonals differ — shift and XOR the row |
| 19 | Josephus: p1 closed form `2(n-2^k)+1`, p2 the across-the-circle variant keyed on the largest power of 3 |
| 20 | merge blocked IP ranges (sorted longs): the running max of the ends against the next start gives every gap at once; p1 first gap, p2 count of allowed addresses |
| 21 | string scrambler compiled to `(op;a;b)`; p2 undoes the steps last to first — rotations flip, moves swap ends, "based on letter" is undone by trying all eight rotations |
| 22 | grid disks: p1 viable pairs as one outer compare; p2 slide the one empty node around the wall (whole-frontier BFS on a flat, walled grid + shuffle formula) |
| 23 | assembunny + `tgl`; the code is `a! + 77*73`, so run a=7 for the offset and compute `12! + offset` |
| 24 | duct TSP: flood a distance table between the numbered cells, then score all 7! visit orders in one indexed sum (p2 returns to 0) |
| 25 | assembunny + `out`: the program prints the binary digits of `a + 7·365` forever, so the answer is the gap from that product up to the next `1010…10` number (the two constants are read from the input; nothing is simulated) |
