import JapanTaxLaw.TransContf44a708684Spec

namespace JapanTaxLaw.TransContf44a708684

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf44a708684
