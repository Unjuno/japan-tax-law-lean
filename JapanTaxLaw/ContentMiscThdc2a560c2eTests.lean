import JapanTaxLaw.ContentMiscThdc2a560c2eSpec

namespace JapanTaxLaw.ContentMiscThdc2a560c2e

example : limit = 400000 := by rfl
example : applies 400000 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 400001 = applies 400001 := agree_spec_impl 400001

end JapanTaxLaw.ContentMiscThdc2a560c2e
