import JapanTaxLaw.NotApplyd134bc5c00

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.NotApplyd134bc5c00

def specApplies (base excluded : Bool) : Bool := if excluded then false else base

theorem agree (base excluded : Bool) : specApplies base excluded = normApplies base excluded := by
  cases base <;> cases excluded <;> rfl

end JapanTaxLaw.NotApplyd134bc5c00
