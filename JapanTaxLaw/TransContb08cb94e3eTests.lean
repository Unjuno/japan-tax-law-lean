import JapanTaxLaw.TransContb08cb94e3eSpec

namespace JapanTaxLaw.TransContb08cb94e3e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb08cb94e3e
