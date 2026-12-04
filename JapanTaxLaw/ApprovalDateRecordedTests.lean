import JapanTaxLaw.ApprovalDateRecordedSpec

namespace JapanTaxLaw.ApprovalDateRecorded
example : approvalDateRecorded none = false := by decide
example : approvalDateRecorded (some (0,0,0)) = true := by decide
example : approvalDateRecorded (some (59,9,1)) = true := by decide
example : specApprovalDateRecorded none = false := by decide
example : (if approvalDateRecorded none then 1 else 0) = 0 := by decide
example (d : Nat × Nat × Nat) : approvalDateRecorded (some d) = specApprovalDateRecorded (some d) := by rfl
example (o : Option (Nat × Nat × Nat)) : approvalDateRecorded o = specApprovalDateRecorded o := agree_approval_date o
end JapanTaxLaw.ApprovalDateRecorded
