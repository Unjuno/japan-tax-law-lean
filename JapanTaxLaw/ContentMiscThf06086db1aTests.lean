import JapanTaxLaw.ContentMiscThf06086db1aSpec

namespace JapanTaxLaw.ContentMiscThf06086db1a

example : limit = 500 := by rfl
example : applies 499 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 501 = applies 501 := agree_spec_impl 501

end JapanTaxLaw.ContentMiscThf06086db1a
