# Quasi-amicable numbers are rare (Lean 4)

A machine-checked upper bound for the number of quasi-amicable (betrothed) numbers, and as a consequence the
convergence of the sum of their reciprocals. Proved in Lean 4 with Mathlib v4.36.0, using only the standard axioms
(`propext`, `Classical.choice`, `Quot.sound`), with no `sorry` and no `native_decide`.

## The question

Write `σ(n)` for the sum of the divisors of `n`. Two distinct positive integers `n` and `m` are a **quasi-amicable**
(or betrothed) pair when

    σ(n) = σ(m) = n + m + 1,

that is, the proper divisors of each, leaving out 1, add up to the other. The smallest pair is (48, 75).

P. Pollack and C. Pomerance (*On the distribution of some integers related to perfect and amicable numbers*,
Colloq. Math. 130 (2013), 169–182, Theorem 1.2) proved that at most `O(x (log log x)^4 / (log x)^(1/2))` integers
up to `x` belong to such a pair. They added that they "think that this count is at most `x/(log x)^B` for every `B`
and all `x > x₀(B)`". For ordinary amicable numbers that bound, and much more, has been known since Pomerance (1981).

## What is proved

| Theorem (in `Solution.lean`) | Statement |
|---|---|
| `quasiAmicable_count_le` | For every `0 < ε < 1/2` there is `x₀` such that for all `x ≥ x₀`, at most `x · exp(−(log x)^(1/2−ε))` integers in `[1, x]` are quasi-amicable. |
| `quasiAmicable_reciprocal_summable` | The sum of `1/n` over all quasi-amicable `n` converges. |

Since `exp(−(log x)^(1/2−ε))` is eventually smaller than `(log x)^(−B)` for every `B`, the first theorem gives the
bound Pollack and Pomerance expected. The second follows from the first by summing over dyadic blocks.

Neither theorem says anything about whether there are infinitely many quasi-amicable pairs, or whether a pair can have
two members of the same parity. Both questions remain open.

## The proof

The argument follows Pollack's proof for ordinary amicable numbers (P. Pollack, *Amicable numbers*,
arXiv:2610.05661, 2026), adapted to the shift `+1`, and reuses the analytic inputs from its Lean formalization.

## Files

- `Challenge.lean`: the definitions and the two statements, each left as `sorry`. This is what a reader needs to check.
- `Solution.lean`: the complete proof, as one self-contained module. It bundles the analytic inputs from Pollack's
  amicable-numbers formalization (see `THIRD_PARTY.md`) followed by the quasi-amicable proof.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata.

## Checking it

    lake exe cache get
    lake build

## License

Apache-2.0 (`LICENSE`), except the third-party files listed in `THIRD_PARTY.md`, which keep their own licenses.
