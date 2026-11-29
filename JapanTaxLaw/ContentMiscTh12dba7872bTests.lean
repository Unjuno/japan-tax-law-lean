import JapanTaxLaw.ContentMiscTh12dba7872bSpec

namespace JapanTaxLaw.ContentMiscTh12dba7872b

example : limit = 600000 := by rfl
example : applies 599999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 600001 = applies 600001 := agree_spec_impl 600001

end JapanTaxLaw.ContentMiscTh12dba7872b
