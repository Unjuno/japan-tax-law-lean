import JapanTaxLaw.NotApply26a068bb80

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.NotApply26a068bb80

def specApplies (base excluded : Bool) : Bool := if excluded then false else base

theorem agree (base excluded : Bool) : specApplies base excluded = normApplies base excluded := by
  cases base <;> cases excluded <;> rfl

end JapanTaxLaw.NotApply26a068bb80
