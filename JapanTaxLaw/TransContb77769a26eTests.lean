import JapanTaxLaw.TransContb77769a26eSpec

namespace JapanTaxLaw.TransContb77769a26e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb77769a26e
