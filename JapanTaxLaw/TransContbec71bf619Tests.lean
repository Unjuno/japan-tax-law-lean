import JapanTaxLaw.TransContbec71bf619Spec

namespace JapanTaxLaw.TransContbec71bf619

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbec71bf619
