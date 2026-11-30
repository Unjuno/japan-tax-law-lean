import JapanTaxLaw.TransContbcfac83297Spec

namespace JapanTaxLaw.TransContbcfac83297

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcfac83297
