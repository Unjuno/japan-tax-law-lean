import JapanTaxLaw.TransContadc342e15cSpec

namespace JapanTaxLaw.TransContadc342e15c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContadc342e15c
