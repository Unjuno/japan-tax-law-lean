import JapanTaxLaw.TransContde0678778eSpec

namespace JapanTaxLaw.TransContde0678778e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContde0678778e
