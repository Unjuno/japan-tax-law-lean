import JapanTaxLaw.PetroleumGasPartialRefundSpec

namespace JapanTaxLaw.PetroleumGasPartialRefund

def halfRecovery : SalesFraction := ⟨1, 2, by decide⟩
def fullRecovery : SalesFraction := ⟨1, 1, by decide⟩
def noRecovery : SalesFraction := ⟨0, 1, by decide⟩
def fractionalRateExample : ExactTaxRate := ⟨35, 2, by decide⟩

example : partialRefund 400 fractionalRateExample halfRecovery = ⟨14000, 4⟩ := by decide
example : partialRefund 400 fractionalRateExample fullRecovery = ⟨14000, 2⟩ := by decide
example : partialRefund 400 fractionalRateExample noRecovery = ⟨0, 2⟩ := by decide

example (weight : Nat) (rate : ExactTaxRate) (sales : SalesFraction) :
    partialRefund weight rate sales = specPartialRefund weight rate sales :=
  implementation_matches_spec weight rate sales

end JapanTaxLaw.PetroleumGasPartialRefund
