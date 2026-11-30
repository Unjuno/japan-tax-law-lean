import JapanTaxLaw.NotApply7083bb5eedSpec

namespace JapanTaxLaw.NotApply7083bb5eed

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply7083bb5eed
