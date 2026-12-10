-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Words.Mechanical.SilverSlopeAbelianPeriods

private theorem peltomakiSilverPell_eq :
    ∀ k : ℕ, peltomakiSilverPell k = D5.S1.Recurrence.PellCompanionGcd.P k
  | 0 => rfl
  | 1 => rfl
  | k + 2 => by
    change 2 * peltomakiSilverPell (k + 1) + peltomakiSilverPell k =
      2 * D5.S1.Recurrence.PellCompanionGcd.P (k + 1) +
        D5.S1.Recurrence.PellCompanionGcd.P k
    rw [peltomakiSilverPell_eq (k + 1), peltomakiSilverPell_eq k]

theorem wishpool_solution : wishpool_target_prop := by
  change D5.S1.Words.Mechanical.silverAbelianPeriodSet = peltomakiSilverCandidateSet
  unfold peltomakiSilverCandidateSet
  simp only [peltomakiSilverPell_eq]
  exact D5.S1.Words.Mechanical.result
