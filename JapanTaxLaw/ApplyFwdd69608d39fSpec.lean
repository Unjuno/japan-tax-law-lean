import JapanTaxLaw.ApplyFwdd69608d39f

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.ApplyFwdd69608d39f

def specAppliesAfter (reached covered : Bool) : Bool := if reached then covered else false

theorem agree (reached covered : Bool) : specAppliesAfter reached covered = appliesAfterComm reached covered := by
  cases reached <;> cases covered <;> rfl

end JapanTaxLaw.ApplyFwdd69608d39f
