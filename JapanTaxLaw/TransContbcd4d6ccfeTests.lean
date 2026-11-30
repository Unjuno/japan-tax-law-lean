import JapanTaxLaw.TransContbcd4d6ccfeSpec

namespace JapanTaxLaw.TransContbcd4d6ccfe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcd4d6ccfe
