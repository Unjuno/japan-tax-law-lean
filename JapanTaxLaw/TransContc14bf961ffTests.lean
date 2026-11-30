import JapanTaxLaw.TransContc14bf961ffSpec

namespace JapanTaxLaw.TransContc14bf961ff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc14bf961ff
