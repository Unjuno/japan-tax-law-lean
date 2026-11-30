import JapanTaxLaw.TransContb7076c1e2bSpec

namespace JapanTaxLaw.TransContb7076c1e2b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb7076c1e2b
