import JapanTaxLaw.TransConteda90555fbSpec

namespace JapanTaxLaw.TransConteda90555fb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteda90555fb
