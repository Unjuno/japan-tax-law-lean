import JapanTaxLaw.TransContea149a024eSpec

namespace JapanTaxLaw.TransContea149a024e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContea149a024e
