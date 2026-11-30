import JapanTaxLaw.TransContec387bb9e2Spec

namespace JapanTaxLaw.TransContec387bb9e2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContec387bb9e2
