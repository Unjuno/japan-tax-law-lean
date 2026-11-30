import JapanTaxLaw.TransContabc79ed54d

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.TransContabc79ed54d

def specContinues (p o : Bool) : Bool := if p then o else false

theorem agree (p o : Bool) : specContinues p o = continuesUnderOldRule p o := by
  cases p <;> cases o <;> rfl

end JapanTaxLaw.TransContabc79ed54d
