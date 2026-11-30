import JapanTaxLaw.TransContc7b77766f5Spec

namespace JapanTaxLaw.TransContc7b77766f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7b77766f5
