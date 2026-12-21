# Necessary conditions for Erdős–Purdy designs (Erdős #734) in Lean 4

A complete Lean 4 proof, checked by Lean's kernel, of two necessary conditions for
[Erdős problem #734](https://www.erdosproblems.com/734), the Erdős–Purdy problem. The problem asks
whether, for all large $n$, some non-trivial pairwise balanced design on $n$ points has every
block size occurring $O(\sqrt n)$ times. It is open, and this repository does not answer it.

## The theorem

Fix $C > 0$ and $\varepsilon > 0$. For all large $n$, in every non-trivial pairwise balanced
design on $n$ points in which every block size occurs at most $C\sqrt n$ times,

1. every block has at most $\big(\tfrac32 (C/3)^{1/3} + \varepsilon\big)\sqrt n$ points, and
2. every point lies on at least $\big((3/C)^{1/3} - \varepsilon\big)\sqrt n$ blocks.

The first constant is about $1.040\thinspace  C^{1/3}$. At $C = 3$, the smallest value that the known
lower bound allows, the bounds are $\tfrac32\sqrt n$ and $\sqrt n$.

    def statement : Prop :=
      ∀ C : ℝ, 0 < C → ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
        ∀ H : Finset (Finset (Fin n)), H.IsPairwiseBalancedDesign →
          (∀ e ∈ H, e.card < n) →
          (∀ t : ℕ, ({e ∈ H | e.card = t}.card : ℝ) ≤ C * Real.sqrt n) →
          (∀ e ∈ H, (e.card : ℝ) ≤ (3 / 2 * (C / 3) ^ ((1 : ℝ) / 3) + ε) * Real.sqrt n) ∧
          (∀ x : Fin n, ((3 / C) ^ ((1 : ℝ) / 3) - ε) * Real.sqrt n ≤ ({e ∈ H | x ∈ e}.card : ℝ))

The hypotheses are exactly those of `Erdos734.erdos_734` in
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/54914c8e4fcb429392af49d784274db329ae9feb/FormalConjectures/ErdosProblems/734.lean),
with its definition `Finset.IsPairwiseBalancedDesign`: every block has at least two points, every
pair of points lies in exactly one block, no block is the whole point set, and every block size
occurs at most $C\sqrt n$ times, for all large $n$.

For $C < 3$ the hypotheses cannot hold for large $n$, because some block size occurs at least
$(3 - o(1))\sqrt n$ times, so the theorem is then vacuous. The proof does not use that bound. If
the answer to #734 is negative, the theorem is vacuous for large $n$ for every $C$.

## Why it matters

Any positive answer to #734 must satisfy both conditions. A construction search can discard every
candidate with a block longer than about $1.040\thinspace  C^{1/3}\sqrt n$ or with a point on fewer than
about $(3/C)^{1/3}\sqrt n$ blocks. We do not know whether the constants are sharp.

## The proof

Write $s = \sqrt n$, $M = C s$, $\theta = (3/C)^{1/3}$ and $\kappa = \tfrac32 (C/3)^{1/3}$, so
$C\theta^3 = 3$ and $\kappa\theta = \tfrac32$. Two blocks share at most one point, so a point $y$
off a block $L$ lies on at least $|L|$ blocks meeting $L$, and every block missing $y$ has at most
as many points as $y$ has blocks.

1. Knapsack. If every value occurs at most $M$ times among non-negative integers $a_i$, then
   $T\sum a_i - \sum a_i^2 \le M T^3/6$ for every integer $T \ge 0$.
2. One block. Let $L$ be a block with $K$ points and $u = n - K$. The other blocks meeting $L$
   have $a_e = |e| - 1$ points off $L$. Flags give $\sum a_e \ge K u$, ordered pairs off $L$ give
   $\sum a_e(a_e - 1) \le u(u - 1)$, and step 1 gives
   $(T - 1) K u \le u^2 - u + M T^3/6$ for every integer $T \ge 1$.
3. Largest block. $T = 3$ gives $u \ge n/2$ for large $n$. $T = \lfloor\theta s\rfloor$ gives
   $(T - 1) K u \le u^2 + n^2/2 \le \tfrac32 n u$, so $K \le (\kappa + o(1)) s$.
4. Point degrees. If $x$ lies on $r$ blocks, counting ordered pairs block by block gives
   $n^2 - n \le M r^3/3 + r B^2$, where $B = (\kappa + 1) s$ bounds all blocks by step 3. For
   $r \le (\theta - \varepsilon) s$ this fails for large $n$, because $C(\theta - \varepsilon)^3 < 3$.

