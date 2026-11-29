import JapanTaxLaw.ContentMiscThaca08d8f73Spec

namespace JapanTaxLaw.ContentMiscThaca08d8f73

example : limit = 2000000 := by rfl
example : applies 1999999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 2000001 = applies 2000001 := agree_spec_impl 2000001

end JapanTaxLaw.ContentMiscThaca08d8f73
