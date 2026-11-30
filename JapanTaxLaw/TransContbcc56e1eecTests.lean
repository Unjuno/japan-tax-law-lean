import JapanTaxLaw.TransContbcc56e1eecSpec

namespace JapanTaxLaw.TransContbcc56e1eec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcc56e1eec
