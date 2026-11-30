import JapanTaxLaw.ApplyFwda945f8a442

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.ApplyFwda945f8a442

def specAppliesAfter (reached covered : Bool) : Bool := if reached then covered else false

theorem agree (reached covered : Bool) : specAppliesAfter reached covered = appliesAfterComm reached covered := by
  cases reached <;> cases covered <;> rfl

end JapanTaxLaw.ApplyFwda945f8a442
