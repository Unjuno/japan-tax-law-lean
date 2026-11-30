import JapanTaxLaw.TransContae80d6c189Spec

namespace JapanTaxLaw.TransContae80d6c189

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae80d6c189
