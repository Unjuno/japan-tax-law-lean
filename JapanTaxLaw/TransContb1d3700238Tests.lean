import JapanTaxLaw.TransContb1d3700238Spec

namespace JapanTaxLaw.TransContb1d3700238

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb1d3700238
