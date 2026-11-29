import JapanTaxLaw.ContentMiscTh565d0d86b8Spec

namespace JapanTaxLaw.ContentMiscTh565d0d86b8

example : limit = 500000 := by rfl
example : applies 499999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 500001 = applies 500001 := agree_spec_impl 500001

end JapanTaxLaw.ContentMiscTh565d0d86b8
