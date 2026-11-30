import JapanTaxLaw.TransContb95c22fcdeSpec

namespace JapanTaxLaw.TransContb95c22fcde

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb95c22fcde
