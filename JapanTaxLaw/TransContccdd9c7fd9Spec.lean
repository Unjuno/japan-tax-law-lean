import JapanTaxLaw.TransContccdd9c7fd9

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.TransContccdd9c7fd9

def specContinues (p o : Bool) : Bool := if p then o else false

theorem agree (p o : Bool) : specContinues p o = continuesUnderOldRule p o := by
  cases p <;> cases o <;> rfl

end JapanTaxLaw.TransContccdd9c7fd9
