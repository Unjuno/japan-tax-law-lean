import JapanTaxLaw.TransContd491d65abeSpec

namespace JapanTaxLaw.TransContd491d65abe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd491d65abe
