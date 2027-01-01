import JapanTaxLaw.NationalTaxFundsYearEndResidual
import JapanTaxLaw.NationalTaxFundsYearEndResidualSpec

namespace JapanTaxLaw.NationalTaxFundsYearEndResidualTests
open JapanTaxLaw.NationalTaxFundsYearEndResidual
open JapanTaxLaw.NationalTaxFundsYearEndResidualSpec

example : residualAmount ⟨.nationalTaxFund, 2025, 10, 3⟩ = 7 := by decide
example : residualAmount ⟨.refundFund, 2025, 3, 10⟩ = -7 := by decide
example : residualAmount ⟨.nationalTaxFund, 2025, 4, 4⟩ = 0 := by decide
example : sourceText = specSourceText := rfl
example : disposition ⟨.refundFund, 2025, 10, 3⟩ = (2026, 7, 7) := by decide
example : disposition ⟨.nationalTaxFund, 0, 0, 0⟩ = (1, 0, 0) := by decide

theorem implementation_spec_correspondence (year receipts payments : Nat) :
    disposition ⟨.nationalTaxFund, year, receipts, payments⟩ =
      specDisposition year receipts payments := by
  rfl

example : Int.ofNat 17 = Int.ofNat 5 + residualAmount ⟨.refundFund, 2025, 17, 5⟩ := by
  exact receipt_payment_balance 17 5
example : specResidual 5 17 = -12 := by decide

end JapanTaxLaw.NationalTaxFundsYearEndResidualTests
