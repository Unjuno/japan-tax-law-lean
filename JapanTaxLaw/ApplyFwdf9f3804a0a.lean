import JapanTaxLaw.TaxFinance

/-! Generated template for a statutory transitional continuation. -/
namespace JapanTaxLaw.ApplyFwdf9f3804a0a

/-- A pre-commencement fact under the former rule continues to be governed
    by that former rule. Both inputs are caller-established and NOT resolved. -/
def appliesAfterComm (reached covered : Bool) : Bool := reached && covered

theorem requires_both (reached covered : Bool) : appliesAfterComm reached covered = true → reached = true ∧ covered = true := by
  intro h
  cases reached <;> cases covered <;> simp [appliesAfterComm] at h ⊢

theorem no_retroactive_application (covered : Bool) : appliesAfterComm false covered = false := by
  cases covered <;> rfl

def statutoryConstants : List Nat := [0, 440, 530]

end JapanTaxLaw.ApplyFwdf9f3804a0a
