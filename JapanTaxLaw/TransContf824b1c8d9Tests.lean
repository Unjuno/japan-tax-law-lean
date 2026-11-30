import JapanTaxLaw.TransContf824b1c8d9Spec

namespace JapanTaxLaw.TransContf824b1c8d9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf824b1c8d9
