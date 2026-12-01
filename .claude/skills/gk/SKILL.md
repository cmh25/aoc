---
name: gk
description: Write, run, and debug programs in gk (https://github.com/cmh25/gk). Use whenever the task is to solve a problem, compute something, or write a script in gk/k (e.g. Advent of Code, Project Euler, data crunching, array/idiom puzzles), or to interpret gk syntax, errors, primitives, adverbs, or builtins.
---

# Solving problems in gk

The interpreter is the `gk` binary, built at the root of a gk source checkout (`./gk` when working in the gk repo itself; elsewhere put it on PATH or use an absolute path). This skill is for writing correct gk code: scripts, one-liners, and debugging. Advent of Code / Project Euler are just typical use cases.

**gk is terse and unforgiving.** The fastest path to a correct answer is: write a few lines, run them, read the result, iterate. Do not write a long program and hope. Build it expression-by-expression in a script and watch each intermediate value print.

## Authoritative references (read these, don't guess — paths relative to the gk source checkout)

| File | Use for |
|------|---------|
| `doc/ref.md` | Every primitive, builtin, type, syntax detail. The source of truth. |
| `doc/tutorial.md` | Quick feel for the REPL. |
| `doc/k3.md` | Adverb/valence semantics in depth. |
| `doc/ref.md` (Valence section) | How many args a function takes; projections; `f[]` passes `nul`. |
| `t/kidioms` | **~240 worked, tested idioms** (sorting, grouping, parsing, matrices, dates, stats). When you need "how do I X in array style", grep this file first. Each idiom is `"N. title"` then code with a `~`-checked expected result. |
| `ext/` | Loadable extension libraries (`2:` FFI shims). `ls ext/*/` before assuming something isn't available. |

**Arbitrary-precision arithmetic lives in an extension, not the core.** gk's
integers top out at 64-bit (`0j`), so anything needing 100-digit numbers —
factorials, `2^1000`, big Fibonacci — wants `ext/lin/bignum`, which operates on
**decimal strings**:

```
\l ext/lin/bignum
+/0$'bignum.bfac"100"                        / digit sum of 100!   → 648
+/0$'bignum.bpow["2";"1000"]                 / digit sum of 2^1000 → 1366
bignum.badd["123";"456"]                     / also bsub bmul bdiv bmod
bignum.bpowm["2";"1000";"1000000007"]        / modular power → "688423210"  (gk ≥ v5.5.3:
bignum.bdivmod["-17";"5"]                    /  → ("-4";,"3")                 bpowm bdivmod
bignum.bgcd["-12";"18"]                      /  → ,"6"                        bgcd bsqrt bcmp)
bignum.bcmp["5";"7"]                         /  → -1 (an int: -1 0 1); bsqrt = integer sqrt
```
(`\l` resolves relative to the **cwd**, so run from the checkout root or use an
absolute path.)

Grep idioms by topic, e.g. `grep -n -i 'sort\|group\|primes\|gcd\|histogram' <gk-checkout>/t/kidioms`, then read that block.

**Finding the checkout:** if the current repo is itself a gk checkout
(`doc/ref.md` and `t/kidioms` present), use it directly. Otherwise this skill
does not know where the checkout is: locate the binary first (`$GK` if set, else `command -v gk`); a
built-from-source binary sits at the checkout root, so `doc/` and `t/` are
beside it. If the binary is bare (or absent), **ask the user** for the
checkout path — or clone the public repo,
`git clone https://github.com/cmh25/gk`, which includes the docs, `t/kidioms`,
and the source to build with `make`. Do not guess filesystem paths.

## Running gk

A gk **script** is just a sequence of REPL lines. **Every top-level expression prints its value** (like the REPL — there is no `print`). End the file with `\\`.

```
./gk -q script.k          # -q suppresses the startup banner; runs the file then would REPL
./gk -q script.k </dev/null   # belt-and-suspenders: ensure it exits even without trailing \\
echo '+/!100' | ./gk -q   # one-liner via stdin
```

**Exit status (gk ≥ v5.5.3):** a script that hits an error and then runs out of
input exits **1** (`\\` / clean end of input exit 0), so
`gk -q s.k </dev/null || echo failed` detects a broken solution — always pass
`</dev/null` in non-interactive runs.

In this sandbox `./gk -q file.k` may run in the background — read the task output file to see results.

Key script facts:
- **Assignments are silent**; bare expressions print. To suppress a noisy expression, either assign it (`r:{...}'big`) or **end the line with `;`** — a trailing `;` is an empty final statement, so nothing prints (`!_1e6;` computes but shows nothing).
- `/` to end of line is a comment.
- On an error the script **stops** and drops to a `>` debug prompt (you'll see the error, the expression, and a `^` caret). In a non-interactive run it just halts there — so the error message is your signal. At that prompt you could inspect `x`, `y`, locals; `\` aborts.
- Build the interpreter with `make` in the gk checkout if the binary is stale.

## The evaluation model — this is where bugs come from

**1. Right to left, NO operator precedence.** Every verb binds equally; the right argument of a verb is *everything to its right*.

```
2*3+4      → 14   (not 10): 3+4 first, then 2*
n-1-i      → n-(1-i)   NOT (n-1)-i   ← extremely common bug
!n-1       → !(n-1)
```
When in doubt, **parenthesize**: write `(n-1)-i`, `!(n-1)`, `(2*3)+4`.

**2. A symbol is monadic or dyadic from context.** `-5` is negate; `8-5` is minus. `*x` is first; `a*x` is times. `#x` is count; `a#x` is take. There is **no force-monad** (`#:`); valence is always positional.

**3. Negative literals vs negate.** `-1 2 3` is the literal vector `-1 2 3`. To negate a vector, separate with a space: `- 1 2 3` → `-1 -2 -3`.

**4. There is no `<>`, `!=`, `&&`, `||`, `==` — and no `<=`/`>=` either** (`2<=3` is a `rank error`).
- not-equal: `~a=b`   (`=` then `~`); ≤ is `~a>b`, ≥ is `~a<b`
- equal/match: `=` (elementwise), `~` (whole-value match → 0/1)
- and/or on booleans: `&` (min) and `|` (max); not: `~`
- `<` `>` are less/greater (and monadic grade-up/grade-down).

**5. `_` is the floor/drop verb, never part of a name.** Names are letters and digits only (`xs`, `p2`, `n1`). `a_b` is "a drop b".

**6. `:` is assign; `::` is global-assign (use inside functions to mutate an outer/global var).** A function returns the value of its last expression. Indexed assign: `p[i]:v`; amend-in-place `a+:1`.

## Quick cheat sheet (see `doc/ref.md` for full semantics)

Monadic: `+`flip/transpose `-`negate `*`first `%`reciprocal `&`where(indices of 1s) `|`reverse `<`gradeup `>`gradedown `=`group `~`not `.`value(eval/apply) `!`enumerate/keys `@`is-atom `?`unique `#`count `_`floor `^`shape `,`enlist `$`format.

Dyadic: `+ - * %` arith · `&`min/and `|`max/or · `< > =`compare · `~`match · `a.x`apply · `a!x`mod (`7!3`→1) · `a@x`index · `a?x`find(first index, `#a` if absent) · `a#x`take/reshape · `a_x`drop/cut (single-char `a` splits a string) · `a^x`power · `a,x`join · `a$x`pad / cast-parse (`0$`int `0.0$`float `0j$`long `0.0e$`real).

Adverbs (valence-driven — see `doc/k3.md`):
- `f'x` each · `x f'y` each-pair · `f'[x;y;z]` each
- `f/x` over/fold (`+/`=sum, `&/`=min, `|/`=max, `*/`=product) · `x f/y` each-right · `n f/x` do-n-times · `b f/x` while · monadic `g/x` = converge (iterate until the value stops changing — great for fixpoints, e.g. DAG path counts `c:{ind++/'A*\x}/ind`)
- **a LIST as the verb (gk ≥ v5.5.3)** — a vector is a monad of its index, so `p/x` chases `x`, `p x`, `p p x`, … to a fixed point and `p\x` keeps the path: with parents `p:0 0 1 2 2`, `p\4` → `4 2 1 0`, `p/4` → `0`, `2 p/4` → `1` (n steps), `{x>1}p\4` → `4 2 1` (while). Union-find `find` is just `{p/x}`, and `p/!n` converges ALL nodes to their roots at once (`#'=p/!n` = component sizes). Not each-able directly: `p/'xs` is a `rank error` — use `p/xs` (whole vector) or `{p/x}'xs`
- `f\x` scan (running) · `x f\y` each-left · `n f\x` do-n scan · `b f\x` while scan
- `ep[f;x]` each-prior — returns n-1 items, NO seeded first element: `ep[-;1 3 6 10]` → `2 3 4` (f[cur;prev]) IS the delta vector already — don't `1_` it · `_[n;f;x]` sliding window (n = step, sign = arg order)

Two adverb combinations worth memorising — both replace an explicit loop:

```
(!#d)!\d          / ALL rotations of d, as a matrix (each-left over the rotate counts)
                  / d:10 vs 197 → rotations, then 10 sv/ decodes each back:
                  / 10 sv/(!#d)!\d  →  197 971 719     (circular-prime test in one line)

+\M               / scan over the ROWS of a matrix = per-COLUMN cumulative sum.
                  / So reshape-to-(n;c) + +\ + ,/ is a stride-c prefix sum with no loop:
                  / the coin-change DP `w[i]+:w[i-c]` is exactly cumsum within each
                  / residue class mod c → {[w;c;z] n:#w; m:c*-_-n%c;
                  /   n#,/+\(m div c;c)#w,(m-n)#0}
```

Useful builtins: `abs sqrt sqr exp log sin cos floor ceil mag` · `a div x` integer-divide · `gcd`/`lcm` · `factor x` prime factors with multiplicity · `prime x` primality — **vectorised**, so `&prime !1000000` is the sieve you want, no lambda · `n choose k` (returns a **float**: `7 choose 3`→`35.0`) · `a vs x`/`x sv y` base encode/decode · `?` roll `draw[n;m]`; with a **list** right arg `n?x` draws `n` of its items with replacement and keeps the type (`10?"abc"` → a 10-char string, `3?`a`b`c`); deal from a list stays `x n?-#x` (gk ≥ v5.4.0) · `ss[a;x]` substring search — `a` may be a string, a symbol, or a list of either (≥ v5.4.0) · `ssr[s;from;to]` string replace · `sm` regex match · `ic`/`ci` char↔int · `in` whole-value membership (elementwise: `lin`) · `a bin x`/`a binl x` binary search in sorted `a` (count of items < x; exact hit → its index, like `a?x`) · bulk lookups `x?/a` and `lin` hash the haystack once (O(n+m)) — the natural bulk form is also the fast one · `a dv x`/`a dvl x` **drop** items equal to a value / to any value in a list (`1 2 3 4 dvl 2 3`→`1 4`) — these are filters, not lookups · `kj t` parses JSON text into data (object → dict, numeric array → typed vector, string → char vector; `j.key` / `j[`key]` to walk it) and `jk x` writes it (≥ v5.5.3) — no hand-rolled JSON scanning · `("IJF";",")0:"f.csv"` reads delimited columns · `,/` raze · `=` group, then `{#x}'=v` gives group sizes. Full list: the builtins section of `doc/ref.md`; the definitive reserved-name list is `grep -oE 'sp\("[a-z0-9]+"\)' src/k.c`.

## Style: avoid lambdas when a primitive chain exists

**Three reflexes — run each BEFORE committing a `{…}` lambda or a `'` each:**

1. **Can I do this without a lambda?** Strive to find a way. A lambda that is
   just verbs applied in sequence is a verb/adverb chain in disguise:
   `{(_x%3)-2}'m` → `-2+_m%3` — the whole expression conforms over the vector
   `m`, so no lambda *and* no each. `{x*y}'[v;w]` → `v*w`. Reach for `{…}` only
   when the body genuinely needs it (multiple statements, `$[;;]`, closures over
   locals, a composition the grammar won't express — the `f(g'x)` family).
2. **Do I actually need the `'`?** each is THE most commonly abused adverb.
   Arithmetic, compare, and most monadic verbs already recurse into conforming
   vectors and nested lists, so the `'` is pure noise: `1+'2 3 4` → `1+2 3 4`;
   `" #"@x` deep-indexes a whole matrix (no adverb). Before typing `'`, ask
   "does this verb already conform to this shape?" — usually it does.
3. **Is there already a builtin?** Don't reimplement gk. A hand-rolled Euclid
   `{$[y=0;x;g[y;x!y]]}` is just `gcd[x;y]`; likewise `lcm`, `sv`/`vs`,
   `bin`/`binl`, `ss`/`ssr`/`sm`, `in`/`lin`, `,/` (raze), `=` (group), `abs`,
   `sqrt`. Check the builtins list in `doc/ref.md` before writing any helper.

Lambdas work everywhere, but **every lambda call pays interpreter apply
overhead**, while primitives and adverbs run fused native loops. When an
expression is just verbs applied in sequence, write the verb/adverb chain:

```
{+/b=x}'a      →  +/'a=\b        / each-left match matrix, rows summed
{x*y}'[v;w]    →  v*w             / arithmetic is already elementwise
{#x}'l         →  #'l             / most monadic verbs each directly
{v x}'is       →  v is  or  v@is  / indexing is DEEP: list-of-index-vectors needs no each (NOT v@'is -- each-both, length error)
```

**Atom broadcast in each-both.** `x f'y` is each-both: two equal-length
lists zip pairwise, but an ATOM on either side is recycled against every
item of the other. This kills many per-item lambdas where the plain dyad
means something else entirely:

```
L:("abc";"de")
L,"~"        → ("abc";"de";"~")     / join appends "~" as ONE list item
L,'"~"       → ("abc~";"de~")       / atom right: joined onto EACH string
5,'!3        → (5 0;5 1;5 2)        / atom left: a pair per item ({(5;x)}' gone)
ps@'1        → 11 21 31             / element 1 of EACH pair ({x 1}' gone)
M!'10j       → each row mod 10      / matrix!atom does not row-recurse
```

Only genuine atoms broadcast: a STRING left arg is a vector, so
`"ab",'("xx";"yy")` zips char-with-string → ("axx";"byy") (length error when
counts differ) — string padding per row still needs a lambda.

**Builtins take adverbs directly** — `ic'L` (not `{ic x}'L`), `2 sv/rows`,
`0$'","_'L`; each-each `"-"_''X` splits one level deeper; `t@\1 3 5` indexes
each token list; `*'&'~G=" "` / `*'|'&'~G=" "` give first/last hit per row.
Negative literals need no parens after `{`, `,`, `;`, or any verb: `{-1,-1_|\x}`,
`-4#'e`. Vector literals apply bare via `@`: `0 1 0 -1@HH`.

Reach for a lambda when the body genuinely needs one: multiple statements,
conditionals (`$[;;]`), closures over locals, or a composition the grammar
won't express (the `f(g'x)` family). Per-item lambdas in hot loops are the
first thing to hunt when something is slow.

## Reading & parsing input

```
L:0:"input.txt"        / read file → list of line strings (no newlines)
"out.txt" 0:a          / dyadic: write list-of-strings a to the file (file on the LEFT)
`0:a                   / same, to STDOUT -- prints the strings raw (no quotes, no
                       / leading indent), unlike letting a bare expression print
`0:,"hello"            / note the enlist: 0: wants a LIST of strings
```

There are **two ways to turn strings into numbers**. Prefer the cast for real input; the eval trick is a terse shortcut for trusted numeric data.

**A. Split + cast (safe, recommended).** `a_x` with a **single char** `a` splits a string on that delimiter; then a numeric-zero `$` casts each piece:

```
","_"162,817,812"   → ("162";"817";"812")   / split on the comma char
0$","_"162,817,812"  → 162 817 812           / 0$  -> int   (-1 vector)
0.0$","_"...         → 162 817 812.0          / 0.0$ -> float (-2)
0j$","_"...          → 162 817 812j           / 0j$  -> long  (-8, 64-bit)
0.0e$","_"...        → 162 817 812.0e         / 0.0e$-> real  (-9, f32)
```
- `0$`/`0j$` are **strict about the form**: an optional leading `-`, leading spaces and zeros, digits, or the sentinel spellings `0N 0I -0I` (`0$,"-5"` → `,-5`); a `+`, a `.`, or trailing junk → `domain error` (this *catches* a bad parse instead of silently truncating); the empty string → `0N`. `0.0$`/`0.0e$` are **lenient** (`strtod`: handle `-`, `.`, exponents).
- The split delimiter must be a **char atom** (`","`, `" "`). A multi-char delimiter type-errors — swap it to one char first with `ssr[line;", ";","]`, then split.
- **Every cast form takes a whole LIST of strings directly** — no `'` needed, and the type is preserved: `4:0j$("55";"66")` → `-8`. (Check with `4:` when unsure — see Debugging below.)
- **`0$` is a 32-bit int cast and saturates**: `0$"9999999999"` → `0I`, silently, in the middle of an otherwise fine vector (`0$("9999999999";"3")` → `0I 3`). That is by design, not a bug — but it means `0$` is the wrong verb for anything that might exceed 2^31.
- **Puzzle-scale values routinely exceed 32-bit int** — parse with `0j$` and stay in longs end-to-end (`div`, `!`, `|`, `&`, comparisons all work on longs). Watch `^`: power returns **float** even on int/long args (`10j^3` → `1000.0`); for exact integer powers use `*/d#10j` (or `_2^x` when small).

**B. Eval (`.`), terse but unsafe.** `.` evaluates the string *as gk code*, so commas (join) and spaces (vector) already parse:

```
."162 817 812"   → 162 817 812      / spaces = vector
."162,817,812"   → 162 817 812      / comma IS the join verb
.'L              → parse every line  (a matrix if rows are equal length)
```
A string evaluates in the scope where `.` runs (≥ v5.5.3): inside a lambda it sees and assigns that call's locals — `{a:5; ."a+1"}[]` → `6`.
Handy for trusted numeric input (and it handles signs/decimals/arithmetic), but it **executes whatever is in the string** — never point it at untrusted text. For non-numeric fields, swap delimiters with `ssr` first.

Other tactics:
- Whole grid of digits with no separators: `ic'line` (char codes) or `-48+ic line` for digit values; reshape with `r c # flat`.
- Transpose columns↔rows with `+m`. Index a column with `m[;j]`.
- **Nested split** for `a-b,c-d`: `"-"_/","_line` (split on `,`, then split each piece on `-`).
- **Filter / partition by a predicate:** `&pred'xs` = indices where the predicate is true; `&~pred'xs` = indices where false. Then `xs@i` selects, and `xs di i` *removes* those indices (`di` = drop-at-indices). Building two complementary sets: collect `xs i`, keep `xs di i`.
- **Grid neighbor counts** (Conway-style): zero-pad the boolean grid, then sum the 8 shifted submatrices — `p:(,z),(0,'m,'0),,z` with `z:(w+2)#0`, then `N:+/{p[(x 0)+!n;(x 1)+!w]}'(0 0;0 1;0 2;1 0;1 2;2 0;2 1;2 2)`. For row-at-a-time propagation (beams, cellular steps) shift a boolean vector: left `(1_h),0`, right `0,-1_h`.
- **Periodicity / repeat count:** `#ss[s;p]` counts (overlapping) occurrences of pattern `p` in `s` — e.g. `#ss[s;k#s]` tests whether `s` is its first `k` chars repeated.

## Control flow & accumulation

```
$[cond; then; else]              / conditional expression (returns a value)
$[c1; e1; c2; e2; else]          / multi-way (cond;val;cond;val;...;default)
                                 / branches are single EXPRESSIONS -- a [s1;s2]
                                 / block is a parse error; use if/do/while for
                                 / statement lists. Keep the whole $[...] on one
                                 / line inside {} (newline = statement separator).
if[test; s1; s2; ...]            / run statements for side effects when test true
while[test; s1; s2; ...]         / loop while test true (test re-evaluated)
do[n; s1; ...]                   / run statements n times
```

Prefer **array operations over loops** — that's the whole point of k. Reach for a loop only for genuinely iterative state (union-find, fixed-point, simulation). For iterate-to-convergence, `b f/x` (while-over) and `n f/x` (do-n) are idiomatic: `{~x=p x}{p x}/i` chases a pointer chain.

**Seeded fold/scan — carry state without a loop or globals.** This is the idiomatic alternative to a `while` with mutation, and the bracket form matters:

```
f/[x;y]            / 2-arg = EACH-RIGHT, not a fold (common surprise)
f/[acc;list;c]     / 3-arg = seeded OVER: f has valence 3, gets (acc;item;c)
f\[acc;list;c]     / 3-arg = seeded SCAN: same, but keeps every intermediate acc
```
The accumulator `acc` is threaded as **f's return value** each step; `c` is a constant passed every call (use `nul` if unused) — but if `c` is a **vector matching the list's length it zips per-item** (`g/[acc;xs;ys]` calls `g[acc;xs i;ys i]`, a feature for folding aligned vectors). A list-of-pairs items argument passes each pair whole, as you'd hope. Note the seeded **scan includes the seed** as its first output item (result length = 1+#list). Thread a tuple as the accumulator to carry several things at once, and have a scan *emit per step*:

```
/ thread (survivors; collected) through k=2,3,4,5 in one fold (no repeated blocks):
step:{[st;k;z] v:st 0; bad:st 1; i:&pred[k]'v; (v di i; bad,v i)}
r:step/[(items;()); 2 3 4 5; nul]      / r 0 survivors, r 1 collected

/ a scan whose accumulator IS the per-step output, recovering state from its tail:
{z; e:*|x; 1_(e+!1+y)!100}\[50; deltas; nul]   / dial position threaded via *|x (last)
```

**gk has real closures** — an inner lambda *reads* the enclosing function's locals, and a returned lambda captures them (mutable): `u:{c:x;{c*x}}; v:u 3; v 4` → `12` (see ref.md "Closures"). So you rarely need globals just to get data *into* a helper. You still need `::` when a helper must *mutate* state shared across separate top-level functions:

```
p:!n
find:{while[~x=p x; x:p x]; x}          / global p, local x
uni:{[a;b] ra:find a; rb:find b; if[~ra=rb; p[ra]::rb]}
```

## Worked example (verified): AoC-style "Playground" (union-find)

Problem: each input line is `X,Y,Z`. Sort all pairs of points by squared distance; process them in that order with union-find. **Part 1:** after the 10 shortest connections, multiply the sizes of the 3 largest circuits. **Part 2:** keep connecting until everything is one circuit; multiply the X-coords of the pair whose connection completes it. (Verified outputs on the 20-point example: `40` and `25272`.)

```
m:.'0:"input.txt"                        / N×3 matrix of coords
n:#m
ij:,/{[i] i ,/ i+1+!(n-1)-i}'!n-1        / all i<j pairs.  (n-1)-i parenthesized!
D:{+/(m[x 0]-m[x 1])^2}'ij               / squared distance per pair
sij:ij@<D                                / pairs sorted by distance

p:!n                                     / union-find parent (global)
find:{while[~x=p x; x:p x]; x}

/ part 1
r:{ra:find x 0; rb:find x 1; if[~ra=rb; p[ra]::rb]}'10#sij
sz:{#x}'=find'!n                         / circuit sizes = group sizes of roots
"part1:"
*/3#sz@>sz                               / product of 3 largest

/ part 2
p:!n
nc:n
ans:0
i:0
step:{[e] ra:find e 0; rb:find e 1; if[~ra=rb; p[ra]::rb; nc::nc-1; if[nc=1; ans::(m[e 0]@0)*(m[e 1]@0)]]}
while[nc>1; step sij i; i:i+1]
"part2:"
ans
\\
```

Things this example demonstrates that bite people: `(n-1)-i` grouping, `~ra=rb` for not-equal, `::` to mutate `p`/`nc`/`ans` from inside a function, `if[...]` for multi-statement branches, `=v` then `{#x}'` for group sizes, `@<D` to sort by a computed key, `m[e 0]@0` to pull a column.

## Worked example (verified): loop-free array style — "Safe dial"

A second example showing the *idiomatic* style: no explicit loop, just scan + vectorized arithmetic. Each input line is a rotation like `L68` / `R48` on a 0–99 dial that wraps; it starts at 50. **Part 1:** count how many rotations leave the dial resting on 0. **Part 2:** count every individual click (including mid-rotation) that lands on 0 — e.g. `R1000` from 50 passes 0 ten times. (Verified on the example: `3` and `6`.)

The key trick: track the **unwrapped** absolute position (running sum of signed deltas). The dial reads 0 exactly when the absolute position is a multiple of 100, so a rotation from `b` to `t` lands on 0 some number of times = the count of 100-multiples in the half-open click range, which is a difference of floor-divisions.

```
L:0:"input.txt"
mags:0$'1_'L                 / drop the L/R, parse the digits of each line
signs:-1+2*"R"=*'L           / first char: R -> +1, L -> -1
deltas:signs*mags
A:50++\deltas                / absolute (unwrapped) position after each rotation
"part1:"
+/0=A!100                    / rests on 0  <=>  abs position is a multiple of 100

b:50,-1_A                    / before-position of each rotation (prepend start 50)
f:{$[y>x; (_y%100)-_x%100; (_((x-1)%100))-_((y-1)%100)]}   / #100-multiples crossed
"part2:"
+/f'[b;A]
\\
```

Demonstrates: `*'L` / `1_'L` / `0$'…` to parse a list of strings columnwise, building `signs` with arithmetic instead of a branch, cumulative sum `+\`, modulo `!` (C-style: a multiple of 100 gives 0 even when negative), floor-division `_x%y`, and each-pair `f'[b;A]` to fold two aligned vectors — all with **no loop**. Reach for the union-find style only when state genuinely has to mutate step by step.

## Workflow for solving a problem in gk

1. **Save the input** to a file; read with `0:`. Parse with `.'L` (adjust for delimiters).
2. **Build incrementally.** Add one expression, run `./gk -q s.k`, confirm the printed intermediate, then add the next. Leave bare expressions in to print until the logic is right, then assign to silence them.
3. **Think in arrays first.** Before writing a loop, check `t/kidioms` for the array idiom (grouping, scan, grade, where, reshape). `grep -ni '<keyword>' t/kidioms`.
4. **On an error**, read the caret line: it shows exactly which subexpression failed. Most early errors are precedence (missing parens) or a wrong-valence verb. Reproduce the failing subexpression alone.
5. **Verify on the sample** (puzzles always give a small example with a known answer) before running the full input.

### Two debugging tools worth reaching for early

**`4: x` — type code.** The fastest way to settle "is this silently the wrong
type?", which is behind most *plausible but wrong* results (int where you wanted
long, char atom where you wanted a 1-char string, a list that collapsed):

```
4:1  →1   4:1 2 →-1   4:1 2j →-8   4:1.0 →2   4:"a" →3   4:"ab" →-3
4:`a →4   4:()  →0    4:{x}  →7
```

**`@[f;x;:]` / `.[f;x;:]` — error trap.** Note the literal `:` as the third
argument; this is *not* k3's `@[f;x;errfn]` handler form, which is a rank error
in gk. Returns `(0;result)` on success, `(1;"errmsg")` on failure — so you can
probe a suspect expression without the script halting at the `>` prompt:

```
@[{1+x};5;:]        → 0 6          / (0;result) -- collapses to a vector when both are ints
@[{x div 0};nul;:]  → (1;"type")
.[{x div y};(1;0);:]  / .[…] for a multi-argument f; one arg is ,x
```

## Common pitfalls recap

- Forgetting right-to-left → wrap with parens.
- `<>`/`!=`/`&&` don't exist → `~a=b`, `&`, `|`.
- `_` in a name → use letters/digits.
- A noisy script → assign intermediates once they're confirmed.
- Negate vs negative literal → space: `- v`.
- Mutating a global from a function → `::`, not `:`.
- Off-by-one in `!n` vs `!(n+1)`; `a?x` returns `#a` (not -1) when not found.
- **Don't name a variable after a builtin** (`ss`, `in`, `dot`, `mul`, `rot`, `draw`, `sqr`, `abs`, `ep`, `lt`, `vs`, `sv`, `bd`, `val`, `ci`, `dv`, `bin`, `lin`, …) — the name is lexed as the builtin verb. Assigning to one (`draw:2`) raises a clear `reserved error`; but in *call position* it silently invokes the builtin (a baffling `type`/valence error). Check the builtins list in `doc/ref.md` if unsure (`key`, `where` etc. are NOT builtins and assign fine).
- `f/[x;y]` is each-right, **not** a seeded fold → use the 3-arg `f/[acc;list;c]`.
- **A `}` alone on its own line makes the function return `nul`** — a newline is a statement separator inside `{}`, so a trailing line before `}` is an empty final statement. Keep `}` on the same line as the last expression: `…; r}` not `…; r⏎}`. (Intended behavior, but a silent, very hard-to-spot bug.)
- **Inside any bracket or paren, a newline is itself a separator.** `(1;⏎ 2)` is `(1;;2)` (three items), `f[1;⏎ 2]` passes three args (`valence error`), and a multi-line `$[c;⏎ 5;⏎ 6]` has empty branches and returns `nul` — the line-ending `;` plus the newline make *two* separators and insert an empty item. When a paren list, call, index, cond or amend spans lines, end each line **without** the `;` (`f[1⏎ 2]`, `$[c⏎ 5⏎ 6]`), or keep it on one line. Inside `{}`, `if[`, `while[` and `do[` bodies an extra empty statement is harmless, so there a line-ending `;` is merely redundant: `while[c⏎ body]` and `while[c;⏎ body]` both work (the aoc solutions use the former).
- **Applying a function to an each-result: parenthesize the argument** — `f(g'x)`. `f g'x` does **not** compose: a named function is a *noun*, so `g'` sits between two nouns and parses as the dyadic each `g'[f;x]` (`f` becomes the left arg → valence error when `g` is monadic). This is standard K. (gk *does* leniently compose when the inner verb is a **builtin**: `f:{1+x}; f sqr'3 4 5` → `10 17 26.0` — but `f:{1+x}; g:{x*x}; f g'3 4 5` is a `valence error`. Don't rely on it.) Always write `f(g'x)` or bind it: `t:g'x; f t`. Same for chained eaches: `f'(g'x)`.
- **Never name a global `x`, `y`, or `z`** — a lambda that references the global `z` (say a zero row for padding) silently gains valence 3 (implicit params), and calling it monadically is a baffling `valence error`. Rename the global.
- **`a!x` is `a` mod `x` — LEFT mod RIGHT.** `7!3`→1 (7 mod 3), so "reduce d modulo 4" is `d!4`, and `4!d` computes `4 mod d` (a silently wrong, usually out-of-range value). Same for `div`: `a div x`. With a **list right operand `!` is ROTATE**, not vectorized mod: `12!1 2 3 4 6` rotates the list. Mod is atom-right (`A!100`) — for "atom mod each" use `a!'v`. Flip side: `1!v` is a handy rotate-by-1 for cyclic neighbor pairs (`(v;1!v)`).
- **Applying a named function to a monadic-verb result needs `@` or parens**: `f ?x` parses `?` as dyadic deal with `f` as left arg; `f ,x` is join; `f -x` is minus. Write `f@?x` / `f@,x` / `f(,x)`. (Same family as the `f(g'x)` composition pitfall.) **This `@` trick is for NAMED functions only** — with a builtin verb on the left the `@` goes monadic (atom test): `abs@-5` is `abs(@-5)` → `1`, a silently wrong answer; `ic@"A"` type-errors. (By design — the parser knows builtins' valence.) With builtins parenthesize the argument instead: `abs(-5)`, `ic(*L)`.
- **Adverbed named verbs mid-expression**: `+/,/step/m` valence-errors (`step/` grabs `,/` as a left argument). Bind the converge result first: `r:step/m; +/,/r`. Lambda literals hit it too: `{x,'y}/{f x}'!5` type-errors — parenthesize the right side, `{x,'y}/({f x}'!5)`. And a NOUN left of `,/`/`?/`/any adverbed verb becomes its left ARGUMENT, silently: `enc,/AB` is each-right JOIN, not enc applied to `,/AB` — write `enc@,/AB`.
- **No broadcast of a vector across matrix rows**: `m-v` is *not* "every row minus v" — that's each-left, `m-\v`. (`x f\y` = each-left, `x f/y` = each-right; an *atom* does broadcast without help.) `m-v` is ordinary conformance: two equal-length lists pair item-wise, so row `i` meets the *atom* `v[i]`. Both are well-defined and useful — pick the one you mean:
  ```
  P:(10 20 30;40 50 60;70 80 90.0); mu:(+/P)%3    / mu = 40 50 60.0
  P-\mu → (-30 -30 -30.0;0 0 0.0;30 30 30.0)      / (P[0]-mu; P[1]-mu; P[2]-mu)
  P-mu  → (-30 -20 -10.0;-10 0 10.0;10 20 30.0)   / (P[0]-mu[0]; P[1]-mu[1]; P[2]-mu[2])
  ```
  Note that `length` error only rescues you when `#v ≠ #m`. On a square matrix a mistyped each-left just conforms, so don't rely on the error to flag it.
- **Indexing a vector by each of several index-vectors**: `{v x}'gs`, not `v@'gs` — `@'` is each-*both* (pairs `v` with `gs` elementwise → `length` error). Same trap as the composition one: `f'({g x}'y)` needs its parens.
- **Every dyad evaluates BOTH operands (right one first) — `&`/`|` are not short-circuit.** A "guarded" test like `(0<#x)&(x 0)=":"` still indexes empty `x` and dies. Guard with cond: `$[0<#x;(x 0)=":";0]`.
- `ic`/`ci` (char↔int) are builtins — `ci` is a very tempting variable name ("column index") and assigning it is a `reserved error`.
- Indexed **global** assign works with vector indices, including into matrices: `p[ra]::rb`, `A[i;js]::1j`. **Indexed assign is in place (O(1)) on gk ≥ v5.5.3** — `a[i]:v`, `a[i]+:1`, `a[i]::v` from inside a function, a local `v[i]:…` and `m[i;j]:v` all run ~0.3–0.8 s per 1M writes whatever the size of `a` (measured on a 10M vector), so write the plain form. The by-symbol amend `` @[`a;i;:;v] `` is no longer a speed-up (about 2× *slower* than `a[i]:v` now); it was the workaround on old builds (≤ v4), where `a[i]:v` copied the whole vector per write (1M writes took 3 min). **Negative indices do not wrap**: `v[-1]` is an `index error` — a loop reading `v[i-1]` must start at `i:1`.
- **A symbol is a *handle* — it reads through to the named global.** `` `a `` used in any apply/index position derefs the global `a` and indexes it: `` `a@i ``, `` `a . (i;j) ``, juxtaposition `` `a i ``, and bracket `` `a[i] `` / `` `a[i;j] `` all read `a[i]` / `a[i;j]` (the manual: *"d[i] is identical to d@i"*). This is "pass by reference": hand a fold/lambda the name `` `d `` instead of the value and it can both read (`` x[i]z ``, `` .[x;p] ``) and amend-in-place (`` .[x;p;:;v] ``) one shared array without copying it each step — the classic DP-matrix idiom. **Version note:** bracket-read of a handle (`` `a[i] ``) was a `rank error` on gk builds before the 2026-07-07 `r44` fix (dev/gk3p; prod ≤ v4.0.0 still errors) — there, use `` `a . ,i `` (single) / `` `a . (i;j) `` (deep) or `` `a@i ``, which deref on every build. A non-symbol atom indexed by `[]` (`5[0]`) is always a `rank error`.
- **Closures over enclosing locals are lexical** — a lambda captures its defining scope, and passing it to another function, returning it, or storing it preserves that capture (`{c:x;{c}}` read anywhere still sees `c`). This holds for bare lambdas, **closed projections** (`{c:x;{[a;b]a+b+c}[10]}` returned and applied later), and **dicts whose every entry is a lambda/projection** (the OOP pattern — all entries share one captured scope). Primitives/builtins project fine but capture nothing. This was a real bug until two 2026-07-07 fixes: the `fncp_` scope-preservation fix (bare lambdas passed to another function rebound to the *caller's* scope — silently wrong value or `value` error) and the `closure_any`/`proj_captures` return-path extension (returned projections lost their capture entirely). **On a gk build without these** (prod ≤ v4.0.0), work around it by passing the captured value as an explicit param or closing over a **global** (`::`) instead of an enclosing local.
- **Flat 2-D indices need parens: `r*K+c` is `r*(K+c)`** (right-to-left), NOT `(r*K)+c`. Write `c+r*K` (the `+c` binds last) or parenthesize — otherwise row-major `PL[r*K+c]` silently reads the wrong cell.
- **Two index vectors are a CROSS PRODUCT, not pairwise scatter**: `.[m;(I;J);:;v]` (and `m[I;J]`) hits every (i,j) combination. To read/write a SET of points, flatten: `@[(h*w)#0;X+w*Y;:;v]`, then `(h,w)#` back. Also `m[!0;J]` (empty row-index + column spec) is an `index error` — guard the empty case.
- **Reshape with computed dims needs `,`**: `(W,W)#x` — `W W#x` is a `type error` (juxtaposition builds vectors from literals only, `3 3#x` is fine).
- **Comment-only lines inside a multi-line lambda** (incl. a comment right after the param list on the opening line) break direct calls `f[x;y]` in gk releases up to v3.0.0 — the call silently yields nothing, and a script aborts load (`load: f.k ... + N`, rc=0). Fixed upstream; until your gk has the fix, keep comments on their own top-level lines or after body code.
- **`in` is whole-value membership too, not elementwise**: `1 2 in 2 3 4` → `0` (the vector is looked up as one item, like `?`). Elementwise membership is **`lin`**: `1 2 lin 2 3 4` → `0 1`.
- **`.name` lexes as one namespace token, so eval `.` needs a SPACE before a name.** `.b 1` is NOT `.`(eval) applied to `b 1` — it's the name `.b` (value error). This bites hardest evaluating a **variable**: `.x` is the ktree path `.x` (undefined → value error), NOT eval-of-x. Write **`. x`** (with the space) or `.(x)`. `.` is the only verb needing this — it collides with the ktree path delimiter (a known, unfixable wart). So a parser/number helper like `{$[cond; reg; 0j+. x]}` MUST keep the space in `. x`. Same for `.(b 1)` vs `.b 1`.
- **`()` is not an atom** — it doesn't broadcast in each-both: `(),'1 2 3` is a `length` error (a genuine atom left arg would recycle).
- **One-char strings are char ATOMS**: `("A";"R")` collapses to the string `"AR"`, so whole-string lookups against that "list" silently miss. Build a real list of 1-char strings with enlist: `((,"A");,"R")`.
- **`-` fuses into a following numeric cast literal**: `-0j$x` lexes as the literal `-0j` (which is just `0j`) then cast — the negation is silently lost. Write `-(0j$x)` or `0j-0j$x`. (The negative-literal trap in cast clothing.)
- **All float operations are EXACT — no fp tolerance anywhere** (same answers as Python/C): `(0.1+0.2)=0.3`→0, `2=1.9999999999999`→0, `_1.9999999999999`→1, `1.8!0.2`→~0.2. So `_100*0.29`→28: the classic float-floor gotcha applies; round with `_0.5+x` when you mean nearest, and compare computed floats with explicit slack (`1e-9>abs x-y`), not `=`/`~`. (gk ≤v3.0.0 releases had tolerant `=`/`<`/`>`/`~` AND a tolerant floor that corrupted i64-range floats: `_1e14+7.0`→1e14+8 there.) Parse big integers from strings with `0j$`; never route them through floats. (Relatedly, `0j$12.0` is width-FORMAT of a number → `""` — numeric `$`-casts take strings only.)
- **Dict keys must be valid names** — a letter, then letters/digits only: **no underscores** (gk ≥ v5.5.3: `` `$"a_b" `` is a `domain error`, `_` being the drop verb), no dots, no leading digit, not empty (`` `$"a-b" ``, `` `$"9x" ``); enforced wherever a key enters a dict, including `kj` on a JSON object. For memo tables keyed by arbitrary strings (state-space searches), map the string to name characters first: `` ky:`$@[s;&s=".";:;"e"] `` (for numeric state, `` `$"k",$n ``) — `` `$"str" `` interns a string as a symbol, and dict lookup by sym is hashed, so a global dict is an O(1) memo (`v:MEMO ky; if[~v~nul; :v]` ... `MEMO[ky]::v`; 200k inserts ≈ 0.4 s).
- **A single-pair dict literal needs the enlist**: `.,`a,7` (or `.,(`a;7;)`) — `.((`a;7))` is a `value error`, because one pair isn't a list of pairs (the 1-element-list collapse again). Multi-pair `.((`a;1);(`b;2))` is fine; `.()` is the empty dict.
- **`a?x` (dyadic find) looks up the *whole* right value as one item** — `1 2?2 2`→`2` (not found, `#a`); `(1 1;2 2;3 3)?2 2`→`1` (whole-vector match). This matches the reference, it is **not** element-wise. For "first index of each distinct" / de-dup, use group: `*'=v` = first-occurrence index per distinct value, `?v` = the distinct values, `{#x}'=v` = the counts.
- **Tokens from a split are 1-char STRINGS, not char atoms**: after `t:" "_"new = old * 19"`, `(t 5)~"*"` is 0 (1-string vs char atom). Compare the first char: `(*t 5)~"*"`.
- **A one-arg bracket index whose body ends in a *closed* term used to swallow the following dyad** — fixed, verified on v5.5.3 (`V[(2)]+1` → `V[2]+1`). Only on an old build (≤ v5.4): `A[X] f y` parsed as `A[X f y]` when `X`'s last term is a paren `(…)` or a bracket application `h[…]`; work around there with `(A[X]) f y` or bind `t:A[X]` first.
- **A loop counter that shadows a parameter is a silent disaster**: `f:{[j] ... j:0; while[j<n; ...; j+:1] ...; use j}` — params are ordinary locals, so the counter overwrites the argument and every later use of `j` is wrong. Name inner counters `ii`, `q2`, …
- **A lambda literal juxtaposed with a verb result doesn't compose**: `{x@<x}0:"f.in"` and `{...}*0:"f.in"` make `0:`/`*` dyadic with the lambda as the left argument (`length`/`type` error). Same family as `f(g'x)` — write `{...}(0:"f.in")`, or bind the argument first.
- **The definitive reserved-name list** lives in the interpreter source: `grep -oE 'sp\("[a-z0-9]+"\)' src/k.c`. Names that keep biting beyond the obvious ones: `at`, `bz`, `db`, `ep`, `lt`, `tl`, `val`, `vs`, `sm`, `mag`, `mul`, `inv`, `rot`, `in`, `bin`, `di`, `dv`, `and`, `or`, `not`, `shift`, `del`, `round`, `factor`, `gcd`, `lcm`, `prime`, `kj`, `jk` — and PARAMETER names hit it too (`{[pv;sv;r] ...}` is a parse error: `sv`).
