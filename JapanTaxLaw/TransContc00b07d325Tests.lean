import JapanTaxLaw.TransContc00b07d325Spec

namespace JapanTaxLaw.TransContc00b07d325

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc00b07d325
