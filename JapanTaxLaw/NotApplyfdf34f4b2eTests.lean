import JapanTaxLaw.NotApplyfdf34f4b2eSpec

namespace JapanTaxLaw.NotApplyfdf34f4b2e

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyfdf34f4b2e
