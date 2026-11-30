import JapanTaxLaw.TransContc51a0cfa05Spec

namespace JapanTaxLaw.TransContc51a0cfa05

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc51a0cfa05
