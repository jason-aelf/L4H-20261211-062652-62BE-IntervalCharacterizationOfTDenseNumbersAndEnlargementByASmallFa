import Mathlib

-- Source (Section 2): a positive integer `u` is `t`-dense if consecutive
-- elements of `D(u)` have ratio at most `t`. Consecutive divisors `c < e` of `u`
-- are divisors with no divisor of `u` strictly between them.
def IsTDense (t : ℝ) (u : ℕ) : Prop :=
  ∀ c ∈ u.divisors, ∀ e ∈ u.divisors, c < e →
    (∀ x ∈ u.divisors, ¬ (c < x ∧ x < e)) → (e : ℝ) ≤ t * (c : ℝ)

-- Lemma (lem:enlarge)
def wishpool_target_prop : Prop :=
  ∀ t : ℝ, 1 ≤ t →
    (∀ u : ℕ, 1 ≤ u →
      (IsTDense t u ↔
        ∀ x : ℝ, 1 ≤ x → x < (u : ℝ) →
          ∃ d ∈ u.divisors, x < (d : ℝ) ∧ (d : ℝ) ≤ t * x)) ∧
    (∀ u p : ℕ, 1 ≤ u → IsTDense t u → 2 ≤ p → (p : ℝ) ≤ t * (u : ℝ) →
      IsTDense t (u * p))
