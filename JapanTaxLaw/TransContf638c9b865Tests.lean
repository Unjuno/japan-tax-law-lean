import JapanTaxLaw.TransContf638c9b865Spec

namespace JapanTaxLaw.TransContf638c9b865

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf638c9b865
