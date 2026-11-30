import JapanTaxLaw.NotApplye5cbfba0e6Spec

namespace JapanTaxLaw.NotApplye5cbfba0e6

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplye5cbfba0e6
