import JapanTaxLaw.ContentMiscTh71cdc1f129Spec

namespace JapanTaxLaw.ContentMiscTh71cdc1f129

example : limit = 800000 := by rfl
example : applies 799999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 800001 = applies 800001 := agree_spec_impl 800001

end JapanTaxLaw.ContentMiscTh71cdc1f129
