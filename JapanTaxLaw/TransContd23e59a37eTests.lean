import JapanTaxLaw.TransContd23e59a37eSpec

namespace JapanTaxLaw.TransContd23e59a37e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd23e59a37e
