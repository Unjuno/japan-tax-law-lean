import JapanTaxLaw.TransContcc3ec78d4cSpec

namespace JapanTaxLaw.TransContcc3ec78d4c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcc3ec78d4c
