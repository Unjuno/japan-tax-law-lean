import JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure
import JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosureSpec

namespace JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure

theorem implementation_agrees_with_spec (residual : Nat) (paid : Option Nat) :
    (disclose residual paid).residualProperty = (specDisclose residual paid).specResidual ∧
    (disclose residual paid).paidTaxAmount = (specDisclose residual paid).specTaxPaid ∧
    (disclose residual paid).postTaxProperty = (specDisclose residual paid).specAfterTax := by
  cases paid <;> simp [disclose, specDisclose]

-- Without a paid tax, no conditional tax amount or post-tax field is present.
example : disclose 120 none = ⟨120, none, none⟩ := by rfl

-- The zero-valued residual remains reportable when there is no paid tax.
example : disclose 0 none = ⟨0, none, none⟩ := by rfl

-- With tax, include both the paid tax and the exact post-tax property amount.
example : disclose 120 (some 25) = ⟨120, some 25, some 95⟩ := by rfl

-- The model preserves the subtraction result for a tax larger than assets.
example : disclose 20 (some 25) = ⟨20, some 25, some (-5)⟩ := by rfl

-- Paying exactly the reported residual leaves a zero post-tax amount.
example : (disclose 1 (some 1)).postTaxProperty = some 0 := by rfl

example (residual : Nat) (paid : Option Nat) :
    (disclose residual paid).residualProperty = (specDisclose residual paid).specResidual ∧
    (disclose residual paid).paidTaxAmount = (specDisclose residual paid).specTaxPaid ∧
    (disclose residual paid).postTaxProperty = (specDisclose residual paid).specAfterTax :=
  implementation_agrees_with_spec residual paid

end JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure
