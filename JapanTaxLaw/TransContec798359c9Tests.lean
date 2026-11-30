import JapanTaxLaw.TransContec798359c9Spec

namespace JapanTaxLaw.TransContec798359c9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContec798359c9
