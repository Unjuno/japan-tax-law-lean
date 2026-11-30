import JapanTaxLaw.TransContbb09a74987Spec

namespace JapanTaxLaw.TransContbb09a74987

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbb09a74987
