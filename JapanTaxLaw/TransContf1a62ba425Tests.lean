import JapanTaxLaw.TransContf1a62ba425Spec

namespace JapanTaxLaw.TransContf1a62ba425

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf1a62ba425
