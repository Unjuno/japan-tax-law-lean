import JapanTaxLaw.TransContc9412f5640Spec

namespace JapanTaxLaw.TransContc9412f5640

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc9412f5640
