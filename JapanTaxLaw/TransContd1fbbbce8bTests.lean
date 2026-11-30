import JapanTaxLaw.TransContd1fbbbce8bSpec

namespace JapanTaxLaw.TransContd1fbbbce8b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd1fbbbce8b
