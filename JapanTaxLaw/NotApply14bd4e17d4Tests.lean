import JapanTaxLaw.NotApply14bd4e17d4Spec

namespace JapanTaxLaw.NotApply14bd4e17d4

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply14bd4e17d4
