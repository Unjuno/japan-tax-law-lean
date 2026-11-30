import JapanTaxLaw.TransContd38116793eSpec

namespace JapanTaxLaw.TransContd38116793e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd38116793e
