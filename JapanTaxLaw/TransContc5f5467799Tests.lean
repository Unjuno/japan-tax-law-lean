import JapanTaxLaw.TransContc5f5467799Spec

namespace JapanTaxLaw.TransContc5f5467799

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc5f5467799
