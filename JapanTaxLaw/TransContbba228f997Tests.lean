import JapanTaxLaw.TransContbba228f997Spec

namespace JapanTaxLaw.TransContbba228f997

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbba228f997
