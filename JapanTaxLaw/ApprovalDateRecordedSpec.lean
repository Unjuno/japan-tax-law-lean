import JapanTaxLaw.ApprovalDateRecorded

/-
# ApprovalDateRecordedSpec — independent spec

Pinned source: law 430CO0000000161, rev 430CO0000000161_20190107_000000000000000, verbatim 「当該納税地につき法第十三条第一項ただし書の承認を受けた年月日」, norm NORM|c415e97a15612675904d8ac9742b17cdcdca829a1a8783572feb07516ecbbc4c.
Own re-formulated match order; universal `agree_approval_date` ONLY bridge,
axiom-free. No statutory numeral in this spec. Not modelled: substantive effect.
-/

namespace JapanTaxLaw.ApprovalDateRecorded

def specApprovalDateRecorded (o : Option (Nat × Nat × Nat)) : Bool :=
  match o with | none => false | some _ => true

theorem agree_approval_date (o : Option (Nat × Nat × Nat)) :
    approvalDateRecorded o = specApprovalDateRecorded o := by
  unfold approvalDateRecorded specApprovalDateRecorded
  cases o <;> rfl

example : specApprovalDateRecorded none = false := by decide
example (d : Nat × Nat × Nat) : specApprovalDateRecorded (some d) = true := by rfl

end JapanTaxLaw.ApprovalDateRecorded
