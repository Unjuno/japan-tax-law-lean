import JapanTaxLaw.TransContdcaf00f072Spec

namespace JapanTaxLaw.TransContdcaf00f072

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdcaf00f072
