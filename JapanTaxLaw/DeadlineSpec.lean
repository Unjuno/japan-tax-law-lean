import JapanTaxLaw.Deadline

/-! Independent spec: comparison-by-subtraction, plus the complement law that
    a deadline is missed exactly when the elapsed period exceeds the limit. -/

namespace JapanTaxLaw.Deadline

def specWithin (elapsed limit : Nat) : Bool := decide (elapsed - limit = 0)

theorem within_agrees (e l : Nat) : within e l = specWithin e l := by
  unfold within specWithin
  by_cases h : e ≤ l
  · have hz : e - l = 0 := Nat.sub_eq_zero_of_le h
    simp [h, hz]
  · have hp : 0 < e - l := Nat.sub_pos_of_lt (by omega)
    simp [h, Nat.ne_of_gt hp]

theorem within_complement (e l : Nat) : within e l = true ↔ overdue e l = false := by
  unfold within overdue
  by_cases h : e ≤ l
  · have hn : ¬ l < e := by omega
    simp [h, hn]
  · have hlt : l < e := by omega
    simp [h, hlt]

theorem overdue_complement (e l : Nat) : overdue e l = true ↔ within e l = false := by
  unfold overdue within
  by_cases h : l < e
  · have hn : ¬ e ≤ l := by omega
    simp [h, hn]
  · have hle : e ≤ l := by omega
    simp [h, hle]

theorem deadline_boundary (l : Nat) : within l l = true ∧ overdue l l = false := by
  unfold within overdue
  constructor <;> simp

end JapanTaxLaw.Deadline
