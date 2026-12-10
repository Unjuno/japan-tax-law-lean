import JapanTaxLaw.PetroleumGasRefundAmount

/-! Independent spec uses `gross - min gross credit` instead of direct
saturating subtraction. Universal omega bridge; no conditional, so no
Classical.choice. -/
namespace JapanTaxLaw.PetroleumGasRefundAmount

def specRefund (weight rate credit : Nat) (_creditWithinGross : credit ≤ weight * rate) : Nat :=
  (weight * rate) - min (weight * rate) credit

theorem agreeRefund (weight rate credit : Nat) (h : credit ≤ weight * rate) :
    specRefund weight rate credit h = refundAmount weight rate credit h := by
  simp [specRefund, refundAmount, Nat.min_eq_right h]

end JapanTaxLaw.PetroleumGasRefundAmount
