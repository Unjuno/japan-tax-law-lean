import JapanTaxLaw.ContentMiscTh04efb01967Spec

namespace JapanTaxLaw.ContentMiscTh04efb01967

example : limit = 1000 := by rfl
example : applies 999 = true := boundary_true
example : specApplies 0 = applies 0 := agree_spec_impl 0
example : specApplies 1001 = applies 1001 := agree_spec_impl 1001

end JapanTaxLaw.ContentMiscTh04efb01967
