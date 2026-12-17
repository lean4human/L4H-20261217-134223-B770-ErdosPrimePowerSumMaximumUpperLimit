import Mathlib

/-- For each distinct prime divisor of `n`, sum its largest power at most `n`. -/
def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- The largest prime-power sum over positive integers strictly below `x`. -/
def erdos878StrictMaxPrimePowerSum (x : ℕ) : ℕ :=
  (Finset.Ico 1 x).sup erdos878PrimePowerSum

/-- The strict maximum divided by Erdős's real scale, used for `x ≥ 3`. -/
noncomputable def erdos878NormalizedPrimePowerMaximum (x : ℕ) : ℝ :=
  (erdos878StrictMaxPrimePowerSum x : ℝ) /
    ((x : ℝ) * Real.log (x : ℝ) / Real.log (Real.log (x : ℝ)))

/-- Equation (4) in Erdős's paper, expressed as an eventual upper bound and a recurrent lower bound. -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    (∃ N : ℕ, 3 ≤ N ∧
      ∀ x : ℕ, N ≤ x → erdos878NormalizedPrimePowerMaximum x < 1 + ε) ∧
    (∀ N : ℕ, ∃ x : ℕ, 3 ≤ x ∧ N ≤ x ∧
      1 - ε < erdos878NormalizedPrimePowerMaximum x)
