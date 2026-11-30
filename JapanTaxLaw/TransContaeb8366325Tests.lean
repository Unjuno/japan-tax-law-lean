import JapanTaxLaw.TransContaeb8366325Spec

namespace JapanTaxLaw.TransContaeb8366325

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaeb8366325
