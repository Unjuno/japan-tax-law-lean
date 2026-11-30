import JapanTaxLaw.TransContcce0195508Spec

namespace JapanTaxLaw.TransContcce0195508

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcce0195508
