import JapanTaxLaw.ContentMiscThf9124e21c7Spec

namespace JapanTaxLaw.ContentMiscThf9124e21c7

example : limit = 1500000 := by rfl
example : applies 1499999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 1500001 = applies 1500001 := agree_spec_impl 1500001

end JapanTaxLaw.ContentMiscThf9124e21c7
