import JapanTaxLaw.TransContce5273f592Spec

namespace JapanTaxLaw.TransContce5273f592

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContce5273f592
