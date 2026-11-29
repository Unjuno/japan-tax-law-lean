import JapanTaxLaw.ContentMiscThf4f1872b3cSpec

namespace JapanTaxLaw.ContentMiscThf4f1872b3c

example : limit = 500000 := by rfl
example : applies 499999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 500001 = applies 500001 := agree_spec_impl 500001

end JapanTaxLaw.ContentMiscThf4f1872b3c
