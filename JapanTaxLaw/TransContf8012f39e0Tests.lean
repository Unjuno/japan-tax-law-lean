import JapanTaxLaw.TransContf8012f39e0Spec

namespace JapanTaxLaw.TransContf8012f39e0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8012f39e0