A longer account is in `WRITEUP.md` [to be copied from the lab's `writeups/Erdos734_nc.md`].

## Building

Requires [elan](https://github.com/leanprover/elan). The project pins Lean and depends on
formal-conjectures, which brings in Mathlib.

    lake exe cache get
    lake build
    lake env lean Check.lean

`Check.lean` prints the axioms of the proof: exactly `propext`, `Classical.choice` and
`Quot.sound`. CI runs the same steps.

A port to Lean v4.35.0 and Mathlib alone, in the layout of the
[Palomar registry](https://palomar-registry.org/), is in
[erdos734-purdy-necessary-palomar](https://github.com/tunaovul/erdos734-purdy-necessary-palomar)
[only if that repository is created].

## What is new

A literature search on 2026-12-16 (arXiv, MathOverflow, GitHub issues, code and repositories,
Zenodo preprints read in full, Palomar, Left to Solve, erdosproblems.com) gave the following picture.

- **Part (1), the block constant $\tfrac32 (C/3)^{1/3}$**, is not stated anywhere, but it follows
  from two inequalities in A. Agustin's preprint
  ([doi:10.5281/zenodo.25118116](https://doi.org/10.5281/zenodo.25118116), 2026-12-12, §2–3),
  which uses them for a different purpose. Credit for the constant belongs there. What this
  repository adds for part (1) is a short self-contained proof and its first Lean verification.
- **Part (2), the pointwise degree bound $((3/C)^{1/3} - \varepsilon)\sqrt n$ for every point**,
  was found nowhere. Part (1) together with the standard bound $r_x \ge (n-1)/(K-1)$ (K the largest
  block size, as in B. L. Koch's preprint,
  [doi:10.5281/zenodo.25134586](https://doi.org/10.5281/zenodo.25134586)) gives only
  $\tfrac23 (3/C)^{1/3}\sqrt n$, so the constant here is a factor $3/2$ stronger.

Other related public work:

- [1337isnot1337/solved-conjectures#780](https://github.com/1337isnot1337/solved-conjectures/issues/780)
  (2026-11-26, unrefereed): some block size occurs at least $(3 - o(1))\sqrt n$ times, every block
  has $O(\sqrt n)$ points, and degrees are $O(n^{3/4})$. At $C = 3$ the bound $\tfrac32\sqrt n$
  follows in a few lines from its `profiles.md`, which does not state it.
- R. R. Kawane ([doi:10.5281/zenodo.25137750](https://doi.org/10.5281/zenodo.25137750), Lean code
  in [mrsoarer-rgb/erdos-734](https://github.com/mrsoarer-rgb/erdos-734)): a block bound of about
  $(4C)^{1/3}\sqrt n \approx 1.587\thinspace  C^{1/3}\sqrt n$ and a degree upper bound.
- [BhavJain07/open-problems-results](https://github.com/BhavJain07/open-problems-results/blob/main/results/erdos-734/WRITEUP.md)
  (2026-12-03): a block bound $8C^{1/3}\sqrt n$, and degree at least the largest block size for
  points off a largest block, which implies a degree bound $\sqrt n/C$ for those points.

Both results here are elementary and may be folklore. Earlier references and corrections are
welcome.

## How it was made

The two bounds were first derived informally by an AI agent in a five-agent research swarm on
Erdős #734 that I started, by a different route (a global flag knapsack). I approved the Lean
statement before any proving began. The proof was then written by a separate agent that was given
only the statement, in a copy of the workspace without the swarm's notes. It found the local
inequality of step 2 on its own, in about 20 minutes. All agents were Claude models (Anthropic)
in Claude Code. The workflow has four fixed rules:

- An approved statement is locked and never edited during proving.
- A proof counts only when Lean's kernel accepts it.
- The final theorem may use only the three standard axioms.
- Public sources are searched for earlier results before anything is published.

## References

- P. Erdős and G. Purdy, *Some combinatorial problems in the plane*, J. Combin. Theory Ser. A 25
  (1978), 205–210.
- P. Erdős, *On the combinatorial problems which I would most like to see solved*, Combinatorica 1
  (1981), 25–42.
- A. Gyárfás, *Erdős problems on irregularities of line sizes and point degrees*, in Paul Erdős and
  his Mathematics II, Bolyai Society Mathematical Studies 11 (2002), 367–373.
- [Erdős problem #734](https://www.erdosproblems.com/734)

## License

Apache-2.0. The definitions used by the statement come from formal-conjectures (Apache-2.0,
copyright The Formal Conjectures Authors).
```

---
