import JapanTaxLaw.TransContca2397596cSpec

namespace JapanTaxLaw.TransContca2397596c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca2397596c
