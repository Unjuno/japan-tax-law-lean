import JapanTaxLaw.TransCont3cf118d49a

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.TransCont3cf118d49a

def specContinues (p o : Bool) : Bool := if p then o else false

theorem agree (p o : Bool) : specContinues p o = continuesUnderOldRule p o := by
  cases p <;> cases o <;> rfl

end JapanTaxLaw.TransCont3cf118d49a
