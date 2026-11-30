import JapanTaxLaw.TransContd32459bd59Spec

namespace JapanTaxLaw.TransContd32459bd59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd32459bd59
