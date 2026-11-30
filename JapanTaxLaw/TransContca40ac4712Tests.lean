import JapanTaxLaw.TransContca40ac4712Spec

namespace JapanTaxLaw.TransContca40ac4712

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca40ac4712
