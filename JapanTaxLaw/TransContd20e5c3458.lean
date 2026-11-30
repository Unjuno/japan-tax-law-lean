import JapanTaxLaw.TaxFinance

/-! Generated template for a statutory transitional continuation. -/
namespace JapanTaxLaw.TransContd20e5c3458

/-- A pre-commencement fact under the former rule continues to be governed
    by that former rule. Both inputs are caller-established and NOT resolved. -/
def continuesUnderOldRule (preComm oldRule : Bool) : Bool := preComm && oldRule

theorem requires_both (p o : Bool) : continuesUnderOldRule p o = true → p = true ∧ o = true := by
  intro h
  cases p <;> cases o <;> simp [continuesUnderOldRule] at h ⊢

theorem old_rule_never_after (o : Bool) : continuesUnderOldRule false o = false := by
  cases o <;> rfl

def statutoryConstants : List Nat := []

end JapanTaxLaw.TransContd20e5c3458
