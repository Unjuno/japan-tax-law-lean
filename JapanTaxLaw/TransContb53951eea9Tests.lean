import JapanTaxLaw.TransContb53951eea9Spec

namespace JapanTaxLaw.TransContb53951eea9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb53951eea9
