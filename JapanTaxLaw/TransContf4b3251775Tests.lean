import JapanTaxLaw.TransContf4b3251775Spec

namespace JapanTaxLaw.TransContf4b3251775

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf4b3251775
