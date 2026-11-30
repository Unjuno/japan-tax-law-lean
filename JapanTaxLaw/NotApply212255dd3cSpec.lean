import JapanTaxLaw.NotApply212255dd3c

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.NotApply212255dd3c

def specApplies (base excluded : Bool) : Bool := if excluded then false else base

theorem agree (base excluded : Bool) : specApplies base excluded = normApplies base excluded := by
  cases base <;> cases excluded <;> rfl

end JapanTaxLaw.NotApply212255dd3c
