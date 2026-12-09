import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Bounds.Defs

/-- Recurrence (A) on the source's positive indices. Index zero is unused. -/
def finchSourceSequence (k : ℕ) (x : ℕ → ZMod 3) : Prop :=
  (∀ n : ℕ, 1 ≤ n → n < k → x n = 0) ∧
  x k = 1 ∧
  (∀ n : ℕ, k + 1 ≤ n → x n = x (n - 1) + x (n - k) ^ 2)

/-- A positive eventual period, with the source's strict pre-period inequality. -/
def finchIsEventualPeriod (x : ℕ → ZMod 3) (p : ℕ) : Prop :=
  0 < p ∧ ∃ μ : ℕ, ∀ n : ℕ, μ < n → x (n + p) = x n

/-- The least positive eventual period N_A(k), expressed without a partial minimum. -/
def finchHasLeastEventualPeriod (x : ℕ → ZMod 3) (p : ℕ) : Prop :=
  IsLeast {q : ℕ | finchIsEventualPeriod x q} p

/-- The exact natural-number ceiling of (k - 1) / 4, used only for k ≥ 2. -/
def finchGaps (k : ℕ) : ℕ := (k - 1 + 3) / 4

/-- Definition 15: g gaps, with no additional zeros between consecutive listed zeros. -/
def finchIsRun (k : ℕ) (x : ℕ → ZMod 3) (r g : ℕ) : Prop :=
  k + 1 ≤ r ∧ 1 ≤ g ∧
  (∀ i : ℕ, i ≤ g → x (r + 4 * i) = 0) ∧
  (∀ n : ℕ, r < n → n < r + 4 * g → (n - r) % 4 ≠ 0 → x n ≠ 0)

/-- Definition 21: the least endpoint of a run with G gaps. -/
def finchIsCapturePoint (k : ℕ) (x : ℕ → ZMod 3) (z : ℕ) : Prop :=
  IsLeast {t : ℕ | ∃ r : ℕ, finchIsRun k x r (finchGaps k) ∧ t = r + 4 * finchGaps k} z

/-- Definition 22: the least μ ≥ 0 after which x is four-periodic. -/
def finchIsPreperiod (x : ℕ → ZMod 3) (μ : ℕ) : Prop :=
  IsLeast {m : ℕ | ∀ n : ℕ, m < n → x (n + 4) = x n} μ

/-- Conjecture 23, including existence of the implicitly specified source sequence
and of the two least indices used in the asserted identity. -/
def wishpool_target_prop : Prop :=
  (∀ k : ℕ, 2 ≤ k → ∃ x : ℕ → ZMod 3, finchSourceSequence k x) ∧
  (∀ k : ℕ, ∀ x : ℕ → ZMod 3,
    2 ≤ k → finchSourceSequence k x →
    (k % 4 = 2 ∨ k % 4 = 3) → finchHasLeastEventualPeriod x 4 →
    ∃ z : ℕ, ∃ μ : ℕ,
      finchIsCapturePoint k x z ∧ finchIsPreperiod x μ ∧ (z : ℤ) - (μ : ℤ) = 6)
