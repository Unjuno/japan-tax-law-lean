import JapanTaxLaw.TransContd533d6de4cSpec

namespace JapanTaxLaw.TransContd533d6de4c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd533d6de4c
