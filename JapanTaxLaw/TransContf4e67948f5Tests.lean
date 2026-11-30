import JapanTaxLaw.TransContf4e67948f5Spec

namespace JapanTaxLaw.TransContf4e67948f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf4e67948f5
