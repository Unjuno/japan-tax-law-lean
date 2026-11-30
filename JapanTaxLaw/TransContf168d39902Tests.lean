import JapanTaxLaw.TransContf168d39902Spec

namespace JapanTaxLaw.TransContf168d39902

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf168d39902
