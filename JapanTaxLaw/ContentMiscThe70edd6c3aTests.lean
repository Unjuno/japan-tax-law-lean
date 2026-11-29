import JapanTaxLaw.ContentMiscThe70edd6c3aSpec

namespace JapanTaxLaw.ContentMiscThe70edd6c3a

example : limit = 100000000 := by rfl
example : applies 99999999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 100000001 = applies 100000001 := agree_spec_impl 100000001

end JapanTaxLaw.ContentMiscThe70edd6c3a
