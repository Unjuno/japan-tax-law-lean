import JapanTaxLaw.TransContc203a3c8ffSpec

namespace JapanTaxLaw.TransContc203a3c8ff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc203a3c8ff
