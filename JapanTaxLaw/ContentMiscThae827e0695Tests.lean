import JapanTaxLaw.ContentMiscThae827e0695Spec

namespace JapanTaxLaw.ContentMiscThae827e0695

example : limit = 1000 := by rfl
example : applies 999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 1001 = applies 1001 := agree_spec_impl 1001

end JapanTaxLaw.ContentMiscThae827e0695
