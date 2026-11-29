import JapanTaxLaw.ContentMiscTh5ab66b1114Spec

namespace JapanTaxLaw.ContentMiscTh5ab66b1114

example : limit = 400000 := by rfl
example : applies 399999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 400001 = applies 400001 := agree_spec_impl 400001

end JapanTaxLaw.ContentMiscTh5ab66b1114
