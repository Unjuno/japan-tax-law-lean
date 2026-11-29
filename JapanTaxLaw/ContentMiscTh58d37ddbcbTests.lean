import JapanTaxLaw.ContentMiscTh58d37ddbcbSpec

namespace JapanTaxLaw.ContentMiscTh58d37ddbcb

example : limit = 100000000 := by rfl
example : applies 99999999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 100000001 = applies 100000001 := agree_spec_impl 100000001

end JapanTaxLaw.ContentMiscTh58d37ddbcb
