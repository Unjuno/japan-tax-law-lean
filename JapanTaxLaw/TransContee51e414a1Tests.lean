import JapanTaxLaw.TransContee51e414a1Spec

namespace JapanTaxLaw.TransContee51e414a1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee51e414a1
