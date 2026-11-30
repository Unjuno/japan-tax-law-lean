import JapanTaxLaw.TransContf802d015f9Spec

namespace JapanTaxLaw.TransContf802d015f9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf802d015f9
