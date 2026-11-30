import JapanTaxLaw.TransCont9d14112440

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.TransCont9d14112440

def specContinues (p o : Bool) : Bool := if p then o else false

theorem agree (p o : Bool) : specContinues p o = continuesUnderOldRule p o := by
  cases p <;> cases o <;> rfl

end JapanTaxLaw.TransCont9d14112440
