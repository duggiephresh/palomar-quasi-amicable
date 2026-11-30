module

public import Mathlib

/-!
# Quasi-amicable numbers are rare, and their reciprocals have a finite sum

`σ(n)` is the sum of the divisors of `n`. Distinct positive integers `n`, `m` are a **quasi-amicable** (betrothed) pair
when `σ(n) = σ(m) = n + m + 1`. The smallest pair is `(48, 75)`.

P. Pollack and C. Pomerance, *On the distribution of some integers related to perfect and amicable numbers*, Colloq.
Math. 130 (2013), 169–182, prove that at most `O(x (log log x)^4 / (log x)^(1/2))` integers `n ≤ x` are quasi-amicable
(Theorem 1.2, `δ = 1`), and write that they "think that this count is at most `x/(log x)^B` for every `B` and all
`x > x₀(B)`". The first statement below gives `x exp(-(log x)^(1/2-ε))`, which is smaller than `x/(log x)^B` for every
`B` once `x` is large. The second follows: the reciprocals of the quasi-amicable numbers have a finite sum.
-/

@[expose] public section

namespace QuasiAmicable

/-- Sum of divisors. -/
def sig (n : ℕ) : ℕ := ∑ d ∈ n.divisors, d

/-- δ-amicable pairs: distinct positive `n`, `m` with `σ(n) = σ(m) = n + m + δ`. -/
def IsPair (δ : ℤ) (n m : ℕ) : Prop :=
  0 < n ∧ 0 < m ∧ n ≠ m ∧ (sig n : ℤ) = n + m + δ ∧ (sig m : ℤ) = n + m + δ

/-- Quasi-amicable (betrothed) numbers: members of a 1-amicable pair. -/
def IsQuasiAmicable (n : ℕ) : Prop := ∃ m, IsPair 1 n m

open Classical in
/-- For every `0 < ε < 1/2` and all large `x`, at most `x exp(-(log x)^(1/2-ε))` integers in `[1, x]` are
quasi-amicable. -/
theorem quasiAmicable_count_le :
    ∀ ε : ℝ, 0 < ε → ε < 1 / 2 → ∃ x₀ : ℝ, ∀ x : ℝ, x₀ ≤ x →
      (((Finset.Icc 1 ⌊x⌋₊).filter IsQuasiAmicable).card : ℝ) ≤
        x * Real.exp (-(Real.log x) ^ (1 / 2 - ε)) := by
  sorry

/-- The sum of `1/n` over the quasi-amicable numbers `n` converges. -/
theorem quasiAmicable_reciprocal_summable :
    Summable (Set.indicator {n : ℕ | IsQuasiAmicable n} (fun n : ℕ => (1 : ℝ) / n)) := by
  sorry

end QuasiAmicable

end
