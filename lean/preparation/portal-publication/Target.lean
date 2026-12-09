import Mathlib

/-- A lower mechanical letter, written as a difference of floors. -/
noncomputable def peltomakiLowerMechanicalLetter (α ρ : ℝ) (n : ℕ) : ℤ :=
  ⌊ρ + ((n + 1 : ℕ) : ℝ) * α⌋ - ⌊ρ + (n : ℝ) * α⌋

/-- The binary coding of the lower mechanical word. -/
noncomputable def peltomakiLowerMechanicalWord (α ρ : ℝ) (n : ℕ) : Bool :=
  decide (peltomakiLowerMechanicalLetter α ρ n = 1)

/-- The length-`n` factor beginning at position `i`. -/
noncomputable def peltomakiLowerMechanicalFactor (α ρ : ℝ) (n i : ℕ) : List Bool :=
  List.ofFn fun k : Fin n => peltomakiLowerMechanicalWord α ρ (i + k)

/-- The numbers of zeros and ones in a binary word. -/
def peltomakiParikh (w : List Bool) : ℕ × ℕ :=
  (w.count false, w.count true)

/-- A positive abelian period in the sense of Definition 2.4. -/
def peltomakiAbelianPeriod (w : List Bool) (m : ℕ) : Prop :=
  0 < m ∧
    ∃ head tail : List Bool, ∃ blocks : List (List Bool),
      blocks ≠ [] ∧
      w = head ++ blocks.flatten ++ tail ∧
      (∀ b ∈ blocks, b.length = m) ∧
      (∀ a ∈ blocks, ∀ b ∈ blocks, peltomakiParikh a = peltomakiParikh b) ∧
      (∃ p : ℕ × ℕ, (∀ b ∈ blocks, peltomakiParikh b = p) ∧
        peltomakiParikh head < p ∧ peltomakiParikh tail < p)

/-- The minimum abelian period, with a fallback of zero when no period exists. -/
noncomputable def peltomakiMinAbelianPeriod (w : List Bool) : ℕ := by
  classical
  exact if h : ∃ m, peltomakiAbelianPeriod w m then Nat.find h else 0

/-- The abelian period set of the lower mechanical word. -/
def peltomakiAbelianPeriodSet (α ρ : ℝ) : Set ℕ :=
  {m | ∃ n i : ℕ, 0 < n ∧
    peltomakiMinAbelianPeriod (peltomakiLowerMechanicalFactor α ρ n i) = m}

/-- The Pell numbers, starting with zero and one. -/
def peltomakiSilverPell : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | k + 2 => 2 * peltomakiSilverPell (k + 1) + peltomakiSilverPell k

noncomputable def peltomakiSilverSlope : ℝ := Real.sqrt 2 - 1

/-- The three candidate families, with the paper's denominator `qₖ = P(k + 1)`. -/
def peltomakiSilverCandidateSet : Set ℕ :=
  {m | (∃ k, m = peltomakiSilverPell (k + 1)) ∨
    (∃ k, m = 2 * peltomakiSilverPell (k + 1)) ∨
    (∃ k, 1 ≤ k ∧ m = peltomakiSilverPell (k + 1) + peltomakiSilverPell k)}

/-- Peltomäki's Conjecture 5.8 for the common factor language at the silver slope. -/
def wishpool_target_prop : Prop :=
  peltomakiAbelianPeriodSet peltomakiSilverSlope 0 = peltomakiSilverCandidateSet
