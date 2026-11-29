import JapanTaxLaw.TaxFinance

/-! Cross-law link gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkCrossLawffb57184dc44.x51e6658cca
def crossLawApply (loc established : Bool) : Bool := loc && established
theorem requires_both (l e : Bool) : crossLawApply l e = true → l = true ∧ e = true := by
  intro h
  cases l <;> cases e <;> simp [crossLawApply] at h ⊢

theorem dependency_required (l : Bool) : crossLawApply l false = false := by
  cases l <;> rfl

end JapanTaxLaw.BulkCrossLawffb57184dc44.x51e6658cca

namespace JapanTaxLaw.BulkCrossLawffb57184dc44.x74f9fe00a1
def crossLawApply (loc established : Bool) : Bool := loc && established
theorem requires_both (l e : Bool) : crossLawApply l e = true → l = true ∧ e = true := by
  intro h
  cases l <;> cases e <;> simp [crossLawApply] at h ⊢

theorem dependency_required (l : Bool) : crossLawApply l false = false := by
  cases l <;> rfl

end JapanTaxLaw.BulkCrossLawffb57184dc44.x74f9fe00a1

namespace JapanTaxLaw.BulkCrossLawffb57184dc44.x44143e504a
def crossLawApply (loc established : Bool) : Bool := loc && established
theorem requires_both (l e : Bool) : crossLawApply l e = true → l = true ∧ e = true := by
  intro h
  cases l <;> cases e <;> simp [crossLawApply] at h ⊢

theorem dependency_required (l : Bool) : crossLawApply l false = false := by
  cases l <;> rfl

end JapanTaxLaw.BulkCrossLawffb57184dc44.x44143e504a
