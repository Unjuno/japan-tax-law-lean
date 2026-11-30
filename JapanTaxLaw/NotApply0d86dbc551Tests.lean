import JapanTaxLaw.NotApply0d86dbc551Spec

namespace JapanTaxLaw.NotApply0d86dbc551

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply0d86dbc551
