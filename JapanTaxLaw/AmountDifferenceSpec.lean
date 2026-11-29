import JapanTaxLaw.AmountDifference

/-! Independent spec: difference as max minus min, plus symmetry and the
    two-case partition. -/

namespace JapanTaxLaw.AmountDifference

def specDifference (a b : Nat) : Nat := max a b - min a b

theorem difference_agrees (a b : Nat) : difference a b = specDifference a b := by
  unfold difference specDifference
  by_cases h : b ≤ a
  · have hmax : max a b = a := Nat.max_eq_left h
    have hmin : min a b = b := Nat.min_eq_right h
    simp [h, hmax, hmin]
  · have hle : a ≤ b := by omega
    have hmax : max a b = b := Nat.max_eq_right hle
    have hmin : min a b = a := Nat.min_eq_left hle
    simp [h, hmax, hmin]

theorem difference_symmetric (a b : Nat) : difference a b = difference b a := by
  rw [difference_agrees, difference_agrees]
  unfold specDifference
  rw [Nat.max_comm, Nat.min_comm]

theorem difference_partition (a b : Nat) :
    difference a b = a - b ∨ difference a b = b - a := by
  unfold difference
  by_cases h : b ≤ a
  · exact Or.inl (by simp [h])
  · exact Or.inr (by simp [h])

theorem difference_self (a : Nat) : difference a a = 0 := by
  unfold difference
  simp

end JapanTaxLaw.AmountDifference
