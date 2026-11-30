import JapanTaxLaw.TransContf84e83ac84Spec

namespace JapanTaxLaw.TransContf84e83ac84

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf84e83ac84
