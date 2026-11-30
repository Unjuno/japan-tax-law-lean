import JapanTaxLaw.TaxFinance

/-! Generated template for a statutory transitional continuation. -/
namespace JapanTaxLaw.NotApply40d4c29721

/-- A pre-commencement fact under the former rule continues to be governed
    by that former rule. Both inputs are caller-established and NOT resolved. -/
def normApplies (base excluded : Bool) : Bool := base && !excluded

theorem requires_both (base excluded : Bool) : normApplies base excluded = true → base = true ∧ excluded = false := by
  intro h
  cases base <;> cases excluded <;> simp [normApplies] at h ⊢

theorem exclusion_absorbs (base : Bool) : normApplies base true = false := by
  cases base <;> rfl

def statutoryConstants : List Nat := []

end JapanTaxLaw.NotApply40d4c29721
