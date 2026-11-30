import JapanTaxLaw.ApplyFwd643d7b6c82

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.ApplyFwd643d7b6c82

def specAppliesAfter (reached covered : Bool) : Bool := if reached then covered else false

theorem agree (reached covered : Bool) : specAppliesAfter reached covered = appliesAfterComm reached covered := by
  cases reached <;> cases covered <;> rfl

end JapanTaxLaw.ApplyFwd643d7b6c82
