import JapanTaxLaw.TransContd6e88d62baSpec

namespace JapanTaxLaw.TransContd6e88d62ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6e88d62ba
