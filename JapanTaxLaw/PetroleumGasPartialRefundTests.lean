import JapanTaxLaw.PetroleumGasPartialRefundSpec

namespace JapanTaxLaw.PetroleumGasPartialRefund

def halfRecovery : SalesFraction := ⟨1, 2, by decide⟩
def fullRecovery : SalesFraction := ⟨1, 1, by decide⟩
def noRecovery : SalesFraction := ⟨0, 1, by decide⟩

example : partialRefund 400 17 halfRecovery = ⟨6800, 2⟩ := by decide
example : partialRefund 400 17 fullRecovery = ⟨6800, 1⟩ := by decide
example : partialRefund 400 17 noRecovery = ⟨0, 1⟩ := by decide

example (weight rate : Nat) (sales : SalesFraction) :
    partialRefund weight rate sales = specPartialRefund weight rate sales :=
  implementation_matches_spec weight rate sales

end JapanTaxLaw.PetroleumGasPartialRefund
