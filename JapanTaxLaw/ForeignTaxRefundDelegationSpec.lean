import JapanTaxLaw.ForeignTaxRefundDelegation

namespace JapanTaxLaw.ForeignTaxRefundDelegationSpec

def specRefundCount (forms redemptions : Nat) : Nat :=
  Nat.min forms redemptions

def specRefundAllowed (forms redemptions : Nat) : Bool :=
  forms > 0 && redemptions > 0

theorem specRefundCount_agrees (f r : Nat) :
    specRefundCount f r = JapanTaxLaw.ForeignTaxRefundDelegation.refundCount f r := by
  simp [specRefundCount, JapanTaxLaw.ForeignTaxRefundDelegation.refundCount]

theorem specRefundAllowed_agrees (f r : Nat) :
    specRefundAllowed f r = JapanTaxLaw.ForeignTaxRefundDelegation.refundAllowed f r := by
  simp [specRefundAllowed, JapanTaxLaw.ForeignTaxRefundDelegation.refundAllowed]

end JapanTaxLaw.ForeignTaxRefundDelegationSpec