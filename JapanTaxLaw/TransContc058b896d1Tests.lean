import JapanTaxLaw.TransContc058b896d1Spec

namespace JapanTaxLaw.TransContc058b896d1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc058b896d1
