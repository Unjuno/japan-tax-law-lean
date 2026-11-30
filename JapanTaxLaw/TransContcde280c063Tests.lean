import JapanTaxLaw.TransContcde280c063Spec

namespace JapanTaxLaw.TransContcde280c063

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcde280c063
