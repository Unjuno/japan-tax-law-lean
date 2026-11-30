import JapanTaxLaw.TransContb37bd13f4cSpec

namespace JapanTaxLaw.TransContb37bd13f4c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb37bd13f4c
