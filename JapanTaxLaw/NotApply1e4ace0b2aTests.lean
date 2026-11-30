import JapanTaxLaw.NotApply1e4ace0b2aSpec

namespace JapanTaxLaw.NotApply1e4ace0b2a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply1e4ace0b2a
