import JapanTaxLaw.NotApplydd2a9fe76aSpec

namespace JapanTaxLaw.NotApplydd2a9fe76a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplydd2a9fe76a
