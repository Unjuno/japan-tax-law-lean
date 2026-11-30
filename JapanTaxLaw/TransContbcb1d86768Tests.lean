import JapanTaxLaw.TransContbcb1d86768Spec

namespace JapanTaxLaw.TransContbcb1d86768

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcb1d86768
