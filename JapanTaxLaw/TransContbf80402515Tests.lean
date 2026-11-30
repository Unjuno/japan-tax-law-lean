import JapanTaxLaw.TransContbf80402515Spec

namespace JapanTaxLaw.TransContbf80402515

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbf80402515
