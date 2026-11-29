import JapanTaxLaw.ContentMiscThe642335531Spec

namespace JapanTaxLaw.ContentMiscThe642335531

example : limit = 20000000 := by rfl
example : applies 20000000 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 20000001 = applies 20000001 := agree_spec_impl 20000001

end JapanTaxLaw.ContentMiscThe642335531
