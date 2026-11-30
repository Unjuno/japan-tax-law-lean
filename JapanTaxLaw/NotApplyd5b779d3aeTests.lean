import JapanTaxLaw.NotApplyd5b779d3aeSpec

namespace JapanTaxLaw.NotApplyd5b779d3ae

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd5b779d3ae
